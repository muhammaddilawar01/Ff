package io.github.muntashirakon.adb;

import android.util.Log;
import java.io.Closeable;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.ConnectException;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.security.PrivateKey;
import java.security.cert.Certificate;
import java.security.interfaces.RSAPublicKey;
import java.util.Iterator;
import java.util.Objects;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.TimeUnit;
import javax.net.ssl.SSLProtocolException;
import javax.net.ssl.SSLSocket;
import javax.security.auth.DestroyFailedException;

/* JADX INFO: loaded from: classes84.dex */
public class AdbConnection implements Closeable {
    public static final String TAG = "AdbConnection";
    private volatile boolean mAbortOnUnauthorised;
    private final int mApi;
    private volatile boolean mAuthorisationFailed;
    private volatile boolean mConnectAttempted;
    private volatile boolean mConnectionEstablished;
    private volatile Exception mConnectionException;
    private final Thread mConnectionThread;
    private final String mHost;
    private final KeyPair mKeyPair;
    private int mLastLocalId;
    private volatile int mMaxData;
    private final ConcurrentHashMap<Integer, AdbStream> mOpenedStreams;
    private final InputStream mPlainInputStream;
    private final OutputStream mPlainOutputStream;
    private final int mPort;
    private volatile int mProtocolVersion;
    private volatile boolean mSentSignature;
    private final Socket mSocket;
    private volatile InputStream mTlsInputStream;
    private volatile OutputStream mTlsOutputStream;
    private volatile String mDeviceName = "Unknown Device";
    private volatile boolean mIsTls = false;
    private final Object mLock = new Object();

    public static AdbConnection create(String str, int i, PrivateKey privateKey, Certificate certificate) throws IOException {
        return create(str, i, privateKey, certificate, 1);
    }

    public static AdbConnection create(String str, int i, PrivateKey privateKey, Certificate certificate, int i2) throws IOException {
        return create(str, i, new KeyPair((PrivateKey) Objects.requireNonNull(privateKey), (Certificate) Objects.requireNonNull(certificate)), i2);
    }

    static AdbConnection create(String str, int i, KeyPair keyPair, int i2) throws IOException {
        return new AdbConnection(str, i, keyPair, i2);
    }

    private AdbConnection(String str, int i, KeyPair keyPair, int i2) throws IOException {
        this.mHost = (String) Objects.requireNonNull(str);
        this.mPort = i;
        this.mApi = i2;
        this.mProtocolVersion = AdbProtocol.getProtocolVersion(i2);
        this.mMaxData = AdbProtocol.getMaxData(i2);
        this.mKeyPair = (KeyPair) Objects.requireNonNull(keyPair);
        try {
            Socket socket = new Socket();
            this.mSocket = socket;
            socket.connect(new InetSocketAddress(str, i), 8000);
            this.mPlainInputStream = socket.getInputStream();
            this.mPlainOutputStream = socket.getOutputStream();
            socket.setTcpNoDelay(true);
            this.mOpenedStreams = new ConcurrentHashMap<>();
            this.mLastLocalId = 0;
            this.mConnectionThread = createConnectionThread();
        } catch (Throwable th) {
            throw ((IOException) new IOException().initCause(th));
        }
    }

    private InputStream getInputStream() {
        return this.mIsTls ? (InputStream) Objects.requireNonNull(this.mTlsInputStream) : this.mPlainInputStream;
    }

    private OutputStream getOutputStream() {
        return this.mIsTls ? (OutputStream) Objects.requireNonNull(this.mTlsOutputStream) : this.mPlainOutputStream;
    }

    private Thread createConnectionThread() {
        return new Thread(new Runnable() { // from class: io.github.muntashirakon.adb.AdbConnection$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m288lambda$0$iogithubmuntashirakonadbAdbConnection();
            }
        });
    }

    /* JADX WARN: Code duplicated, block: B:72:0x0137 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX INFO: renamed from: lambda$0$io-github-muntashirakon-adb-AdbConnection, reason: not valid java name */
    /* synthetic */ void m288lambda$0$iogithubmuntashirakonadbAdbConnection() {
        AdbStream adbStream;
        byte[] bArrGenerateAuth;
        while (!this.mConnectionThread.isInterrupted()) {
            try {
                AdbProtocol.Message message = AdbProtocol.Message.parse(getInputStream(), this.mProtocolVersion, this.mMaxData);
                switch (message.command) {
                    case AdbProtocol.A_CLSE /* 1163086915 */:
                    case AdbProtocol.A_WRTE /* 1163154007 */:
                    case AdbProtocol.A_OKAY /* 1497451343 */:
                        if (this.mConnectionEstablished && (adbStream = this.mOpenedStreams.get(Integer.valueOf(message.arg1))) != null) {
                            synchronized (adbStream) {
                                if (message.command == 1497451343) {
                                    adbStream.updateRemoteId(message.arg0);
                                    adbStream.readyForWrite();
                                    adbStream.notify();
                                } else if (message.command == 1163154007) {
                                    adbStream.addPayload(message.payload);
                                    adbStream.sendReady();
                                } else {
                                    this.mOpenedStreams.remove(Integer.valueOf(message.arg1));
                                    adbStream.notifyClose(true);
                                    sendPacket(AdbProtocol.generateClose(message.arg1, message.arg0));
                                }
                            }
                        }
                        break;
                    case AdbProtocol.A_AUTH /* 1213486401 */:
                        if (!this.mIsTls && message.arg0 == 1) {
                            if (this.mSentSignature) {
                                if (this.mAbortOnUnauthorised) {
                                    this.mAuthorisationFailed = true;
                                    synchronized (this) {
                                        cleanupStreams();
                                        notifyAll();
                                        this.mConnectionEstablished = false;
                                        this.mConnectAttempted = false;
                                    }
                                }
                                bArrGenerateAuth = AdbProtocol.generateAuth(3, AndroidPubkey.encodeWithName((RSAPublicKey) this.mKeyPair.getPublicKey(), this.mDeviceName));
                            } else {
                                bArrGenerateAuth = AdbProtocol.generateAuth(2, AndroidPubkey.adbAuthSign(this.mKeyPair.getPrivateKey(), message.payload));
                                this.mSentSignature = true;
                            }
                            sendPacket(bArrGenerateAuth);
                        }
                        break;
                    case AdbProtocol.A_CNXN /* 1314410051 */:
                        synchronized (this) {
                            this.mProtocolVersion = message.arg0;
                            this.mMaxData = message.arg1;
                            this.mConnectionEstablished = true;
                            notifyAll();
                            break;
                        }
                        break;
                    case AdbProtocol.A_STLS /* 1397511251 */:
                        sendPacket(AdbProtocol.generateStls());
                        SSLSocket sSLSocket = (SSLSocket) SslUtils.getSslContext(this.mKeyPair).getSocketFactory().createSocket(this.mSocket, this.mHost, this.mPort, true);
                        sSLSocket.startHandshake();
                        Log.d(TAG, "Handshake succeeded.");
                        synchronized (this) {
                            this.mTlsInputStream = sSLSocket.getInputStream();
                            this.mTlsOutputStream = sSLSocket.getOutputStream();
                            this.mIsTls = true;
                            break;
                        }
                        break;
                    default:
                        Log.e(TAG, String.format("Unrecognized command = 0x%x", Integer.valueOf(message.command)));
                        break;
                }
            } catch (Exception e) {
                this.mConnectionException = e;
                if (!this.mSocket.isClosed() && !this.mConnectionThread.isInterrupted()) {
                    e.printStackTrace();
                }
            }
        }
        synchronized (this) {
            cleanupStreams();
            notifyAll();
            this.mConnectionEstablished = false;
            this.mConnectAttempted = false;
        }
    }

    public void setDeviceName(String str) {
        this.mDeviceName = (String) Objects.requireNonNull(str);
    }

    public int getProtocolVersion() {
        return this.mProtocolVersion;
    }

    public int getMaxData() throws AdbPairingRequiredException, InterruptedException, IOException {
        if (!this.mConnectAttempted) {
            throw new IllegalStateException("connect() must be called first");
        }
        waitForConnection(Long.MAX_VALUE, TimeUnit.MILLISECONDS);
        return this.mMaxData;
    }

    public boolean isConnectionEstablished() {
        return this.mConnectionEstablished;
    }

    public boolean isConnected() {
        return !this.mSocket.isClosed() && this.mSocket.isConnected();
    }

    public boolean connect() throws AdbPairingRequiredException, InterruptedException, IOException {
        return connect(Long.MAX_VALUE, TimeUnit.MILLISECONDS, false);
    }

    public boolean connect(long j, TimeUnit timeUnit, boolean z) throws AdbPairingRequiredException, InterruptedException, IOException, AdbAuthenticationFailedException {
        if (this.mConnectionEstablished) {
            throw new IllegalStateException("Already connected");
        }
        sendPacket(AdbProtocol.generateConnect(this.mApi));
        this.mConnectAttempted = true;
        this.mAbortOnUnauthorised = z;
        this.mAuthorisationFailed = false;
        this.mConnectionThread.start();
        return waitForConnection(j, (TimeUnit) Objects.requireNonNull(timeUnit));
    }

    public AdbStream open(int i, String... strArr) throws AdbPairingRequiredException, InterruptedException, IOException {
        if (i < 1 || i > 15) {
            throw new IllegalArgumentException("Invalid service: " + i);
        }
        return open(LocalServices.getDestination(i, strArr));
    }

    public AdbStream open(String str) throws AdbPairingRequiredException, InterruptedException, IOException {
        int i = this.mLastLocalId + 1;
        this.mLastLocalId = i;
        if (!this.mConnectAttempted) {
            throw new IllegalStateException("connect() must be called first");
        }
        waitForConnection(Long.MAX_VALUE, TimeUnit.MILLISECONDS);
        AdbStream adbStream = new AdbStream(this, i);
        this.mOpenedStreams.put(Integer.valueOf(i), adbStream);
        sendPacket(AdbProtocol.generateOpen(i, (String) Objects.requireNonNull(str)));
        adbStream.awaitOpen(10000L);
        if (adbStream.isOpenAcknowledged()) {
            return adbStream;
        }
        this.mOpenedStreams.remove(Integer.valueOf(i));
        throw new ConnectException("Stream open actively rejected by remote peer.");
    }

    private boolean waitForConnection(long j, TimeUnit timeUnit) throws AdbPairingRequiredException, InterruptedException, IOException {
        String message;
        synchronized (this) {
            long jCurrentTimeMillis = System.currentTimeMillis() + ((TimeUnit) Objects.requireNonNull(timeUnit)).toMillis(j);
            while (!this.mConnectionEstablished && this.mConnectAttempted && jCurrentTimeMillis - System.currentTimeMillis() > 0) {
                wait(jCurrentTimeMillis - System.currentTimeMillis());
            }
            if (this.mConnectionEstablished) {
                return true;
            }
            if (this.mConnectAttempted) {
                return false;
            }
            if (this.mAuthorisationFailed) {
                throw new AdbAuthenticationFailedException();
            }
            Exception exc = this.mConnectionException;
            if (exc != null && (exc instanceof SSLProtocolException) && (message = exc.getMessage()) != null && message.contains("protocol error")) {
                throw ((AdbPairingRequiredException) new AdbPairingRequiredException("ADB pairing is required.").initCause(exc));
            }
            throw new IOException("Connection failed", exc);
        }
    }

    private void cleanupStreams() {
        Iterator<AdbStream> it = this.mOpenedStreams.values().iterator();
        while (it.hasNext()) {
            try {
                it.next().close();
            } catch (IOException unused) {
            }
        }
        this.mOpenedStreams.clear();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.mSocket.close();
        this.mConnectionThread.interrupt();
        try {
            this.mConnectionThread.join();
        } catch (InterruptedException unused) {
        }
        try {
            this.mKeyPair.destroy();
        } catch (DestroyFailedException unused2) {
        }
    }

    void sendPacket(byte[] bArr) throws IOException {
        synchronized (this.mLock) {
            OutputStream outputStream = getOutputStream();
            outputStream.write(bArr);
            outputStream.flush();
        }
    }

    void flushPacket() throws IOException {
        synchronized (this.mLock) {
            getOutputStream().flush();
        }
    }

    public static class Builder {
        private int mApi;
        private Certificate mCertificate;
        private String mDeviceName;
        private String mHost;
        private KeyPair mKeyPair;
        private int mPort;
        private PrivateKey mPrivateKey;

        public Builder() {
            this.mHost = "127.0.0.1";
            this.mPort = 5555;
            this.mApi = 1;
        }

        public Builder(String str, int i) {
            this.mApi = 1;
            this.mHost = str;
            this.mPort = i;
        }

        public Builder setHost(String str) {
            this.mHost = str;
            return this;
        }

        public Builder setPort(int i) {
            this.mPort = i;
            return this;
        }

        public Builder setDeviceName(String str) {
            this.mDeviceName = str;
            return this;
        }

        public Builder setApi(int i) {
            this.mApi = i;
            return this;
        }

        public Builder setPrivateKey(PrivateKey privateKey) {
            this.mPrivateKey = privateKey;
            return this;
        }

        public Builder setCertificate(Certificate certificate) {
            this.mCertificate = certificate;
            return this;
        }

        Builder setKeyPair(KeyPair keyPair) {
            this.mKeyPair = keyPair;
            return this;
        }

        public AdbConnection build() throws IOException {
            Certificate certificate;
            if (this.mKeyPair == null) {
                PrivateKey privateKey = this.mPrivateKey;
                if (privateKey == null || (certificate = this.mCertificate) == null) {
                    throw new UnsupportedOperationException("Private key and certificate must be set.");
                }
                this.mKeyPair = new KeyPair(privateKey, certificate);
            }
            AdbConnection adbConnectionCreate = AdbConnection.create(this.mHost, this.mPort, this.mKeyPair, this.mApi);
            String str = this.mDeviceName;
            if (str != null) {
                adbConnectionCreate.setDeviceName(str);
            }
            return adbConnectionCreate;
        }

        public AdbConnection connect() throws AdbPairingRequiredException, InterruptedException, IOException {
            AdbConnection adbConnectionBuild = build();
            if (adbConnectionBuild.connect()) {
                throw new IOException("Unable to establish a new connection.");
            }
            return adbConnectionBuild;
        }

        public AdbConnection connect(long j, TimeUnit timeUnit, boolean z) throws AdbPairingRequiredException, InterruptedException, IOException {
            AdbConnection adbConnectionBuild = build();
            if (adbConnectionBuild.connect(j, timeUnit, z)) {
                throw new IOException("Unable to establish a new connection.");
            }
            return adbConnectionBuild;
        }
    }
}
