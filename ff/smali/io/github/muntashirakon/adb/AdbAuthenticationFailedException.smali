###### Class io.github.muntashirakon.adb.AdbAuthenticationFailedException (io.github.muntashirakon.adb.AdbAuthenticationFailedException)
.class public Lio/github/muntashirakon/adb/AdbAuthenticationFailedException;
.super Ljava/lang/RuntimeException;
.source "AdbAuthenticationFailedException.java"


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 12
    const-string v0, "Initial authentication attempt rejected by peer."

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    return-void
.end method
