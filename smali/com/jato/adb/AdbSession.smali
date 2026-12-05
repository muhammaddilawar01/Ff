###### Class com.jato.adb.AdbSession (com.jato.adb.AdbSession)
.class final Lcom/jato/adb/AdbSession;
.super Ljava/lang/Object;
.source "AdbSession.java"

# interfaces
.implements Lcom/jato/adb/PortDiscovery$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jato/adb/AdbSession$Endpoint;,
        Lcom/jato/adb/AdbSession$Listener;,
        Lcom/jato/adb/AdbSession$State;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$com$jato$adb$AdbSession$State:[I

.field private static instance:Lcom/jato/adb/AdbSession;


# instance fields
.field private final adb:Lcom/jato/adb/LocalAdb;

.field private autoConnect:Z

.field private busy:Z

.field private closing:Z

.field private connectEndpoint:Lcom/jato/adb/AdbSession$Endpoint;

.field private detail:Ljava/lang/String;

.field private final discovery:Lcom/jato/adb/PortDiscovery;

.field private final heartbeat:Ljava/lang/Runnable;

.field private final listeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jato/adb/AdbSession$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private final log:Ljava/lang/StringBuilder;

.field private final main:Landroid/os/Handler;

.field private operation:I

.field private pairEndpoint:Lcom/jato/adb/AdbSession$Endpoint;

.field private pendingCode:Ljava/lang/String;

.field private final preferences:Landroid/content/SharedPreferences;

.field private proof:Ljava/lang/String;

.field private searchGeneration:I

.field private volatile state:Lcom/jato/adb/AdbSession$State;

.field private task:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field private verifiedAt:J

.field private final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static synthetic $SWITCH_TABLE$com$jato$adb$AdbSession$State()[I
    .registers 3

    .line 17
    sget-object v0, Lcom/jato/adb/AdbSession;->$SWITCH_TABLE$com$jato$adb$AdbSession$State:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lcom/jato/adb/AdbSession$State;->values()[Lcom/jato/adb/AdbSession$State;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lcom/jato/adb/AdbSession$State;->CLOSING:Lcom/jato/adb/AdbSession$State;

    invoke-virtual {v1}, Lcom/jato/adb/AdbSession$State;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_16
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_16} :catch_16

    :catch_16
    :try_start_16
    sget-object v1, Lcom/jato/adb/AdbSession$State;->CONNECTED:Lcom/jato/adb/AdbSession$State;

    invoke-virtual {v1}, Lcom/jato/adb/AdbSession$State;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_20
    .catch Ljava/lang/NoSuchFieldError; {:try_start_16 .. :try_end_20} :catch_20

    :catch_20
    :try_start_20
    sget-object v1, Lcom/jato/adb/AdbSession$State;->CONNECTING:Lcom/jato/adb/AdbSession$State;

    invoke-virtual {v1}, Lcom/jato/adb/AdbSession$State;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_29
    .catch Ljava/lang/NoSuchFieldError; {:try_start_20 .. :try_end_29} :catch_29

    :catch_29
    :try_start_29
    sget-object v1, Lcom/jato/adb/AdbSession$State;->ERROR:Lcom/jato/adb/AdbSession$State;

    invoke-virtual {v1}, Lcom/jato/adb/AdbSession$State;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_29 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v1, Lcom/jato/adb/AdbSession$State;->FIND_CONNECT:Lcom/jato/adb/AdbSession$State;

    invoke-virtual {v1}, Lcom/jato/adb/AdbSession$State;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_3c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3c} :catch_3c

    :catch_3c
    :try_start_3c
    sget-object v1, Lcom/jato/adb/AdbSession$State;->FIND_PAIR:Lcom/jato/adb/AdbSession$State;

    invoke-virtual {v1}, Lcom/jato/adb/AdbSession$State;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_45
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3c .. :try_end_45} :catch_45

    :catch_45
    :try_start_45
    sget-object v1, Lcom/jato/adb/AdbSession$State;->IDLE:Lcom/jato/adb/AdbSession$State;

    invoke-virtual {v1}, Lcom/jato/adb/AdbSession$State;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_4e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_45 .. :try_end_4e} :catch_4e

    :catch_4e
    :try_start_4e
    sget-object v1, Lcom/jato/adb/AdbSession$State;->PAIRING:Lcom/jato/adb/AdbSession$State;

    invoke-virtual {v1}, Lcom/jato/adb/AdbSession$State;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_57
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4e .. :try_end_57} :catch_57

    :catch_57
    :try_start_57
    sget-object v1, Lcom/jato/adb/AdbSession$State;->READY:Lcom/jato/adb/AdbSession$State;

    invoke-virtual {v1}, Lcom/jato/adb/AdbSession$State;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_60
    .catch Ljava/lang/NoSuchFieldError; {:try_start_57 .. :try_end_60} :catch_60

    :catch_60
    :try_start_60
    sget-object v1, Lcom/jato/adb/AdbSession$State;->SEARCHING:Lcom/jato/adb/AdbSession$State;

    invoke-virtual {v1}, Lcom/jato/adb/AdbSession$State;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_69
    .catch Ljava/lang/NoSuchFieldError; {:try_start_60 .. :try_end_69} :catch_69

    :catch_69
    sput-object v0, Lcom/jato/adb/AdbSession;->$SWITCH_TABLE$com$jato$adb$AdbSession$State:[I

    return-object v0
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/jato/adb/AdbSession;->main:Landroid/os/Handler;

    .line 30
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iput-object v1, p0, Lcom/jato/adb/AdbSession;->worker:Ljava/util/concurrent/ExecutorService;

    .line 31
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/jato/adb/AdbSession;->listeners:Ljava/util/ArrayList;

    .line 35
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Lcom/jato/adb/AdbSession;->log:Ljava/lang/StringBuilder;

    .line 41
    sget-object v1, Lcom/jato/adb/AdbSession$State;->IDLE:Lcom/jato/adb/AdbSession$State;

    iput-object v1, p0, Lcom/jato/adb/AdbSession;->state:Lcom/jato/adb/AdbSession$State;

    .line 42
    const-string v1, "Ative a depura\u00e7\u00e3o sem fio para come\u00e7ar."

    iput-object v1, p0, Lcom/jato/adb/AdbSession;->detail:Ljava/lang/String;

    .line 43
    const-string v1, "A conex\u00e3o ser\u00e1 confirmada por uma resposta do Android."

    iput-object v1, p0, Lcom/jato/adb/AdbSession;->proof:Ljava/lang/String;

    .line 180
    new-instance v1, Lcom/jato/adb/AdbSession$1;

    invoke-direct {v1, p0}, Lcom/jato/adb/AdbSession$1;-><init>(Lcom/jato/adb/AdbSession;)V

    iput-object v1, p0, Lcom/jato/adb/AdbSession;->heartbeat:Ljava/lang/Runnable;

    .line 47
    new-instance v1, Lcom/jato/adb/LocalAdb;

    invoke-direct {v1, p1}, Lcom/jato/adb/LocalAdb;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/jato/adb/AdbSession;->adb:Lcom/jato/adb/LocalAdb;

    .line 48
    const-string v1, "jato-adb-session"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Lcom/jato/adb/AdbSession;->preferences:Landroid/content/SharedPreferences;

    .line 49
    new-instance v1, Lcom/jato/adb/PortDiscovery;

    invoke-direct {v1, p1, v0, p0}, Lcom/jato/adb/PortDiscovery;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/jato/adb/PortDiscovery$Listener;)V

    iput-object v1, p0, Lcom/jato/adb/AdbSession;->discovery:Lcom/jato/adb/PortDiscovery;

    return-void
.end method

.method static synthetic access$0(Lcom/jato/adb/AdbSession;)Z
    .registers 1

    .line 40
    iget-boolean p0, p0, Lcom/jato/adb/AdbSession;->busy:Z

    return p0
.end method

.method static synthetic access$1(Lcom/jato/adb/AdbSession;)Z
    .registers 1

    .line 40
    iget-boolean p0, p0, Lcom/jato/adb/AdbSession;->closing:Z

    return p0
.end method

.method private append(Ljava/lang/String;)V
    .registers 4

    .line 297
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->log:Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/jato/adb/AdbSession;->time()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0xa

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 298
    iget-object p1, p0, Lcom/jato/adb/AdbSession;->log:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    const/16 v0, 0x1388

    if-le p1, v0, :cond_34

    iget-object p0, p0, Lcom/jato/adb/AdbSession;->log:Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    add-int/lit16 p1, p1, -0xfa0

    const-string v0, "\n"

    invoke-virtual {p0, v0, p1}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    :cond_34
    return-void
.end method

.method private connectIfReady()V
    .registers 5

    .line 155
    iget-boolean v0, p0, Lcom/jato/adb/AdbSession;->autoConnect:Z

    if-eqz v0, :cond_30

    iget-object v0, p0, Lcom/jato/adb/AdbSession;->connectEndpoint:Lcom/jato/adb/AdbSession$Endpoint;

    if-eqz v0, :cond_30

    iget-boolean v1, p0, Lcom/jato/adb/AdbSession;->busy:Z

    if-nez v1, :cond_30

    iget-boolean v1, p0, Lcom/jato/adb/AdbSession;->closing:Z

    if-eqz v1, :cond_11

    goto :goto_30

    :cond_11
    const/4 v1, 0x0

    .line 157
    iput-boolean v1, p0, Lcom/jato/adb/AdbSession;->autoConnect:Z

    .line 158
    iget v1, p0, Lcom/jato/adb/AdbSession;->operation:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/jato/adb/AdbSession;->operation:I

    .line 159
    iput-boolean v2, p0, Lcom/jato/adb/AdbSession;->busy:Z

    .line 160
    sget-object v2, Lcom/jato/adb/AdbSession$State;->CONNECTING:Lcom/jato/adb/AdbSession$State;

    const-string v3, "Confirmando uma resposta real deste celular\u2026"

    invoke-direct {p0, v2, v3}, Lcom/jato/adb/AdbSession;->set(Lcom/jato/adb/AdbSession$State;Ljava/lang/String;)V

    .line 161
    iget-object v2, p0, Lcom/jato/adb/AdbSession;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda12;

    invoke-direct {v3, p0, v0, v1}, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda12;-><init>(Lcom/jato/adb/AdbSession;Lcom/jato/adb/AdbSession$Endpoint;I)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Lcom/jato/adb/AdbSession;->task:Ljava/util/concurrent/Future;

    :cond_30
    :goto_30
    return-void
.end method

.method private static diagnostic(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 7

    .line 224
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_7
    if-eqz p0, :cond_40

    const/4 v3, 0x4

    if-lt v2, v3, :cond_d

    goto :goto_40

    :cond_d
    if-lez v2, :cond_14

    .line 226
    const-string v3, " / "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 227
    :cond_14
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_39

    const-string v3, ": "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    const-string v4, "[0-9]{6}"

    const-string v5, "******"

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_39
    add-int/lit8 v2, v2, 0x1

    .line 225
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    goto :goto_7

    .line 230
    :cond_40
    :goto_40
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x4b0

    if-le v0, v2, :cond_50

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_50
    return-object p0
.end method

.method private failed(ILjava/lang/Throwable;Z)V
    .registers 6

    .line 233
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->adb:Lcom/jato/adb/LocalAdb;

    invoke-virtual {v0}, Lcom/jato/adb/LocalAdb;->cancel()V

    .line 234
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->main:Landroid/os/Handler;

    new-instance v1, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda9;-><init>(Lcom/jato/adb/AdbSession;ILjava/lang/Throwable;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static declared-synchronized get(Landroid/content/Context;)Lcom/jato/adb/AdbSession;
    .registers 3

    const-class v0, Lcom/jato/adb/AdbSession;

    monitor-enter v0

    .line 22
    :try_start_3
    sget-object v1, Lcom/jato/adb/AdbSession;->instance:Lcom/jato/adb/AdbSession;

    if-nez v1, :cond_12

    new-instance v1, Lcom/jato/adb/AdbSession;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/jato/adb/AdbSession;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/jato/adb/AdbSession;->instance:Lcom/jato/adb/AdbSession;

    .line 23
    :cond_12
    sget-object p0, Lcom/jato/adb/AdbSession;->instance:Lcom/jato/adb/AdbSession;
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_16

    monitor-exit v0

    return-object p0

    :catchall_16
    move-exception p0

    :try_start_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw p0
.end method

.method static normalizeCode(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 111
    :cond_4
    const-string v1, "[\\s\\u00a0]"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 112
    const-string v1, "[0-9]{6}"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15

    move-object v0, p0

    :cond_15
    return-object v0
.end method

.method private pairIfReady()V
    .registers 6

    .line 115
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->state:Lcom/jato/adb/AdbSession$State;

    sget-object v1, Lcom/jato/adb/AdbSession$State;->FIND_PAIR:Lcom/jato/adb/AdbSession$State;

    if-ne v0, v1, :cond_36

    iget-object v0, p0, Lcom/jato/adb/AdbSession;->pendingCode:Ljava/lang/String;

    if-eqz v0, :cond_36

    iget-object v1, p0, Lcom/jato/adb/AdbSession;->pairEndpoint:Lcom/jato/adb/AdbSession$Endpoint;

    if-eqz v1, :cond_36

    iget-boolean v2, p0, Lcom/jato/adb/AdbSession;->busy:Z

    if-nez v2, :cond_36

    iget-boolean v2, p0, Lcom/jato/adb/AdbSession;->closing:Z

    if-eqz v2, :cond_17

    goto :goto_36

    :cond_17
    const/4 v2, 0x0

    .line 118
    iput-object v2, p0, Lcom/jato/adb/AdbSession;->pendingCode:Ljava/lang/String;

    .line 119
    iget v2, p0, Lcom/jato/adb/AdbSession;->operation:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, p0, Lcom/jato/adb/AdbSession;->operation:I

    .line 120
    iput-boolean v3, p0, Lcom/jato/adb/AdbSession;->busy:Z

    .line 121
    sget-object v3, Lcom/jato/adb/AdbSession$State;->PAIRING:Lcom/jato/adb/AdbSession$State;

    const-string v4, "Validando os 6 d\u00edgitos com o Android\u2026"

    invoke-direct {p0, v3, v4}, Lcom/jato/adb/AdbSession;->set(Lcom/jato/adb/AdbSession$State;Ljava/lang/String;)V

    .line 122
    iget-object v3, p0, Lcom/jato/adb/AdbSession;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0, v1, v0, v2}, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda4;-><init>(Lcom/jato/adb/AdbSession;Lcom/jato/adb/AdbSession$Endpoint;Ljava/lang/String;I)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Lcom/jato/adb/AdbSession;->task:Ljava/util/concurrent/Future;

    :cond_36
    :goto_36
    return-void
.end method

.method private set(Lcom/jato/adb/AdbSession$State;Ljava/lang/String;)V
    .registers 3

    .line 292
    iput-object p1, p0, Lcom/jato/adb/AdbSession;->state:Lcom/jato/adb/AdbSession$State;

    iput-object p2, p0, Lcom/jato/adb/AdbSession;->detail:Ljava/lang/String;

    .line 293
    invoke-virtual {p0}, Lcom/jato/adb/AdbSession;->title()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/jato/adb/AdbSession;->append(Ljava/lang/String;)V

    .line 294
    new-instance p1, Ljava/util/ArrayList;

    iget-object p2, p0, Lcom/jato/adb/AdbSession;->listeners:Ljava/util/ArrayList;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_16
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_1d

    return-void

    :cond_1d
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/jato/adb/AdbSession$Listener;

    invoke-interface {p2, p0}, Lcom/jato/adb/AdbSession$Listener;->changed(Lcom/jato/adb/AdbSession;)V

    goto :goto_16
.end method

.method private showVerified(Lcom/jato/adb/Probe;)V
    .registers 4

    .line 173
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jato/adb/AdbSession;->verifiedAt:J

    .line 174
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/jato/adb/Probe;->model:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " \u00b7 Android "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/jato/adb/Probe;->androidVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\nResposta confirmada \u00e0s "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 175
    invoke-static {}, Lcom/jato/adb/AdbSession;->time()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 UID "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/jato/adb/Probe;->uid:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 174
    iput-object p1, p0, Lcom/jato/adb/AdbSession;->proof:Ljava/lang/String;

    .line 176
    sget-object p1, Lcom/jato/adb/AdbSession$State;->CONNECTED:Lcom/jato/adb/AdbSession$State;

    const-string v0, "Seu celular respondeu. A sess\u00e3o ADB est\u00e1 ativa."

    invoke-direct {p0, p1, v0}, Lcom/jato/adb/AdbSession;->set(Lcom/jato/adb/AdbSession$State;Ljava/lang/String;)V

    .line 177
    iget-object p1, p0, Lcom/jato/adb/AdbSession;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/jato/adb/AdbSession;->heartbeat:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 178
    iget-object p1, p0, Lcom/jato/adb/AdbSession;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/jato/adb/AdbSession;->heartbeat:Ljava/lang/Runnable;

    const-wide/16 v0, 0x2ee0

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private startDiscovery()V
    .registers 1

    .line 270
    invoke-direct {p0}, Lcom/jato/adb/AdbSession;->stopDiscovery()V

    iget-object p0, p0, Lcom/jato/adb/AdbSession;->discovery:Lcom/jato/adb/PortDiscovery;

    invoke-virtual {p0}, Lcom/jato/adb/PortDiscovery;->start()V

    return-void
.end method

.method private stopDiscovery()V
    .registers 2

    .line 272
    iget v0, p0, Lcom/jato/adb/AdbSession;->searchGeneration:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/jato/adb/AdbSession;->searchGeneration:I

    iget-object v0, p0, Lcom/jato/adb/AdbSession;->discovery:Lcom/jato/adb/PortDiscovery;

    invoke-virtual {v0}, Lcom/jato/adb/PortDiscovery;->stop()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jato/adb/AdbSession;->pairEndpoint:Lcom/jato/adb/AdbSession$Endpoint;

    iput-object v0, p0, Lcom/jato/adb/AdbSession;->connectEndpoint:Lcom/jato/adb/AdbSession$Endpoint;

    return-void
.end method

.method private static time()Ljava/lang/String;
    .registers 3

    .line 300
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm:ss"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private waitForConnection(Z)V
    .registers 6

    const/4 v0, 0x0

    .line 142
    iput-object v0, p0, Lcom/jato/adb/AdbSession;->pendingCode:Ljava/lang/String;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jato/adb/AdbSession;->verifiedAt:J

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jato/adb/AdbSession;->autoConnect:Z

    if-eqz p1, :cond_10

    .line 143
    invoke-direct {p0}, Lcom/jato/adb/AdbSession;->startDiscovery()V

    goto :goto_15

    :cond_10
    iget-object p1, p0, Lcom/jato/adb/AdbSession;->discovery:Lcom/jato/adb/PortDiscovery;

    invoke-virtual {p1}, Lcom/jato/adb/PortDiscovery;->start()V

    .line 144
    :goto_15
    iget p1, p0, Lcom/jato/adb/AdbSession;->operation:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/jato/adb/AdbSession;->operation:I

    .line 145
    sget-object v0, Lcom/jato/adb/AdbSession$State;->FIND_CONNECT:Lcom/jato/adb/AdbSession$State;

    const-string v1, "Pareamento salvo. Localizando a conex\u00e3o automaticamente\u2026"

    invoke-direct {p0, v0, v1}, Lcom/jato/adb/AdbSession;->set(Lcom/jato/adb/AdbSession$State;Ljava/lang/String;)V

    .line 146
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->main:Landroid/os/Handler;

    new-instance v1, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda6;-><init>(Lcom/jato/adb/AdbSession;I)V

    const-wide/32 v2, 0x88b8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 152
    invoke-direct {p0}, Lcom/jato/adb/AdbSession;->connectIfReady()V

    return-void
.end method


# virtual methods
.method acceptsCode()Z
    .registers 2

    .line 60
    invoke-virtual {p0}, Lcom/jato/adb/AdbSession;->busy()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result p0

    if-nez p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method addListener(Lcom/jato/adb/AdbSession$Listener;)V
    .registers 3

    .line 51
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/jato/adb/AdbSession;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_d
    invoke-interface {p1, p0}, Lcom/jato/adb/AdbSession$Listener;->changed(Lcom/jato/adb/AdbSession;)V

    return-void
.end method

.method applyAsset(Ljava/lang/String;Ljava/lang/String;Lcom/jato/adb/JatoAdb$AssetCallback;)V
    .registers 12

    .line 196
    invoke-virtual {p0}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result v0

    if-nez v0, :cond_c

    const-string p0, "Conecte o ADB antes de aplicar o arquivo."

    invoke-interface {p3, p0}, Lcom/jato/adb/JatoAdb$AssetCallback;->onError(Ljava/lang/String;)V

    return-void

    .line 197
    :cond_c
    iget-boolean v0, p0, Lcom/jato/adb/AdbSession;->busy:Z

    if-nez v0, :cond_3f

    iget-boolean v0, p0, Lcom/jato/adb/AdbSession;->closing:Z

    if-eqz v0, :cond_15

    goto :goto_3f

    .line 198
    :cond_15
    iget v0, p0, Lcom/jato/adb/AdbSession;->operation:I

    const/4 v1, 0x1

    add-int/lit8 v6, v0, 0x1

    iput v6, p0, Lcom/jato/adb/AdbSession;->operation:I

    .line 199
    iput-boolean v1, p0, Lcom/jato/adb/AdbSession;->busy:Z

    iget-object v0, p0, Lcom/jato/adb/AdbSession;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/jato/adb/AdbSession;->heartbeat:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 200
    sget-object v0, Lcom/jato/adb/AdbSession$State;->CONNECTED:Lcom/jato/adb/AdbSession$State;

    const-string v1, "Aplicando o arquivo e conferindo o conte\u00fado\u2026"

    invoke-direct {p0, v0, v1}, Lcom/jato/adb/AdbSession;->set(Lcom/jato/adb/AdbSession$State;Ljava/lang/String;)V

    .line 201
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda3;

    move-object v2, v1

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v7, p3

    invoke-direct/range {v2 .. v7}, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda3;-><init>(Lcom/jato/adb/AdbSession;Ljava/lang/String;Ljava/lang/String;ILcom/jato/adb/JatoAdb$AssetCallback;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object p1

    iput-object p1, p0, Lcom/jato/adb/AdbSession;->task:Ljava/util/concurrent/Future;

    return-void

    .line 197
    :cond_3f
    :goto_3f
    const-string p0, "Aguarde a verifica\u00e7\u00e3o atual e toque novamente."

    invoke-interface {p3, p0}, Lcom/jato/adb/JatoAdb$AssetCallback;->onError(Ljava/lang/String;)V

    return-void
.end method

.method busy()Z
    .registers 3

    .line 57
    iget-boolean v0, p0, Lcom/jato/adb/AdbSession;->busy:Z

    if-nez v0, :cond_16

    iget-boolean v0, p0, Lcom/jato/adb/AdbSession;->closing:Z

    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/jato/adb/AdbSession;->state:Lcom/jato/adb/AdbSession$State;

    sget-object v1, Lcom/jato/adb/AdbSession$State;->FIND_PAIR:Lcom/jato/adb/AdbSession$State;

    if-eq v0, v1, :cond_16

    iget-object p0, p0, Lcom/jato/adb/AdbSession;->state:Lcom/jato/adb/AdbSession$State;

    sget-object v0, Lcom/jato/adb/AdbSession$State;->FIND_CONNECT:Lcom/jato/adb/AdbSession$State;

    if-eq p0, v0, :cond_16

    const/4 p0, 0x0

    return p0

    :cond_16
    const/4 p0, 0x1

    return p0
.end method

.method connected()Z
    .registers 2

    .line 58
    iget-object p0, p0, Lcom/jato/adb/AdbSession;->state:Lcom/jato/adb/AdbSession$State;

    sget-object v0, Lcom/jato/adb/AdbSession$State;->CONNECTED:Lcom/jato/adb/AdbSession$State;

    if-ne p0, v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method detail()Ljava/lang/String;
    .registers 1

    .line 54
    iget-object p0, p0, Lcom/jato/adb/AdbSession;->detail:Ljava/lang/String;

    return-object p0
.end method

.method disconnect()V
    .registers 5

    .line 251
    iget-boolean v0, p0, Lcom/jato/adb/AdbSession;->closing:Z

    if-eqz v0, :cond_5

    return-void

    .line 252
    :cond_5
    iget v0, p0, Lcom/jato/adb/AdbSession;->operation:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/jato/adb/AdbSession;->operation:I

    .line 253
    iput-boolean v1, p0, Lcom/jato/adb/AdbSession;->closing:Z

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/jato/adb/AdbSession;->autoConnect:Z

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/jato/adb/AdbSession;->pendingCode:Ljava/lang/String;

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/jato/adb/AdbSession;->verifiedAt:J

    .line 254
    iget-object v2, p0, Lcom/jato/adb/AdbSession;->main:Landroid/os/Handler;

    iget-object v3, p0, Lcom/jato/adb/AdbSession;->heartbeat:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/jato/adb/AdbSession;->stopDiscovery()V

    .line 255
    iget-object v2, p0, Lcom/jato/adb/AdbSession;->task:Ljava/util/concurrent/Future;

    if-eqz v2, :cond_28

    invoke-interface {v2, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 256
    :cond_28
    sget-object v1, Lcom/jato/adb/AdbSession$State;->CLOSING:Lcom/jato/adb/AdbSession$State;

    const-string v2, "Encerrando a sess\u00e3o\u2026"

    invoke-direct {p0, v1, v2}, Lcom/jato/adb/AdbSession;->set(Lcom/jato/adb/AdbSession$State;Ljava/lang/String;)V

    .line 257
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0, v0}, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda10;-><init>(Lcom/jato/adb/AdbSession;I)V

    .line 265
    const-string p0, "JatoADB-close"

    .line 257
    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 265
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public found(ZLjava/lang/String;Ljava/lang/String;I)V
    .registers 6

    .line 275
    new-instance v0, Lcom/jato/adb/AdbSession$Endpoint;

    invoke-direct {v0, p2, p3, p4}, Lcom/jato/adb/AdbSession$Endpoint;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    if-eqz p1, :cond_26

    .line 277
    iput-object v0, p0, Lcom/jato/adb/AdbSession;->pairEndpoint:Lcom/jato/adb/AdbSession$Endpoint;

    .line 278
    iget-object p1, p0, Lcom/jato/adb/AdbSession;->state:Lcom/jato/adb/AdbSession$State;

    sget-object p2, Lcom/jato/adb/AdbSession$State;->SEARCHING:Lcom/jato/adb/AdbSession$State;

    if-eq p1, p2, :cond_1b

    iget-object p1, p0, Lcom/jato/adb/AdbSession;->state:Lcom/jato/adb/AdbSession$State;

    sget-object p2, Lcom/jato/adb/AdbSession$State;->IDLE:Lcom/jato/adb/AdbSession$State;

    if-eq p1, p2, :cond_1b

    iget-object p1, p0, Lcom/jato/adb/AdbSession;->state:Lcom/jato/adb/AdbSession$State;

    sget-object p2, Lcom/jato/adb/AdbSession$State;->ERROR:Lcom/jato/adb/AdbSession$State;

    if-ne p1, p2, :cond_22

    .line 279
    :cond_1b
    sget-object p1, Lcom/jato/adb/AdbSession$State;->READY:Lcom/jato/adb/AdbSession$State;

    const-string p2, "C\u00f3digo dispon\u00edvel. Digite os 6 d\u00edgitos aqui ou na notifica\u00e7\u00e3o."

    invoke-direct {p0, p1, p2}, Lcom/jato/adb/AdbSession;->set(Lcom/jato/adb/AdbSession$State;Ljava/lang/String;)V

    .line 280
    :cond_22
    invoke-direct {p0}, Lcom/jato/adb/AdbSession;->pairIfReady()V

    goto :goto_2b

    .line 281
    :cond_26
    iput-object v0, p0, Lcom/jato/adb/AdbSession;->connectEndpoint:Lcom/jato/adb/AdbSession$Endpoint;

    invoke-direct {p0}, Lcom/jato/adb/AdbSession;->connectIfReady()V

    :goto_2b
    return-void
.end method

.method synthetic lambda$0$com-jato-adb-AdbSession(I)V
    .registers 3

    .line 82
    iget v0, p0, Lcom/jato/adb/AdbSession;->searchGeneration:I

    if-ne p1, v0, :cond_19

    iget-boolean p1, p0, Lcom/jato/adb/AdbSession;->busy:Z

    if-nez p1, :cond_19

    invoke-virtual {p0}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result p1

    if-eqz p1, :cond_f

    goto :goto_19

    .line 83
    :cond_f
    invoke-direct {p0}, Lcom/jato/adb/AdbSession;->stopDiscovery()V

    .line 84
    sget-object p1, Lcom/jato/adb/AdbSession$State;->IDLE:Lcom/jato/adb/AdbSession$State;

    const-string v0, "A busca foi encerrada. Toque em Abrir pareamento para tentar novamente."

    invoke-direct {p0, p1, v0}, Lcom/jato/adb/AdbSession;->set(Lcom/jato/adb/AdbSession$State;Ljava/lang/String;)V

    :cond_19
    :goto_19
    return-void
.end method

.method synthetic lambda$1$com-jato-adb-AdbSession(I)V
    .registers 3

    .line 102
    iget v0, p0, Lcom/jato/adb/AdbSession;->operation:I

    if-ne p1, v0, :cond_17

    iget-object p1, p0, Lcom/jato/adb/AdbSession;->state:Lcom/jato/adb/AdbSession$State;

    sget-object v0, Lcom/jato/adb/AdbSession$State;->FIND_PAIR:Lcom/jato/adb/AdbSession$State;

    if-ne p1, v0, :cond_17

    const/4 p1, 0x0

    .line 103
    iput-object p1, p0, Lcom/jato/adb/AdbSession;->pendingCode:Ljava/lang/String;

    invoke-direct {p0}, Lcom/jato/adb/AdbSession;->stopDiscovery()V

    .line 104
    sget-object p1, Lcom/jato/adb/AdbSession$State;->ERROR:Lcom/jato/adb/AdbSession$State;

    const-string v0, "O celular n\u00e3o anunciou o pareamento. Desative e ative a depura\u00e7\u00e3o sem fio, abra um novo c\u00f3digo e tente novamente."

    invoke-direct {p0, p1, v0}, Lcom/jato/adb/AdbSession;->set(Lcom/jato/adb/AdbSession$State;Ljava/lang/String;)V

    :cond_17
    return-void
.end method

.method synthetic lambda$10$com-jato-adb-AdbSession(ILcom/jato/adb/JatoAdb$AssetCallback;Lcom/jato/adb/AdbFiles$Result;Lcom/jato/adb/Probe;)V
    .registers 7

    .line 207
    iget v0, p0, Lcom/jato/adb/AdbSession;->operation:I

    if-eq p1, v0, :cond_a

    const-string p0, "A opera\u00e7\u00e3o foi cancelada. Aplica\u00e7\u00e3o n\u00e3o confirmada."

    invoke-interface {p2, p0}, Lcom/jato/adb/JatoAdb$AssetCallback;->onError(Ljava/lang/String;)V

    return-void

    :cond_a
    const/4 p1, 0x0

    .line 208
    iput-boolean p1, p0, Lcom/jato/adb/AdbSession;->busy:Z

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Arquivo conferido: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p3, Lcom/jato/adb/AdbFiles$Result;->path:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " | SHA-256 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p3, Lcom/jato/adb/AdbFiles$Result;->sha256:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/jato/adb/AdbSession;->append(Ljava/lang/String;)V

    .line 209
    invoke-direct {p0, p4}, Lcom/jato/adb/AdbSession;->showVerified(Lcom/jato/adb/Probe;)V

    iget-object p0, p3, Lcom/jato/adb/AdbFiles$Result;->path:Ljava/lang/String;

    iget-wide v0, p3, Lcom/jato/adb/AdbFiles$Result;->bytes:J

    iget-object p1, p3, Lcom/jato/adb/AdbFiles$Result;->sha256:Ljava/lang/String;

    invoke-interface {p2, p0, v0, v1, p1}, Lcom/jato/adb/JatoAdb$AssetCallback;->onSuccess(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$11$com-jato-adb-AdbSession(ILcom/jato/adb/Probe;Lcom/jato/adb/JatoAdb$AssetCallback;Ljava/lang/Throwable;)V
    .registers 6

    .line 217
    iget v0, p0, Lcom/jato/adb/AdbSession;->operation:I

    if-ne p1, v0, :cond_c

    if-eqz p2, :cond_c

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/jato/adb/AdbSession;->busy:Z

    invoke-direct {p0, p2}, Lcom/jato/adb/AdbSession;->showVerified(Lcom/jato/adb/Probe;)V

    .line 218
    :cond_c
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Arquivo n\u00e3o confirmado: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p4}, Lcom/jato/adb/AdbSession;->diagnostic(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p3, p0}, Lcom/jato/adb/JatoAdb$AssetCallback;->onError(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$12$com-jato-adb-AdbSession(ILjava/lang/Throwable;Z)V
    .registers 6

    .line 235
    iget v0, p0, Lcom/jato/adb/AdbSession;->operation:I

    if-eq p1, v0, :cond_5

    return-void

    :cond_5
    const/4 p1, 0x0

    .line 236
    iput-boolean p1, p0, Lcom/jato/adb/AdbSession;->busy:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jato/adb/AdbSession;->verifiedAt:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jato/adb/AdbSession;->pendingCode:Ljava/lang/String;

    iput-boolean p1, p0, Lcom/jato/adb/AdbSession;->autoConnect:Z

    .line 237
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/jato/adb/AdbSession;->heartbeat:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/jato/adb/AdbSession;->stopDiscovery()V

    .line 238
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PairingRequired"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3b

    .line 239
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Authentication"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 240
    :cond_3b
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "paired"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 241
    :cond_4a
    const-string p1, "N\u00e3o h\u00e1 uma conex\u00e3o verificada neste momento."

    iput-object p1, p0, Lcom/jato/adb/AdbSession;->proof:Ljava/lang/String;

    .line 242
    instance-of p1, p2, Ljava/lang/LinkageError;

    if-eqz p1, :cond_55

    .line 243
    const-string p1, "A biblioteca n\u00e3o foi carregada. Restaure o projeto e escolha Copiar bibliotecas."

    goto :goto_5c

    :cond_55
    if-eqz p3, :cond_5a

    .line 244
    const-string p1, "O c\u00f3digo n\u00e3o foi aceito ou expirou. Gere outro c\u00f3digo e envie sem fechar a janela do Android."

    goto :goto_5c

    .line 245
    :cond_5a
    const-string p1, "A conex\u00e3o n\u00e3o respondeu. Confira a depura\u00e7\u00e3o sem fio e tente Reconectar. Se necess\u00e1rio, fa\u00e7a um novo pareamento."

    .line 246
    :goto_5c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Falha detalhada: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/jato/adb/AdbSession;->diagnostic(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/jato/adb/AdbSession;->append(Ljava/lang/String;)V

    .line 247
    sget-object p2, Lcom/jato/adb/AdbSession$State;->ERROR:Lcom/jato/adb/AdbSession$State;

    if-eqz p3, :cond_78

    const-string p3, ""

    goto :goto_7a

    :cond_78
    const-string p3, " Veja o motivo em Ver registro da conex\u00e3o."

    :goto_7a
    invoke-virtual {p1, p3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/jato/adb/AdbSession;->set(Lcom/jato/adb/AdbSession$State;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$13$com-jato-adb-AdbSession(I)V
    .registers 4

    .line 258
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->adb:Lcom/jato/adb/LocalAdb;

    invoke-virtual {v0}, Lcom/jato/adb/LocalAdb;->cancel()V

    .line 259
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->main:Landroid/os/Handler;

    new-instance v1, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0, p1}, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda14;-><init>(Lcom/jato/adb/AdbSession;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$14$com-jato-adb-AdbSession(I)V
    .registers 3

    .line 260
    iget v0, p0, Lcom/jato/adb/AdbSession;->operation:I

    if-eq p1, v0, :cond_5

    return-void

    :cond_5
    const/4 p1, 0x0

    .line 261
    iput-boolean p1, p0, Lcom/jato/adb/AdbSession;->closing:Z

    iput-boolean p1, p0, Lcom/jato/adb/AdbSession;->busy:Z

    .line 262
    const-string p1, "Sess\u00e3o encerrada. Voc\u00ea pode reconectar quando quiser."

    iput-object p1, p0, Lcom/jato/adb/AdbSession;->proof:Ljava/lang/String;

    .line 263
    sget-object p1, Lcom/jato/adb/AdbSession$State;->IDLE:Lcom/jato/adb/AdbSession$State;

    const-string v0, "O pareamento salvo foi preservado."

    invoke-direct {p0, p1, v0}, Lcom/jato/adb/AdbSession;->set(Lcom/jato/adb/AdbSession$State;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$2$com-jato-adb-AdbSession(Lcom/jato/adb/AdbSession$Endpoint;Ljava/lang/String;I)V
    .registers 6

    .line 124
    :try_start_0
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->adb:Lcom/jato/adb/LocalAdb;

    invoke-virtual {v0}, Lcom/jato/adb/LocalAdb;->cancel()V

    .line 125
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->adb:Lcom/jato/adb/LocalAdb;

    iget-object v1, p1, Lcom/jato/adb/AdbSession$Endpoint;->host:Ljava/lang/String;

    iget p1, p1, Lcom/jato/adb/AdbSession$Endpoint;->port:I

    invoke-virtual {v0, v1, p1, p2}, Lcom/jato/adb/LocalAdb;->pair(Ljava/lang/String;ILjava/lang/String;)V

    .line 126
    iget-object p1, p0, Lcom/jato/adb/AdbSession;->main:Landroid/os/Handler;

    new-instance p2, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda11;

    invoke-direct {p2, p0, p3}, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda11;-><init>(Lcom/jato/adb/AdbSession;I)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_18} :catch_19
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_18} :catch_19

    goto :goto_1e

    :catch_19
    move-exception p1

    const/4 p2, 0x1

    .line 133
    invoke-direct {p0, p3, p1, p2}, Lcom/jato/adb/AdbSession;->failed(ILjava/lang/Throwable;Z)V

    :goto_1e
    return-void
.end method

.method synthetic lambda$3$com-jato-adb-AdbSession(I)V
    .registers 5

    .line 127
    iget v0, p0, Lcom/jato/adb/AdbSession;->operation:I

    if-eq p1, v0, :cond_5

    return-void

    :cond_5
    const/4 p1, 0x0

    .line 128
    iput-boolean p1, p0, Lcom/jato/adb/AdbSession;->busy:Z

    .line 129
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "paired"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 130
    const-string v0, "Pareamento aceito pelo Android."

    invoke-direct {p0, v0}, Lcom/jato/adb/AdbSession;->append(Ljava/lang/String;)V

    .line 131
    invoke-direct {p0, p1}, Lcom/jato/adb/AdbSession;->waitForConnection(Z)V

    return-void
.end method

.method synthetic lambda$4$com-jato-adb-AdbSession(I)V
    .registers 3

    .line 147
    iget v0, p0, Lcom/jato/adb/AdbSession;->operation:I

    if-ne p1, v0, :cond_17

    iget-object p1, p0, Lcom/jato/adb/AdbSession;->state:Lcom/jato/adb/AdbSession$State;

    sget-object v0, Lcom/jato/adb/AdbSession$State;->FIND_CONNECT:Lcom/jato/adb/AdbSession$State;

    if-ne p1, v0, :cond_17

    const/4 p1, 0x0

    .line 148
    iput-boolean p1, p0, Lcom/jato/adb/AdbSession;->autoConnect:Z

    invoke-direct {p0}, Lcom/jato/adb/AdbSession;->stopDiscovery()V

    .line 149
    sget-object p1, Lcom/jato/adb/AdbSession$State;->ERROR:Lcom/jato/adb/AdbSession$State;

    const-string v0, "O pareamento foi salvo, mas a conex\u00e3o n\u00e3o apareceu. Ative a depura\u00e7\u00e3o sem fio e toque em Reconectar."

    invoke-direct {p0, p1, v0}, Lcom/jato/adb/AdbSession;->set(Lcom/jato/adb/AdbSession$State;Ljava/lang/String;)V

    :cond_17
    return-void
.end method

.method synthetic lambda$5$com-jato-adb-AdbSession(Lcom/jato/adb/AdbSession$Endpoint;I)V
    .registers 5

    .line 163
    :try_start_0
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->adb:Lcom/jato/adb/LocalAdb;

    iget-object v1, p1, Lcom/jato/adb/AdbSession$Endpoint;->host:Ljava/lang/String;

    iget p1, p1, Lcom/jato/adb/AdbSession$Endpoint;->port:I

    invoke-virtual {v0, v1, p1}, Lcom/jato/adb/LocalAdb;->connect(Ljava/lang/String;I)V

    .line 164
    iget-object p1, p0, Lcom/jato/adb/AdbSession;->adb:Lcom/jato/adb/LocalAdb;

    invoke-virtual {p1}, Lcom/jato/adb/LocalAdb;->verify()Lcom/jato/adb/Probe;

    move-result-object p1

    .line 165
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->main:Landroid/os/Handler;

    new-instance v1, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p2, p1}, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda5;-><init>(Lcom/jato/adb/AdbSession;ILcom/jato/adb/Probe;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_19} :catch_1a
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_19} :catch_1a

    goto :goto_1f

    :catch_1a
    move-exception p1

    const/4 v0, 0x0

    .line 169
    invoke-direct {p0, p2, p1, v0}, Lcom/jato/adb/AdbSession;->failed(ILjava/lang/Throwable;Z)V

    :goto_1f
    return-void
.end method

.method synthetic lambda$6$com-jato-adb-AdbSession(ILcom/jato/adb/Probe;)V
    .registers 4

    .line 166
    iget v0, p0, Lcom/jato/adb/AdbSession;->operation:I

    if-eq p1, v0, :cond_5

    return-void

    :cond_5
    const/4 p1, 0x0

    .line 167
    iput-boolean p1, p0, Lcom/jato/adb/AdbSession;->busy:Z

    invoke-direct {p0}, Lcom/jato/adb/AdbSession;->stopDiscovery()V

    invoke-direct {p0, p2}, Lcom/jato/adb/AdbSession;->showVerified(Lcom/jato/adb/Probe;)V

    return-void
.end method

.method synthetic lambda$7$com-jato-adb-AdbSession(I)V
    .registers 5

    .line 190
    :try_start_0
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->adb:Lcom/jato/adb/LocalAdb;

    invoke-virtual {v0}, Lcom/jato/adb/LocalAdb;->verify()Lcom/jato/adb/Probe;

    move-result-object v0

    .line 191
    iget-object v1, p0, Lcom/jato/adb/AdbSession;->main:Landroid/os/Handler;

    new-instance v2, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0, p1, v0}, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda13;-><init>(Lcom/jato/adb/AdbSession;ILcom/jato/adb/Probe;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10} :catch_11
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_10} :catch_11

    goto :goto_16

    :catch_11
    move-exception v0

    const/4 v1, 0x0

    .line 192
    invoke-direct {p0, p1, v0, v1}, Lcom/jato/adb/AdbSession;->failed(ILjava/lang/Throwable;Z)V

    :goto_16
    return-void
.end method

.method synthetic lambda$8$com-jato-adb-AdbSession(ILcom/jato/adb/Probe;)V
    .registers 4

    .line 191
    iget v0, p0, Lcom/jato/adb/AdbSession;->operation:I

    if-ne p1, v0, :cond_a

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/jato/adb/AdbSession;->busy:Z

    invoke-direct {p0, p2}, Lcom/jato/adb/AdbSession;->showVerified(Lcom/jato/adb/Probe;)V

    :cond_a
    return-void
.end method

.method synthetic lambda$9$com-jato-adb-AdbSession(Ljava/lang/String;Ljava/lang/String;ILcom/jato/adb/JatoAdb$AssetCallback;)V
    .registers 12

    .line 203
    :try_start_0
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->adb:Lcom/jato/adb/LocalAdb;

    invoke-virtual {v0}, Lcom/jato/adb/LocalAdb;->verify()Lcom/jato/adb/Probe;

    .line 204
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->adb:Lcom/jato/adb/LocalAdb;

    invoke-virtual {v0, p1, p2}, Lcom/jato/adb/LocalAdb;->applyAsset(Ljava/lang/String;Ljava/lang/String;)Lcom/jato/adb/AdbFiles$Result;

    move-result-object v5

    .line 205
    iget-object p1, p0, Lcom/jato/adb/AdbSession;->adb:Lcom/jato/adb/LocalAdb;

    invoke-virtual {p1}, Lcom/jato/adb/LocalAdb;->verify()Lcom/jato/adb/Probe;

    move-result-object v6

    .line 206
    iget-object p1, p0, Lcom/jato/adb/AdbSession;->main:Landroid/os/Handler;

    new-instance p2, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda0;

    move-object v1, p2

    move-object v2, p0

    move v3, p3

    move-object v4, p4

    invoke-direct/range {v1 .. v6}, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda0;-><init>(Lcom/jato/adb/AdbSession;ILcom/jato/adb/JatoAdb$AssetCallback;Lcom/jato/adb/AdbFiles$Result;Lcom/jato/adb/Probe;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1f} :catch_20
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_1f} :catch_20

    goto :goto_3f

    :catch_20
    move-exception p1

    move-object v5, p1

    .line 213
    :try_start_22
    iget-object p1, p0, Lcom/jato/adb/AdbSession;->adb:Lcom/jato/adb/LocalAdb;

    invoke-virtual {p1}, Lcom/jato/adb/LocalAdb;->verify()Lcom/jato/adb/Probe;

    move-result-object p1
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_28} :catch_29
    .catch Ljava/lang/LinkageError; {:try_start_22 .. :try_end_28} :catch_29

    goto :goto_2a

    :catch_29
    const/4 p1, 0x0

    :goto_2a
    move-object v3, p1

    if-nez v3, :cond_31

    const/4 p1, 0x0

    .line 214
    invoke-direct {p0, p3, v5, p1}, Lcom/jato/adb/AdbSession;->failed(ILjava/lang/Throwable;Z)V

    .line 216
    :cond_31
    iget-object p1, p0, Lcom/jato/adb/AdbSession;->main:Landroid/os/Handler;

    new-instance p2, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda1;

    move-object v0, p2

    move-object v1, p0

    move v2, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda1;-><init>(Lcom/jato/adb/AdbSession;ILcom/jato/adb/Probe;Lcom/jato/adb/JatoAdb$AssetCallback;Ljava/lang/Throwable;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_3f
    return-void
.end method

.method log()Ljava/lang/String;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/jato/adb/AdbSession;->log:Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public lost(Ljava/lang/String;)V
    .registers 5

    .line 284
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->pairEndpoint:Lcom/jato/adb/AdbSession$Endpoint;

    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    iget-object v0, v0, Lcom/jato/adb/AdbSession$Endpoint;->key:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 285
    iput-object v1, p0, Lcom/jato/adb/AdbSession;->pairEndpoint:Lcom/jato/adb/AdbSession$Endpoint;

    .line 286
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->state:Lcom/jato/adb/AdbSession$State;

    sget-object v2, Lcom/jato/adb/AdbSession$State;->READY:Lcom/jato/adb/AdbSession$State;

    if-ne v0, v2, :cond_1c

    sget-object v0, Lcom/jato/adb/AdbSession$State;->SEARCHING:Lcom/jato/adb/AdbSession$State;

    const-string v2, "Abra a janela de pareamento para gerar um novo c\u00f3digo."

    invoke-direct {p0, v0, v2}, Lcom/jato/adb/AdbSession;->set(Lcom/jato/adb/AdbSession$State;Ljava/lang/String;)V

    .line 288
    :cond_1c
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->connectEndpoint:Lcom/jato/adb/AdbSession$Endpoint;

    if-eqz v0, :cond_2a

    iget-object v0, v0, Lcom/jato/adb/AdbSession$Endpoint;->key:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2a

    iput-object v1, p0, Lcom/jato/adb/AdbSession;->connectEndpoint:Lcom/jato/adb/AdbSession$Endpoint;

    :cond_2a
    return-void
.end method

.method pairedBefore()Z
    .registers 3

    .line 59
    iget-object p0, p0, Lcom/jato/adb/AdbSession;->preferences:Landroid/content/SharedPreferences;

    const-string v0, "paired"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public problem(Ljava/lang/String;)V
    .registers 2

    .line 290
    invoke-direct {p0, p1}, Lcom/jato/adb/AdbSession;->append(Ljava/lang/String;)V

    return-void
.end method

.method proof()Ljava/lang/String;
    .registers 1

    .line 55
    iget-object p0, p0, Lcom/jato/adb/AdbSession;->proof:Ljava/lang/String;

    return-object p0
.end method

.method reconnect()V
    .registers 2

    .line 137
    invoke-virtual {p0}, Lcom/jato/adb/AdbSession;->busy()Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-virtual {p0}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_1b

    .line 138
    :cond_d
    invoke-virtual {p0}, Lcom/jato/adb/AdbSession;->pairedBefore()Z

    move-result v0

    if-nez v0, :cond_17

    invoke-virtual {p0}, Lcom/jato/adb/AdbSession;->search()V

    return-void

    :cond_17
    const/4 v0, 0x1

    .line 139
    invoke-direct {p0, v0}, Lcom/jato/adb/AdbSession;->waitForConnection(Z)V

    :cond_1b
    :goto_1b
    return-void
.end method

.method removeListener(Lcom/jato/adb/AdbSession$Listener;)V
    .registers 2

    .line 52
    iget-object p0, p0, Lcom/jato/adb/AdbSession;->listeners:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method search()V
    .registers 6

    .line 76
    iget-boolean v0, p0, Lcom/jato/adb/AdbSession;->busy:Z

    if-nez v0, :cond_2f

    iget-boolean v0, p0, Lcom/jato/adb/AdbSession;->closing:Z

    if-nez v0, :cond_2f

    invoke-virtual {p0}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result v0

    if-nez v0, :cond_2f

    iget-object v0, p0, Lcom/jato/adb/AdbSession;->pendingCode:Ljava/lang/String;

    if-eqz v0, :cond_13

    goto :goto_2f

    :cond_13
    const/4 v0, 0x0

    .line 77
    iput-boolean v0, p0, Lcom/jato/adb/AdbSession;->autoConnect:Z

    .line 78
    invoke-direct {p0}, Lcom/jato/adb/AdbSession;->startDiscovery()V

    .line 79
    sget-object v0, Lcom/jato/adb/AdbSession$State;->SEARCHING:Lcom/jato/adb/AdbSession$State;

    const-string v1, "Abra \u2018Parear dispositivo com c\u00f3digo\u2019 nas configura\u00e7\u00f5es do Android."

    invoke-direct {p0, v0, v1}, Lcom/jato/adb/AdbSession;->set(Lcom/jato/adb/AdbSession$State;Ljava/lang/String;)V

    .line 80
    iget v0, p0, Lcom/jato/adb/AdbSession;->searchGeneration:I

    .line 81
    iget-object v1, p0, Lcom/jato/adb/AdbSession;->main:Landroid/os/Handler;

    new-instance v2, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, v0}, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda7;-><init>(Lcom/jato/adb/AdbSession;I)V

    const-wide/32 v3, 0x2bf20

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2f
    :goto_2f
    return-void
.end method

.method serviceUnavailable()V
    .registers 2

    .line 268
    const-string v0, "Notifica\u00e7\u00e3o indispon\u00edvel. O pareamento continua dispon\u00edvel em tela dividida."

    invoke-direct {p0, v0}, Lcom/jato/adb/AdbSession;->append(Ljava/lang/String;)V

    return-void
.end method

.method state()Lcom/jato/adb/AdbSession$State;
    .registers 1

    .line 53
    iget-object p0, p0, Lcom/jato/adb/AdbSession;->state:Lcom/jato/adb/AdbSession$State;

    return-object p0
.end method

.method submit(Ljava/lang/String;)V
    .registers 6

    .line 88
    iget-boolean v0, p0, Lcom/jato/adb/AdbSession;->busy:Z

    if-nez v0, :cond_58

    iget-boolean v0, p0, Lcom/jato/adb/AdbSession;->closing:Z

    if-nez v0, :cond_58

    invoke-virtual {p0}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result v0

    if-nez v0, :cond_58

    iget-object v0, p0, Lcom/jato/adb/AdbSession;->state:Lcom/jato/adb/AdbSession$State;

    sget-object v1, Lcom/jato/adb/AdbSession$State;->FIND_PAIR:Lcom/jato/adb/AdbSession$State;

    if-eq v0, v1, :cond_58

    iget-object v0, p0, Lcom/jato/adb/AdbSession;->state:Lcom/jato/adb/AdbSession$State;

    sget-object v1, Lcom/jato/adb/AdbSession$State;->FIND_CONNECT:Lcom/jato/adb/AdbSession$State;

    if-ne v0, v1, :cond_1b

    goto :goto_58

    .line 89
    :cond_1b
    invoke-static {p1}, Lcom/jato/adb/AdbSession;->normalizeCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_29

    .line 91
    sget-object p1, Lcom/jato/adb/AdbSession$State;->ERROR:Lcom/jato/adb/AdbSession$State;

    const-string v0, "Digite somente os 6 d\u00edgitos exibidos pelo Android."

    invoke-direct {p0, p1, v0}, Lcom/jato/adb/AdbSession;->set(Lcom/jato/adb/AdbSession$State;Ljava/lang/String;)V

    return-void

    .line 93
    :cond_29
    iput-object p1, p0, Lcom/jato/adb/AdbSession;->pendingCode:Ljava/lang/String;

    const/4 p1, 0x0

    .line 94
    iput-boolean p1, p0, Lcom/jato/adb/AdbSession;->autoConnect:Z

    const-wide/16 v0, 0x0

    .line 95
    iput-wide v0, p0, Lcom/jato/adb/AdbSession;->verifiedAt:J

    .line 96
    const-string p1, "Aguardando a confirma\u00e7\u00e3o desta sess\u00e3o."

    iput-object p1, p0, Lcom/jato/adb/AdbSession;->proof:Ljava/lang/String;

    .line 98
    iget-object p1, p0, Lcom/jato/adb/AdbSession;->discovery:Lcom/jato/adb/PortDiscovery;

    invoke-virtual {p1}, Lcom/jato/adb/PortDiscovery;->start()V

    .line 99
    iget p1, p0, Lcom/jato/adb/AdbSession;->operation:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/jato/adb/AdbSession;->operation:I

    .line 100
    sget-object v0, Lcom/jato/adb/AdbSession$State;->FIND_PAIR:Lcom/jato/adb/AdbSession$State;

    const-string v1, "Mantenha a janela do c\u00f3digo aberta. A busca \u00e9 autom\u00e1tica."

    invoke-direct {p0, v0, v1}, Lcom/jato/adb/AdbSession;->set(Lcom/jato/adb/AdbSession$State;Ljava/lang/String;)V

    .line 101
    iget-object v0, p0, Lcom/jato/adb/AdbSession;->main:Landroid/os/Handler;

    new-instance v1, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda8;-><init>(Lcom/jato/adb/AdbSession;I)V

    const-wide/32 v2, 0x88b8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 107
    invoke-direct {p0}, Lcom/jato/adb/AdbSession;->pairIfReady()V

    :cond_58
    :goto_58
    return-void
.end method

.method title()Ljava/lang/String;
    .registers 2

    .line 62
    invoke-static {}, Lcom/jato/adb/AdbSession;->$SWITCH_TABLE$com$jato$adb$AdbSession$State()[I

    move-result-object v0

    iget-object p0, p0, Lcom/jato/adb/AdbSession;->state:Lcom/jato/adb/AdbSession$State;

    invoke-virtual {p0}, Lcom/jato/adb/AdbSession$State;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_2e

    .line 72
    const-string p0, "Desconectado"

    return-object p0

    .line 71
    :pswitch_12
    const-string p0, "Desconectando"

    return-object p0

    .line 70
    :pswitch_15
    const-string p0, "Conex\u00e3o n\u00e3o confirmada"

    return-object p0

    .line 69
    :pswitch_18
    const-string p0, "Conectado e verificado"

    return-object p0

    .line 68
    :pswitch_1b
    const-string p0, "Conectando e verificando"

    return-object p0

    .line 67
    :pswitch_1e
    const-string p0, "Preparando a conex\u00e3o"

    return-object p0

    .line 66
    :pswitch_21
    const-string p0, "Validando o c\u00f3digo"

    return-object p0

    .line 65
    :pswitch_24
    const-string p0, "Localizando o pareamento"

    return-object p0

    .line 64
    :pswitch_27
    const-string p0, "Pronto para parear"

    return-object p0

    .line 63
    :pswitch_2a
    const-string p0, "Procurando o celular"

    return-object p0

    nop

    :pswitch_data_2e
    .packed-switch 0x2
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
    .end packed-switch
.end method

.method verify()V
    .registers 4

    .line 184
    invoke-virtual {p0}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result v0

    if-eqz v0, :cond_40

    iget-boolean v0, p0, Lcom/jato/adb/AdbSession;->busy:Z

    if-nez v0, :cond_40

    iget-boolean v0, p0, Lcom/jato/adb/AdbSession;->closing:Z

    if-eqz v0, :cond_f

    goto :goto_40

    .line 185
    :cond_f
    iget v0, p0, Lcom/jato/adb/AdbSession;->operation:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/jato/adb/AdbSession;->operation:I

    .line 186
    iput-boolean v1, p0, Lcom/jato/adb/AdbSession;->busy:Z

    .line 187
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/jato/adb/AdbSession;->listeners:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_22
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_36

    .line 188
    iget-object v1, p0, Lcom/jato/adb/AdbSession;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda2;-><init>(Lcom/jato/adb/AdbSession;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Lcom/jato/adb/AdbSession;->task:Ljava/util/concurrent/Future;

    return-void

    .line 187
    :cond_36
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jato/adb/AdbSession$Listener;

    invoke-interface {v2, p0}, Lcom/jato/adb/AdbSession$Listener;->changed(Lcom/jato/adb/AdbSession;)V

    goto :goto_22

    :cond_40
    :goto_40
    return-void
.end method

###### Class com.jato.adb.AdbSession.AnonymousClass1 (com.jato.adb.AdbSession$1)
.class Lcom/jato/adb/AdbSession$1;
.super Ljava/lang/Object;
.source "AdbSession.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jato/adb/AdbSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jato/adb/AdbSession;


# direct methods
.method constructor <init>(Lcom/jato/adb/AdbSession;)V
    .registers 2

    .line 180
    iput-object p1, p0, Lcom/jato/adb/AdbSession$1;->this$0:Lcom/jato/adb/AdbSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 181
    iget-object v0, p0, Lcom/jato/adb/AdbSession$1;->this$0:Lcom/jato/adb/AdbSession;

    invoke-virtual {v0}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/jato/adb/AdbSession$1;->this$0:Lcom/jato/adb/AdbSession;

    invoke-static {v0}, Lcom/jato/adb/AdbSession;->access$0(Lcom/jato/adb/AdbSession;)Z

    move-result v0

    if-nez v0, :cond_1d

    iget-object v0, p0, Lcom/jato/adb/AdbSession$1;->this$0:Lcom/jato/adb/AdbSession;

    invoke-static {v0}, Lcom/jato/adb/AdbSession;->access$1(Lcom/jato/adb/AdbSession;)Z

    move-result v0

    if-nez v0, :cond_1d

    iget-object p0, p0, Lcom/jato/adb/AdbSession$1;->this$0:Lcom/jato/adb/AdbSession;

    invoke-virtual {p0}, Lcom/jato/adb/AdbSession;->verify()V

    :cond_1d
    return-void
.end method

###### Class com.jato.adb.AdbSession.Endpoint (com.jato.adb.AdbSession$Endpoint)
.class final Lcom/jato/adb/AdbSession$Endpoint;
.super Ljava/lang/Object;
.source "AdbSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jato/adb/AdbSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Endpoint"
.end annotation


# instance fields
.field final host:Ljava/lang/String;

.field final key:Ljava/lang/String;

.field final port:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/AdbSession$Endpoint;->key:Ljava/lang/String;

    iput-object p2, p0, Lcom/jato/adb/AdbSession$Endpoint;->host:Ljava/lang/String;

    iput p3, p0, Lcom/jato/adb/AdbSession$Endpoint;->port:I

    return-void
.end method

###### Class com.jato.adb.AdbSession.Listener (com.jato.adb.AdbSession$Listener)
.class interface abstract Lcom/jato/adb/AdbSession$Listener;
.super Ljava/lang/Object;
.source "AdbSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jato/adb/AdbSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Listener"
.end annotation


# virtual methods
.method public abstract changed(Lcom/jato/adb/AdbSession;)V
.end method

###### Class com.jato.adb.AdbSession.State (com.jato.adb.AdbSession$State)
.class final enum Lcom/jato/adb/AdbSession$State;
.super Ljava/lang/Enum;
.source "AdbSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jato/adb/AdbSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jato/adb/AdbSession$State;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CLOSING:Lcom/jato/adb/AdbSession$State;

.field public static final enum CONNECTED:Lcom/jato/adb/AdbSession$State;

.field public static final enum CONNECTING:Lcom/jato/adb/AdbSession$State;

.field private static final synthetic ENUM$VALUES:[Lcom/jato/adb/AdbSession$State;

.field public static final enum ERROR:Lcom/jato/adb/AdbSession$State;

.field public static final enum FIND_CONNECT:Lcom/jato/adb/AdbSession$State;

.field public static final enum FIND_PAIR:Lcom/jato/adb/AdbSession$State;

.field public static final enum IDLE:Lcom/jato/adb/AdbSession$State;

.field public static final enum PAIRING:Lcom/jato/adb/AdbSession$State;

.field public static final enum READY:Lcom/jato/adb/AdbSession$State;

.field public static final enum SEARCHING:Lcom/jato/adb/AdbSession$State;


# direct methods
.method static constructor <clinit>()V
    .registers 12

    .line 18
    new-instance v0, Lcom/jato/adb/AdbSession$State;

    const-string v1, "IDLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jato/adb/AdbSession$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jato/adb/AdbSession$State;->IDLE:Lcom/jato/adb/AdbSession$State;

    new-instance v1, Lcom/jato/adb/AdbSession$State;

    const-string v2, "SEARCHING"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/jato/adb/AdbSession$State;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/jato/adb/AdbSession$State;->SEARCHING:Lcom/jato/adb/AdbSession$State;

    new-instance v2, Lcom/jato/adb/AdbSession$State;

    const-string v3, "READY"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/jato/adb/AdbSession$State;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/jato/adb/AdbSession$State;->READY:Lcom/jato/adb/AdbSession$State;

    new-instance v3, Lcom/jato/adb/AdbSession$State;

    const-string v4, "FIND_PAIR"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/jato/adb/AdbSession$State;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/jato/adb/AdbSession$State;->FIND_PAIR:Lcom/jato/adb/AdbSession$State;

    new-instance v4, Lcom/jato/adb/AdbSession$State;

    const-string v5, "PAIRING"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lcom/jato/adb/AdbSession$State;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/jato/adb/AdbSession$State;->PAIRING:Lcom/jato/adb/AdbSession$State;

    new-instance v5, Lcom/jato/adb/AdbSession$State;

    const-string v6, "FIND_CONNECT"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Lcom/jato/adb/AdbSession$State;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/jato/adb/AdbSession$State;->FIND_CONNECT:Lcom/jato/adb/AdbSession$State;

    new-instance v6, Lcom/jato/adb/AdbSession$State;

    const-string v7, "CONNECTING"

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8}, Lcom/jato/adb/AdbSession$State;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/jato/adb/AdbSession$State;->CONNECTING:Lcom/jato/adb/AdbSession$State;

    new-instance v7, Lcom/jato/adb/AdbSession$State;

    const-string v8, "CONNECTED"

    const/4 v9, 0x7

    invoke-direct {v7, v8, v9}, Lcom/jato/adb/AdbSession$State;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/jato/adb/AdbSession$State;->CONNECTED:Lcom/jato/adb/AdbSession$State;

    new-instance v8, Lcom/jato/adb/AdbSession$State;

    const-string v9, "ERROR"

    const/16 v10, 0x8

    invoke-direct {v8, v9, v10}, Lcom/jato/adb/AdbSession$State;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lcom/jato/adb/AdbSession$State;->ERROR:Lcom/jato/adb/AdbSession$State;

    new-instance v9, Lcom/jato/adb/AdbSession$State;

    const-string v10, "CLOSING"

    const/16 v11, 0x9

    invoke-direct {v9, v10, v11}, Lcom/jato/adb/AdbSession$State;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/jato/adb/AdbSession$State;->CLOSING:Lcom/jato/adb/AdbSession$State;

    filled-new-array/range {v0 .. v9}, [Lcom/jato/adb/AdbSession$State;

    move-result-object v0

    sput-object v0, Lcom/jato/adb/AdbSession$State;->ENUM$VALUES:[Lcom/jato/adb/AdbSession$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 18
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jato/adb/AdbSession$State;
    .registers 2

    .line 1
    const-class v0, Lcom/jato/adb/AdbSession$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/jato/adb/AdbSession$State;

    return-object p0
.end method

.method public static values()[Lcom/jato/adb/AdbSession$State;
    .registers 4

    .line 1
    sget-object v0, Lcom/jato/adb/AdbSession$State;->ENUM$VALUES:[Lcom/jato/adb/AdbSession$State;

    array-length v1, v0

    new-array v2, v1, [Lcom/jato/adb/AdbSession$State;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class com.jato.adb.AdbSession$$ExternalSyntheticLambda0 (com.jato.adb.AdbSession$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/AdbSession;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/jato/adb/JatoAdb$AssetCallback;

.field public final synthetic f$3:Lcom/jato/adb/AdbFiles$Result;

.field public final synthetic f$4:Lcom/jato/adb/Probe;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/AdbSession;ILcom/jato/adb/JatoAdb$AssetCallback;Lcom/jato/adb/AdbFiles$Result;Lcom/jato/adb/Probe;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda0;->f$0:Lcom/jato/adb/AdbSession;

    iput p2, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda0;->f$2:Lcom/jato/adb/JatoAdb$AssetCallback;

    iput-object p4, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda0;->f$3:Lcom/jato/adb/AdbFiles$Result;

    iput-object p5, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda0;->f$4:Lcom/jato/adb/Probe;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda0;->f$0:Lcom/jato/adb/AdbSession;

    iget v1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda0;->f$2:Lcom/jato/adb/JatoAdb$AssetCallback;

    iget-object v3, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda0;->f$3:Lcom/jato/adb/AdbFiles$Result;

    iget-object p0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda0;->f$4:Lcom/jato/adb/Probe;

    invoke-virtual {v0, v1, v2, v3, p0}, Lcom/jato/adb/AdbSession;->lambda$10$com-jato-adb-AdbSession(ILcom/jato/adb/JatoAdb$AssetCallback;Lcom/jato/adb/AdbFiles$Result;Lcom/jato/adb/Probe;)V

    return-void
.end method

###### Class com.jato.adb.AdbSession$$ExternalSyntheticLambda1 (com.jato.adb.AdbSession$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/AdbSession;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/jato/adb/Probe;

.field public final synthetic f$3:Lcom/jato/adb/JatoAdb$AssetCallback;

.field public final synthetic f$4:Ljava/lang/Throwable;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/AdbSession;ILcom/jato/adb/Probe;Lcom/jato/adb/JatoAdb$AssetCallback;Ljava/lang/Throwable;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda1;->f$0:Lcom/jato/adb/AdbSession;

    iput p2, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda1;->f$1:I

    iput-object p3, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda1;->f$2:Lcom/jato/adb/Probe;

    iput-object p4, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda1;->f$3:Lcom/jato/adb/JatoAdb$AssetCallback;

    iput-object p5, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda1;->f$4:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda1;->f$0:Lcom/jato/adb/AdbSession;

    iget v1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda1;->f$1:I

    iget-object v2, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda1;->f$2:Lcom/jato/adb/Probe;

    iget-object v3, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda1;->f$3:Lcom/jato/adb/JatoAdb$AssetCallback;

    iget-object p0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda1;->f$4:Ljava/lang/Throwable;

    invoke-virtual {v0, v1, v2, v3, p0}, Lcom/jato/adb/AdbSession;->lambda$11$com-jato-adb-AdbSession(ILcom/jato/adb/Probe;Lcom/jato/adb/JatoAdb$AssetCallback;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.jato.adb.AdbSession$$ExternalSyntheticLambda10 (com.jato.adb.AdbSession$$ExternalSyntheticLambda10)
.class public final synthetic Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/AdbSession;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/AdbSession;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda10;->f$0:Lcom/jato/adb/AdbSession;

    iput p2, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda10;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda10;->f$0:Lcom/jato/adb/AdbSession;

    iget p0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda10;->f$1:I

    invoke-virtual {v0, p0}, Lcom/jato/adb/AdbSession;->lambda$13$com-jato-adb-AdbSession(I)V

    return-void
.end method

###### Class com.jato.adb.AdbSession$$ExternalSyntheticLambda11 (com.jato.adb.AdbSession$$ExternalSyntheticLambda11)
.class public final synthetic Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/AdbSession;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/AdbSession;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda11;->f$0:Lcom/jato/adb/AdbSession;

    iput p2, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda11;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda11;->f$0:Lcom/jato/adb/AdbSession;

    iget p0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda11;->f$1:I

    invoke-virtual {v0, p0}, Lcom/jato/adb/AdbSession;->lambda$3$com-jato-adb-AdbSession(I)V

    return-void
.end method

###### Class com.jato.adb.AdbSession$$ExternalSyntheticLambda12 (com.jato.adb.AdbSession$$ExternalSyntheticLambda12)
.class public final synthetic Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/AdbSession;

.field public final synthetic f$1:Lcom/jato/adb/AdbSession$Endpoint;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/AdbSession;Lcom/jato/adb/AdbSession$Endpoint;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda12;->f$0:Lcom/jato/adb/AdbSession;

    iput-object p2, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda12;->f$1:Lcom/jato/adb/AdbSession$Endpoint;

    iput p3, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda12;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda12;->f$0:Lcom/jato/adb/AdbSession;

    iget-object v1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda12;->f$1:Lcom/jato/adb/AdbSession$Endpoint;

    iget p0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda12;->f$2:I

    invoke-virtual {v0, v1, p0}, Lcom/jato/adb/AdbSession;->lambda$5$com-jato-adb-AdbSession(Lcom/jato/adb/AdbSession$Endpoint;I)V

    return-void
.end method

###### Class com.jato.adb.AdbSession$$ExternalSyntheticLambda13 (com.jato.adb.AdbSession$$ExternalSyntheticLambda13)
.class public final synthetic Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/AdbSession;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/jato/adb/Probe;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/AdbSession;ILcom/jato/adb/Probe;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda13;->f$0:Lcom/jato/adb/AdbSession;

    iput p2, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda13;->f$1:I

    iput-object p3, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda13;->f$2:Lcom/jato/adb/Probe;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda13;->f$0:Lcom/jato/adb/AdbSession;

    iget v1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda13;->f$1:I

    iget-object p0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda13;->f$2:Lcom/jato/adb/Probe;

    invoke-virtual {v0, v1, p0}, Lcom/jato/adb/AdbSession;->lambda$8$com-jato-adb-AdbSession(ILcom/jato/adb/Probe;)V

    return-void
.end method

###### Class com.jato.adb.AdbSession$$ExternalSyntheticLambda14 (com.jato.adb.AdbSession$$ExternalSyntheticLambda14)
.class public final synthetic Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/AdbSession;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/AdbSession;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda14;->f$0:Lcom/jato/adb/AdbSession;

    iput p2, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda14;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda14;->f$0:Lcom/jato/adb/AdbSession;

    iget p0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda14;->f$1:I

    invoke-virtual {v0, p0}, Lcom/jato/adb/AdbSession;->lambda$14$com-jato-adb-AdbSession(I)V

    return-void
.end method

###### Class com.jato.adb.AdbSession$$ExternalSyntheticLambda2 (com.jato.adb.AdbSession$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/AdbSession;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/AdbSession;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda2;->f$0:Lcom/jato/adb/AdbSession;

    iput p2, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda2;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda2;->f$0:Lcom/jato/adb/AdbSession;

    iget p0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda2;->f$1:I

    invoke-virtual {v0, p0}, Lcom/jato/adb/AdbSession;->lambda$7$com-jato-adb-AdbSession(I)V

    return-void
.end method

###### Class com.jato.adb.AdbSession$$ExternalSyntheticLambda3 (com.jato.adb.AdbSession$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/AdbSession;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I

.field public final synthetic f$4:Lcom/jato/adb/JatoAdb$AssetCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/AdbSession;Ljava/lang/String;Ljava/lang/String;ILcom/jato/adb/JatoAdb$AssetCallback;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda3;->f$0:Lcom/jato/adb/AdbSession;

    iput-object p2, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    iput p4, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda3;->f$3:I

    iput-object p5, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda3;->f$4:Lcom/jato/adb/JatoAdb$AssetCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda3;->f$0:Lcom/jato/adb/AdbSession;

    iget-object v1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    iget v3, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda3;->f$3:I

    iget-object p0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda3;->f$4:Lcom/jato/adb/JatoAdb$AssetCallback;

    invoke-virtual {v0, v1, v2, v3, p0}, Lcom/jato/adb/AdbSession;->lambda$9$com-jato-adb-AdbSession(Ljava/lang/String;Ljava/lang/String;ILcom/jato/adb/JatoAdb$AssetCallback;)V

    return-void
.end method

###### Class com.jato.adb.AdbSession$$ExternalSyntheticLambda4 (com.jato.adb.AdbSession$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/AdbSession;

.field public final synthetic f$1:Lcom/jato/adb/AdbSession$Endpoint;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/AdbSession;Lcom/jato/adb/AdbSession$Endpoint;Ljava/lang/String;I)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda4;->f$0:Lcom/jato/adb/AdbSession;

    iput-object p2, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda4;->f$1:Lcom/jato/adb/AdbSession$Endpoint;

    iput-object p3, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    iput p4, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda4;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda4;->f$0:Lcom/jato/adb/AdbSession;

    iget-object v1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda4;->f$1:Lcom/jato/adb/AdbSession$Endpoint;

    iget-object v2, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    iget p0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda4;->f$3:I

    invoke-virtual {v0, v1, v2, p0}, Lcom/jato/adb/AdbSession;->lambda$2$com-jato-adb-AdbSession(Lcom/jato/adb/AdbSession$Endpoint;Ljava/lang/String;I)V

    return-void
.end method

###### Class com.jato.adb.AdbSession$$ExternalSyntheticLambda5 (com.jato.adb.AdbSession$$ExternalSyntheticLambda5)
.class public final synthetic Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/AdbSession;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/jato/adb/Probe;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/AdbSession;ILcom/jato/adb/Probe;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda5;->f$0:Lcom/jato/adb/AdbSession;

    iput p2, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda5;->f$1:I

    iput-object p3, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda5;->f$2:Lcom/jato/adb/Probe;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda5;->f$0:Lcom/jato/adb/AdbSession;

    iget v1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda5;->f$1:I

    iget-object p0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda5;->f$2:Lcom/jato/adb/Probe;

    invoke-virtual {v0, v1, p0}, Lcom/jato/adb/AdbSession;->lambda$6$com-jato-adb-AdbSession(ILcom/jato/adb/Probe;)V

    return-void
.end method

###### Class com.jato.adb.AdbSession$$ExternalSyntheticLambda6 (com.jato.adb.AdbSession$$ExternalSyntheticLambda6)
.class public final synthetic Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/AdbSession;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/AdbSession;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda6;->f$0:Lcom/jato/adb/AdbSession;

    iput p2, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda6;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda6;->f$0:Lcom/jato/adb/AdbSession;

    iget p0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda6;->f$1:I

    invoke-virtual {v0, p0}, Lcom/jato/adb/AdbSession;->lambda$4$com-jato-adb-AdbSession(I)V

    return-void
.end method

###### Class com.jato.adb.AdbSession$$ExternalSyntheticLambda7 (com.jato.adb.AdbSession$$ExternalSyntheticLambda7)
.class public final synthetic Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/AdbSession;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/AdbSession;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda7;->f$0:Lcom/jato/adb/AdbSession;

    iput p2, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda7;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda7;->f$0:Lcom/jato/adb/AdbSession;

    iget p0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda7;->f$1:I

    invoke-virtual {v0, p0}, Lcom/jato/adb/AdbSession;->lambda$0$com-jato-adb-AdbSession(I)V

    return-void
.end method

###### Class com.jato.adb.AdbSession$$ExternalSyntheticLambda8 (com.jato.adb.AdbSession$$ExternalSyntheticLambda8)
.class public final synthetic Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/AdbSession;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/AdbSession;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda8;->f$0:Lcom/jato/adb/AdbSession;

    iput p2, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda8;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda8;->f$0:Lcom/jato/adb/AdbSession;

    iget p0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda8;->f$1:I

    invoke-virtual {v0, p0}, Lcom/jato/adb/AdbSession;->lambda$1$com-jato-adb-AdbSession(I)V

    return-void
.end method

###### Class com.jato.adb.AdbSession$$ExternalSyntheticLambda9 (com.jato.adb.AdbSession$$ExternalSyntheticLambda9)
.class public final synthetic Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/AdbSession;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/Throwable;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/AdbSession;ILjava/lang/Throwable;Z)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda9;->f$0:Lcom/jato/adb/AdbSession;

    iput p2, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda9;->f$1:I

    iput-object p3, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda9;->f$2:Ljava/lang/Throwable;

    iput-boolean p4, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda9;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda9;->f$0:Lcom/jato/adb/AdbSession;

    iget v1, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda9;->f$1:I

    iget-object v2, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda9;->f$2:Ljava/lang/Throwable;

    iget-boolean p0, p0, Lcom/jato/adb/AdbSession$$ExternalSyntheticLambda9;->f$3:Z

    invoke-virtual {v0, v1, v2, p0}, Lcom/jato/adb/AdbSession;->lambda$12$com-jato-adb-AdbSession(ILjava/lang/Throwable;Z)V

    return-void
.end method
