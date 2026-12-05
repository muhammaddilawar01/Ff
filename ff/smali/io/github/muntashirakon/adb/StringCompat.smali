###### Class io.github.muntashirakon.adb.StringCompat (io.github.muntashirakon.adb.StringCompat)
.class final Lio/github/muntashirakon/adb/StringCompat;
.super Ljava/lang/Object;
.source "StringCompat.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getBytes(Ljava/lang/String;Ljava/lang/String;)[B
    .registers 2

    .line 17
    invoke-static {p1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    return-object p0
.end method
