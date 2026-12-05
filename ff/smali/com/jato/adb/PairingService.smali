###### Class com.jato.adb.PairingService (com.jato.adb.PairingService)
.class public final Lcom/jato/adb/PairingService;
.super Landroid/app/Service;
.source "PairingService.java"

# interfaces
.implements Lcom/jato/adb/AdbSession$Listener;


# static fields
.field private static final CHANNEL:Ljava/lang/String; = "jato_adb_pairing_v3"

.field private static final CODE:Ljava/lang/String; = "pairing_code"

.field private static final NOTIFICATION:I = 0x17d6

.field private static final REPLY:Ljava/lang/String; = "com.jato.adb.PAIR_CODE"

.field private static final STOP:Ljava/lang/String; = "com.jato.adb.STOP_SESSION"

.field static running:Z


# instance fields
.field private foregroundReady:Z

.field private final main:Landroid/os/Handler;

.field private notifications:Landroid/app/NotificationManager;

.field private session:Lcom/jato/adb/AdbSession;

.field private final timeout:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 22
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 29
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/jato/adb/PairingService;->main:Landroid/os/Handler;

    .line 122
    new-instance v0, Lcom/jato/adb/PairingService$1;

    invoke-direct {v0, p0}, Lcom/jato/adb/PairingService$1;-><init>(Lcom/jato/adb/PairingService;)V

    iput-object v0, p0, Lcom/jato/adb/PairingService;->timeout:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$0(Lcom/jato/adb/PairingService;)Lcom/jato/adb/AdbSession;
    .registers 1

    .line 30
    iget-object p0, p0, Lcom/jato/adb/PairingService;->session:Lcom/jato/adb/AdbSession;

    return-object p0
.end method

.method static synthetic access$1(Lcom/jato/adb/PairingService;)Landroid/os/Handler;
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/jato/adb/PairingService;->main:Landroid/os/Handler;

    return-object p0
.end method

.method private notification()Landroid/app/Notification;
    .registers 10

    .line 85
    invoke-static {p0}, Lcom/jato/adb/JatoBlocks;->notificationIntent(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x24000000

    .line 86
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/16 v1, 0x17d4

    const/high16 v2, 0xc000000

    .line 87
    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 89
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lcom/jato/adb/PairingService;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v4, "com.jato.adb.STOP_SESSION"

    invoke-virtual {v1, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const/16 v4, 0x17d5

    .line 88
    invoke-static {p0, v4, v1, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 91
    iget-object v2, p0, Lcom/jato/adb/PairingService;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {v2}, Lcom/jato/adb/AdbSession;->detail()Ljava/lang/String;

    move-result-object v2

    .line 92
    iget-object v4, p0, Lcom/jato/adb/PairingService;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {v4}, Lcom/jato/adb/AdbSession;->acceptsCode()Z

    move-result v4

    if-eqz v4, :cond_3e

    iget-object v4, p0, Lcom/jato/adb/PairingService;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {v4}, Lcom/jato/adb/AdbSession;->state()Lcom/jato/adb/AdbSession$State;

    move-result-object v4

    sget-object v5, Lcom/jato/adb/AdbSession$State;->ERROR:Lcom/jato/adb/AdbSession$State;

    if-eq v4, v5, :cond_3e

    .line 93
    const-string v2, "Abra o c\u00f3digo no Android e toque em DIGITAR C\u00d3DIGO abaixo."

    .line 94
    :cond_3e
    new-instance v4, Landroid/app/Notification$Builder;

    const-string v5, "jato_adb_pairing_v3"

    invoke-direct {v4, p0, v5}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v5, 0x108002f

    .line 95
    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 96
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "JATOADB"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/jato/adb/PairingService;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {v6}, Lcom/jato/adb/AdbSession;->title()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 97
    invoke-virtual {v4, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v4

    new-instance v5, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v5}, Landroid/app/Notification$BigTextStyle;-><init>()V

    invoke-virtual {v5, v2}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v2

    const/16 v4, 0x2a

    const/16 v5, 0x3f

    const/16 v6, 0xea

    .line 98
    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v2, 0x1

    .line 99
    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 100
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object v0

    const-string v5, "service"

    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 101
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1f

    if-lt v5, v6, :cond_a8

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setForegroundServiceBehavior(I)Landroid/app/Notification$Builder;

    .line 102
    :cond_a8
    iget-object v5, p0, Lcom/jato/adb/PairingService;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {v5}, Lcom/jato/adb/AdbSession;->acceptsCode()Z

    move-result v5

    if-eqz v5, :cond_fe

    .line 103
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v5, v6, :cond_b7

    const/high16 v5, 0x2000000

    goto :goto_b8

    :cond_b7
    move v5, v4

    .line 105
    :goto_b8
    new-instance v6, Landroid/content/Intent;

    invoke-direct {v6, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "com.jato.adb.PAIR_CODE"

    invoke-virtual {v6, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    const/high16 v6, 0x8000000

    or-int/2addr v5, v6

    const/16 v6, 0x17d6

    .line 104
    invoke-static {p0, v6, v3, v5}, Landroid/app/PendingIntent;->getForegroundService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 106
    new-instance v5, Landroid/app/RemoteInput$Builder;

    const-string v6, "pairing_code"

    invoke-direct {v5, v6}, Landroid/app/RemoteInput$Builder;-><init>(Ljava/lang/String;)V

    const-string v6, "C\u00f3digo de 6 d\u00edgitos"

    invoke-virtual {v5, v6}, Landroid/app/RemoteInput$Builder;->setLabel(Ljava/lang/CharSequence;)Landroid/app/RemoteInput$Builder;

    move-result-object v5

    .line 107
    invoke-virtual {v5, v2}, Landroid/app/RemoteInput$Builder;->setAllowFreeFormInput(Z)Landroid/app/RemoteInput$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/RemoteInput$Builder;->build()Landroid/app/RemoteInput;

    move-result-object v5

    .line 108
    new-instance v6, Landroid/app/Notification$Action$Builder;

    const v7, 0x108003e

    const-string v8, "DIGITAR C\u00d3DIGO"

    invoke-direct {v6, v7, v8, v3}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 109
    invoke-virtual {v6, v5}, Landroid/app/Notification$Action$Builder;->addRemoteInput(Landroid/app/RemoteInput;)Landroid/app/Notification$Action$Builder;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/app/Notification$Action$Builder;->setAllowGeneratedReplies(Z)Landroid/app/Notification$Action$Builder;

    move-result-object v3

    .line 110
    invoke-virtual {v3, v2}, Landroid/app/Notification$Action$Builder;->setSemanticAction(I)Landroid/app/Notification$Action$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v2

    .line 108
    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 112
    :cond_fe
    new-instance v2, Landroid/app/Notification$Action$Builder;

    .line 113
    iget-object p0, p0, Lcom/jato/adb/PairingService;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {p0}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result p0

    if-eqz p0, :cond_10b

    const-string p0, "DESCONECTAR"

    goto :goto_10d

    :cond_10b
    const-string p0, "CANCELAR"

    :goto_10d
    const v3, 0x1080038

    invoke-direct {v2, v3, p0, v1}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p0

    .line 112
    invoke-virtual {v0, p0}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 114
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method static notificationsAllowed(Landroid/content/Context;)Z
    .registers 5

    .line 43
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 44
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    const/4 v3, 0x0

    if-lt v1, v2, :cond_18

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_18

    return v3

    :cond_18
    if-eqz v0, :cond_32

    .line 46
    invoke-virtual {v0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result p0

    if-nez p0, :cond_21

    goto :goto_32

    .line 47
    :cond_21
    const-string p0, "jato_adb_pairing_v3"

    invoke-virtual {v0, p0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object p0

    if-eqz p0, :cond_30

    .line 48
    invoke-virtual {p0}, Landroid/app/NotificationChannel;->getImportance()I

    move-result p0

    if-nez p0, :cond_30

    return v3

    :cond_30
    const/4 p0, 0x1

    return p0

    :cond_32
    :goto_32
    return v3
.end method

.method private scheduleTimeout()V
    .registers 4

    .line 129
    iget-object v0, p0, Lcom/jato/adb/PairingService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/jato/adb/PairingService;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 130
    iget-object v0, p0, Lcom/jato/adb/PairingService;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {v0}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, p0, Lcom/jato/adb/PairingService;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/jato/adb/PairingService;->timeout:Ljava/lang/Runnable;

    const-wide/32 v1, 0x2bf20

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_19
    return-void
.end method

.method static start(Landroid/content/Context;)Z
    .registers 3

    .line 36
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/jato/adb/PairingService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_a
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_a} :catch_c

    const/4 p0, 0x1

    return p0

    .line 39
    :catch_c
    invoke-static {p0}, Lcom/jato/adb/AdbSession;->get(Landroid/content/Context;)Lcom/jato/adb/AdbSession;

    move-result-object p0

    invoke-virtual {p0}, Lcom/jato/adb/AdbSession;->serviceUnavailable()V

    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public changed(Lcom/jato/adb/AdbSession;)V
    .registers 5

    .line 117
    iget-boolean v0, p0, Lcom/jato/adb/PairingService;->foregroundReady:Z

    if-nez v0, :cond_5

    return-void

    .line 118
    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/jato/adb/PairingService;->notifications:Landroid/app/NotificationManager;

    invoke-direct {p0}, Lcom/jato/adb/PairingService;->notification()Landroid/app/Notification;

    move-result-object v1

    const/16 v2, 0x17d6

    invoke-virtual {v0, v2, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_10
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_10} :catch_11

    goto :goto_14

    .line 119
    :catch_11
    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->serviceUnavailable()V

    .line 120
    :goto_14
    invoke-direct {p0}, Lcom/jato/adb/PairingService;->scheduleTimeout()V

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    const/4 p0, 0x0

    return-object p0
.end method

.method public onCreate()V
    .registers 5

    .line 51
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 52
    invoke-static {p0}, Lcom/jato/adb/AdbSession;->get(Landroid/content/Context;)Lcom/jato/adb/AdbSession;

    move-result-object v0

    iput-object v0, p0, Lcom/jato/adb/PairingService;->session:Lcom/jato/adb/AdbSession;

    .line 53
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/jato/adb/PairingService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    iput-object v0, p0, Lcom/jato/adb/PairingService;->notifications:Landroid/app/NotificationManager;

    .line 54
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "Pareamento e conex\u00e3o"

    const/4 v2, 0x4

    const-string v3, "jato_adb_pairing_v3"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 55
    const-string v1, "Digite o c\u00f3digo do Android sem fechar a janela de pareamento."

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 56
    invoke-virtual {v0, v1, v1}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 57
    iget-object v1, p0, Lcom/jato/adb/PairingService;->notifications:Landroid/app/NotificationManager;

    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 59
    :try_start_2f
    invoke-direct {p0}, Lcom/jato/adb/PairingService;->notification()Landroid/app/Notification;

    move-result-object v0

    .line 60
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    const/16 v3, 0x17d6

    if-lt v1, v2, :cond_41

    const/high16 v1, 0x40000000    # 2.0f

    .line 61
    invoke-virtual {p0, v3, v0, v1}, Lcom/jato/adb/PairingService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_44

    .line 62
    :cond_41
    invoke-virtual {p0, v3, v0}, Lcom/jato/adb/PairingService;->startForeground(ILandroid/app/Notification;)V

    :goto_44
    const/4 v0, 0x1

    .line 63
    iput-boolean v0, p0, Lcom/jato/adb/PairingService;->foregroundReady:Z

    sput-boolean v0, Lcom/jato/adb/PairingService;->running:Z

    .line 64
    iget-object v0, p0, Lcom/jato/adb/PairingService;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {v0, p0}, Lcom/jato/adb/AdbSession;->addListener(Lcom/jato/adb/AdbSession$Listener;)V
    :try_end_4e
    .catch Ljava/lang/RuntimeException; {:try_start_2f .. :try_end_4e} :catch_4f

    goto :goto_57

    .line 66
    :catch_4f
    iget-object v0, p0, Lcom/jato/adb/PairingService;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {v0}, Lcom/jato/adb/AdbSession;->serviceUnavailable()V

    invoke-virtual {p0}, Lcom/jato/adb/PairingService;->stopSelf()V

    :goto_57
    return-void
.end method

.method public onDestroy()V
    .registers 3

    const/4 v0, 0x0

    .line 133
    sput-boolean v0, Lcom/jato/adb/PairingService;->running:Z

    iput-boolean v0, p0, Lcom/jato/adb/PairingService;->foregroundReady:Z

    .line 134
    iget-object v0, p0, Lcom/jato/adb/PairingService;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 135
    iget-object v0, p0, Lcom/jato/adb/PairingService;->session:Lcom/jato/adb/AdbSession;

    if-eqz v0, :cond_17

    invoke-virtual {v0, p0}, Lcom/jato/adb/AdbSession;->removeListener(Lcom/jato/adb/AdbSession$Listener;)V

    iget-object v0, p0, Lcom/jato/adb/PairingService;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {v0}, Lcom/jato/adb/AdbSession;->disconnect()V

    :cond_17
    const/4 v0, 0x1

    .line 136
    invoke-virtual {p0, v0}, Lcom/jato/adb/PairingService;->stopForeground(I)V

    .line 137
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 7

    .line 70
    iget-boolean p2, p0, Lcom/jato/adb/PairingService;->foregroundReady:Z

    const/4 p3, 0x2

    if-nez p2, :cond_9

    invoke-virtual {p0}, Lcom/jato/adb/PairingService;->stopSelf()V

    return p3

    :cond_9
    if-eqz p1, :cond_20

    .line 71
    const-string p2, "com.jato.adb.STOP_SESSION"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_20

    .line 72
    iget-object p1, p0, Lcom/jato/adb/PairingService;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->disconnect()V

    invoke-virtual {p0}, Lcom/jato/adb/PairingService;->stopSelf()V

    return p3

    :cond_20
    if-eqz p1, :cond_52

    .line 74
    const-string p2, "com.jato.adb.PAIR_CODE"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_52

    .line 75
    invoke-static {p1}, Landroid/app/RemoteInput;->getResultsFromIntent(Landroid/content/Intent;)Landroid/os/Bundle;

    move-result-object p2

    const/4 v0, 0x0

    if-nez p2, :cond_37

    move-object v1, v0

    goto :goto_3d

    .line 76
    :cond_37
    const-string v1, "pairing_code"

    invoke-virtual {p2, v1}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 77
    :goto_3d
    iget-object v2, p0, Lcom/jato/adb/PairingService;->session:Lcom/jato/adb/AdbSession;

    if-nez v1, :cond_43

    move-object v1, v0

    goto :goto_47

    :cond_43
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_47
    invoke-virtual {v2, v1}, Lcom/jato/adb/AdbSession;->submit(Ljava/lang/String;)V

    .line 78
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    if-eqz p2, :cond_52

    .line 79
    invoke-virtual {p2}, Landroid/os/Bundle;->clear()V

    .line 81
    :cond_52
    invoke-direct {p0}, Lcom/jato/adb/PairingService;->scheduleTimeout()V

    return p3
.end method

###### Class com.jato.adb.PairingService.AnonymousClass1 (com.jato.adb.PairingService$1)
.class Lcom/jato/adb/PairingService$1;
.super Ljava/lang/Object;
.source "PairingService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jato/adb/PairingService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jato/adb/PairingService;


# direct methods
.method constructor <init>(Lcom/jato/adb/PairingService;)V
    .registers 2

    .line 122
    iput-object p1, p0, Lcom/jato/adb/PairingService$1;->this$0:Lcom/jato/adb/PairingService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 124
    iget-object v0, p0, Lcom/jato/adb/PairingService$1;->this$0:Lcom/jato/adb/PairingService;

    invoke-static {v0}, Lcom/jato/adb/PairingService;->access$0(Lcom/jato/adb/PairingService;)Lcom/jato/adb/AdbSession;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/jato/adb/PairingService$1;->this$0:Lcom/jato/adb/PairingService;

    invoke-static {v0}, Lcom/jato/adb/PairingService;->access$0(Lcom/jato/adb/PairingService;)Lcom/jato/adb/AdbSession;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jato/adb/AdbSession;->busy()Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/jato/adb/PairingService$1;->this$0:Lcom/jato/adb/PairingService;

    invoke-static {v0}, Lcom/jato/adb/PairingService;->access$0(Lcom/jato/adb/PairingService;)Lcom/jato/adb/AdbSession;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jato/adb/AdbSession;->disconnect()V

    iget-object p0, p0, Lcom/jato/adb/PairingService$1;->this$0:Lcom/jato/adb/PairingService;

    invoke-virtual {p0}, Lcom/jato/adb/PairingService;->stopSelf()V

    goto :goto_3e

    .line 125
    :cond_27
    iget-object v0, p0, Lcom/jato/adb/PairingService$1;->this$0:Lcom/jato/adb/PairingService;

    invoke-static {v0}, Lcom/jato/adb/PairingService;->access$0(Lcom/jato/adb/PairingService;)Lcom/jato/adb/AdbSession;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result v0

    if-nez v0, :cond_3e

    iget-object v0, p0, Lcom/jato/adb/PairingService$1;->this$0:Lcom/jato/adb/PairingService;

    invoke-static {v0}, Lcom/jato/adb/PairingService;->access$1(Lcom/jato/adb/PairingService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x7530

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3e
    :goto_3e
    return-void
.end method
