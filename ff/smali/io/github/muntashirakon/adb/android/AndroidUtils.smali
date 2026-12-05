###### Class io.github.muntashirakon.adb.android.AndroidUtils (io.github.muntashirakon.adb.android.AndroidUtils)
.class public Lio/github/muntashirakon/adb/android/AndroidUtils;
.super Ljava/lang/Object;
.source "AndroidUtils.java"


# static fields
.field private static final GOLDFISH:Ljava/lang/String; = "goldfish"

.field private static final RANCHU:Ljava/lang/String; = "ranchu"

.field private static final SDK:Ljava/lang/String; = "sdk"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getHostIpAddress(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .line 40
    invoke-static {p0}, Lio/github/muntashirakon/adb/android/AndroidUtils;->isEmulator(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_9

    .line 41
    const-string p0, "10.0.2.2"

    return-object p0

    .line 45
    :cond_9
    invoke-static {}, Ljava/net/InetAddress;->getLoopbackAddress()Ljava/net/InetAddress;

    move-result-object p0

    invoke-virtual {p0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1d

    .line 53
    const-string v0, "::1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    goto :goto_1d

    :cond_1c
    return-object p0

    .line 54
    :cond_1d
    :goto_1d
    const-string p0, "127.0.0.1"

    return-object p0
.end method

.method public static isEmulator(Landroid/content/Context;)Z
    .registers 4

    .line 22
    sget-object v0, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    const-string v1, "sdk"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_c

    return v1

    .line 26
    :cond_c
    sget-object v0, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    const-string v2, "goldfish"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_30

    sget-object v0, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    const-string v2, "ranchu"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_30

    .line 31
    :cond_21
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "android_id"

    invoke-static {p0, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2e

    return v1

    :cond_2e
    const/4 p0, 0x0

    return p0

    :cond_30
    :goto_30
    return v1
.end method
