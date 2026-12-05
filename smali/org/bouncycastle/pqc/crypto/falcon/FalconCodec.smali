###### Class org.bouncycastle.pqc.crypto.falcon.FalconCodec (org.bouncycastle.pqc.crypto.falcon.FalconCodec)
.class Lorg/bouncycastle/pqc/crypto/falcon/FalconCodec;
.super Ljava/lang/Object;


# static fields
.field static final max_FG_bits:[B

.field static final max_fg_bits:[B


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/16 v0, 0xb

    new-array v1, v0, [B

    fill-array-data v1, :array_12

    sput-object v1, Lorg/bouncycastle/pqc/crypto/falcon/FalconCodec;->max_fg_bits:[B

    new-array v0, v0, [B

    fill-array-data v0, :array_1c

    sput-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconCodec;->max_FG_bits:[B

    return-void

    nop

    :array_12
    .array-data 1
        0x0t
        0x8t
        0x8t
        0x8t
        0x8t
        0x8t
        0x7t
        0x7t
        0x6t
        0x6t
        0x5t
    .end array-data

    :array_1c
    .array-data 1
        0x0t
        0x8t
        0x8t
        0x8t
        0x8t
        0x8t
        0x8t
        0x8t
        0x8t
        0x8t
        0x8t
    .end array-data
.end method

.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static comp_decode([SI[BI)I
    .registers 13

    const/4 v0, 0x1

    shl-int p1, v0, p1

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    move v4, v3

    move v5, v4

    :goto_8
    if-ge v2, p1, :cond_48

    if-lt v5, p3, :cond_d

    return v1

    :cond_d
    shl-int/lit8 v3, v3, 0x8

    aget-byte v6, p2, v5

    and-int/lit16 v6, v6, 0xff

    or-int/2addr v3, v6

    add-int/lit8 v5, v5, 0x1

    ushr-int v6, v3, v4

    and-int/lit16 v7, v6, 0x80

    and-int/lit8 v6, v6, 0x7f

    :cond_1c
    if-nez v4, :cond_2c

    if-lt v5, p3, :cond_21

    return v1

    :cond_21
    shl-int/lit8 v3, v3, 0x8

    aget-byte v4, p2, v5

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v3, v4

    add-int/lit8 v5, v5, 0x1

    const/16 v4, 0x8

    :cond_2c
    add-int/lit8 v4, v4, -0x1

    ushr-int v8, v3, v4

    and-int/2addr v8, v0

    if-eqz v8, :cond_41

    if-eqz v7, :cond_38

    if-nez v6, :cond_38

    return v1

    :cond_38
    if-eqz v7, :cond_3b

    neg-int v6, v6

    :cond_3b
    int-to-short v6, v6

    aput-short v6, p0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_41
    add-int/lit16 v6, v6, 0x80

    const/16 v8, 0x7ff

    if-le v6, v8, :cond_1c

    return v1

    :cond_48
    shl-int p0, v0, v4

    sub-int/2addr p0, v0

    and-int/2addr p0, v3

    if-eqz p0, :cond_4f

    return v1

    :cond_4f
    return v5
.end method

.method static comp_encode([BI[SI)I
    .registers 13

    const/4 v0, 0x1

    shl-int p3, v0, p3

    const/4 v1, 0x0

    move v2, v1

    :goto_5
    if-ge v2, p3, :cond_16

    aget-short v3, p2, v2

    const/16 v4, -0x7ff

    if-lt v3, v4, :cond_15

    const/16 v4, 0x7ff

    if-le v3, v4, :cond_12

    goto :goto_15

    :cond_12
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_15
    :goto_15
    return v1

    :cond_16
    move v2, v1

    move v3, v2

    move v4, v3

    move v5, v4

    :goto_1a
    const/16 v6, 0x8

    if-ge v2, p3, :cond_48

    shl-int/lit8 v4, v4, 0x1

    aget-short v7, p2, v2

    if-gez v7, :cond_27

    neg-int v7, v7

    or-int/lit8 v4, v4, 0x1

    :cond_27
    shl-int/lit8 v4, v4, 0x7

    and-int/lit8 v8, v7, 0x7f

    or-int/2addr v4, v8

    ushr-int/lit8 v7, v7, 0x7

    add-int/lit8 v3, v3, 0x8

    add-int/2addr v7, v0

    shl-int/2addr v4, v7

    or-int/2addr v4, v0

    add-int/2addr v3, v7

    :goto_34
    if-lt v3, v6, :cond_45

    add-int/lit8 v3, v3, -0x8

    if-eqz p0, :cond_42

    if-lt v5, p1, :cond_3d

    return v1

    :cond_3d
    ushr-int v7, v4, v3

    int-to-byte v7, v7

    aput-byte v7, p0, v5

    :cond_42
    add-int/lit8 v5, v5, 0x1

    goto :goto_34

    :cond_45
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_48
    if-lez v3, :cond_57

    if-eqz p0, :cond_55

    if-lt v5, p1, :cond_4f

    return v1

    :cond_4f
    sub-int/2addr v6, v3

    shl-int p1, v4, v6

    int-to-byte p1, p1

    aput-byte p1, p0, v5

    :cond_55
    add-int/lit8 v5, v5, 0x1

    :cond_57
    return v5
.end method

.method static modq_decode([SI[BI)I
    .registers 12

    const/4 v0, 0x1

    shl-int p1, v0, p1

    mul-int/lit8 v1, p1, 0xe

    add-int/lit8 v1, v1, 0x7

    shr-int/lit8 v1, v1, 0x3

    const/4 v2, 0x0

    if-le v1, p3, :cond_d

    return v2

    :cond_d
    move p3, v2

    move v3, p3

    move v4, v3

    move v5, v4

    :goto_11
    if-ge p3, p1, :cond_36

    shl-int/lit8 v3, v3, 0x8

    add-int/lit8 v6, v5, 0x1

    aget-byte v5, p2, v5

    and-int/lit16 v5, v5, 0xff

    or-int/2addr v3, v5

    add-int/lit8 v5, v4, 0x8

    const/16 v7, 0xe

    if-lt v5, v7, :cond_33

    add-int/lit8 v4, v4, -0x6

    ushr-int v5, v3, v4

    and-int/lit16 v5, v5, 0x3fff

    const/16 v7, 0x3001

    if-lt v5, v7, :cond_2d

    return v2

    :cond_2d
    int-to-short v5, v5

    aput-short v5, p0, p3

    add-int/lit8 p3, p3, 0x1

    goto :goto_34

    :cond_33
    move v4, v5

    :goto_34
    move v5, v6

    goto :goto_11

    :cond_36
    shl-int p0, v0, v4

    sub-int/2addr p0, v0

    and-int/2addr p0, v3

    if-eqz p0, :cond_3d

    return v2

    :cond_3d
    return v1
.end method

.method static modq_encode([BI[SI)I
    .registers 12

    const/4 v0, 0x1

    shl-int p3, v0, p3

    const/4 v1, 0x0

    move v2, v1

    :goto_5
    const v3, 0xffff

    if-ge v2, p3, :cond_15

    aget-short v4, p2, v2

    and-int/2addr v3, v4

    const/16 v4, 0x3001

    if-lt v3, v4, :cond_12

    return v1

    :cond_12
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_15
    mul-int/lit8 v2, p3, 0xe

    add-int/lit8 v2, v2, 0x7

    shr-int/lit8 v2, v2, 0x3

    if-nez p0, :cond_1e

    return v2

    :cond_1e
    if-le v2, p1, :cond_21

    return v1

    :cond_21
    move p1, v1

    move v4, p1

    :goto_23
    const/16 v5, 0x8

    if-ge v1, p3, :cond_3f

    shl-int/lit8 v4, v4, 0xe

    aget-short v6, p2, v1

    and-int/2addr v6, v3

    or-int/2addr v4, v6

    add-int/lit8 p1, p1, 0xe

    :goto_2f
    if-lt p1, v5, :cond_3c

    add-int/lit8 p1, p1, -0x8

    add-int/lit8 v6, v0, 0x1

    shr-int v7, v4, p1

    int-to-byte v7, v7

    aput-byte v7, p0, v0

    move v0, v6

    goto :goto_2f

    :cond_3c
    add-int/lit8 v1, v1, 0x1

    goto :goto_23

    :cond_3f
    if-lez p1, :cond_47

    sub-int/2addr v5, p1

    shl-int p1, v4, v5

    int-to-byte p1, p1

    aput-byte p1, p0, v0

    :cond_47
    return v2
.end method

.method static trim_i8_decode([BII[BII)I
    .registers 15

    const/4 v0, 0x1

    shl-int p1, v0, p1

    mul-int v1, p1, p2

    add-int/lit8 v1, v1, 0x7

    shr-int/lit8 v1, v1, 0x3

    const/4 v2, 0x0

    if-le v1, p5, :cond_d

    return v2

    :cond_d
    shl-int p5, v0, p2

    sub-int/2addr p5, v0

    add-int/lit8 v3, p2, -0x1

    shl-int v3, v0, v3

    move v4, v2

    move v5, v4

    move v6, v5

    :goto_17
    if-ge v4, p1, :cond_3c

    shl-int/lit8 v5, v5, 0x8

    add-int/lit8 v7, p4, 0x1

    aget-byte p4, p3, p4

    and-int/lit16 p4, p4, 0xff

    or-int/2addr v5, p4

    add-int/lit8 v6, v6, 0x8

    :goto_24
    if-lt v6, p2, :cond_3a

    if-ge v4, p1, :cond_3a

    sub-int/2addr v6, p2

    ushr-int p4, v5, v6

    and-int/2addr p4, p5

    and-int v8, p4, v3

    neg-int v8, v8

    or-int/2addr p4, v8

    neg-int v8, v3

    if-ne p4, v8, :cond_34

    return v2

    :cond_34
    int-to-byte p4, p4

    aput-byte p4, p0, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_24

    :cond_3a
    move p4, v7

    goto :goto_17

    :cond_3c
    shl-int p0, v0, v6

    sub-int/2addr p0, v0

    and-int/2addr p0, v5

    if-eqz p0, :cond_43

    return v2

    :cond_43
    return v1
.end method

.method static trim_i8_encode([BII[BII)I
    .registers 13

    const/4 v0, 0x1

    shl-int p4, v0, p4

    add-int/lit8 v1, p5, -0x1

    shl-int v1, v0, v1

    sub-int/2addr v1, v0

    neg-int v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_b
    if-ge v4, p4, :cond_18

    aget-byte v5, p3, v4

    if-lt v5, v2, :cond_17

    if-le v5, v1, :cond_14

    goto :goto_17

    :cond_14
    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    :cond_17
    :goto_17
    return v3

    :cond_18
    mul-int v1, p4, p5

    add-int/lit8 v1, v1, 0x7

    shr-int/lit8 v1, v1, 0x3

    if-nez p0, :cond_21

    return v1

    :cond_21
    if-le v1, p2, :cond_24

    return v3

    :cond_24
    shl-int p2, v0, p5

    sub-int/2addr p2, v0

    move v0, v3

    move v2, v0

    :goto_29
    const/16 v4, 0x8

    if-ge v3, p4, :cond_47

    shl-int/2addr v2, p5

    aget-byte v5, p3, v3

    const v6, 0xffff

    and-int/2addr v5, v6

    and-int/2addr v5, p2

    or-int/2addr v2, v5

    add-int/2addr v0, p5

    :goto_37
    if-lt v0, v4, :cond_44

    add-int/lit8 v0, v0, -0x8

    add-int/lit8 v5, p1, 0x1

    ushr-int v6, v2, v0

    int-to-byte v6, v6

    aput-byte v6, p0, p1

    move p1, v5

    goto :goto_37

    :cond_44
    add-int/lit8 v3, v3, 0x1

    goto :goto_29

    :cond_47
    if-lez v0, :cond_4f

    sub-int/2addr v4, v0

    shl-int p2, v2, v4

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    :cond_4f
    return v1
.end method
