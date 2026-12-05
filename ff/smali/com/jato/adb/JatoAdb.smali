###### Class com.jato.adb.JatoAdb (com.jato.adb.JatoAdb)
.class public final Lcom/jato/adb/JatoAdb;
.super Ljava/lang/Object;
.source "JatoAdb.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jato/adb/JatoAdb$AssetCallback;,
        Lcom/jato/adb/JatoAdb$MenuGuard;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyAsset(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 21
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 22
    new-instance v0, Lcom/jato/adb/JatoAdb$1;

    invoke-direct {v0, p0}, Lcom/jato/adb/JatoAdb$1;-><init>(Landroid/content/Context;)V

    invoke-static {p0, p1, p2, v0}, Lcom/jato/adb/JatoAdb;->applyAsset(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/jato/adb/JatoAdb$AssetCallback;)V

    return-void
.end method

.method public static applyAsset(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/jato/adb/JatoAdb$AssetCallback;)V
    .registers 6

    if-eqz p3, :cond_18

    .line 31
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 32
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/jato/adb/JatoAdb$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/jato/adb/JatoAdb$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/jato/adb/JatoAdb$AssetCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 30
    :cond_18
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Callback ausente"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static disconnect(Landroid/content/Context;)V
    .registers 3

    .line 35
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 36
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/jato/adb/JatoAdb$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/jato/adb/JatoAdb$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static isConnected(Landroid/content/Context;)Z
    .registers 1

    .line 19
    invoke-static {p0}, Lcom/jato/adb/AdbSession;->get(Landroid/content/Context;)Lcom/jato/adb/AdbSession;

    move-result-object p0

    invoke-virtual {p0}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$0(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/jato/adb/JatoAdb$AssetCallback;)V
    .registers 4

    .line 32
    invoke-static {p0}, Lcom/jato/adb/AdbSession;->get(Landroid/content/Context;)Lcom/jato/adb/AdbSession;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/jato/adb/AdbSession;->applyAsset(Ljava/lang/String;Ljava/lang/String;Lcom/jato/adb/JatoAdb$AssetCallback;)V

    return-void
.end method

.method static synthetic lambda$1(Landroid/content/Context;)V
    .registers 3

    .line 37
    invoke-static {p0}, Lcom/jato/adb/AdbSession;->get(Landroid/content/Context;)Lcom/jato/adb/AdbSession;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jato/adb/AdbSession;->disconnect()V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/jato/adb/PairingService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    return-void
.end method

.method private static navigate(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 5

    .line 52
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_35

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_35

    .line 53
    :cond_d
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/high16 v0, 0x24000000

    .line 54
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 55
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_35
    :goto_35
    return-void
.end method

.method static openMenu(Landroid/app/Activity;)V
    .registers 2

    .line 47
    instance-of v0, p0, Lcom/jato/adb/JatoPairingActivity;

    if-eqz v0, :cond_a

    check-cast p0, Lcom/jato/adb/JatoPairingActivity;

    invoke-virtual {p0}, Lcom/jato/adb/JatoPairingActivity;->complete()V

    goto :goto_f

    .line 48
    :cond_a
    const-string v0, ".MenuActivity"

    invoke-static {p0, v0}, Lcom/jato/adb/JatoAdb;->navigate(Landroid/app/Activity;Ljava/lang/String;)V

    :goto_f
    return-void
.end method

.method static openProxy(Landroid/app/Activity;)V
    .registers 2

    .line 50
    const-string v0, ".MainActivity"

    invoke-static {p0, v0}, Lcom/jato/adb/JatoAdb;->navigate(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public static requireConnection(Landroid/app/Activity;)Z
    .registers 2

    .line 42
    invoke-static {p0}, Lcom/jato/adb/JatoAdb;->isConnected(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_b

    invoke-static {p0}, Lcom/jato/adb/JatoAdb;->openProxy(Landroid/app/Activity;)V

    const/4 p0, 0x0

    return p0

    .line 43
    :cond_b
    new-instance v0, Lcom/jato/adb/JatoAdb$MenuGuard;

    invoke-direct {v0, p0}, Lcom/jato/adb/JatoAdb$MenuGuard;-><init>(Landroid/app/Activity;)V

    const/4 p0, 0x1

    return p0
.end method

###### Class com.jato.adb.JatoAdb.AnonymousClass1 (com.jato.adb.JatoAdb$1)
.class Lcom/jato/adb/JatoAdb$1;
.super Ljava/lang/Object;
.source "JatoAdb.java"

# interfaces
.implements Lcom/jato/adb/JatoAdb$AssetCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jato/adb/JatoAdb;->applyAsset(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 22
    iput-object p1, p0, Lcom/jato/adb/JatoAdb$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .registers 3

    .line 26
    iget-object p0, p0, Lcom/jato/adb/JatoAdb$1;->val$context:Landroid/content/Context;

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;JLjava/lang/String;)V
    .registers 5

    .line 24
    iget-object p0, p0, Lcom/jato/adb/JatoAdb$1;->val$context:Landroid/content/Context;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Arquivo aplicado e conferido: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

###### Class com.jato.adb.JatoAdb.AssetCallback (com.jato.adb.JatoAdb$AssetCallback)
.class public interface abstract Lcom/jato/adb/JatoAdb$AssetCallback;
.super Ljava/lang/Object;
.source "JatoAdb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jato/adb/JatoAdb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "AssetCallback"
.end annotation


# virtual methods
.method public abstract onError(Ljava/lang/String;)V
.end method

.method public abstract onSuccess(Ljava/lang/String;JLjava/lang/String;)V
.end method

###### Class com.jato.adb.JatoAdb.MenuGuard (com.jato.adb.JatoAdb$MenuGuard)
.class final Lcom/jato/adb/JatoAdb$MenuGuard;
.super Ljava/lang/Object;
.source "JatoAdb.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;
.implements Lcom/jato/adb/AdbSession$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jato/adb/JatoAdb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MenuGuard"
.end annotation


# instance fields
.field private active:Z

.field private final activity:Landroid/app/Activity;

.field private final session:Lcom/jato/adb/AdbSession;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 3

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p1, p0, Lcom/jato/adb/JatoAdb$MenuGuard;->activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/jato/adb/AdbSession;->get(Landroid/content/Context;)Lcom/jato/adb/AdbSession;

    move-result-object v0

    iput-object v0, p0, Lcom/jato/adb/JatoAdb$MenuGuard;->session:Lcom/jato/adb/AdbSession;

    .line 63
    invoke-virtual {p1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 64
    invoke-virtual {v0, p0}, Lcom/jato/adb/AdbSession;->addListener(Lcom/jato/adb/AdbSession$Listener;)V

    return-void
.end method


# virtual methods
.method public changed(Lcom/jato/adb/AdbSession;)V
    .registers 3

    .line 66
    iget-boolean v0, p0, Lcom/jato/adb/JatoAdb$MenuGuard;->active:Z

    if-eqz v0, :cond_f

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result p1

    if-nez p1, :cond_f

    iget-object p0, p0, Lcom/jato/adb/JatoAdb$MenuGuard;->activity:Landroid/app/Activity;

    invoke-static {p0}, Lcom/jato/adb/JatoAdb;->openProxy(Landroid/app/Activity;)V

    :cond_f
    return-void
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 3

    .line 74
    iget-object v0, p0, Lcom/jato/adb/JatoAdb$MenuGuard;->activity:Landroid/app/Activity;

    if-eq p1, v0, :cond_5

    return-void

    .line 75
    :cond_5
    iget-object p1, p0, Lcom/jato/adb/JatoAdb$MenuGuard;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {p1, p0}, Lcom/jato/adb/AdbSession;->removeListener(Lcom/jato/adb/AdbSession$Listener;)V

    iget-object p1, p0, Lcom/jato/adb/JatoAdb$MenuGuard;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 3

    .line 72
    iget-object v0, p0, Lcom/jato/adb/JatoAdb$MenuGuard;->activity:Landroid/app/Activity;

    if-ne p1, v0, :cond_7

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/jato/adb/JatoAdb$MenuGuard;->active:Z

    :cond_7
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 3

    .line 68
    iget-object v0, p0, Lcom/jato/adb/JatoAdb$MenuGuard;->activity:Landroid/app/Activity;

    if-eq p1, v0, :cond_5

    return-void

    :cond_5
    const/4 p1, 0x1

    .line 69
    iput-boolean p1, p0, Lcom/jato/adb/JatoAdb$MenuGuard;->active:Z

    .line 70
    iget-object p1, p0, Lcom/jato/adb/JatoAdb$MenuGuard;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {p1}, Lcom/jato/adb/AdbSession;->connected()Z

    move-result p1

    if-nez p1, :cond_16

    iget-object p0, p0, Lcom/jato/adb/JatoAdb$MenuGuard;->activity:Landroid/app/Activity;

    invoke-static {p0}, Lcom/jato/adb/JatoAdb;->openProxy(Landroid/app/Activity;)V

    goto :goto_1b

    :cond_16
    iget-object p0, p0, Lcom/jato/adb/JatoAdb$MenuGuard;->session:Lcom/jato/adb/AdbSession;

    invoke-virtual {p0}, Lcom/jato/adb/AdbSession;->verify()V

    :goto_1b
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

###### Class com.jato.adb.JatoAdb$$ExternalSyntheticLambda0 (com.jato.adb.JatoAdb$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/jato/adb/JatoAdb$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/JatoAdb$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/jato/adb/JatoAdb$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    invoke-static {p0}, Lcom/jato/adb/JatoAdb;->lambda$1(Landroid/content/Context;)V

    return-void
.end method

###### Class com.jato.adb.JatoAdb$$ExternalSyntheticLambda1 (com.jato.adb.JatoAdb$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/jato/adb/JatoAdb$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Lcom/jato/adb/JatoAdb$AssetCallback;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/jato/adb/JatoAdb$AssetCallback;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/JatoAdb$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/jato/adb/JatoAdb$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/jato/adb/JatoAdb$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/jato/adb/JatoAdb$$ExternalSyntheticLambda1;->f$3:Lcom/jato/adb/JatoAdb$AssetCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/jato/adb/JatoAdb$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/jato/adb/JatoAdb$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/jato/adb/JatoAdb$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    iget-object p0, p0, Lcom/jato/adb/JatoAdb$$ExternalSyntheticLambda1;->f$3:Lcom/jato/adb/JatoAdb$AssetCallback;

    invoke-static {v0, v1, v2, p0}, Lcom/jato/adb/JatoAdb;->lambda$0(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/jato/adb/JatoAdb$AssetCallback;)V

    return-void
.end method
