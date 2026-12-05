###### Class io.github.muntashirakon.adb.AdbStream (io.github.muntashirakon.adb.AdbStream)
.class public Lio/github/muntashirakon/adb/AdbStream;
.super Ljava/lang/Object;
.source "AdbStream.java"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field private final mAdbConnection:Lio/github/muntashirakon/adb/AdbConnection;

.field private volatile mIsClosed:Z

.field private final mLocalId:I

.field private volatile mOpenAcknowledged:Z

.field private volatile mPendingClose:Z

.field private final mReadBuffer:Ljava/nio/ByteBuffer;

.field private final mReadQueue:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "[B>;"
        }
    .end annotation
.end field

.field private volatile mRemoteId:I

.field private final mWriteReady:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method constructor <init>(Lio/github/muntashirakon/adb/AdbConnection;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;,
            Lio/github/muntashirakon/adb/AdbPairingRequiredException;
        }
    .end annotation

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput-object p1, p0, Lio/github/muntashirakon/adb/AdbStream;->mAdbConnection:Lio/github/muntashirakon/adb/AdbConnection;

    .line 69
    iput p2, p0, Lio/github/muntashirakon/adb/AdbStream;->mLocalId:I

    .line 70
    new-instance p2, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {p2}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object p2, p0, Lio/github/muntashirakon/adb/AdbStream;->mReadQueue:Ljava/util/Queue;

    .line 71
    invoke-virtual {p1}, Lio/github/muntashirakon/adb/AdbConnection;->getMaxData()I

    move-result p1

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lio/github/muntashirakon/adb/AdbStream;->mReadBuffer:Ljava/nio/ByteBuffer;

    .line 72
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lio/github/muntashirakon/adb/AdbStream;->mWriteReady:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 73
    iput-boolean p2, p0, Lio/github/muntashirakon/adb/AdbStream;->mIsClosed:Z

    return-void
.end method


# virtual methods
.method addPayload([B)V
    .registers 4

    .line 90
    iget-object v0, p0, Lio/github/muntashirakon/adb/AdbStream;->mReadQueue:Ljava/util/Queue;

    monitor-enter v0

    .line 91
    :try_start_3
    iget-object v1, p0, Lio/github/muntashirakon/adb/AdbStream;->mReadQueue:Ljava/util/Queue;

    invoke-interface {v1, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 92
    iget-object p0, p0, Lio/github/muntashirakon/adb/AdbStream;->mReadQueue:Ljava/util/Queue;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 90
    monitor-exit v0

    return-void

    :catchall_f
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p0
.end method

.method public available()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 248
    monitor-enter p0

    .line 249
    :try_start_1
    iget-boolean v0, p0, Lio/github/muntashirakon/adb/AdbStream;->mIsClosed:Z

    if-nez v0, :cond_24

    .line 252
    iget-object v0, p0, Lio/github/muntashirakon/adb/AdbStream;->mReadBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 253
    iget-object v0, p0, Lio/github/muntashirakon/adb/AdbStream;->mReadBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    monitor-exit p0

    return v0

    .line 255
    :cond_15
    iget-object v0, p0, Lio/github/muntashirakon/adb/AdbStream;->mReadQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_21

    const/4 v0, 0x0

    goto :goto_22

    .line 256
    :cond_21
    array-length v0, v0

    :goto_22
    monitor-exit p0

    return v0

    .line 250
    :cond_24
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Stream closed."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_2c
    move-exception v0

    .line 248
    monitor-exit p0
    :try_end_2e
    .catchall {:try_start_1 .. :try_end_2e} :catchall_2c

    throw v0
.end method

.method awaitOpen(J)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 139
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, p1, p2}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide p1

    add-long/2addr v0, p1

    .line 140
    monitor-enter p0

    .line 141
    :goto_c
    :try_start_c
    iget-boolean p1, p0, Lio/github/muntashirakon/adb/AdbStream;->mOpenAcknowledged:Z

    if-nez p1, :cond_33

    iget-boolean p1, p0, Lio/github/muntashirakon/adb/AdbStream;->mIsClosed:Z

    if-nez p1, :cond_33

    iget-boolean p1, p0, Lio/github/muntashirakon/adb/AdbStream;->mPendingClose:Z

    if-eqz p1, :cond_19

    goto :goto_33

    .line 142
    :cond_19
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p1

    sub-long p1, v0, p1

    const-wide/16 v2, 0x0

    cmp-long v2, p1, v2

    if-lez v2, :cond_2b

    .line 144
    sget-object v2, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, p0, p1, p2}, Ljava/util/concurrent/TimeUnit;->timedWait(Ljava/lang/Object;J)V

    goto :goto_c

    .line 143
    :cond_2b
    new-instance p1, Ljava/net/SocketTimeoutException;

    const-string p2, "ADB OPEN timed out"

    invoke-direct {p1, p2}, Ljava/net/SocketTimeoutException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 140
    :cond_33
    :goto_33
    monitor-exit p0

    return-void

    :catchall_35
    move-exception p1

    monitor-exit p0
    :try_end_37
    .catchall {:try_start_c .. :try_end_37} :catchall_35

    throw p1
.end method

.method public close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 221
    monitor-enter p0

    .line 223
    :try_start_1
    iget-boolean v0, p0, Lio/github/muntashirakon/adb/AdbStream;->mIsClosed:Z

    if-nez v0, :cond_1d

    iget-boolean v0, p0, Lio/github/muntashirakon/adb/AdbStream;->mPendingClose:Z

    if-eqz v0, :cond_a

    goto :goto_1d

    :cond_a
    const/4 v0, 0x0

    .line 226
    invoke-virtual {p0, v0}, Lio/github/muntashirakon/adb/AdbStream;->notifyClose(Z)V

    .line 221
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_1f

    .line 229
    iget-object v0, p0, Lio/github/muntashirakon/adb/AdbStream;->mAdbConnection:Lio/github/muntashirakon/adb/AdbConnection;

    iget v1, p0, Lio/github/muntashirakon/adb/AdbStream;->mLocalId:I

    iget p0, p0, Lio/github/muntashirakon/adb/AdbStream;->mRemoteId:I

    invoke-static {v1, p0}, Lio/github/muntashirakon/adb/AdbProtocol;->generateClose(II)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lio/github/muntashirakon/adb/AdbConnection;->sendPacket([B)V

    return-void

    .line 223
    :cond_1d
    :goto_1d
    :try_start_1d
    monitor-exit p0

    return-void

    :catchall_1f
    move-exception v0

    .line 221
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_1d .. :try_end_21} :catchall_1f

    throw v0
.end method

.method public flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 208
    iget-boolean v0, p0, Lio/github/muntashirakon/adb/AdbStream;->mIsClosed:Z

    if-nez v0, :cond_a

    .line 211
    iget-object p0, p0, Lio/github/muntashirakon/adb/AdbStream;->mAdbConnection:Lio/github/muntashirakon/adb/AdbConnection;

    invoke-virtual {p0}, Lio/github/muntashirakon/adb/AdbConnection;->flushPacket()V

    return-void

    .line 209
    :cond_a
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Stream closed"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public isClosed()Z
    .registers 1

    .line 238
    iget-boolean p0, p0, Lio/github/muntashirakon/adb/AdbStream;->mIsClosed:Z

    return p0
.end method

.method isOpenAcknowledged()Z
    .registers 1

    .line 136
    iget-boolean p0, p0, Lio/github/muntashirakon/adb/AdbStream;->mOpenAcknowledged:Z

    return p0
.end method

.method notifyClose(Z)V
    .registers 4

    .line 128
    iget-object v0, p0, Lio/github/muntashirakon/adb/AdbStream;->mReadQueue:Ljava/util/Queue;

    monitor-enter v0

    const/4 v1, 0x1

    if-eqz p1, :cond_9

    .line 129
    :try_start_6
    iput-boolean v1, p0, Lio/github/muntashirakon/adb/AdbStream;->mPendingClose:Z

    goto :goto_b

    .line 130
    :cond_9
    iput-boolean v1, p0, Lio/github/muntashirakon/adb/AdbStream;->mIsClosed:Z

    .line 131
    :goto_b
    iget-object p1, p0, Lio/github/muntashirakon/adb/AdbStream;->mReadQueue:Ljava/util/Queue;

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 128
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_1a

    .line 133
    monitor-enter p0

    :try_start_12
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p0

    return-void

    :catchall_17
    move-exception p1

    monitor-exit p0
    :try_end_19
    .catchall {:try_start_12 .. :try_end_19} :catchall_17

    throw p1

    :catchall_1a
    move-exception p0

    .line 128
    :try_start_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_1a

    throw p0
.end method

.method public openInputStream()Lio/github/muntashirakon/adb/AdbInputStream;
    .registers 2

    .line 77
    new-instance v0, Lio/github/muntashirakon/adb/AdbInputStream;

    invoke-direct {v0, p0}, Lio/github/muntashirakon/adb/AdbInputStream;-><init>(Lio/github/muntashirakon/adb/AdbStream;)V

    return-object v0
.end method

.method public openOutputStream()Lio/github/muntashirakon/adb/AdbOutputStream;
    .registers 2

    .line 81
    new-instance v0, Lio/github/muntashirakon/adb/AdbOutputStream;

    invoke-direct {v0, p0}, Lio/github/muntashirakon/adb/AdbOutputStream;-><init>(Lio/github/muntashirakon/adb/AdbStream;)V

    return-object v0
.end method

.method public read([BII)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_71

    if-ltz p2, :cond_6b

    if-ltz p3, :cond_6b

    .line 157
    array-length v0, p1

    sub-int/2addr v0, p3

    if-gt p2, v0, :cond_6b

    if-nez p3, :cond_e

    const/4 p0, 0x0

    return p0

    .line 159
    :cond_e
    iget-object v0, p0, Lio/github/muntashirakon/adb/AdbStream;->mReadQueue:Ljava/util/Queue;

    monitor-enter v0

    .line 161
    :goto_11
    :try_start_11
    iget-object v1, p0, Lio/github/muntashirakon/adb/AdbStream;->mReadBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 162
    iget-object v1, p0, Lio/github/muntashirakon/adb/AdbStream;->mReadBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 163
    iget-object p0, p0, Lio/github/muntashirakon/adb/AdbStream;->mReadBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, p1, p2, p3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 164
    monitor-exit v0

    return p3

    .line 166
    :cond_2a
    iget-object v1, p0, Lio/github/muntashirakon/adb/AdbStream;->mReadQueue:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-eqz v1, :cond_44

    .line 168
    iget-object v2, p0, Lio/github/muntashirakon/adb/AdbStream;->mReadBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/ByteBuffer;

    iget-object v2, p0, Lio/github/muntashirakon/adb/AdbStream;->mReadBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lio/github/muntashirakon/adb/AdbStream;->mReadBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/ByteBuffer;

    goto :goto_11

    .line 171
    :cond_44
    iget-boolean v1, p0, Lio/github/muntashirakon/adb/AdbStream;->mIsClosed:Z

    if-nez v1, :cond_62

    iget-boolean v1, p0, Lio/github/muntashirakon/adb/AdbStream;->mPendingClose:Z
    :try_end_4a
    .catchall {:try_start_11 .. :try_end_4a} :catchall_68

    if-eqz v1, :cond_4d

    goto :goto_62

    .line 172
    :cond_4d
    :try_start_4d
    iget-object v1, p0, Lio/github/muntashirakon/adb/AdbStream;->mReadQueue:Ljava/util/Queue;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_52
    .catch Ljava/lang/InterruptedException; {:try_start_4d .. :try_end_52} :catch_53
    .catchall {:try_start_4d .. :try_end_52} :catchall_68

    goto :goto_11

    .line 174
    :catch_53
    :try_start_53
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 175
    new-instance p0, Ljava/io/InterruptedIOException;

    const-string p1, "ADB read interrupted"

    invoke-direct {p0, p1}, Ljava/io/InterruptedIOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_62
    :goto_62
    const/4 p1, 0x1

    .line 171
    iput-boolean p1, p0, Lio/github/muntashirakon/adb/AdbStream;->mIsClosed:Z

    monitor-exit v0

    const/4 p0, -0x1

    return p0

    :catchall_68
    move-exception p0

    .line 159
    monitor-exit v0
    :try_end_6a
    .catchall {:try_start_53 .. :try_end_6a} :catchall_68

    throw p0

    .line 157
    :cond_6b
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0

    .line 156
    :cond_71
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "bytes"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method readyForWrite()V
    .registers 2

    const/4 v0, 0x1

    .line 120
    iput-boolean v0, p0, Lio/github/muntashirakon/adb/AdbStream;->mOpenAcknowledged:Z

    .line 121
    iget-object p0, p0, Lio/github/muntashirakon/adb/AdbStream;->mWriteReady:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method sendReady()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    iget-object v0, p0, Lio/github/muntashirakon/adb/AdbStream;->mAdbConnection:Lio/github/muntashirakon/adb/AdbConnection;

    iget v1, p0, Lio/github/muntashirakon/adb/AdbStream;->mLocalId:I

    iget p0, p0, Lio/github/muntashirakon/adb/AdbStream;->mRemoteId:I

    invoke-static {v1, p0}, Lio/github/muntashirakon/adb/AdbProtocol;->generateReady(II)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lio/github/muntashirakon/adb/AdbConnection;->sendPacket([B)V

    return-void
.end method

.method updateRemoteId(I)V
    .registers 2

    .line 113
    iput p1, p0, Lio/github/muntashirakon/adb/AdbStream;->mRemoteId:I

    return-void
.end method

.method public write([BII)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_6e

    if-ltz p2, :cond_68

    if-ltz p3, :cond_68

    .line 189
    array-length v0, p1

    sub-int/2addr v0, p3

    if-gt p2, v0, :cond_68

    .line 191
    :try_start_a
    iget-object v0, p0, Lio/github/muntashirakon/adb/AdbStream;->mAdbConnection:Lio/github/muntashirakon/adb/AdbConnection;

    invoke-virtual {v0}, Lio/github/muntashirakon/adb/AdbConnection;->getMaxData()I

    move-result v0
    :try_end_10
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_10} :catch_61
    .catch Lio/github/muntashirakon/adb/AdbPairingRequiredException; {:try_start_a .. :try_end_10} :catch_61

    :goto_10
    if-gtz p3, :cond_13

    return-void

    .line 194
    :cond_13
    monitor-enter p0

    .line 195
    :goto_14
    :try_start_14
    iget-boolean v1, p0, Lio/github/muntashirakon/adb/AdbStream;->mIsClosed:Z

    if-nez v1, :cond_39

    iget-boolean v1, p0, Lio/github/muntashirakon/adb/AdbStream;->mPendingClose:Z

    if-nez v1, :cond_39

    iget-object v1, p0, Lio/github/muntashirakon/adb/AdbStream;->mWriteReady:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1
    :try_end_24
    .catchall {:try_start_14 .. :try_end_24} :catchall_5e

    if-eqz v1, :cond_27

    goto :goto_39

    .line 196
    :cond_27
    :try_start_27
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_2a
    .catch Ljava/lang/InterruptedException; {:try_start_27 .. :try_end_2a} :catch_2b
    .catchall {:try_start_27 .. :try_end_2a} :catchall_5e

    goto :goto_14

    :catch_2b
    move-exception p1

    .line 197
    :try_start_2c
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Thread;->interrupt()V

    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 199
    :cond_39
    :goto_39
    iget-boolean v1, p0, Lio/github/muntashirakon/adb/AdbStream;->mIsClosed:Z

    if-nez v1, :cond_56

    iget-boolean v1, p0, Lio/github/muntashirakon/adb/AdbStream;->mPendingClose:Z

    if-nez v1, :cond_56

    .line 194
    monitor-exit p0
    :try_end_42
    .catchall {:try_start_2c .. :try_end_42} :catchall_5e

    .line 201
    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 202
    iget-object v2, p0, Lio/github/muntashirakon/adb/AdbStream;->mAdbConnection:Lio/github/muntashirakon/adb/AdbConnection;

    iget v3, p0, Lio/github/muntashirakon/adb/AdbStream;->mLocalId:I

    iget v4, p0, Lio/github/muntashirakon/adb/AdbStream;->mRemoteId:I

    invoke-static {v3, v4, p1, p2, v1}, Lio/github/muntashirakon/adb/AdbProtocol;->generateWrite(II[BII)[B

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/github/muntashirakon/adb/AdbConnection;->sendPacket([B)V

    add-int/2addr p2, v1

    sub-int/2addr p3, v1

    goto :goto_10

    .line 199
    :cond_56
    :try_start_56
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Stream closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_5e
    move-exception p1

    .line 194
    monitor-exit p0
    :try_end_60
    .catchall {:try_start_56 .. :try_end_60} :catchall_5e

    throw p1

    :catch_61
    move-exception p0

    .line 192
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 189
    :cond_68
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0

    .line 188
    :cond_6e
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "bytes"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
