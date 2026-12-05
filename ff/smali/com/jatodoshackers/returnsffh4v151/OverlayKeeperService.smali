###### Class com.jatodoshackers.returnsffh4v151.OverlayKeeperService (com.jatodoshackers.returnsffh4v151.OverlayKeeperService)
.class public final Lcom/jatodoshackers/returnsffh4v151/OverlayKeeperService;
.super Landroid/app/Service;
.source "OverlayKeeperService.java"


# static fields
.field private static final CHANNEL_ID:Ljava/lang/String; = "ffh4x_overlay_v15"

.field private static final NOTIFICATION_ID:I = 0x5eb

.field private static volatile running:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 15
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method public static isRunning()Z
    .registers 1

    .prologue
    .line 20
    sget-boolean v0, Lcom/jatodoshackers/returnsffh4v151/OverlayKeeperService;->running:Z

    return v0
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3

    .prologue
    .line 76
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .registers 2

    .prologue
    .line 23
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 24
    const/4 v0, 0x1

    sput-boolean v0, Lcom/jatodoshackers/returnsffh4v151/OverlayKeeperService;->running:Z

    .line 25
    return-void
.end method

.method public onDestroy()V
    .registers 2

    .prologue
    .line 72
    const/4 v0, 0x0

    sput-boolean v0, Lcom/jatodoshackers/returnsffh4v151/OverlayKeeperService;->running:Z

    .line 73
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 74
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 13

    .prologue
    const/16 v8, 0x1a

    const/4 v2, 0x2

    const/4 v7, 0x0

    const/4 v1, 0x1

    .line 29
    :try_start_5
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/OverlayKeeperService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 30
    if-eqz v0, :cond_25

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v8, :cond_25

    .line 31
    new-instance v3, Landroid/app/NotificationChannel;

    .line 32
    const-string v4, "ffh4x_overlay_v15"

    const-string v5, "FFH4X \u2022 Menu flutuante"

    const/4 v6, 0x2

    .line 31
    invoke-direct {v3, v4, v5, v6}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 33
    const-string v4, "Menu flutuante mantido ativo enquanto o aplicativo est\u00e1 em segundo plano"

    invoke-virtual {v3, v4}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 34
    invoke-virtual {v0, v3}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 36
    :cond_25
    new-instance v3, Landroid/content/Intent;

    const-class v0, Lcom/jatodoshackers/returnsffh4v151/JatoAdbActivity;

    invoke-direct {v3, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 37
    const/high16 v0, 0x30000000

    invoke-virtual {v3, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 38
    const/high16 v0, 0x8000000

    .line 39
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x17

    if-lt v4, v5, :cond_3b

    const/high16 v0, 0xc000000

    .line 40
    :cond_3b
    const/4 v4, 0x0

    invoke-static {p0, v4, v3, v0}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 41
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v8, :cond_7b

    .line 42
    new-instance v0, Landroid/app/Notification$Builder;

    const-string v4, "ffh4x_overlay_v15"

    invoke-direct {v0, p0, v4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 45
    :goto_4b
    const v4, 0x108009b

    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 46
    const-string v4, "FFH4X PRO \u2022 Menu ativo"

    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 47
    const-string v4, "O menu flutuante continua ativo em segundo plano"

    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 48
    invoke-virtual {v0, v3}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 49
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 50
    const-string v3, "service"

    invoke-virtual {v0, v3}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 51
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 52
    const/16 v3, 0x5eb

    invoke-virtual {p0, v3, v0}, Lcom/jatodoshackers/returnsffh4v151/OverlayKeeperService;->startForeground(ILandroid/app/Notification;)V

    .line 53
    const/4 v0, 0x1

    sput-boolean v0, Lcom/jatodoshackers/returnsffh4v151/OverlayKeeperService;->running:Z

    move v0, v1

    .line 60
    :goto_7a
    return v0

    .line 43
    :cond_7b
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V
    :try_end_80
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_80} :catch_81

    goto :goto_4b

    .line 54
    :catch_81
    move-exception v0

    .line 55
    const-string v1, "FFH4X/OverlayService"

    const-string v3, "N\u00e3o foi poss\u00edvel manter o servi\u00e7o"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 56
    sput-boolean v7, Lcom/jatodoshackers/returnsffh4v151/OverlayKeeperService;->running:Z

    .line 57
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/OverlayKeeperService;->stopSelf()V

    move v0, v2

    .line 58
    goto :goto_7a
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .registers 4

    .prologue
    .line 67
    const-string v0, "FFH4X/OverlayService"

    const-string v1, "Activity removida dos recentes; mantendo o overlay ativo"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    invoke-super {p0, p1}, Landroid/app/Service;->onTaskRemoved(Landroid/content/Intent;)V

    .line 69
    return-void
.end method
