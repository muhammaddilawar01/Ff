###### Class io.github.muntashirakon.adb.ByteArrayNoThrowOutputStream (io.github.muntashirakon.adb.ByteArrayNoThrowOutputStream)
.class Lio/github/muntashirakon/adb/ByteArrayNoThrowOutputStream;
.super Ljava/io/ByteArrayOutputStream;
.source "ByteArrayNoThrowOutputStream.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 2

    .line 13
    invoke-direct {p0, p1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    return-void
.end method

.method public write([B)V
    .registers 4

    const/4 v0, 0x0

    .line 18
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lio/github/muntashirakon/adb/ByteArrayNoThrowOutputStream;->write([BII)V

    return-void
.end method
