###### Class com.jato.adb.PortDiscovery (com.jato.adb.PortDiscovery)
.class final Lcom/jato/adb/PortDiscovery;
.super Ljava/lang/Object;
.source "PortDiscovery.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jato/adb/PortDiscovery$Found;,
        Lcom/jato/adb/PortDiscovery$Listener;
    }
.end annotation


# instance fields
.field private active:Landroid/net/nsd/NsdManager$ResolveListener;

.field private generation:I

.field private final listener:Lcom/jato/adb/PortDiscovery$Listener;

.field private final main:Landroid/os/Handler;

.field private final nsd:Landroid/net/nsd/NsdManager;

.field private final present:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final queue:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/jato/adb/PortDiscovery$Found;",
            ">;"
        }
    .end annotation
.end field

.field private resolution:I

.field private running:Z

.field private final searches:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/net/nsd/NsdManager$DiscoveryListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/os/Handler;Lcom/jato/adb/PortDiscovery$Listener;)V
    .registers 5

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jato/adb/PortDiscovery;->searches:Ljava/util/ArrayList;

    .line 24
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/jato/adb/PortDiscovery;->queue:Ljava/util/ArrayDeque;

    .line 25
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/jato/adb/PortDiscovery;->present:Ljava/util/HashSet;

    .line 40
    const-string v0, "servicediscovery"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/nsd/NsdManager;

    iput-object p1, p0, Lcom/jato/adb/PortDiscovery;->nsd:Landroid/net/nsd/NsdManager;

    .line 41
    iput-object p2, p0, Lcom/jato/adb/PortDiscovery;->main:Landroid/os/Handler;

    iput-object p3, p0, Lcom/jato/adb/PortDiscovery;->listener:Lcom/jato/adb/PortDiscovery$Listener;

    return-void
.end method

.method static synthetic access$0(Lcom/jato/adb/PortDiscovery;)Landroid/os/Handler;
    .registers 1

    .line 21
    iget-object p0, p0, Lcom/jato/adb/PortDiscovery;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1(Lcom/jato/adb/PortDiscovery;)I
    .registers 1

    .line 27
    iget p0, p0, Lcom/jato/adb/PortDiscovery;->generation:I

    return p0
.end method

.method static synthetic access$10(Landroid/net/nsd/NsdServiceInfo;)Ljava/lang/String;
    .registers 1

    .line 128
    invoke-static {p0}, Lcom/jato/adb/PortDiscovery;->localHost(Landroid/net/nsd/NsdServiceInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2(Lcom/jato/adb/PortDiscovery;)Z
    .registers 1

    .line 28
    iget-boolean p0, p0, Lcom/jato/adb/PortDiscovery;->running:Z

    return p0
.end method

.method static synthetic access$3(Lcom/jato/adb/PortDiscovery;)Lcom/jato/adb/PortDiscovery$Listener;
    .registers 1

    .line 22
    iget-object p0, p0, Lcom/jato/adb/PortDiscovery;->listener:Lcom/jato/adb/PortDiscovery$Listener;

    return-object p0
.end method

.method static synthetic access$4(Lcom/jato/adb/PortDiscovery;)Ljava/util/HashSet;
    .registers 1

    .line 25
    iget-object p0, p0, Lcom/jato/adb/PortDiscovery;->present:Ljava/util/HashSet;

    return-object p0
.end method

.method static synthetic access$5(Lcom/jato/adb/PortDiscovery;)Ljava/util/ArrayDeque;
    .registers 1

    .line 24
    iget-object p0, p0, Lcom/jato/adb/PortDiscovery;->queue:Ljava/util/ArrayDeque;

    return-object p0
.end method

.method static synthetic access$6(Lcom/jato/adb/PortDiscovery;I)V
    .registers 2

    .line 82
    invoke-direct {p0, p1}, Lcom/jato/adb/PortDiscovery;->resolveNext(I)V

    return-void
.end method

.method static synthetic access$7(Lcom/jato/adb/PortDiscovery;Lcom/jato/adb/PortDiscovery$Found;II)V
    .registers 4

    .line 115
    invoke-direct {p0, p1, p2, p3}, Lcom/jato/adb/PortDiscovery;->finishFailure(Lcom/jato/adb/PortDiscovery$Found;II)V

    return-void
.end method

.method static synthetic access$8(Lcom/jato/adb/PortDiscovery;)I
    .registers 1

    .line 27
    iget p0, p0, Lcom/jato/adb/PortDiscovery;->resolution:I

    return p0
.end method

.method static synthetic access$9(Lcom/jato/adb/PortDiscovery;Landroid/net/nsd/NsdManager$ResolveListener;)V
    .registers 2

    .line 26
    iput-object p1, p0, Lcom/jato/adb/PortDiscovery;->active:Landroid/net/nsd/NsdManager$ResolveListener;

    return-void
.end method

.method private finishFailure(Lcom/jato/adb/PortDiscovery$Found;II)V
    .registers 9

    .line 116
    iget v0, p0, Lcom/jato/adb/PortDiscovery;->generation:I

    if-ne p2, v0, :cond_3a

    iget v0, p0, Lcom/jato/adb/PortDiscovery;->resolution:I

    if-ne p3, v0, :cond_3a

    iget-boolean p3, p0, Lcom/jato/adb/PortDiscovery;->running:Z

    if-nez p3, :cond_d

    goto :goto_3a

    :cond_d
    add-int/lit8 v0, v0, 0x1

    .line 117
    iput v0, p0, Lcom/jato/adb/PortDiscovery;->resolution:I

    const/4 p3, 0x0

    iput-object p3, p0, Lcom/jato/adb/PortDiscovery;->active:Landroid/net/nsd/NsdManager$ResolveListener;

    .line 118
    iget p3, p1, Lcom/jato/adb/PortDiscovery$Found;->attempts:I

    add-int/lit8 p3, p3, 0x1

    iput p3, p1, Lcom/jato/adb/PortDiscovery$Found;->attempts:I

    const/4 v0, 0x2

    if-gt p3, v0, :cond_37

    iget-object p3, p0, Lcom/jato/adb/PortDiscovery;->present:Ljava/util/HashSet;

    iget-object v0, p1, Lcom/jato/adb/PortDiscovery$Found;->key:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_37

    .line 119
    iget-object p3, p0, Lcom/jato/adb/PortDiscovery;->main:Landroid/os/Handler;

    new-instance v0, Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2, p1}, Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda0;-><init>(Lcom/jato/adb/PortDiscovery;ILcom/jato/adb/PortDiscovery$Found;)V

    .line 123
    iget p1, p1, Lcom/jato/adb/PortDiscovery$Found;->attempts:I

    int-to-long v1, p1

    const-wide/16 v3, 0x258

    mul-long/2addr v1, v3

    .line 119
    invoke-virtual {p3, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 125
    :cond_37
    invoke-direct {p0, p2}, Lcom/jato/adb/PortDiscovery;->resolveNext(I)V

    :cond_3a
    :goto_3a
    return-void
.end method

.method private static localHost(Landroid/net/nsd/NsdServiceInfo;)Ljava/lang/String;
    .registers 4

    .line 129
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_2a

    .line 130
    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getHostAddresses()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_15

    goto :goto_2a

    :cond_15
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/InetAddress;

    .line 131
    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/jato/adb/LocalAdb;->isLocal(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 134
    :cond_2a
    :goto_2a
    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getHost()Ljava/net/InetAddress;

    move-result-object p0

    if-eqz p0, :cond_3f

    .line 135
    invoke-virtual {p0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/jato/adb/LocalAdb;->isLocal(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-virtual {p0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p0

    goto :goto_40

    :cond_3f
    const/4 p0, 0x0

    :goto_40
    return-object p0
.end method

.method private resolveNext(I)V
    .registers 10

    .line 83
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery;->active:Landroid/net/nsd/NsdManager$ResolveListener;

    if-nez v0, :cond_67

    iget-boolean v0, p0, Lcom/jato/adb/PortDiscovery;->running:Z

    if-eqz v0, :cond_67

    iget v0, p0, Lcom/jato/adb/PortDiscovery;->generation:I

    if-eq p1, v0, :cond_d

    goto :goto_67

    .line 84
    :cond_d
    :goto_d
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/jato/adb/PortDiscovery;->present:Ljava/util/HashSet;

    iget-object v1, p0, Lcom/jato/adb/PortDiscovery;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jato/adb/PortDiscovery$Found;

    iget-object v1, v1, Lcom/jato/adb/PortDiscovery$Found;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    goto :goto_2e

    :cond_28
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    goto :goto_d

    .line 85
    :cond_2e
    :goto_2e
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_37

    return-void

    .line 86
    :cond_37
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/jato/adb/PortDiscovery$Found;

    .line 87
    iget v0, p0, Lcom/jato/adb/PortDiscovery;->resolution:I

    add-int/lit8 v4, v0, 0x1

    iput v4, p0, Lcom/jato/adb/PortDiscovery;->resolution:I

    .line 88
    new-instance v5, Lcom/jato/adb/PortDiscovery$2;

    invoke-direct {v5, p0, v6, p1, v4}, Lcom/jato/adb/PortDiscovery$2;-><init>(Lcom/jato/adb/PortDiscovery;Lcom/jato/adb/PortDiscovery$Found;II)V

    .line 104
    iput-object v5, p0, Lcom/jato/adb/PortDiscovery;->active:Landroid/net/nsd/NsdManager$ResolveListener;

    .line 105
    :try_start_4d
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery;->nsd:Landroid/net/nsd/NsdManager;

    iget-object v1, v6, Lcom/jato/adb/PortDiscovery$Found;->info:Landroid/net/nsd/NsdServiceInfo;

    invoke-virtual {v0, v1, v5}, Landroid/net/nsd/NsdManager;->resolveService(Landroid/net/nsd/NsdServiceInfo;Landroid/net/nsd/NsdManager$ResolveListener;)V
    :try_end_54
    .catch Ljava/lang/RuntimeException; {:try_start_4d .. :try_end_54} :catch_55

    goto :goto_58

    .line 106
    :catch_55
    invoke-direct {p0, v6, p1, v4}, Lcom/jato/adb/PortDiscovery;->finishFailure(Lcom/jato/adb/PortDiscovery$Found;II)V

    .line 107
    :goto_58
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery;->main:Landroid/os/Handler;

    new-instance v7, Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda1;

    move-object v1, v7

    move-object v2, p0

    move v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda1;-><init>(Lcom/jato/adb/PortDiscovery;IILandroid/net/nsd/NsdManager$ResolveListener;Lcom/jato/adb/PortDiscovery$Found;)V

    const-wide/16 p0, 0x2328

    invoke-virtual {v0, v7, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_67
    :goto_67
    return-void
.end method

.method private search(Ljava/lang/String;ZI)V
    .registers 5

    .line 52
    new-instance v0, Lcom/jato/adb/PortDiscovery$1;

    invoke-direct {v0, p0, p3, p2}, Lcom/jato/adb/PortDiscovery$1;-><init>(Lcom/jato/adb/PortDiscovery;IZ)V

    .line 77
    iget-object p2, p0, Lcom/jato/adb/PortDiscovery;->searches:Ljava/util/ArrayList;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 78
    :try_start_a
    iget-object p2, p0, Lcom/jato/adb/PortDiscovery;->nsd:Landroid/net/nsd/NsdManager;

    const/4 p3, 0x1

    invoke-virtual {p2, p1, p3, v0}, Landroid/net/nsd/NsdManager;->discoverServices(Ljava/lang/String;ILandroid/net/nsd/NsdManager$DiscoveryListener;)V
    :try_end_10
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_10} :catch_11

    goto :goto_18

    .line 79
    :catch_11
    iget-object p0, p0, Lcom/jato/adb/PortDiscovery;->listener:Lcom/jato/adb/PortDiscovery$Listener;

    const-string p1, "Ative a depura\u00e7\u00e3o sem fio e permita o acesso do app \u00e0 rede local."

    invoke-interface {p0, p1}, Lcom/jato/adb/PortDiscovery$Listener;->problem(Ljava/lang/String;)V

    :goto_18
    return-void
.end method


# virtual methods
.method synthetic lambda$0$com-jato-adb-PortDiscovery(IILandroid/net/nsd/NsdManager$ResolveListener;Lcom/jato/adb/PortDiscovery$Found;)V
    .registers 7

    .line 108
    iget v0, p0, Lcom/jato/adb/PortDiscovery;->generation:I

    if-ne p1, v0, :cond_1b

    iget v0, p0, Lcom/jato/adb/PortDiscovery;->resolution:I

    if-ne p2, v0, :cond_1b

    iget-object v0, p0, Lcom/jato/adb/PortDiscovery;->active:Landroid/net/nsd/NsdManager$ResolveListener;

    if-eq v0, p3, :cond_d

    goto :goto_1b

    .line 109
    :cond_d
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_18

    .line 110
    :try_start_13
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery;->nsd:Landroid/net/nsd/NsdManager;

    invoke-virtual {v0, p3}, Landroid/net/nsd/NsdManager;->stopServiceResolution(Landroid/net/nsd/NsdManager$ResolveListener;)V
    :try_end_18
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_18} :catch_18

    .line 112
    :catch_18
    :cond_18
    invoke-direct {p0, p4, p1, p2}, Lcom/jato/adb/PortDiscovery;->finishFailure(Lcom/jato/adb/PortDiscovery$Found;II)V

    :cond_1b
    :goto_1b
    return-void
.end method

.method synthetic lambda$1$com-jato-adb-PortDiscovery(ILcom/jato/adb/PortDiscovery$Found;)V
    .registers 5

    .line 120
    iget v0, p0, Lcom/jato/adb/PortDiscovery;->generation:I

    if-ne p1, v0, :cond_1a

    iget-boolean v0, p0, Lcom/jato/adb/PortDiscovery;->running:Z

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/jato/adb/PortDiscovery;->present:Ljava/util/HashSet;

    iget-object v1, p2, Lcom/jato/adb/PortDiscovery$Found;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 121
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p2}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, p1}, Lcom/jato/adb/PortDiscovery;->resolveNext(I)V

    :cond_1a
    return-void
.end method

.method start()V
    .registers 4

    .line 44
    iget-boolean v0, p0, Lcom/jato/adb/PortDiscovery;->running:Z

    if-eqz v0, :cond_5

    return-void

    .line 45
    :cond_5
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery;->nsd:Landroid/net/nsd/NsdManager;

    if-nez v0, :cond_11

    iget-object p0, p0, Lcom/jato/adb/PortDiscovery;->listener:Lcom/jato/adb/PortDiscovery$Listener;

    const-string v0, "A descoberta de rede n\u00e3o est\u00e1 dispon\u00edvel neste Android."

    invoke-interface {p0, v0}, Lcom/jato/adb/PortDiscovery$Listener;->problem(Ljava/lang/String;)V

    return-void

    :cond_11
    const/4 v0, 0x1

    .line 46
    iput-boolean v0, p0, Lcom/jato/adb/PortDiscovery;->running:Z

    .line 47
    iget v1, p0, Lcom/jato/adb/PortDiscovery;->generation:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/jato/adb/PortDiscovery;->generation:I

    .line 48
    const-string v2, "_adb-tls-pairing._tcp."

    invoke-direct {p0, v2, v0, v1}, Lcom/jato/adb/PortDiscovery;->search(Ljava/lang/String;ZI)V

    .line 49
    const-string v0, "_adb-tls-connect._tcp."

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2, v1}, Lcom/jato/adb/PortDiscovery;->search(Ljava/lang/String;ZI)V

    return-void
.end method

.method stop()V
    .registers 4

    const/4 v0, 0x0

    .line 138
    iput-boolean v0, p0, Lcom/jato/adb/PortDiscovery;->running:Z

    iget v0, p0, Lcom/jato/adb/PortDiscovery;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/jato/adb/PortDiscovery;->generation:I

    iget v0, p0, Lcom/jato/adb/PortDiscovery;->resolution:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/jato/adb/PortDiscovery;->resolution:I

    .line 139
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery;->nsd:Landroid/net/nsd/NsdManager;

    if-eqz v0, :cond_3d

    .line 140
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery;->searches:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_19
    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_31

    .line 143
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery;->active:Landroid/net/nsd/NsdManager$ResolveListener;

    if-eqz v0, :cond_3d

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_3d

    .line 144
    :try_start_29
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery;->nsd:Landroid/net/nsd/NsdManager;

    iget-object v1, p0, Lcom/jato/adb/PortDiscovery;->active:Landroid/net/nsd/NsdManager$ResolveListener;

    invoke-virtual {v0, v1}, Landroid/net/nsd/NsdManager;->stopServiceResolution(Landroid/net/nsd/NsdManager$ResolveListener;)V
    :try_end_30
    .catch Ljava/lang/RuntimeException; {:try_start_29 .. :try_end_30} :catch_3d

    goto :goto_3d

    .line 140
    :cond_31
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/nsd/NsdManager$DiscoveryListener;

    .line 141
    :try_start_37
    iget-object v2, p0, Lcom/jato/adb/PortDiscovery;->nsd:Landroid/net/nsd/NsdManager;

    invoke-virtual {v2, v1}, Landroid/net/nsd/NsdManager;->stopServiceDiscovery(Landroid/net/nsd/NsdManager$DiscoveryListener;)V
    :try_end_3c
    .catch Ljava/lang/RuntimeException; {:try_start_37 .. :try_end_3c} :catch_19

    goto :goto_19

    :catch_3d
    :cond_3d
    :goto_3d
    const/4 v0, 0x0

    .line 147
    iput-object v0, p0, Lcom/jato/adb/PortDiscovery;->active:Landroid/net/nsd/NsdManager$ResolveListener;

    iget-object v0, p0, Lcom/jato/adb/PortDiscovery;->searches:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/jato/adb/PortDiscovery;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    iget-object p0, p0, Lcom/jato/adb/PortDiscovery;->present:Ljava/util/HashSet;

    invoke-virtual {p0}, Ljava/util/HashSet;->clear()V

    return-void
.end method

###### Class com.jato.adb.PortDiscovery.AnonymousClass1 (com.jato.adb.PortDiscovery$1)
.class Lcom/jato/adb/PortDiscovery$1;
.super Ljava/lang/Object;
.source "PortDiscovery.java"

# interfaces
.implements Landroid/net/nsd/NsdManager$DiscoveryListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jato/adb/PortDiscovery;->search(Ljava/lang/String;ZI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jato/adb/PortDiscovery;

.field private final synthetic val$pairing:Z

.field private final synthetic val$token:I


# direct methods
.method constructor <init>(Lcom/jato/adb/PortDiscovery;IZ)V
    .registers 4

    .line 52
    iput-object p1, p0, Lcom/jato/adb/PortDiscovery$1;->this$0:Lcom/jato/adb/PortDiscovery;

    iput p2, p0, Lcom/jato/adb/PortDiscovery$1;->val$token:I

    iput-boolean p3, p0, Lcom/jato/adb/PortDiscovery$1;->val$pairing:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$0$com-jato-adb-PortDiscovery$1(II)V
    .registers 4

    .line 58
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery$1;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {v0}, Lcom/jato/adb/PortDiscovery;->access$1(Lcom/jato/adb/PortDiscovery;)I

    move-result v0

    if-ne p1, v0, :cond_2c

    iget-object p1, p0, Lcom/jato/adb/PortDiscovery$1;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {p1}, Lcom/jato/adb/PortDiscovery;->access$2(Lcom/jato/adb/PortDiscovery;)Z

    move-result p1

    if-eqz p1, :cond_2c

    .line 59
    iget-object p0, p0, Lcom/jato/adb/PortDiscovery$1;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {p0}, Lcom/jato/adb/PortDiscovery;->access$3(Lcom/jato/adb/PortDiscovery;)Lcom/jato/adb/PortDiscovery$Listener;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "N\u00e3o foi poss\u00edvel iniciar a busca na rede ("

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "). Desative e ative a depura\u00e7\u00e3o sem fio."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/jato/adb/PortDiscovery$Listener;->problem(Ljava/lang/String;)V

    :cond_2c
    return-void
.end method

.method synthetic lambda$1$com-jato-adb-PortDiscovery$1(ILandroid/net/nsd/NsdServiceInfo;Z)V
    .registers 5

    .line 64
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery$1;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {v0}, Lcom/jato/adb/PortDiscovery;->access$1(Lcom/jato/adb/PortDiscovery;)I

    move-result v0

    if-ne p1, v0, :cond_32

    iget-object v0, p0, Lcom/jato/adb/PortDiscovery$1;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {v0}, Lcom/jato/adb/PortDiscovery;->access$2(Lcom/jato/adb/PortDiscovery;)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_32

    .line 65
    :cond_11
    new-instance v0, Lcom/jato/adb/PortDiscovery$Found;

    invoke-direct {v0, p2, p3}, Lcom/jato/adb/PortDiscovery$Found;-><init>(Landroid/net/nsd/NsdServiceInfo;Z)V

    .line 66
    iget-object p2, p0, Lcom/jato/adb/PortDiscovery$1;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {p2}, Lcom/jato/adb/PortDiscovery;->access$4(Lcom/jato/adb/PortDiscovery;)Ljava/util/HashSet;

    move-result-object p2

    iget-object p3, v0, Lcom/jato/adb/PortDiscovery$Found;->key:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_32

    iget-object p2, p0, Lcom/jato/adb/PortDiscovery$1;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {p2}, Lcom/jato/adb/PortDiscovery;->access$5(Lcom/jato/adb/PortDiscovery;)Ljava/util/ArrayDeque;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    iget-object p0, p0, Lcom/jato/adb/PortDiscovery$1;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {p0, p1}, Lcom/jato/adb/PortDiscovery;->access$6(Lcom/jato/adb/PortDiscovery;I)V

    :cond_32
    :goto_32
    return-void
.end method

.method synthetic lambda$2$com-jato-adb-PortDiscovery$1(ILandroid/net/nsd/NsdServiceInfo;Z)V
    .registers 5

    .line 71
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery$1;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {v0}, Lcom/jato/adb/PortDiscovery;->access$1(Lcom/jato/adb/PortDiscovery;)I

    move-result v0

    if-ne p1, v0, :cond_2a

    iget-object p1, p0, Lcom/jato/adb/PortDiscovery$1;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {p1}, Lcom/jato/adb/PortDiscovery;->access$2(Lcom/jato/adb/PortDiscovery;)Z

    move-result p1

    if-nez p1, :cond_11

    goto :goto_2a

    .line 72
    :cond_11
    new-instance p1, Lcom/jato/adb/PortDiscovery$Found;

    invoke-direct {p1, p2, p3}, Lcom/jato/adb/PortDiscovery$Found;-><init>(Landroid/net/nsd/NsdServiceInfo;Z)V

    iget-object p1, p1, Lcom/jato/adb/PortDiscovery$Found;->key:Ljava/lang/String;

    .line 73
    iget-object p2, p0, Lcom/jato/adb/PortDiscovery$1;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {p2}, Lcom/jato/adb/PortDiscovery;->access$4(Lcom/jato/adb/PortDiscovery;)Ljava/util/HashSet;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iget-object p0, p0, Lcom/jato/adb/PortDiscovery$1;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {p0}, Lcom/jato/adb/PortDiscovery;->access$3(Lcom/jato/adb/PortDiscovery;)Lcom/jato/adb/PortDiscovery$Listener;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/jato/adb/PortDiscovery$Listener;->lost(Ljava/lang/String;)V

    :cond_2a
    :goto_2a
    return-void
.end method

.method public onDiscoveryStarted(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public onDiscoveryStopped(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public onServiceFound(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 6

    .line 63
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery$1;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {v0}, Lcom/jato/adb/PortDiscovery;->access$0(Lcom/jato/adb/PortDiscovery;)Landroid/os/Handler;

    move-result-object v0

    iget v1, p0, Lcom/jato/adb/PortDiscovery$1;->val$token:I

    iget-boolean v2, p0, Lcom/jato/adb/PortDiscovery$1;->val$pairing:Z

    new-instance v3, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v1, p1, v2}, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda0;-><init>(Lcom/jato/adb/PortDiscovery$1;ILandroid/net/nsd/NsdServiceInfo;Z)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onServiceLost(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 6

    .line 70
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery$1;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {v0}, Lcom/jato/adb/PortDiscovery;->access$0(Lcom/jato/adb/PortDiscovery;)Landroid/os/Handler;

    move-result-object v0

    iget v1, p0, Lcom/jato/adb/PortDiscovery$1;->val$token:I

    iget-boolean v2, p0, Lcom/jato/adb/PortDiscovery$1;->val$pairing:Z

    new-instance v3, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, v1, p1, v2}, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda1;-><init>(Lcom/jato/adb/PortDiscovery$1;ILandroid/net/nsd/NsdServiceInfo;Z)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onStartDiscoveryFailed(Ljava/lang/String;I)V
    .registers 5

    .line 57
    iget-object p1, p0, Lcom/jato/adb/PortDiscovery$1;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {p1}, Lcom/jato/adb/PortDiscovery;->access$0(Lcom/jato/adb/PortDiscovery;)Landroid/os/Handler;

    move-result-object p1

    iget v0, p0, Lcom/jato/adb/PortDiscovery$1;->val$token:I

    new-instance v1, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, v0, p2}, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda2;-><init>(Lcom/jato/adb/PortDiscovery$1;II)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onStopDiscoveryFailed(Ljava/lang/String;I)V
    .registers 3

    return-void
.end method

###### Class com.jato.adb.PortDiscovery$1$$ExternalSyntheticLambda0 (com.jato.adb.PortDiscovery$1$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/PortDiscovery$1;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/net/nsd/NsdServiceInfo;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/PortDiscovery$1;ILandroid/net/nsd/NsdServiceInfo;Z)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda0;->f$0:Lcom/jato/adb/PortDiscovery$1;

    iput p2, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda0;->f$2:Landroid/net/nsd/NsdServiceInfo;

    iput-boolean p4, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda0;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda0;->f$0:Lcom/jato/adb/PortDiscovery$1;

    iget v1, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda0;->f$2:Landroid/net/nsd/NsdServiceInfo;

    iget-boolean p0, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda0;->f$3:Z

    invoke-virtual {v0, v1, v2, p0}, Lcom/jato/adb/PortDiscovery$1;->lambda$1$com-jato-adb-PortDiscovery$1(ILandroid/net/nsd/NsdServiceInfo;Z)V

    return-void
.end method

###### Class com.jato.adb.PortDiscovery$1$$ExternalSyntheticLambda1 (com.jato.adb.PortDiscovery$1$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/PortDiscovery$1;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/net/nsd/NsdServiceInfo;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/PortDiscovery$1;ILandroid/net/nsd/NsdServiceInfo;Z)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda1;->f$0:Lcom/jato/adb/PortDiscovery$1;

    iput p2, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda1;->f$1:I

    iput-object p3, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda1;->f$2:Landroid/net/nsd/NsdServiceInfo;

    iput-boolean p4, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda1;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda1;->f$0:Lcom/jato/adb/PortDiscovery$1;

    iget v1, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda1;->f$1:I

    iget-object v2, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda1;->f$2:Landroid/net/nsd/NsdServiceInfo;

    iget-boolean p0, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda1;->f$3:Z

    invoke-virtual {v0, v1, v2, p0}, Lcom/jato/adb/PortDiscovery$1;->lambda$2$com-jato-adb-PortDiscovery$1(ILandroid/net/nsd/NsdServiceInfo;Z)V

    return-void
.end method

###### Class com.jato.adb.PortDiscovery$1$$ExternalSyntheticLambda2 (com.jato.adb.PortDiscovery$1$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/PortDiscovery$1;

.field public final synthetic f$1:I

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/PortDiscovery$1;II)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda2;->f$0:Lcom/jato/adb/PortDiscovery$1;

    iput p2, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda2;->f$1:I

    iput p3, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda2;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda2;->f$0:Lcom/jato/adb/PortDiscovery$1;

    iget v1, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda2;->f$1:I

    iget p0, p0, Lcom/jato/adb/PortDiscovery$1$$ExternalSyntheticLambda2;->f$2:I

    invoke-virtual {v0, v1, p0}, Lcom/jato/adb/PortDiscovery$1;->lambda$0$com-jato-adb-PortDiscovery$1(II)V

    return-void
.end method

###### Class com.jato.adb.PortDiscovery.AnonymousClass2 (com.jato.adb.PortDiscovery$2)
.class Lcom/jato/adb/PortDiscovery$2;
.super Ljava/lang/Object;
.source "PortDiscovery.java"

# interfaces
.implements Landroid/net/nsd/NsdManager$ResolveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jato/adb/PortDiscovery;->resolveNext(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jato/adb/PortDiscovery;

.field private final synthetic val$found:Lcom/jato/adb/PortDiscovery$Found;

.field private final synthetic val$ticket:I

.field private final synthetic val$token:I


# direct methods
.method constructor <init>(Lcom/jato/adb/PortDiscovery;Lcom/jato/adb/PortDiscovery$Found;II)V
    .registers 5

    .line 88
    iput-object p1, p0, Lcom/jato/adb/PortDiscovery$2;->this$0:Lcom/jato/adb/PortDiscovery;

    iput-object p2, p0, Lcom/jato/adb/PortDiscovery$2;->val$found:Lcom/jato/adb/PortDiscovery$Found;

    iput p3, p0, Lcom/jato/adb/PortDiscovery$2;->val$token:I

    iput p4, p0, Lcom/jato/adb/PortDiscovery$2;->val$ticket:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$0$com-jato-adb-PortDiscovery$2(Lcom/jato/adb/PortDiscovery$Found;II)V
    .registers 4

    .line 90
    iget-object p0, p0, Lcom/jato/adb/PortDiscovery$2;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {p0, p1, p2, p3}, Lcom/jato/adb/PortDiscovery;->access$7(Lcom/jato/adb/PortDiscovery;Lcom/jato/adb/PortDiscovery$Found;II)V

    return-void
.end method

.method synthetic lambda$1$com-jato-adb-PortDiscovery$2(IILcom/jato/adb/PortDiscovery$Found;Landroid/net/nsd/NsdServiceInfo;)V
    .registers 7

    .line 94
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery$2;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {v0}, Lcom/jato/adb/PortDiscovery;->access$1(Lcom/jato/adb/PortDiscovery;)I

    move-result v0

    if-ne p1, v0, :cond_58

    iget-object v0, p0, Lcom/jato/adb/PortDiscovery$2;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {v0}, Lcom/jato/adb/PortDiscovery;->access$8(Lcom/jato/adb/PortDiscovery;)I

    move-result v0

    if-ne p2, v0, :cond_58

    iget-object p2, p0, Lcom/jato/adb/PortDiscovery$2;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {p2}, Lcom/jato/adb/PortDiscovery;->access$2(Lcom/jato/adb/PortDiscovery;)Z

    move-result p2

    if-nez p2, :cond_19

    goto :goto_58

    .line 95
    :cond_19
    iget-object p2, p0, Lcom/jato/adb/PortDiscovery$2;->this$0:Lcom/jato/adb/PortDiscovery;

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/jato/adb/PortDiscovery;->access$9(Lcom/jato/adb/PortDiscovery;Landroid/net/nsd/NsdManager$ResolveListener;)V

    .line 96
    iget-object p2, p0, Lcom/jato/adb/PortDiscovery$2;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {p2}, Lcom/jato/adb/PortDiscovery;->access$4(Lcom/jato/adb/PortDiscovery;)Ljava/util/HashSet;

    move-result-object p2

    iget-object v0, p3, Lcom/jato/adb/PortDiscovery$Found;->key:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_53

    invoke-virtual {p4}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result p2

    if-lez p2, :cond_53

    invoke-virtual {p4}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result p2

    const v0, 0xffff

    if-gt p2, v0, :cond_53

    .line 97
    invoke-static {p4}, Lcom/jato/adb/PortDiscovery;->access$10(Landroid/net/nsd/NsdServiceInfo;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_53

    .line 98
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery$2;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {v0}, Lcom/jato/adb/PortDiscovery;->access$3(Lcom/jato/adb/PortDiscovery;)Lcom/jato/adb/PortDiscovery$Listener;

    move-result-object v0

    iget-boolean v1, p3, Lcom/jato/adb/PortDiscovery$Found;->pairing:Z

    iget-object p3, p3, Lcom/jato/adb/PortDiscovery$Found;->key:Ljava/lang/String;

    invoke-virtual {p4}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result p4

    invoke-interface {v0, v1, p3, p2, p4}, Lcom/jato/adb/PortDiscovery$Listener;->found(ZLjava/lang/String;Ljava/lang/String;I)V

    .line 100
    :cond_53
    iget-object p0, p0, Lcom/jato/adb/PortDiscovery$2;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {p0, p1}, Lcom/jato/adb/PortDiscovery;->access$6(Lcom/jato/adb/PortDiscovery;I)V

    :cond_58
    :goto_58
    return-void
.end method

.method public onResolveFailed(Landroid/net/nsd/NsdServiceInfo;I)V
    .registers 6

    .line 90
    iget-object p1, p0, Lcom/jato/adb/PortDiscovery$2;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {p1}, Lcom/jato/adb/PortDiscovery;->access$0(Lcom/jato/adb/PortDiscovery;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/jato/adb/PortDiscovery$2;->val$found:Lcom/jato/adb/PortDiscovery$Found;

    iget v0, p0, Lcom/jato/adb/PortDiscovery$2;->val$token:I

    iget v1, p0, Lcom/jato/adb/PortDiscovery$2;->val$ticket:I

    new-instance v2, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p2, v0, v1}, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda1;-><init>(Lcom/jato/adb/PortDiscovery$2;Lcom/jato/adb/PortDiscovery$Found;II)V

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onServiceResolved(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 10

    .line 93
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery$2;->this$0:Lcom/jato/adb/PortDiscovery;

    invoke-static {v0}, Lcom/jato/adb/PortDiscovery;->access$0(Lcom/jato/adb/PortDiscovery;)Landroid/os/Handler;

    move-result-object v0

    iget v3, p0, Lcom/jato/adb/PortDiscovery$2;->val$token:I

    iget v4, p0, Lcom/jato/adb/PortDiscovery$2;->val$ticket:I

    iget-object v5, p0, Lcom/jato/adb/PortDiscovery$2;->val$found:Lcom/jato/adb/PortDiscovery$Found;

    new-instance v7, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda0;

    move-object v1, v7

    move-object v2, p0

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda0;-><init>(Lcom/jato/adb/PortDiscovery$2;IILcom/jato/adb/PortDiscovery$Found;Landroid/net/nsd/NsdServiceInfo;)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class com.jato.adb.PortDiscovery$2$$ExternalSyntheticLambda0 (com.jato.adb.PortDiscovery$2$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/PortDiscovery$2;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Lcom/jato/adb/PortDiscovery$Found;

.field public final synthetic f$4:Landroid/net/nsd/NsdServiceInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/PortDiscovery$2;IILcom/jato/adb/PortDiscovery$Found;Landroid/net/nsd/NsdServiceInfo;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda0;->f$0:Lcom/jato/adb/PortDiscovery$2;

    iput p2, p0, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda0;->f$1:I

    iput p3, p0, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda0;->f$2:I

    iput-object p4, p0, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda0;->f$3:Lcom/jato/adb/PortDiscovery$Found;

    iput-object p5, p0, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda0;->f$4:Landroid/net/nsd/NsdServiceInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda0;->f$0:Lcom/jato/adb/PortDiscovery$2;

    iget v1, p0, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda0;->f$1:I

    iget v2, p0, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda0;->f$2:I

    iget-object v3, p0, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda0;->f$3:Lcom/jato/adb/PortDiscovery$Found;

    iget-object p0, p0, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda0;->f$4:Landroid/net/nsd/NsdServiceInfo;

    invoke-virtual {v0, v1, v2, v3, p0}, Lcom/jato/adb/PortDiscovery$2;->lambda$1$com-jato-adb-PortDiscovery$2(IILcom/jato/adb/PortDiscovery$Found;Landroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method

###### Class com.jato.adb.PortDiscovery$2$$ExternalSyntheticLambda1 (com.jato.adb.PortDiscovery$2$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/PortDiscovery$2;

.field public final synthetic f$1:Lcom/jato/adb/PortDiscovery$Found;

.field public final synthetic f$2:I

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/PortDiscovery$2;Lcom/jato/adb/PortDiscovery$Found;II)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda1;->f$0:Lcom/jato/adb/PortDiscovery$2;

    iput-object p2, p0, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda1;->f$1:Lcom/jato/adb/PortDiscovery$Found;

    iput p3, p0, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda1;->f$2:I

    iput p4, p0, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda1;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda1;->f$0:Lcom/jato/adb/PortDiscovery$2;

    iget-object v1, p0, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda1;->f$1:Lcom/jato/adb/PortDiscovery$Found;

    iget v2, p0, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda1;->f$2:I

    iget p0, p0, Lcom/jato/adb/PortDiscovery$2$$ExternalSyntheticLambda1;->f$3:I

    invoke-virtual {v0, v1, v2, p0}, Lcom/jato/adb/PortDiscovery$2;->lambda$0$com-jato-adb-PortDiscovery$2(Lcom/jato/adb/PortDiscovery$Found;II)V

    return-void
.end method

###### Class com.jato.adb.PortDiscovery.Found (com.jato.adb.PortDiscovery$Found)
.class final Lcom/jato/adb/PortDiscovery$Found;
.super Ljava/lang/Object;
.source "PortDiscovery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jato/adb/PortDiscovery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Found"
.end annotation


# instance fields
.field attempts:I

.field final info:Landroid/net/nsd/NsdServiceInfo;

.field final key:Ljava/lang/String;

.field final pairing:Z


# direct methods
.method constructor <init>(Landroid/net/nsd/NsdServiceInfo;Z)V
    .registers 4

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/jato/adb/PortDiscovery$Found;->info:Landroid/net/nsd/NsdServiceInfo;

    iput-boolean p2, p0, Lcom/jato/adb/PortDiscovery$Found;->pairing:Z

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    if-eqz p2, :cond_e

    const-string p2, "pair:"

    goto :goto_10

    :cond_e
    const-string p2, "connect:"

    :goto_10
    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/jato/adb/PortDiscovery$Found;->key:Ljava/lang/String;

    return-void
.end method

###### Class com.jato.adb.PortDiscovery.Listener (com.jato.adb.PortDiscovery$Listener)
.class interface abstract Lcom/jato/adb/PortDiscovery$Listener;
.super Ljava/lang/Object;
.source "PortDiscovery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jato/adb/PortDiscovery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Listener"
.end annotation


# virtual methods
.method public abstract found(ZLjava/lang/String;Ljava/lang/String;I)V
.end method

.method public abstract lost(Ljava/lang/String;)V
.end method

.method public abstract problem(Ljava/lang/String;)V
.end method

###### Class com.jato.adb.PortDiscovery$$ExternalSyntheticLambda0 (com.jato.adb.PortDiscovery$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/PortDiscovery;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/jato/adb/PortDiscovery$Found;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/PortDiscovery;ILcom/jato/adb/PortDiscovery$Found;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda0;->f$0:Lcom/jato/adb/PortDiscovery;

    iput p2, p0, Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda0;->f$2:Lcom/jato/adb/PortDiscovery$Found;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda0;->f$0:Lcom/jato/adb/PortDiscovery;

    iget v1, p0, Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda0;->f$1:I

    iget-object p0, p0, Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda0;->f$2:Lcom/jato/adb/PortDiscovery$Found;

    invoke-virtual {v0, v1, p0}, Lcom/jato/adb/PortDiscovery;->lambda$1$com-jato-adb-PortDiscovery(ILcom/jato/adb/PortDiscovery$Found;)V

    return-void
.end method

###### Class com.jato.adb.PortDiscovery$$ExternalSyntheticLambda1 (com.jato.adb.PortDiscovery$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jato/adb/PortDiscovery;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/net/nsd/NsdManager$ResolveListener;

.field public final synthetic f$4:Lcom/jato/adb/PortDiscovery$Found;


# direct methods
.method public synthetic constructor <init>(Lcom/jato/adb/PortDiscovery;IILandroid/net/nsd/NsdManager$ResolveListener;Lcom/jato/adb/PortDiscovery$Found;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda1;->f$0:Lcom/jato/adb/PortDiscovery;

    iput p2, p0, Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda1;->f$1:I

    iput p3, p0, Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda1;->f$2:I

    iput-object p4, p0, Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda1;->f$3:Landroid/net/nsd/NsdManager$ResolveListener;

    iput-object p5, p0, Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda1;->f$4:Lcom/jato/adb/PortDiscovery$Found;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda1;->f$0:Lcom/jato/adb/PortDiscovery;

    iget v1, p0, Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda1;->f$1:I

    iget v2, p0, Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda1;->f$2:I

    iget-object v3, p0, Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda1;->f$3:Landroid/net/nsd/NsdManager$ResolveListener;

    iget-object p0, p0, Lcom/jato/adb/PortDiscovery$$ExternalSyntheticLambda1;->f$4:Lcom/jato/adb/PortDiscovery$Found;

    invoke-virtual {v0, v1, v2, v3, p0}, Lcom/jato/adb/PortDiscovery;->lambda$0$com-jato-adb-PortDiscovery(IILandroid/net/nsd/NsdManager$ResolveListener;Lcom/jato/adb/PortDiscovery$Found;)V

    return-void
.end method
