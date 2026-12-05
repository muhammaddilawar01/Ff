###### Class com.jato.adb.LocalAdb (com.jato.adb.LocalAdb)
.class final Lcom/jato/adb/LocalAdb;
.super Ljava/lang/Object;
.source "LocalAdb.java"


# instance fields
.field private final connection:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lio/github/muntashirakon/adb/AdbConnection;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final generation:Ljava/util/concurrent/atomic/AtomicInteger;

.field private identity:Lcom/jato/adb/Identity;

.field private final pairing:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lio/github/muntashirakon/adb/PairingConnectionCtx;",
            ">;"
        }
    .end annotation
.end field

.field private final timer:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/jato/adb/LocalAdb;->connection:Ljava/util/concurrent/atomic/AtomicReference;

    .line 18
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/jato/adb/LocalAdb;->pairing:Ljava/util/concurrent/atomic/AtomicReference;

    .line 19
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/jato/adb/LocalAdb;->generation:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 20
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/jato/adb/LocalAdb;->timer:Ljava/util/concurrent/ScheduledExecutorService;

    .line 23
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/jato/adb/LocalAdb;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$0(Lcom/jato/adb/LocalAdb;)Ljava/util/concurrent/atomic/AtomicReference;
    .registers 1

    .line 17
    iget-object p0, p0, Lcom/jato/adb/LocalAdb;->connection:Ljava/util/concurrent/atomic/AtomicReference;

    return-object p0
.end method

.method static synthetic access$1(Lio/github/muntashirakon/adb/AdbConnection;)V
    .registers 1

    .line 144
    invoke-static {p0}, Lcom/jato/adb/LocalAdb;->close(Lio/github/muntashirakon/adb/AdbConnection;)V

    return-void
.end method

.method private static close(Lio/github/muntashirakon/adb/AdbConnection;)V
    .registers 1

    if-eqz p0, :cond_5

    .line 145
    :try_start_2
    invoke-virtual {p0}, Lio/github/muntashirakon/adb/AdbConnection;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_5} :catch_5

    :catch_5
    :cond_5
    return-void
.end method

.method private identity()Lcom/jato/adb/Identity;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lcom/jato/adb/LocalAdb;->identity:Lcom/jato/adb/Identity;

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/jato/adb/LocalAdb;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/jato/adb/Identity;->load(Landroid/content/Context;)Lcom/jato/adb/Identity;

    move-result-object v0

    iput-object v0, p0, Lcom/jato/adb/LocalAdb;->identity:Lcom/jato/adb/Identity;

    .line 35
    :cond_c
    iget-object p0, p0, Lcom/jato/adb/LocalAdb;->identity:Lcom/jato/adb/Identity;

    return-object p0
.end method

.method static isLocal(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    if-eqz p0, :cond_1f

    .line 27
    :try_start_3
    const-string v1, "[0-9a-fA-F:.%]+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_c

    goto :goto_1f

    .line 28
    :cond_c
    invoke-static {p0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p0

    .line 29
    invoke-virtual {p0}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v1

    if-nez v1, :cond_1d

    invoke-static {p0}, Ljava/net/NetworkInterface;->getByInetAddress(Ljava/net/InetAddress;)Ljava/net/NetworkInterface;

    move-result-object p0
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1a} :catch_1f

    if-nez p0, :cond_1d

    return v0

    :cond_1d
    const/4 p0, 0x1

    return p0

    :catch_1f
    :cond_1f
    :goto_1f
    return v0
.end method


# virtual methods
.method applyAsset(Ljava/lang/String;Ljava/lang/String;)Lcom/jato/adb/AdbFiles$Result;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 87
    iget-object v0, p0, Lcom/jato/adb/LocalAdb;->connection:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/github/muntashirakon/adb/AdbConnection;

    if-eqz v0, :cond_b3

    .line 88
    invoke-virtual {v0}, Lio/github/muntashirakon/adb/AdbConnection;->isConnectionEstablished()Z

    move-result v1

    if-eqz v1, :cond_b3

    .line 89
    invoke-static {p2}, Lcom/jato/adb/AdbFiles;->validateDestination(Ljava/lang/String;)V

    if-eqz p1, :cond_ab

    .line 90
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_ab

    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_ab

    const-string v2, ".."

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_ab

    .line 93
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "/Android/data/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/jato/adb/LocalAdb;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4e

    iget-object v1, p0, Lcom/jato/adb/LocalAdb;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    .line 94
    :cond_4e
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    .line 95
    iget-object v3, p0, Lcom/jato/adb/LocalAdb;->timer:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v4, Lcom/jato/adb/LocalAdb$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, v1, v0}, Lcom/jato/adb/LocalAdb$$ExternalSyntheticLambda1;-><init>(Lcom/jato/adb/LocalAdb;Ljava/util/concurrent/atomic/AtomicBoolean;Lio/github/muntashirakon/adb/AdbConnection;)V

    const-wide/16 v5, 0x5a

    .line 97
    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 95
    invoke-interface {v3, v4, v5, v6, v7}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v3

    const/4 v4, 0x0

    .line 98
    :try_start_63
    iget-object v5, p0, Lcom/jato/adb/LocalAdb;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    invoke-virtual {v5, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_6d
    .catchall {:try_start_63 .. :try_end_6d} :catchall_9c

    .line 99
    :try_start_6d
    invoke-static {v0}, Lcom/jato/adb/AdbFiles;->remote(Lio/github/muntashirakon/adb/AdbConnection;)Lcom/jato/adb/AdbFiles$Remote;

    move-result-object v5

    invoke-static {v5, p1, p2}, Lcom/jato/adb/AdbFiles;->apply(Lcom/jato/adb/AdbFiles$Remote;Ljava/io/InputStream;Ljava/lang/String;)Lcom/jato/adb/AdbFiles$Result;

    move-result-object p2

    .line 100
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_8c

    iget-object p0, p0, Lcom/jato/adb/LocalAdb;->connection:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p0
    :try_end_81
    .catchall {:try_start_6d .. :try_end_81} :catchall_94

    if-ne v0, p0, :cond_8c

    if-eqz p1, :cond_88

    .line 102
    :try_start_85
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_88
    .catchall {:try_start_85 .. :try_end_88} :catchall_9c

    :cond_88
    invoke-interface {v3, v4}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    return-object p2

    .line 100
    :cond_8c
    :try_start_8c
    new-instance p0, Ljava/io/IOException;

    const-string p2, "Conex\u00e3o interrompida durante a transfer\u00eancia."

    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_94
    .catchall {:try_start_8c .. :try_end_94} :catchall_94

    :catchall_94
    move-exception p0

    move-object v2, p0

    if-eqz p1, :cond_9b

    .line 102
    :try_start_98
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_9b
    throw v2
    :try_end_9c
    .catchall {:try_start_98 .. :try_end_9c} :catchall_9c

    :catchall_9c
    move-exception p0

    if-eqz v2, :cond_a5

    if-eq v2, p0, :cond_a4

    :try_start_a1
    invoke-virtual {v2, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a4
    move-object p0, v2

    :cond_a5
    throw p0
    :try_end_a6
    .catchall {:try_start_a1 .. :try_end_a6} :catchall_a6

    :catchall_a6
    move-exception p0

    invoke-interface {v3, v4}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    throw p0

    .line 91
    :cond_ab
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Informe o nome do arquivo na pasta assets."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 88
    :cond_b3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Conecte o ADB antes de aplicar arquivos."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method cancel()V
    .registers 2

    .line 136
    iget-object v0, p0, Lcom/jato/adb/LocalAdb;->generation:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 137
    iget-object v0, p0, Lcom/jato/adb/LocalAdb;->pairing:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/github/muntashirakon/adb/PairingConnectionCtx;

    if-eqz v0, :cond_12

    .line 138
    invoke-virtual {v0}, Lio/github/muntashirakon/adb/PairingConnectionCtx;->cancel()V

    .line 139
    :cond_12
    iget-object p0, p0, Lcom/jato/adb/LocalAdb;->connection:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/github/muntashirakon/adb/AdbConnection;

    invoke-static {p0}, Lcom/jato/adb/LocalAdb;->close(Lio/github/muntashirakon/adb/AdbConnection;)V

    return-void
.end method

.method connect(Ljava/lang/String;I)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 60
    invoke-static {p1}, Lcom/jato/adb/LocalAdb;->isLocal(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d6

    .line 61
    iget-object v0, p0, Lcom/jato/adb/LocalAdb;->generation:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 62
    iget-object v1, p0, Lcom/jato/adb/LocalAdb;->connection:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/muntashirakon/adb/AdbConnection;

    invoke-static {v1}, Lcom/jato/adb/LocalAdb;->close(Lio/github/muntashirakon/adb/AdbConnection;)V

    .line 63
    invoke-direct {p0}, Lcom/jato/adb/LocalAdb;->identity()Lcom/jato/adb/Identity;

    move-result-object v1

    .line 65
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    .line 66
    const-string v4, "127.0.0.1"

    invoke-virtual {v3, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3, p1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 67
    invoke-virtual {v3}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move-object v3, v2

    :goto_2e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 68
    iget-object v4, p0, Lcom/jato/adb/LocalAdb;->generation:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    const-string v5, "Cancelado"

    if-ne v0, v4, :cond_bc

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v4

    if-nez v4, :cond_bc

    .line 71
    :try_start_4e
    new-instance v4, Lio/github/muntashirakon/adb/AdbConnection$Builder;

    invoke-direct {v4, v3, p2}, Lio/github/muntashirakon/adb/AdbConnection$Builder;-><init>(Ljava/lang/String;I)V

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v4, v3}, Lio/github/muntashirakon/adb/AdbConnection$Builder;->setApi(I)Lio/github/muntashirakon/adb/AdbConnection$Builder;

    move-result-object v3

    const-string v4, "JATOADB"

    invoke-virtual {v3, v4}, Lio/github/muntashirakon/adb/AdbConnection$Builder;->setDeviceName(Ljava/lang/String;)Lio/github/muntashirakon/adb/AdbConnection$Builder;

    move-result-object v3

    .line 72
    invoke-virtual {v1}, Lcom/jato/adb/Identity;->privateKey()Ljava/security/PrivateKey;

    move-result-object v4

    invoke-virtual {v3, v4}, Lio/github/muntashirakon/adb/AdbConnection$Builder;->setPrivateKey(Ljava/security/PrivateKey;)Lio/github/muntashirakon/adb/AdbConnection$Builder;

    move-result-object v3

    iget-object v4, v1, Lcom/jato/adb/Identity;->certificate:Ljava/security/cert/X509Certificate;

    invoke-virtual {v3, v4}, Lio/github/muntashirakon/adb/AdbConnection$Builder;->setCertificate(Ljava/security/cert/Certificate;)Lio/github/muntashirakon/adb/AdbConnection$Builder;

    move-result-object v3

    invoke-virtual {v3}, Lio/github/muntashirakon/adb/AdbConnection$Builder;->build()Lio/github/muntashirakon/adb/AdbConnection;

    move-result-object v3
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_4e .. :try_end_71} :catch_ab

    .line 73
    :try_start_71
    iget-object v4, p0, Lcom/jato/adb/LocalAdb;->connection:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v4, v3}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 74
    iget-object v4, p0, Lcom/jato/adb/LocalAdb;->generation:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    if-ne v0, v4, :cond_a0

    .line 75
    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const/4 v6, 0x1

    const-wide/16 v7, 0xc

    invoke-virtual {v3, v7, v8, v4, v6}, Lio/github/muntashirakon/adb/AdbConnection;->connect(JLjava/util/concurrent/TimeUnit;Z)Z

    move-result v4

    if-eqz v4, :cond_98

    .line 76
    iget-object v4, p0, Lcom/jato/adb/LocalAdb;->generation:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    if-ne v0, v4, :cond_92

    return-void

    :cond_92
    new-instance v4, Ljava/lang/InterruptedException;

    invoke-direct {v4, v5}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 75
    :cond_98
    new-instance v4, Ljava/net/SocketTimeoutException;

    const-string v5, "O Android n\u00e3o confirmou a conex\u00e3o ADB."

    invoke-direct {v4, v5}, Ljava/net/SocketTimeoutException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 74
    :cond_a0
    new-instance v4, Ljava/lang/InterruptedException;

    invoke-direct {v4, v5}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_a6
    .catch Ljava/lang/Exception; {:try_start_71 .. :try_end_a6} :catch_a6

    :catch_a6
    move-exception v4

    move-object v9, v4

    move-object v4, v3

    move-object v3, v9

    goto :goto_ad

    :catch_ab
    move-exception v3

    move-object v4, v2

    .line 79
    :goto_ad
    iget-object v5, p0, Lcom/jato/adb/LocalAdb;->connection:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v5, v4, v2}, Lcom/jato/adb/LocalAdb$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    invoke-static {v4}, Lcom/jato/adb/LocalAdb;->close(Lio/github/muntashirakon/adb/AdbConnection;)V

    .line 80
    instance-of v4, v3, Ljava/lang/InterruptedException;

    if-nez v4, :cond_bb

    goto/16 :goto_2e

    :cond_bb
    throw v3

    .line 68
    :cond_bc
    new-instance p0, Ljava/lang/InterruptedException;

    invoke-direct {p0, v5}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 83
    :cond_c2
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "N\u00e3o foi poss\u00edvel abrir a sess\u00e3o ADB local na porta "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p0

    .line 60
    :cond_d6
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Use o endere\u00e7o deste celular ou 127.0.0.1."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method synthetic lambda$0$com-jato-adb-LocalAdb(Ljava/util/concurrent/atomic/AtomicBoolean;Lio/github/muntashirakon/adb/AdbConnection;)V
    .registers 4

    .line 0
    const/4 v0, 0x1

    .line 96
    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object p0, p0, Lcom/jato/adb/LocalAdb;->connection:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 p1, 0x0

    invoke-static {p0, p2, p1}, Lcom/jato/adb/LocalAdb$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    invoke-static {p2}, Lcom/jato/adb/LocalAdb;->close(Lio/github/muntashirakon/adb/AdbConnection;)V

    return-void
.end method

.method pair(Ljava/lang/String;ILjava/lang/String;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 39
    invoke-static {p1}, Lcom/jato/adb/LocalAdb;->isLocal(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_76

    .line 40
    iget-object v0, p0, Lcom/jato/adb/LocalAdb;->generation:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 41
    invoke-direct {p0}, Lcom/jato/adb/LocalAdb;->identity()Lcom/jato/adb/Identity;

    move-result-object v1

    .line 42
    new-instance v9, Lio/github/muntashirakon/adb/PairingConnectionCtx;

    .line 43
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p3, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    invoke-virtual {v1}, Lcom/jato/adb/Identity;->privateKey()Ljava/security/PrivateKey;

    move-result-object v6

    iget-object v7, v1, Lcom/jato/adb/Identity;->certificate:Ljava/security/cert/X509Certificate;

    const-string v8, "JATOADB"

    move-object v2, v9

    move-object v3, p1

    move v4, p2

    .line 42
    invoke-direct/range {v2 .. v8}, Lio/github/muntashirakon/adb/PairingConnectionCtx;-><init>(Ljava/lang/String;I[BLjava/security/PrivateKey;Ljava/security/cert/Certificate;Ljava/lang/String;)V

    .line 44
    iget-object p1, p0, Lcom/jato/adb/LocalAdb;->pairing:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p1, v9}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 45
    iget-object p1, p0, Lcom/jato/adb/LocalAdb;->timer:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance p2, Lcom/jato/adb/LocalAdb$1;

    invoke-direct {p2, p0, v9}, Lcom/jato/adb/LocalAdb$1;-><init>(Lcom/jato/adb/LocalAdb;Lio/github/muntashirakon/adb/PairingConnectionCtx;)V

    const-wide/16 v1, 0x19

    .line 47
    sget-object p3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 45
    invoke-interface {p1, p2, v1, v2, p3}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p1

    const/4 p2, 0x0

    const/4 p3, 0x0

    .line 49
    :try_start_3c
    iget-object v1, p0, Lcom/jato/adb/LocalAdb;->generation:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1
    :try_end_42
    .catchall {:try_start_3c .. :try_end_42} :catchall_69

    const-string v2, "Cancelado"

    if-ne v0, v1, :cond_63

    .line 50
    :try_start_46
    invoke-virtual {v9}, Lio/github/muntashirakon/adb/PairingConnectionCtx;->start()V

    .line 51
    iget-object v1, p0, Lcom/jato/adb/LocalAdb;->generation:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1
    :try_end_4f
    .catchall {:try_start_46 .. :try_end_4f} :catchall_69

    if-ne v0, v1, :cond_5d

    .line 53
    invoke-interface {p1, p3}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    .line 54
    iget-object p0, p0, Lcom/jato/adb/LocalAdb;->pairing:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {p0, v9, p2}, Lcom/jato/adb/LocalAdb$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 55
    invoke-virtual {v9}, Lio/github/muntashirakon/adb/PairingConnectionCtx;->close()V

    return-void

    .line 51
    :cond_5d
    :try_start_5d
    new-instance v0, Ljava/lang/InterruptedException;

    invoke-direct {v0, v2}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 49
    :cond_63
    new-instance v0, Ljava/lang/InterruptedException;

    invoke-direct {v0, v2}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_69
    .catchall {:try_start_5d .. :try_end_69} :catchall_69

    :catchall_69
    move-exception v0

    .line 53
    invoke-interface {p1, p3}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    .line 54
    iget-object p0, p0, Lcom/jato/adb/LocalAdb;->pairing:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {p0, v9, p2}, Lcom/jato/adb/LocalAdb$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 55
    invoke-virtual {v9}, Lio/github/muntashirakon/adb/PairingConnectionCtx;->close()V

    .line 56
    throw v0

    .line 39
    :cond_76
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Use o endere\u00e7o deste celular ou 127.0.0.1."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method shutdown()V
    .registers 1

    .line 142
    invoke-virtual {p0}, Lcom/jato/adb/LocalAdb;->cancel()V

    iget-object p0, p0, Lcom/jato/adb/LocalAdb;->timer:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {p0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method

.method verify()Lcom/jato/adb/Probe;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 106
    iget-object v0, p0, Lcom/jato/adb/LocalAdb;->connection:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/github/muntashirakon/adb/AdbConnection;

    if-eqz v0, :cond_c6

    .line 107
    invoke-virtual {v0}, Lio/github/muntashirakon/adb/AdbConnection;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_c6

    invoke-virtual {v0}, Lio/github/muntashirakon/adb/AdbConnection;->isConnectionEstablished()Z

    move-result v1

    if-eqz v1, :cond_c6

    .line 110
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 111
    iget-object v3, p0, Lcom/jato/adb/LocalAdb;->timer:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v4, Lcom/jato/adb/LocalAdb$2;

    invoke-direct {v4, p0, v1, v0}, Lcom/jato/adb/LocalAdb$2;-><init>(Lcom/jato/adb/LocalAdb;Ljava/util/concurrent/atomic/AtomicBoolean;Lio/github/muntashirakon/adb/AdbConnection;)V

    const-wide/16 v5, 0xa

    .line 117
    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 111
    invoke-interface {v3, v4, v5, v6, v7}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v3

    .line 119
    :try_start_2b
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "-"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 120
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_40
    .catchall {:try_start_2b .. :try_end_40} :catchall_c1

    const/4 v6, 0x0

    .line 121
    :try_start_41
    invoke-static {v4}, Lcom/jato/adb/Probe;->command(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lio/github/muntashirakon/adb/AdbConnection;->open(Ljava/lang/String;)Lio/github/muntashirakon/adb/AdbStream;

    move-result-object v7
    :try_end_49
    .catchall {:try_start_41 .. :try_end_49} :catchall_b7

    .line 122
    :try_start_49
    invoke-virtual {v7}, Lio/github/muntashirakon/adb/AdbStream;->openInputStream()Lio/github/muntashirakon/adb/AdbInputStream;

    move-result-object v8
    :try_end_4d
    .catchall {:try_start_49 .. :try_end_4d} :catchall_a7

    const/16 v9, 0x400

    .line 123
    :try_start_4f
    new-array v9, v9, [B

    .line 125
    :goto_51
    invoke-virtual {v8, v9}, Ljava/io/InputStream;->read([B)I

    move-result v10
    :try_end_55
    .catchall {:try_start_4f .. :try_end_55} :catchall_9f

    const/4 v11, -0x1

    if-ne v10, v11, :cond_8b

    if-eqz v8, :cond_5d

    .line 129
    :try_start_5a
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_5d
    .catchall {:try_start_5a .. :try_end_5d} :catchall_a7

    :cond_5d
    if-eqz v7, :cond_62

    :try_start_5f
    invoke-virtual {v7}, Lio/github/muntashirakon/adb/AdbStream;->close()V
    :try_end_62
    .catchall {:try_start_5f .. :try_end_62} :catchall_b7

    .line 130
    :cond_62
    :try_start_62
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_83

    iget-object p0, p0, Lcom/jato/adb/LocalAdb;->connection:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_83

    .line 131
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {p0, v4}, Lcom/jato/adb/Probe;->parse(Ljava/lang/String;Ljava/lang/String;)Lcom/jato/adb/Probe;

    move-result-object p0
    :try_end_7f
    .catchall {:try_start_62 .. :try_end_7f} :catchall_c1

    .line 132
    invoke-interface {v3, v2}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    return-object p0

    .line 130
    :cond_83
    :try_start_83
    new-instance p0, Ljava/io/IOException;

    const-string v0, "A conex\u00e3o caiu durante o teste."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_8b
    .catchall {:try_start_83 .. :try_end_8b} :catchall_c1

    .line 126
    :cond_8b
    :try_start_8b
    invoke-virtual {v5, v9, v2, v10}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 127
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v10

    const/16 v11, 0x2000

    if-gt v10, v11, :cond_97

    goto :goto_51

    :cond_97
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Resposta ADB maior que o esperado."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_9f
    .catchall {:try_start_8b .. :try_end_9f} :catchall_9f

    :catchall_9f
    move-exception p0

    move-object v6, p0

    if-eqz v8, :cond_a6

    .line 129
    :try_start_a3
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V

    :cond_a6
    throw v6
    :try_end_a7
    .catchall {:try_start_a3 .. :try_end_a7} :catchall_a7

    :catchall_a7
    move-exception p0

    if-nez v6, :cond_ac

    move-object v6, p0

    goto :goto_b1

    :cond_ac
    if-eq v6, p0, :cond_b1

    :try_start_ae
    invoke-virtual {v6, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b1
    :goto_b1
    if-eqz v7, :cond_b6

    invoke-virtual {v7}, Lio/github/muntashirakon/adb/AdbStream;->close()V

    :cond_b6
    throw v6
    :try_end_b7
    .catchall {:try_start_ae .. :try_end_b7} :catchall_b7

    :catchall_b7
    move-exception p0

    if-eqz v6, :cond_c0

    if-eq v6, p0, :cond_bf

    :try_start_bc
    invoke-virtual {v6, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_bf
    move-object p0, v6

    :cond_c0
    throw p0
    :try_end_c1
    .catchall {:try_start_bc .. :try_end_c1} :catchall_c1

    :catchall_c1
    move-exception p0

    .line 132
    invoke-interface {v3, v2}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    throw p0

    .line 108
    :cond_c6
    new-instance p0, Ljava/io/IOException;

    const-string v0, "N\u00e3o h\u00e1 conex\u00e3o ADB ativa."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

###### Class com.jato.adb.LocalAdb.AnonymousClass1 (com.jato.adb.LocalAdb$1)
.class Lcom/jato/adb/LocalAdb$1;
.super Ljava/lang/Object;
.source "LocalAdb.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jato/adb/LocalAdb;->pair(Ljava/lang/String;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jato/adb/LocalAdb;

.field private final synthetic val$candidate:Lio/github/muntashirakon/adb/PairingConnectionCtx;


# direct methods
.method constructor <init>(Lcom/jato/adb/LocalAdb;Lio/github/muntashirakon/adb/PairingConnectionCtx;)V
    .registers 3

    .line 45
    iput-object p1, p0, Lcom/jato/adb/LocalAdb$1;->this$0:Lcom/jato/adb/LocalAdb;

    iput-object p2, p0, Lcom/jato/adb/LocalAdb$1;->val$candidate:Lio/github/muntashirakon/adb/PairingConnectionCtx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 46
    iget-object p0, p0, Lcom/jato/adb/LocalAdb$1;->val$candidate:Lio/github/muntashirakon/adb/PairingConnectionCtx;

    invoke-virtual {p0}, Lio/github/muntashirakon/adb/PairingConnectionCtx;->cancel()V

    return-void
.end method

###### Class com.jato.adb.LocalAdb.AnonymousClass2 (com.jato.adb.LocalAdb$2)
.class Lcom/jato/adb/LocalAdb$2;
.super Ljava/lang/Object;
.source "LocalAdb.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jato/adb/LocalAdb;->verify()Lcom/jato/adb/Probe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jato/adb/LocalAdb;

.field private final synthetic val$current:Lio/github/muntashirakon/adb/AdbConnection;

.field private final synthetic val$timedOut:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method constructor <init>(Lcom/jato/adb/LocalAdb;Ljava/util/concurrent/atomic/AtomicBoolean;Lio/github/muntashirakon/adb/AdbConnection;)V
    .registers 4

    .line 111
    iput-object p1, p0, Lcom/jato/adb/LocalAdb$2;->this$0:Lcom/jato/adb/LocalAdb;

    iput-object p2, p0, Lcom/jato/adb/LocalAdb$2;->val$timedOut:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p3, p0, Lcom/jato/adb/LocalAdb$2;->val$current:Lio/github/muntashirakon/adb/AdbConnection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 113
    iget-object v0, p0, Lcom/jato/adb/LocalAdb$2;->val$timedOut:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 114
    iget-object v0, p0, Lcom/jato/adb/LocalAdb$2;->this$0:Lcom/jato/adb/LocalAdb;

    invoke-static {v0}, Lcom/jato/adb/LocalAdb;->access$0(Lcom/jato/adb/LocalAdb;)Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object v0

    iget-object v1, p0, Lcom/jato/adb/LocalAdb$2;->val$current:Lio/github/muntashirakon/adb/AdbConnection;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/jato/adb/LocalAdb$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 115
    iget-object p0, p0, Lcom/jato/adb/LocalAdb$2;->val$current:Lio/github/muntashirakon/adb/AdbConnection;

    invoke-static {p0}, Lcom/jato/adb/LocalAdb;->access$1(Lio/github/muntashirakon/adb/AdbConnection;)V

    return-void
.end method

###### Class com.jato.adb.LocalAdb$$ExternalSyntheticLambda1 (com.jato.adb.LocalAdb$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/jato/adb/LocalAdb$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/LocalAdb;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$2:Lio/github/muntashirakon/adb/AdbConnection;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/LocalAdb;Ljava/util/concurrent/atomic/AtomicBoolean;Lio/github/muntashirakon/adb/AdbConnection;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/LocalAdb$$ExternalSyntheticLambda1;->f$0:Lcom/jato/adb/LocalAdb;

    iput-object p2, p0, Lcom/jato/adb/LocalAdb$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p3, p0, Lcom/jato/adb/LocalAdb$$ExternalSyntheticLambda1;->f$2:Lio/github/muntashirakon/adb/AdbConnection;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/jato/adb/LocalAdb$$ExternalSyntheticLambda1;->f$0:Lcom/jato/adb/LocalAdb;

    iget-object v1, p0, Lcom/jato/adb/LocalAdb$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object p0, p0, Lcom/jato/adb/LocalAdb$$ExternalSyntheticLambda1;->f$2:Lio/github/muntashirakon/adb/AdbConnection;

    invoke-virtual {v0, v1, p0}, Lcom/jato/adb/LocalAdb;->lambda$0$com-jato-adb-LocalAdb(Ljava/util/concurrent/atomic/AtomicBoolean;Lio/github/muntashirakon/adb/AdbConnection;)V

    return-void
.end method
