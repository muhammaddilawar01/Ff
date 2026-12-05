###### Class com.jato.adb.JatoBlocks (com.jato.adb.JatoBlocks)
.class public final Lcom/jato/adb/JatoBlocks;
.super Ljava/lang/Object;
.source "JatoBlocks.java"


# static fields
.field static final TARGET:Ljava/lang/String; = "com.jato.adb.MENU_TARGET"

.field private static menuTarget:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static appFolder(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/storage/emulated/0/Android/data/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static applyAsset(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 47
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 48
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/jato/adb/JatoBlocks$$ExternalSyntheticLambda1;

    invoke-direct {v1, p2, p3, p0, p1}, Lcom/jato/adb/JatoBlocks$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static entry(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 4

    .line 32
    :try_start_0
    invoke-static {p0, p1}, Lcom/jato/adb/JatoBlocks;->resolveTarget(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 33
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3d

    .line 35
    sput-object p1, Lcom/jato/adb/JatoBlocks;->menuTarget:Ljava/lang/String;

    .line 36
    invoke-static {p0}, Lcom/jato/adb/JatoAdb;->isConnected(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 37
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    goto :goto_31

    .line 38
    :cond_24
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/jato/adb/JatoPairingActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.jato.adb.MENU_TARGET"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    :goto_31
    const/high16 v0, 0x4000000

    .line 39
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 40
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 41
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_5b

    .line 34
    :cond_3d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Escolha uma tela diferente da tela inicial."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_45} :catch_45

    :catch_45
    move-exception p1

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "N\u00e3o foi poss\u00edvel abrir a tela: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/jato/adb/JatoBlocks;->message(Landroid/content/Context;Ljava/lang/String;)V

    :goto_5b
    return-void
.end method

.method static synthetic lambda$0(Landroid/content/Context;)V
    .registers 3

    .line 23
    invoke-static {p0}, Lcom/jato/adb/JatoAdb;->isConnected(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_c

    const-string v0, "ADB j\u00e1 conectado."

    invoke-static {p0, v0}, Lcom/jato/adb/JatoBlocks;->message(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_c
    const/4 v0, 0x0

    .line 24
    sput-object v0, Lcom/jato/adb/JatoBlocks;->menuTarget:Ljava/lang/String;

    .line 25
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/jato/adb/JatoPairingActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {p0, v0}, Lcom/jato/adb/JatoBlocks;->start(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic lambda$1(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 50
    :try_start_0
    invoke-static {p0, p1}, Lcom/jato/adb/AssetTarget;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_4} :catch_d

    .line 52
    new-instance p1, Lcom/jato/adb/JatoBlocks$1;

    invoke-direct {p1, p2}, Lcom/jato/adb/JatoBlocks$1;-><init>(Landroid/content/Context;)V

    invoke-static {p2, p3, p0, p1}, Lcom/jato/adb/JatoAdb;->applyAsset(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/jato/adb/JatoAdb$AssetCallback;)V

    return-void

    :catch_d
    move-exception p0

    .line 51
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/jato/adb/JatoBlocks;->message(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static message(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x1

    .line 93
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static notificationIntent(Landroid/content/Context;)Landroid/content/Intent;
    .registers 3

    .line 67
    invoke-static {p0}, Lcom/jato/adb/JatoAdb;->isConnected(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 68
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/jato/adb/JatoPairingActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 69
    sget-object p0, Lcom/jato/adb/JatoBlocks;->menuTarget:Ljava/lang/String;

    if-eqz p0, :cond_16

    const-string v1, "com.jato.adb.MENU_TARGET"

    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_16
    return-object v0

    .line 72
    :cond_17
    sget-object v0, Lcom/jato/adb/JatoBlocks;->menuTarget:Ljava/lang/String;

    if-eqz v0, :cond_27

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    sget-object v1, Lcom/jato/adb/JatoBlocks;->menuTarget:Ljava/lang/String;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    return-object p0

    .line 73
    :cond_27
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-nez v0, :cond_3c

    .line 74
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/jato/adb/JatoPairingActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    :cond_3c
    return-object v0
.end method

.method public static openPairing(Landroid/content/Context;)V
    .registers 3

    .line 21
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 22
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/jato/adb/JatoBlocks$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/jato/adb/JatoBlocks$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static rememberTarget(Ljava/lang/String;)V
    .registers 1

    .line 17
    sput-object p0, Lcom/jato/adb/JatoBlocks;->menuTarget:Ljava/lang/String;

    return-void
.end method

.method static resolveTarget(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    if-nez p1, :cond_5

    .line 78
    const-string p1, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 79
    :goto_9
    const-string v0, ".java"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x5

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 80
    :cond_1c
    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_39

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_58

    :cond_39
    const/16 v2, 0x2e

    .line 81
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_58

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 82
    :cond_58
    :goto_58
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8b

    const-class v0, Lcom/jato/adb/JatoPairingActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8b

    .line 84
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    new-instance v2, Landroid/content/ComponentName;

    invoke-direct {v2, p0, p1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v2, v1}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    return-object p1

    .line 83
    :cond_8b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Informe o nome de uma Activity deste projeto, por exemplo MenuActivity."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static start(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    const/high16 v0, 0x14000000

    .line 89
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 90
    :try_start_5
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_8} :catch_9

    goto :goto_1f

    :catch_9
    move-exception p1

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Confira a configura\u00e7\u00e3o do Manifest: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/jato/adb/JatoBlocks;->message(Landroid/content/Context;Ljava/lang/String;)V

    :goto_1f
    return-void
.end method

###### Class com.jato.adb.JatoBlocks.AnonymousClass1 (com.jato.adb.JatoBlocks$1)
.class Lcom/jato/adb/JatoBlocks$1;
.super Ljava/lang/Object;
.source "JatoBlocks.java"

# interfaces
.implements Lcom/jato/adb/JatoAdb$AssetCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jato/adb/JatoBlocks;->applyAsset(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$app:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 52
    iput-object p1, p0, Lcom/jato/adb/JatoBlocks$1;->val$app:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .registers 2

    .line 56
    iget-object p0, p0, Lcom/jato/adb/JatoBlocks$1;->val$app:Landroid/content/Context;

    invoke-static {p0, p1}, Lcom/jato/adb/JatoBlocks;->message(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;JLjava/lang/String;)V
    .registers 6

    .line 54
    iget-object p0, p0, Lcom/jato/adb/JatoBlocks$1;->val$app:Landroid/content/Context;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "Arquivo aplicado e conferido ("

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " bytes): "

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/jato/adb/JatoBlocks;->message(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

###### Class com.jato.adb.JatoBlocks$$ExternalSyntheticLambda0 (com.jato.adb.JatoBlocks$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/jato/adb/JatoBlocks$$ExternalSyntheticLambda0;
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

    iput-object p1, p0, Lcom/jato/adb/JatoBlocks$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/jato/adb/JatoBlocks$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    invoke-static {p0}, Lcom/jato/adb/JatoBlocks;->lambda$0(Landroid/content/Context;)V

    return-void
.end method

###### Class com.jato.adb.JatoBlocks$$ExternalSyntheticLambda1 (com.jato.adb.JatoBlocks$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/jato/adb/JatoBlocks$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/content/Context;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/JatoBlocks$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/jato/adb/JatoBlocks$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/jato/adb/JatoBlocks$$ExternalSyntheticLambda1;->f$2:Landroid/content/Context;

    iput-object p4, p0, Lcom/jato/adb/JatoBlocks$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/jato/adb/JatoBlocks$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/jato/adb/JatoBlocks$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/jato/adb/JatoBlocks$$ExternalSyntheticLambda1;->f$2:Landroid/content/Context;

    iget-object p0, p0, Lcom/jato/adb/JatoBlocks$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    invoke-static {v0, v1, v2, p0}, Lcom/jato/adb/JatoBlocks;->lambda$1(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
