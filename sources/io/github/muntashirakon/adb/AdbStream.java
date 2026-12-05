package io.github.muntashirakon.adb;

import java.io.Closeable;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.net.SocketTimeoutException;
import java.nio.ByteBuffer;
import java.util.Queue;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes84.dex */
public class AdbStream implements Closeable {
    private final AdbConnection mAdbConnection;
    private final int mLocalId;
    private volatile boolean mOpenAcknowledged;
    private volatile boolean mPendingClose;
    private final ByteBuffer mReadBuffer;
    private volatile int mRemoteId;
    private final Queue<byte[]> mReadQueue = new ConcurrentLinkedQueue();
    private final AtomicBoolean mWriteReady = new AtomicBoolean(false);
    private volatile boolean mIsClosed = false;

    AdbStream(AdbConnection adbConnection, int i) throws AdbPairingRequiredException, InterruptedException, IOException {
        this.mAdbConnection = adbConnection;
        this.mLocalId = i;
        this.mReadBuffer = ByteBuffer.allocate(adbConnection.getMaxData()).flip();
    }

    public AdbInputStream openInputStream() {
        return new AdbInputStream(this);
    }

    public AdbOutputStream openOutputStream() {
        return new AdbOutputStream(this);
    }

    void addPayload(byte[] bArr) {
        synchronized (this.mReadQueue) {
            this.mReadQueue.add(bArr);
            this.mReadQueue.notifyAll();
        }
    }

    void sendReady() throws IOException {
        this.mAdbConnection.sendPacket(AdbProtocol.generateReady(this.mLocalId, this.mRemoteId));
    }

    void updateRemoteId(int i) {
        this.mRemoteId = i;
    }

    void readyForWrite() {
        this.mOpenAcknowledged = true;
        this.mWriteReady.set(true);
    }

    void notifyClose(boolean z) {
        synchronized (this.mReadQueue) {
            try {
                if (z) {
                    this.mPendingClose = true;
                } else {
                    this.mIsClosed = true;
                }
                this.mReadQueue.notifyAll();
            } catch (Throwable th) {
                throw th;
            }
        }
        synchronized (this) {
            notifyAll();
        }
    }

    boolean isOpenAcknowledged() {
        return this.mOpenAcknowledged;
    }

    void awaitOpen(long j) throws InterruptedException, IOException {
        long jNanoTime = System.nanoTime() + TimeUnit.MILLISECONDS.toNanos(j);
        synchronized (this) {
            while (!this.mOpenAcknowledged && !this.mIsClosed && !this.mPendingClose) {
                long jNanoTime2 = jNanoTime - System.nanoTime();
                if (jNanoTime2 <= 0) {
                    throw new SocketTimeoutException("ADB OPEN timed out");
                }
                TimeUnit.NANOSECONDS.timedWait(this, jNanoTime2);
            }
        }
    }

    public int read(byte[] bArr, int i, int i2) throws IOException {
        if (bArr == null) {
            throw new NullPointerException("bytes");
        }
        if (i < 0 || i2 < 0 || i > bArr.length - i2) {
            throw new IndexOutOfBoundsException();
        }
        if (i2 == 0) {
            return 0;
        }
        synchronized (this.mReadQueue) {
            while (true) {
                if (this.mReadBuffer.hasRemaining()) {
                    int iMin = Math.min(i2, this.mReadBuffer.remaining());
                    this.mReadBuffer.get(bArr, i, iMin);
                    return iMin;
                }
                byte[] bArrPoll = this.mReadQueue.poll();
                if (bArrPoll != null) {
                    this.mReadBuffer.clear();
                    this.mReadBuffer.put(bArrPoll);
                    this.mReadBuffer.flip();
                } else {
                    if (this.mIsClosed || this.mPendingClose) {
                        this.mIsClosed = true;
                        return -1;
                    }
                    try {
                        this.mReadQueue.wait();
                    } catch (InterruptedException unused) {
                        Thread.currentThread().interrupt();
                        throw new InterruptedIOException("ADB read interrupted");
                    }
                }
            }
        }
    }

    public void write(byte[] bArr, int i, int i2) throws IOException {
        if (bArr == null) {
            throw new NullPointerException("bytes");
        }
        if (i < 0 || i2 < 0 || i > bArr.length - i2) {
            throw new IndexOutOfBoundsException();
        }
        try {
            int maxData = this.mAdbConnection.getMaxData();
            while (i2 > 0) {
                synchronized (this) {
                    while (!this.mIsClosed && !this.mPendingClose && !this.mWriteReady.compareAndSet(true, false)) {
                        try {
                            wait();
                        } catch (InterruptedException e) {
                            Thread.currentThread().interrupt();
                            throw new IOException(e);
                        }
                    }
                    if (this.mIsClosed || this.mPendingClose) {
                        throw new IOException("Stream closed");
                    }
                }
                int iMin = Math.min(i2, maxData);
                this.mAdbConnection.sendPacket(AdbProtocol.generateWrite(this.mLocalId, this.mRemoteId, bArr, i, iMin));
                i += iMin;
                i2 -= iMin;
            }
        } catch (AdbPairingRequiredException | InterruptedException e2) {
            throw new IOException(e2);
        }
    }

    public void flush() throws IOException {
        if (this.mIsClosed) {
            throw new IOException("Stream closed");
        }
        this.mAdbConnection.flushPacket();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        synchronized (this) {
            if (!this.mIsClosed && !this.mPendingClose) {
                notifyClose(false);
                this.mAdbConnection.sendPacket(AdbProtocol.generateClose(this.mLocalId, this.mRemoteId));
            }
        }
    }

    public boolean isClosed() {
        return this.mIsClosed;
    }

    public int available() throws IOException {
        synchronized (this) {
            if (this.mIsClosed) {
                throw new IOException("Stream closed.");
            }
            if (this.mReadBuffer.hasRemaining()) {
                return this.mReadBuffer.remaining();
            }
            byte[] bArrPeek = this.mReadQueue.peek();
            return bArrPeek == null ? 0 : bArrPeek.length;
        }
    }
}
