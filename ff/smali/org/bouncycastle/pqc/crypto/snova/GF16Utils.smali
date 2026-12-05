###### Class org.bouncycastle.pqc.crypto.snova.GF16Utils (org.bouncycastle.pqc.crypto.snova.GF16Utils)
.class Lorg/bouncycastle/pqc/crypto/snova/GF16Utils;
.super Ljava/lang/Object;


# static fields
.field private static final GF16_MASK:I = 0x249


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static ctGF16IsNotZero(B)I
    .registers 3

    and-int/lit16 p0, p0, 0xff

    ushr-int/lit8 v0, p0, 0x1

    or-int/2addr v0, p0

    ushr-int/lit8 v1, p0, 0x2

    or-int/2addr v0, v1

    ushr-int/lit8 p0, p0, 0x3

    or-int/2addr p0, v0

    and-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static decodeMergeInHalf([B[BI)V
    .registers 6

    add-int/lit8 p2, p2, 0x1

    ushr-int/lit8 p2, p2, 0x1

    const/4 v0, 0x0

    :goto_5
    if-ge v0, p2, :cond_1c

    aget-byte v1, p0, v0

    and-int/lit8 v1, v1, 0xf

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    add-int v1, v0, p2

    aget-byte v2, p0, v0

    ushr-int/lit8 v2, v2, 0x4

    and-int/lit8 v2, v2, 0xf

    int-to-byte v2, v2

    aput-byte v2, p1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_1c
    return-void
.end method

.method static encodeMergeInHalf([BI[B)V
    .registers 8

    add-int/lit8 v0, p1, 0x1

    const/4 v1, 0x1

    ushr-int/2addr v0, v1

    const/4 v2, 0x0

    :goto_5
    div-int/lit8 v3, p1, 0x2

    if-ge v2, v3, :cond_17

    aget-byte v3, p0, v2

    aget-byte v4, p0, v0

    shl-int/lit8 v4, v4, 0x4

    or-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, p2, v2

    add-int/lit8 v2, v2, 0x1

    add-int/2addr v0, v1

    goto :goto_5

    :cond_17
    and-int/2addr p1, v1

    if-ne p1, v1, :cond_1e

    aget-byte p0, p0, v2

    aput-byte p0, p2, v2

    :cond_1e
    return-void
.end method

.method static gf16FromNibble(I)I
    .registers 2

    shl-int/lit8 v0, p0, 0x4

    or-int/2addr p0, v0

    and-int/lit8 v0, p0, 0x41

    shl-int/lit8 p0, p0, 0x2

    and-int/lit16 p0, p0, 0x208

    or-int/2addr p0, v0

    return p0
.end method

.method private static gf16Reduce(I)I
    .registers 3

    const v0, 0x49249249

    and-int/2addr v0, p0

    ushr-int/lit8 p0, p0, 0xc

    shl-int/lit8 v1, p0, 0x3

    xor-int/2addr p0, v1

    xor-int/2addr p0, v0

    ushr-int/lit8 v0, p0, 0xc

    shl-int/lit8 v1, v0, 0x3

    xor-int/2addr v0, v1

    xor-int/2addr p0, v0

    ushr-int/lit8 v0, p0, 0xc

    shl-int/lit8 v1, v0, 0x3

    xor-int/2addr v0, v1

    xor-int/2addr p0, v0

    and-int/lit16 p0, p0, 0x249

    return p0
.end method

.method static gf16ToNibble(I)B
    .registers 2

    invoke-static {p0}, Lorg/bouncycastle/pqc/crypto/snova/GF16Utils;->gf16Reduce(I)I

    move-result p0

    ushr-int/lit8 v0, p0, 0x4

    or-int/2addr p0, v0

    and-int/lit8 v0, p0, 0x5

    ushr-int/lit8 p0, p0, 0x2

    and-int/lit8 p0, p0, 0xa

    or-int/2addr p0, v0

    int-to-byte p0, p0

    return p0
.end method

.method static gf16mMul([B[B[BI)V
    .registers 11

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    :goto_4
    if-ge v1, p3, :cond_19

    move v4, v0

    :goto_7
    if-ge v4, p3, :cond_15

    add-int/lit8 v5, v3, 0x1

    invoke-static {p0, v2, p1, v4, p3}, Lorg/bouncycastle/util/GF16;->innerProduct([BI[BII)B

    move-result v6

    aput-byte v6, p2, v3

    add-int/lit8 v4, v4, 0x1

    move v3, v5

    goto :goto_7

    :cond_15
    add-int/lit8 v1, v1, 0x1

    add-int/2addr v2, p3

    goto :goto_4

    :cond_19
    return-void
.end method

.method static gf16mMulMul([B[B[B[B[BI)V
    .registers 13

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    :goto_4
    if-ge v1, p5, :cond_25

    move v4, v0

    :goto_7
    if-ge v4, p5, :cond_12

    invoke-static {p0, v2, p1, v4, p5}, Lorg/bouncycastle/util/GF16;->innerProduct([BI[BII)B

    move-result v5

    aput-byte v5, p3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    :cond_12
    move v4, v0

    :goto_13
    if-ge v4, p5, :cond_21

    add-int/lit8 v5, v3, 0x1

    invoke-static {p3, v0, p2, v4, p5}, Lorg/bouncycastle/util/GF16;->innerProduct([BI[BII)B

    move-result v6

    aput-byte v6, p4, v3

    add-int/lit8 v4, v4, 0x1

    move v3, v5

    goto :goto_13

    :cond_21
    add-int/lit8 v1, v1, 0x1

    add-int/2addr v2, p5

    goto :goto_4

    :cond_25
    return-void
.end method

.method static gf16mMulMulTo([B[B[B[B[BI)V
    .registers 14

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    :goto_4
    if-ge v1, p5, :cond_29

    move v4, v0

    :goto_7
    if-ge v4, p5, :cond_12

    invoke-static {p0, v2, p1, v4, p5}, Lorg/bouncycastle/util/GF16;->innerProduct([BI[BII)B

    move-result v5

    aput-byte v5, p3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    :cond_12
    move v4, v0

    :goto_13
    if-ge v4, p5, :cond_25

    add-int/lit8 v5, v3, 0x1

    aget-byte v6, p4, v3

    invoke-static {p3, v0, p2, v4, p5}, Lorg/bouncycastle/util/GF16;->innerProduct([BI[BII)B

    move-result v7

    xor-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, p4, v3

    add-int/lit8 v4, v4, 0x1

    move v3, v5

    goto :goto_13

    :cond_25
    add-int/lit8 v1, v1, 0x1

    add-int/2addr v2, p5

    goto :goto_4

    :cond_29
    return-void
.end method

.method static gf16mMulTo([B[BI[BII)V
    .registers 13

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_3
    if-ge v1, p5, :cond_1e

    move v3, v0

    :goto_6
    if-ge v3, p5, :cond_1a

    add-int/lit8 v4, p4, 0x1

    aget-byte v5, p3, p4

    add-int v6, p2, v3

    invoke-static {p0, v2, p1, v6, p5}, Lorg/bouncycastle/util/GF16;->innerProduct([BI[BII)B

    move-result v6

    xor-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, p3, p4

    add-int/lit8 v3, v3, 0x1

    move p4, v4

    goto :goto_6

    :cond_1a
    add-int/lit8 v1, v1, 0x1

    add-int/2addr v2, p5

    goto :goto_3

    :cond_1e
    return-void
.end method

.method static gf16mMulTo([B[B[BI)V
    .registers 12

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    :goto_4
    if-ge v1, p3, :cond_1d

    move v4, v0

    :goto_7
    if-ge v4, p3, :cond_19

    add-int/lit8 v5, v3, 0x1

    aget-byte v6, p2, v3

    invoke-static {p0, v2, p1, v4, p3}, Lorg/bouncycastle/util/GF16;->innerProduct([BI[BII)B

    move-result v7

    xor-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, p2, v3

    add-int/lit8 v4, v4, 0x1

    move v3, v5

    goto :goto_7

    :cond_19
    add-int/lit8 v1, v1, 0x1

    add-int/2addr v2, p3

    goto :goto_4

    :cond_1d
    return-void
.end method

.method static gf16mMulTo([B[B[BII)V
    .registers 12

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_3
    if-ge v1, p4, :cond_1c

    move v3, v0

    :goto_6
    if-ge v3, p4, :cond_18

    add-int/lit8 v4, p3, 0x1

    aget-byte v5, p2, p3

    invoke-static {p0, v2, p1, v3, p4}, Lorg/bouncycastle/util/GF16;->innerProduct([BI[BII)B

    move-result v6

    xor-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, p2, p3

    add-int/lit8 v3, v3, 0x1

    move p3, v4

    goto :goto_6

    :cond_18
    add-int/lit8 v1, v1, 0x1

    add-int/2addr v2, p4

    goto :goto_3

    :cond_1c
    return-void
.end method

.method static gf16mMulTo([B[B[B[B[BII)V
    .registers 15

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_3
    if-ge v1, p6, :cond_21

    move v3, v0

    :goto_6
    if-ge v3, p6, :cond_1d

    add-int/lit8 v4, p5, 0x1

    aget-byte v5, p4, p5

    invoke-static {p0, v2, p1, v3, p6}, Lorg/bouncycastle/util/GF16;->innerProduct([BI[BII)B

    move-result v6

    invoke-static {p2, v2, p3, v3, p6}, Lorg/bouncycastle/util/GF16;->innerProduct([BI[BII)B

    move-result v7

    xor-int/2addr v6, v7

    xor-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, p4, p5

    add-int/lit8 v3, v3, 0x1

    move p5, v4

    goto :goto_6

    :cond_1d
    add-int/lit8 v1, v1, 0x1

    add-int/2addr v2, p6

    goto :goto_3

    :cond_21
    return-void
.end method

.method static gf16mMulToTo([B[B[B[B[BI)V
    .registers 14

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    :goto_4
    if-ge v1, p5, :cond_27

    move v4, v0

    :goto_7
    if-ge v4, p5, :cond_23

    aget-byte v5, p3, v3

    invoke-static {p0, v2, p1, v4, p5}, Lorg/bouncycastle/util/GF16;->innerProduct([BI[BII)B

    move-result v6

    xor-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    add-int/lit8 v5, v3, 0x1

    aget-byte v6, p4, v3

    invoke-static {p1, v2, p2, v4, p5}, Lorg/bouncycastle/util/GF16;->innerProduct([BI[BII)B

    move-result v7

    xor-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, p4, v3

    add-int/lit8 v4, v4, 0x1

    move v3, v5

    goto :goto_7

    :cond_23
    add-int/lit8 v1, v1, 0x1

    add-int/2addr v2, p5

    goto :goto_4

    :cond_27
    return-void
.end method

.method static gf16mTranMulMul([BI[B[B[B[B[B[B[BI)V
    .registers 24

    move-object v0, p0

    move-object/from16 v1, p6

    move/from16 v2, p9

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    move v6, v5

    :goto_9
    if-ge v4, v2, :cond_71

    move v7, v3

    :goto_c
    if-ge v7, v2, :cond_29

    add-int v8, p1, v7

    move v9, v3

    move v10, v9

    move v11, v4

    :goto_13
    if-ge v9, v2, :cond_24

    aget-byte v12, v0, v8

    aget-byte v13, p4, v11

    invoke-static {v12, v13}, Lorg/bouncycastle/util/GF16;->mul(BB)B

    move-result v12

    xor-int/2addr v10, v12

    int-to-byte v10, v10

    add-int/lit8 v9, v9, 0x1

    add-int/2addr v8, v2

    add-int/2addr v11, v2

    goto :goto_13

    :cond_24
    aput-byte v10, v1, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_c

    :cond_29
    move v7, v3

    move v8, v7

    :goto_2b
    if-ge v7, v2, :cond_48

    move v9, v3

    move v10, v9

    :goto_2f
    if-ge v9, v2, :cond_40

    add-int v11, v8, v9

    aget-byte v11, p2, v11

    aget-byte v12, v1, v9

    invoke-static {v11, v12}, Lorg/bouncycastle/util/GF16;->mul(BB)B

    move-result v11

    xor-int/2addr v10, v11

    int-to-byte v10, v10

    add-int/lit8 v9, v9, 0x1

    goto :goto_2f

    :cond_40
    add-int v9, v4, v8

    aput-byte v10, p7, v9

    add-int/lit8 v7, v7, 0x1

    add-int/2addr v8, v2

    goto :goto_2b

    :cond_48
    move v7, v3

    :goto_49
    if-ge v7, v2, :cond_58

    add-int v8, p1, v7

    move-object/from16 v9, p5

    invoke-static {v9, v5, p0, v8, v2}, Lorg/bouncycastle/util/GF16;->innerProduct([BI[BII)B

    move-result v8

    aput-byte v8, v1, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_49

    :cond_58
    move-object/from16 v9, p5

    move v7, v3

    :goto_5b
    if-ge v7, v2, :cond_6b

    add-int/lit8 v8, v6, 0x1

    move-object/from16 v10, p3

    invoke-static {v1, v3, v10, v7, v2}, Lorg/bouncycastle/util/GF16;->innerProduct([BI[BII)B

    move-result v11

    aput-byte v11, p8, v6

    add-int/lit8 v7, v7, 0x1

    move v6, v8

    goto :goto_5b

    :cond_6b
    move-object/from16 v10, p3

    add-int/lit8 v4, v4, 0x1

    add-int/2addr v5, v2

    goto :goto_9

    :cond_71
    return-void
.end method
