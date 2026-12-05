###### Class org.bouncycastle.crypto.DefaultMultiBlockCipher (org.bouncycastle.crypto.DefaultMultiBlockCipher)
.class public abstract Lorg/bouncycastle/crypto/DefaultMultiBlockCipher;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/MultiBlockCipher;


# direct methods
.method protected constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getMultiBlockSize()I
    .registers 1

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/DefaultMultiBlockCipher;->getBlockSize()I

    move-result p0

    return p0
.end method

.method public processBlocks([BII[BI)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/bouncycastle/crypto/DataLengthException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/DefaultMultiBlockCipher;->getMultiBlockSize()I

    move-result v0

    mul-int v1, p3, v0

    const/4 v2, 0x0

    if-ne p1, p4, :cond_15

    invoke-static {p2, v1, p5, v1}, Lorg/bouncycastle/util/Arrays;->segmentsOverlap(IIII)Z

    move-result v3

    if-eqz v3, :cond_15

    new-array p1, v1, [B

    invoke-static {p4, p2, p1, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move p2, v2

    :cond_15
    move v1, v2

    :goto_16
    if-eq v2, p3, :cond_23

    add-int v3, p5, v1

    invoke-virtual {p0, p1, p2, p4, v3}, Lorg/bouncycastle/crypto/DefaultMultiBlockCipher;->processBlock([BI[BI)I

    move-result v3

    add-int/2addr v1, v3

    add-int/2addr p2, v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_23
    return v1
.end method
