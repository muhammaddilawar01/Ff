###### Class org.bouncycastle.util.io.LimitedBuffer (org.bouncycastle.util.io.LimitedBuffer)
.class public Lorg/bouncycastle/util/io/LimitedBuffer;
.super Ljava/io/OutputStream;


# instance fields
.field private final buf:[B

.field private count:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/bouncycastle/util/io/LimitedBuffer;->buf:[B

    const/4 p1, 0x0

    iput p1, p0, Lorg/bouncycastle/util/io/LimitedBuffer;->count:I

    return-void
.end method


# virtual methods
.method public copyTo([BI)I
    .registers 6

    iget-object v0, p0, Lorg/bouncycastle/util/io/LimitedBuffer;->buf:[B

    const/4 v1, 0x0

    iget v2, p0, Lorg/bouncycastle/util/io/LimitedBuffer;->count:I

    invoke-static {v0, v1, p1, p2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p0, p0, Lorg/bouncycastle/util/io/LimitedBuffer;->count:I

    return p0
.end method

.method public limit()I
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/util/io/LimitedBuffer;->buf:[B

    array-length p0, p0

    return p0
.end method

.method public reset()V
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Lorg/bouncycastle/util/io/LimitedBuffer;->count:I

    return-void
.end method

.method public size()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/util/io/LimitedBuffer;->count:I

    return p0
.end method

.method public write(I)V
    .registers 5

    iget-object v0, p0, Lorg/bouncycastle/util/io/LimitedBuffer;->buf:[B

    iget v1, p0, Lorg/bouncycastle/util/io/LimitedBuffer;->count:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/bouncycastle/util/io/LimitedBuffer;->count:I

    int-to-byte p0, p1

    aput-byte p0, v0, v1

    return-void
.end method

.method public write([B)V
    .registers 6

    iget-object v0, p0, Lorg/bouncycastle/util/io/LimitedBuffer;->buf:[B

    iget v1, p0, Lorg/bouncycastle/util/io/LimitedBuffer;->count:I

    array-length v2, p1

    const/4 v3, 0x0

    invoke-static {p1, v3, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v0, p0, Lorg/bouncycastle/util/io/LimitedBuffer;->count:I

    array-length p1, p1

    add-int/2addr v0, p1

    iput v0, p0, Lorg/bouncycastle/util/io/LimitedBuffer;->count:I

    return-void
.end method

.method public write([BII)V
    .registers 6

    iget-object v0, p0, Lorg/bouncycastle/util/io/LimitedBuffer;->buf:[B

    iget v1, p0, Lorg/bouncycastle/util/io/LimitedBuffer;->count:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lorg/bouncycastle/util/io/LimitedBuffer;->count:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/bouncycastle/util/io/LimitedBuffer;->count:I

    return-void
.end method
