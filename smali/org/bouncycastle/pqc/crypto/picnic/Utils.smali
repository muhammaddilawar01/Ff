###### Class org.bouncycastle.pqc.crypto.picnic.Utils (org.bouncycastle.pqc.crypto.picnic.Utils)
.class Lorg/bouncycastle/pqc/crypto/picnic/Utils;
.super Ljava/lang/Object;


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected static ceil_log2(I)I
    .registers 1

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    add-int/lit8 p0, p0, -0x1

    invoke-static {p0}, Lorg/bouncycastle/pqc/crypto/picnic/Utils;->nlz(I)I

    move-result p0

    rsub-int/lit8 p0, p0, 0x20

    return p0
.end method

.method protected static getBit([BI)B
    .registers 3

    ushr-int/lit8 v0, p1, 0x3

    and-int/lit8 p1, p1, 0x7

    xor-int/lit8 p1, p1, 0x7

    aget-byte p0, p0, v0

    ushr-int/2addr p0, p1

    and-int/lit8 p0, p0, 0x1

    int-to-byte p0, p0

    return p0
.end method

.method protected static getBit(II)I
    .registers 2

    xor-int/lit8 p1, p1, 0x7

    ushr-int/2addr p0, p1

    and-int/lit8 p0, p0, 0x1

    return p0
.end method

.method protected static getBit([II)I
    .registers 3

    ushr-int/lit8 v0, p1, 0x5

    and-int/lit8 p1, p1, 0x1f

    xor-int/lit8 p1, p1, 0x7

    aget p0, p0, v0

    ushr-int/2addr p0, p1

    and-int/lit8 p0, p0, 0x1

    return p0
.end method

.method protected static getBitFromWordArray([II)I
    .registers 2

    invoke-static {p0, p1}, Lorg/bouncycastle/pqc/crypto/picnic/Utils;->getBit([II)I

    move-result p0

    return p0
.end method

.method protected static getCrumbAligned([BI)B
    .registers 3

    ushr-int/lit8 v0, p1, 0x2

    shl-int/lit8 p1, p1, 0x1

    and-int/lit8 p1, p1, 0x6

    xor-int/lit8 p1, p1, 0x6

    aget-byte p0, p0, v0

    ushr-int/2addr p0, p1

    and-int/lit8 p1, p0, 0x1

    shl-int/lit8 p1, p1, 0x1

    and-int/lit8 p0, p0, 0x2

    shr-int/lit8 p0, p0, 0x1

    or-int/2addr p0, p1

    int-to-byte p0, p0

    return p0
.end method

.method protected static getTrailingBitsMask(I)I
    .registers 4

    and-int/lit8 v0, p0, -0x8

    const/4 v1, -0x1

    shl-int/2addr v1, v0

    not-int v1, v1

    and-int/lit8 p0, p0, 0x7

    if-eqz p0, :cond_12

    const v2, 0xff00

    ushr-int p0, v2, p0

    and-int/lit16 p0, p0, 0xff

    shl-int/2addr p0, v0

    xor-int/2addr v1, p0

    :cond_12
    return v1
.end method

.method private static nlz(I)I
    .registers 3

    if-nez p0, :cond_5

    const/16 p0, 0x20

    return p0

    :cond_5
    ushr-int/lit8 v0, p0, 0x10

    if-nez v0, :cond_e

    shl-int/lit8 p0, p0, 0x10

    const/16 v0, 0x11

    goto :goto_f

    :cond_e
    const/4 v0, 0x1

    :goto_f
    ushr-int/lit8 v1, p0, 0x18

    if-nez v1, :cond_17

    add-int/lit8 v0, v0, 0x8

    shl-int/lit8 p0, p0, 0x8

    :cond_17
    ushr-int/lit8 v1, p0, 0x1c

    if-nez v1, :cond_1f

    add-int/lit8 v0, v0, 0x4

    shl-int/lit8 p0, p0, 0x4

    :cond_1f
    ushr-int/lit8 v1, p0, 0x1e

    if-nez v1, :cond_27

    add-int/lit8 v0, v0, 0x2

    shl-int/lit8 p0, p0, 0x2

    :cond_27
    ushr-int/lit8 p0, p0, 0x1f

    sub-int/2addr v0, p0

    return v0
.end method

.method protected static numBytes(I)I
    .registers 1

    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_a

    :cond_4
    add-int/lit8 p0, p0, -0x1

    div-int/lit8 p0, p0, 0x8

    add-int/lit8 p0, p0, 0x1

    :goto_a
    return p0
.end method

.method protected static parity([BI)I
    .registers 6

    const/4 v0, 0x0

    aget-byte v0, p0, v0

    const/4 v1, 0x1

    move v2, v1

    :goto_5
    if-ge v2, p1, :cond_e

    aget-byte v3, p0, v2

    xor-int/2addr v0, v3

    int-to-byte v0, v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_e
    and-int/lit16 p0, v0, 0xff

    invoke-static {p0}, Lorg/bouncycastle/util/Integers;->bitCount(I)I

    move-result p0

    and-int/2addr p0, v1

    return p0
.end method

.method protected static parity16(I)I
    .registers 2

    const v0, 0xffff

    and-int/2addr p0, v0

    invoke-static {p0}, Lorg/bouncycastle/util/Integers;->bitCount(I)I

    move-result p0

    and-int/lit8 p0, p0, 0x1

    return p0
.end method

.method protected static parity32(I)I
    .registers 1

    invoke-static {p0}, Lorg/bouncycastle/util/Integers;->bitCount(I)I

    move-result p0

    and-int/lit8 p0, p0, 0x1

    return p0
.end method

.method protected static setBit(III)I
    .registers 4

    xor-int/lit8 p1, p1, 0x7

    const/4 v0, 0x1

    shl-int/2addr v0, p1

    not-int v0, v0

    and-int/2addr p0, v0

    shl-int p1, p2, p1

    or-int/2addr p0, p1

    return p0
.end method

.method protected static setBit([BIB)V
    .registers 6

    ushr-int/lit8 v0, p1, 0x3

    and-int/lit8 p1, p1, 0x7

    xor-int/lit8 p1, p1, 0x7

    aget-byte v1, p0, v0

    const/4 v2, 0x1

    shl-int/2addr v2, p1

    not-int v2, v2

    and-int/2addr v1, v2

    shl-int p1, p2, p1

    or-int/2addr p1, v1

    int-to-byte p1, p1

    aput-byte p1, p0, v0

    return-void
.end method

.method protected static setBit([III)V
    .registers 6

    ushr-int/lit8 v0, p1, 0x5

    and-int/lit8 p1, p1, 0x1f

    xor-int/lit8 p1, p1, 0x7

    aget v1, p0, v0

    const/4 v2, 0x1

    shl-int/2addr v2, p1

    not-int v2, v2

    and-int/2addr v1, v2

    shl-int p1, p2, p1

    or-int/2addr p1, v1

    aput p1, p0, v0

    return-void
.end method

.method protected static setBitInWordArray([III)V
    .registers 3

    invoke-static {p0, p1, p2}, Lorg/bouncycastle/pqc/crypto/picnic/Utils;->setBit([III)V

    return-void
.end method

.method protected static zeroTrailingBits([II)V
    .registers 4

    and-int/lit8 v0, p1, 0x1f

    if-eqz v0, :cond_f

    ushr-int/lit8 v0, p1, 0x5

    aget v1, p0, v0

    invoke-static {p1}, Lorg/bouncycastle/pqc/crypto/picnic/Utils;->getTrailingBitsMask(I)I

    move-result p1

    and-int/2addr p1, v1

    aput p1, p0, v0

    :cond_f
    return-void
.end method
