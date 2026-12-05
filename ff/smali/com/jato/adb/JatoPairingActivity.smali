###### Class com.jato.adb.JatoPairingActivity (com.jato.adb.JatoPairingActivity)
.class public final Lcom/jato/adb/JatoPairingActivity;
.super Landroid/app/Activity;
.source "JatoPairingActivity.java"


# instance fields
.field private completed:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method complete()V
    .registers 4

    .line 26
    iget-boolean v0, p0, Lcom/jato/adb/JatoPairingActivity;->completed:Z

    if-nez v0, :cond_54

    invoke-virtual {p0}, Lcom/jato/adb/JatoPairingActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_54

    invoke-virtual {p0}, Lcom/jato/adb/JatoPairingActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_54

    :cond_11
    const/4 v0, 0x1

    .line 27
    iput-boolean v0, p0, Lcom/jato/adb/JatoPairingActivity;->completed:Z

    .line 28
    invoke-virtual {p0}, Lcom/jato/adb/JatoPairingActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.jato.adb.MENU_TARGET"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_51

    .line 31
    :try_start_20
    invoke-static {p0, v0}, Lcom/jato/adb/JatoBlocks;->resolveTarget(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 32
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v1, p0, v0}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jato/adb/JatoPairingActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_36} :catch_37

    goto :goto_51

    :catch_37
    move-exception v0

    const/4 v1, 0x0

    .line 34
    iput-boolean v1, p0, Lcom/jato/adb/JatoPairingActivity;->completed:Z

    .line 35
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Conectado, mas a tela n\u00e3o abriu: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/jato/adb/JatoBlocks;->message(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 39
    :cond_51
    :goto_51
    invoke-virtual {p0}, Lcom/jato/adb/JatoPairingActivity;->finish()V

    :cond_54
    :goto_54
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    const v0, 0x103022e

    .line 11
    invoke-virtual {p0, v0}, Lcom/jato/adb/JatoPairingActivity;->setTheme(I)V

    .line 12
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 13
    invoke-virtual {p0}, Lcom/jato/adb/JatoPairingActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "com.jato.adb.MENU_TARGET"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/jato/adb/JatoBlocks;->rememberTarget(Ljava/lang/String;)V

    .line 14
    invoke-static {p0}, Lcom/jato/adb/JatoAdbScreen;->open(Landroid/app/Activity;)V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 3

    .line 21
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    invoke-virtual {p0, p1}, Lcom/jato/adb/JatoPairingActivity;->setIntent(Landroid/content/Intent;)V

    .line 22
    const-string v0, "com.jato.adb.MENU_TARGET"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/jato/adb/JatoBlocks;->rememberTarget(Ljava/lang/String;)V

    .line 23
    invoke-static {p0}, Lcom/jato/adb/JatoAdb;->isConnected(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_18

    invoke-virtual {p0}, Lcom/jato/adb/JatoPairingActivity;->complete()V

    :cond_18
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 4

    .line 17
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 18
    invoke-static {p0, p1}, Lcom/jato/adb/JatoAdbScreen;->onRequestPermissionsResult(Landroid/app/Activity;I)V

    return-void
.end method
