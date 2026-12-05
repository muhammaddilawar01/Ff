###### Class org.bouncycastle.math.ec.rfc8032.Ed448 (org.bouncycastle.math.ec.rfc8032.Ed448)
.class public abstract Lorg/bouncycastle/math/ec/rfc8032/Ed448;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/math/ec/rfc8032/Ed448$Algorithm;,
        Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;,
        Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;,
        Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;,
        Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;,
        Lorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;
    }
.end annotation


# static fields
.field private static final B225_x:[I

.field private static final B225_y:[I

.field private static final B_x:[I

.field private static final B_y:[I

.field private static final COORD_INTS:I = 0xe

.field private static final C_d:I = 0x98a9

.field private static final DOM4_PREFIX:[B

.field private static final P:[I

.field private static final POINT_BYTES:I = 0x39

.field private static PRECOMP_BASE225_WNAF:[Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine; = null

.field private static PRECOMP_BASE_COMB:[I = null

.field private static PRECOMP_BASE_WNAF:[Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine; = null

.field private static final PRECOMP_BLOCKS:I = 0x5

.field private static final PRECOMP_LOCK:Ljava/lang/Object;

.field private static final PRECOMP_MASK:I = 0xf

.field private static final PRECOMP_POINTS:I = 0x10

.field private static final PRECOMP_RANGE:I = 0x1c2

.field private static final PRECOMP_SPACING:I = 0x12

.field private static final PRECOMP_TEETH:I = 0x5

.field public static final PREHASH_SIZE:I = 0x40

.field public static final PUBLIC_KEY_SIZE:I = 0x39

.field private static final SCALAR_BYTES:I = 0x39

.field private static final SCALAR_INTS:I = 0xe

.field public static final SECRET_KEY_SIZE:I = 0x39

.field public static final SIGNATURE_SIZE:I = 0x72

.field private static final WNAF_WIDTH_225:I = 0x5

.field private static final WNAF_WIDTH_BASE:I = 0x7


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/16 v0, 0x8

    new-array v0, v0, [B

    fill-array-data v0, :array_40

    sput-object v0, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->DOM4_PREFIX:[B

    const/16 v0, 0xe

    new-array v0, v0, [I

    fill-array-data v0, :array_48

    sput-object v0, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->P:[I

    const/16 v0, 0x10

    new-array v1, v0, [I

    fill-array-data v1, :array_68

    sput-object v1, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->B_x:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_8c

    sput-object v1, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->B_y:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_b0

    sput-object v1, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->B225_x:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_d4

    sput-object v0, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->B225_y:[I

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->PRECOMP_LOCK:Ljava/lang/Object;

    const/4 v0, 0x0

    sput-object v0, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->PRECOMP_BASE_WNAF:[Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    sput-object v0, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->PRECOMP_BASE225_WNAF:[Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    sput-object v0, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->PRECOMP_BASE_COMB:[I

    return-void

    nop

    :array_40
    .array-data 1
        0x53t
        0x69t
        0x67t
        0x45t
        0x64t
        0x34t
        0x34t
        0x38t
    .end array-data

    :array_48
    .array-data 4
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x2
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
    .end array-data

    :array_68
    .array-data 4
        0x70cc05e
        0x26a82bc
        0x938e26
        0x80e18b0
        0x511433b
        0xf72ab66
        0x412ae1a
        0xa3d3a46
        0xa6de324
        0xf1767e
        0x4657047
        0x36da9e1
        0x5a622bf
        0xed221d1
        0x66bed0d
        0x4f1970c
    .end array-data

    :array_8c
    .array-data 4
        0x230fa14
        0x8795bf
        0x7c8ad98
        0x132c4ed
        0x9c4fdbd
        0x1ce67c3
        0x73ad3ff
        0x5a0c2d
        0x7789c1e
        0xa398408
        0xa73736c
        0xc7624be
        0x3756c9
        0x2488762
        0x16eb6bc
        0x693f467
    .end array-data

    :array_b0
    .array-data 4
        0x6909ee2
        0x1d7605c
        0x995ec8a
        0xfc4d970
        0xcf2b361
        0x2d82e9d
        0x1225f55
        0x7f0ef6
        0xaee9c55
        0xa240c13
        0x5627b54
        0xd449d1e
        0x3a44575    # 9.655E-37f
        0x7164a7
        0xbd4bd71
        0x61a15fd
    .end array-data

    :array_d4
    .array-data 4
        0xd3a9fe4
        0x30696b9
        0x7e7e326
        0x68308c7
        0xce0b8c8
        0x3ac222b
        0x304db8e
        0x83ee319
        0x5e5db0b
        0xeca503b
        0xb1c6539
        0x78a8dce
        0x2d256bc
        0x4a8b05e
        0xbd9fd57
        0xa1c3cb8
    .end array-data
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static calculateS([B[B[B)[B
    .registers 6

    const/16 v0, 0x1c

    new-array v1, v0, [I

    invoke-static {p0, v1}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->decode([B[I)V

    const/16 p0, 0xe

    new-array v2, p0, [I

    invoke-static {p1, v2}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->decode([B[I)V

    new-array p1, p0, [I

    invoke-static {p2, p1}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->decode([B[I)V

    invoke-static {p0, v2, p1, v1}, Lorg/bouncycastle/math/raw/Nat;->mulAddTo(I[I[I[I)I

    const/16 p0, 0x72

    new-array p0, p0, [B

    const/4 p1, 0x0

    invoke-static {v1, p1, v0, p0, p1}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->encode32([III[BI)V

    invoke-static {p0}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->reduce912([B)[B

    move-result-object p0

    return-object p0
.end method

.method private static checkContextVar([B)Z
    .registers 2

    if-eqz p0, :cond_9

    array-length p0, p0

    const/16 v0, 0x100

    if-ge p0, v0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    return p0
.end method

.method private static checkPoint(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)I
    .registers 5

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v0

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v1

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v2

    iget-object v3, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    invoke-static {v3, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sqr([I[I)V

    iget-object p0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    invoke-static {p0, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sqr([I[I)V

    invoke-static {v1, v2, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    invoke-static {v1, v2, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    const p0, 0x98a9

    invoke-static {v0, p0, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([II[I)V

    invoke-static {v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->subOne([I)V

    invoke-static {v0, v1, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    invoke-static {v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->normalize([I)V

    invoke-static {v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->normalize([I)V

    invoke-static {v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->isZero([I)I

    move-result p0

    invoke-static {v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->isZero([I)I

    move-result v0

    not-int v0, v0

    and-int/2addr p0, v0

    return p0
.end method

.method private static checkPoint(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)I
    .registers 6

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v0

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v1

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v2

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v3

    iget-object v4, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {v4, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sqr([I[I)V

    iget-object v4, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {v4, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sqr([I[I)V

    iget-object p0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {p0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sqr([I[I)V

    invoke-static {v1, v2, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    invoke-static {v1, v2, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    invoke-static {v1, v3, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    invoke-static {v3, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sqr([I[I)V

    const p0, 0x98a9

    invoke-static {v0, p0, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([II[I)V

    invoke-static {v0, v3, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sub([I[I[I)V

    invoke-static {v0, v1, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    invoke-static {v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->normalize([I)V

    invoke-static {v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->normalize([I)V

    invoke-static {v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->normalize([I)V

    invoke-static {v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->isZero([I)I

    move-result p0

    invoke-static {v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->isZero([I)I

    move-result v0

    not-int v0, v0

    and-int/2addr p0, v0

    invoke-static {v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->isZero([I)I

    move-result v0

    not-int v0, v0

    and-int/2addr p0, v0

    return p0
.end method

.method private static checkPointFullVar([B)Z
    .registers 9

    const/16 v0, 0x38

    aget-byte v0, p0, v0

    and-int/lit8 v0, v0, 0x7f

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    :cond_a
    const/16 v0, 0x34

    invoke-static {p0, v0}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI)I

    move-result v0

    sget-object v2, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->P:[I

    const/16 v3, 0xd

    aget v2, v2, v3

    xor-int/2addr v2, v0

    const/16 v3, 0xc

    :goto_19
    const/high16 v4, -0x80000000

    if-lez v3, :cond_39

    mul-int/lit8 v5, v3, 0x4

    invoke-static {p0, v5}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI)I

    move-result v5

    if-nez v2, :cond_2f

    add-int v6, v5, v4

    sget-object v7, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->P:[I

    aget v7, v7, v3

    add-int/2addr v7, v4

    if-le v6, v7, :cond_2f

    return v1

    :cond_2f
    or-int/2addr v0, v5

    sget-object v4, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->P:[I

    aget v4, v4, v3

    xor-int/2addr v4, v5

    or-int/2addr v2, v4

    add-int/lit8 v3, v3, -0x1

    goto :goto_19

    :cond_39
    invoke-static {p0, v1}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI)I

    move-result p0

    const v3, -0x7fffffff

    if-nez v0, :cond_47

    add-int v0, p0, v4

    if-gt v0, v3, :cond_47

    return v1

    :cond_47
    if-nez v2, :cond_52

    add-int/2addr p0, v4

    sget-object v0, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->P:[I

    aget v0, v0, v1

    sub-int/2addr v0, v3

    if-lt p0, v0, :cond_52

    return v1

    :cond_52
    const/4 p0, 0x1

    return p0
.end method

.method private static checkPointOrderVar(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)Z
    .registers 3

    new-instance v0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    invoke-static {p0, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->scalarMultOrderVar(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    invoke-static {v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->normalizeToNeutralElementVar(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)Z

    move-result p0

    return p0
.end method

.method private static checkPointVar([B)Z
    .registers 6

    const/16 v0, 0x38

    aget-byte v0, p0, v0

    and-int/lit8 v0, v0, 0x7f

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    :cond_a
    const/16 v0, 0x34

    invoke-static {p0, v0}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI)I

    move-result v0

    sget-object v2, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->P:[I

    const/16 v3, 0xd

    aget v3, v2, v3

    const/4 v4, 0x1

    if-eq v0, v3, :cond_1a

    return v4

    :cond_1a
    const/16 v0, 0xe

    new-array v3, v0, [I

    invoke-static {p0, v1, v3, v1, v0}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI[III)V

    invoke-static {v0, v3, v2}, Lorg/bouncycastle/math/raw/Nat;->gte(I[I[I)Z

    move-result p0

    xor-int/2addr p0, v4

    return p0
.end method

.method private static copy([BII)[B
    .registers 5

    new-array v0, p2, [B

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method public static createPrehash()Lorg/bouncycastle/crypto/Xof;
    .registers 1

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->createXof()Lorg/bouncycastle/crypto/Xof;

    move-result-object v0

    return-object v0
.end method

.method private static createXof()Lorg/bouncycastle/crypto/Xof;
    .registers 2

    new-instance v0, Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;-><init>(I)V

    return-object v0
.end method

.method private static decodePointVar([BZLorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)Z
    .registers 6

    const/16 v0, 0x38

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0x80

    ushr-int/lit8 v0, v0, 0x7

    iget-object v1, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    invoke-static {p0, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->decode([B[I)V

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object p0

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v1

    iget-object v2, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    invoke-static {v2, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sqr([I[I)V

    const v2, 0x98a9

    invoke-static {p0, v2, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([II[I)V

    invoke-static {p0, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->negate([I[I)V

    invoke-static {p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->addOne([I)V

    invoke-static {v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->addOne([I)V

    iget-object v2, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    invoke-static {p0, v1, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sqrtRatioVar([I[I[I)Z

    move-result p0

    const/4 v1, 0x0

    if-nez p0, :cond_33

    return v1

    :cond_33
    iget-object p0, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    invoke-static {p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->normalize([I)V

    const/4 p0, 0x1

    if-ne v0, p0, :cond_44

    iget-object v2, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    invoke-static {v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->isZeroVar([I)Z

    move-result v2

    if-eqz v2, :cond_44

    return v1

    :cond_44
    iget-object v2, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    aget v2, v2, v1

    and-int/2addr v2, p0

    if-eq v0, v2, :cond_4c

    move v1, p0

    :cond_4c
    xor-int/2addr p1, v1

    if-eqz p1, :cond_5b

    iget-object p1, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    iget-object v0, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    invoke-static {p1, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->negate([I[I)V

    iget-object p1, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    invoke-static {p1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->normalize([I)V

    :cond_5b
    return p0
.end method

.method private static dom4(Lorg/bouncycastle/crypto/Xof;B[B)V
    .registers 9

    sget-object v0, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->DOM4_PREFIX:[B

    array-length v1, v0

    add-int/lit8 v2, v1, 0x2

    array-length v3, p2

    add-int/2addr v3, v2

    new-array v4, v3, [B

    const/4 v5, 0x0

    invoke-static {v0, v5, v4, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aput-byte p1, v4, v1

    add-int/lit8 v1, v1, 0x1

    array-length p1, p2

    int-to-byte p1, p1

    aput-byte p1, v4, v1

    array-length p1, p2

    invoke-static {p2, v5, v4, v2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-interface {p0, v4, v5, v3}, Lorg/bouncycastle/crypto/Xof;->update([BII)V

    return-void
.end method

.method private static encodePoint(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;[BI)V
    .registers 4

    iget-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    invoke-static {v0, p1, p2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->encode([I[BI)V

    add-int/lit8 p2, p2, 0x38

    iget-object p0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    const/4 v0, 0x0

    aget p0, p0, v0

    and-int/lit8 p0, p0, 0x1

    shl-int/lit8 p0, p0, 0x7

    int-to-byte p0, p0

    aput-byte p0, p1, p2

    return-void
.end method

.method public static encodePublicPoint(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;[BI)V
    .registers 5

    iget-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;->data:[I

    const/16 v1, 0x10

    invoke-static {v0, v1, p1, p2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->encode([II[BI)V

    add-int/lit8 p2, p2, 0x38

    iget-object p0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;->data:[I

    const/4 v0, 0x0

    aget p0, p0, v0

    and-int/lit8 p0, p0, 0x1

    shl-int/lit8 p0, p0, 0x7

    int-to-byte p0, p0

    aput-byte p0, p1, p2

    return-void
.end method

.method private static encodeResult(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;[BI)I
    .registers 5

    new-instance v0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    invoke-static {p0, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->normalizeToAffine(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)V

    invoke-static {v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->checkPoint(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)I

    move-result p0

    invoke-static {v0, p1, p2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->encodePoint(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;[BI)V

    return p0
.end method

.method private static exportPoint(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)Lorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;
    .registers 4

    const/16 v0, 0x20

    new-array v0, v0, [I

    iget-object v1, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    const/4 v2, 0x0

    invoke-static {v1, v2, v0, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    iget-object p0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    const/16 v1, 0x10

    invoke-static {p0, v2, v0, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    new-instance p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;

    invoke-direct {p0, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;-><init>([I)V

    return-object p0
.end method

.method public static generatePrivateKey(Ljava/security/SecureRandom;[B)V
    .registers 4

    array-length v0, p1

    const/16 v1, 0x39

    if-ne v0, v1, :cond_9

    invoke-virtual {p0, p1}, Ljava/security/SecureRandom;->nextBytes([B)V

    return-void

    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "k"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static generatePublicKey([BI)Lorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;
    .registers 6

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->createXof()Lorg/bouncycastle/crypto/Xof;

    move-result-object v0

    const/16 v1, 0x72

    new-array v2, v1, [B

    const/16 v3, 0x39

    invoke-interface {v0, p0, p1, v3}, Lorg/bouncycastle/crypto/Xof;->update([BII)V

    const/4 p0, 0x0

    invoke-interface {v0, v2, p0, v1}, Lorg/bouncycastle/crypto/Xof;->doFinal([BII)I

    new-array p1, v3, [B

    invoke-static {v2, p0, p1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pruneScalar([BI[B)V

    new-instance p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    invoke-static {p1, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->scalarMultBase([BLorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    new-instance p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    invoke-direct {p1, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    invoke-static {p0, p1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->normalizeToAffine(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)V

    invoke-static {p1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->checkPoint(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)I

    move-result p0

    if-eqz p0, :cond_32

    invoke-static {p1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->exportPoint(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)Lorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;

    move-result-object p0

    return-object p0

    :cond_32
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public static generatePublicKey([BI[BI)V
    .registers 8

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->createXof()Lorg/bouncycastle/crypto/Xof;

    move-result-object v0

    const/16 v1, 0x72

    new-array v2, v1, [B

    const/16 v3, 0x39

    invoke-interface {v0, p0, p1, v3}, Lorg/bouncycastle/crypto/Xof;->update([BII)V

    const/4 p0, 0x0

    invoke-interface {v0, v2, p0, v1}, Lorg/bouncycastle/crypto/Xof;->doFinal([BII)I

    new-array p1, v3, [B

    invoke-static {v2, p0, p1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pruneScalar([BI[B)V

    invoke-static {p1, p2, p3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->scalarMultBaseEncoded([B[BI)V

    return-void
.end method

.method private static getWindow4([II)I
    .registers 3

    ushr-int/lit8 v0, p1, 0x3

    and-int/lit8 p1, p1, 0x7

    shl-int/lit8 p1, p1, 0x2

    aget p0, p0, v0

    ushr-int/2addr p0, p1

    and-int/lit8 p0, p0, 0xf

    return p0
.end method

.method private static implSign(Lorg/bouncycastle/crypto/Xof;[B[B[BI[BB[BII[BI)V
    .registers 16

    invoke-static {p0, p6, p5}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->dom4(Lorg/bouncycastle/crypto/Xof;B[B)V

    const/16 v0, 0x39

    invoke-interface {p0, p1, v0, v0}, Lorg/bouncycastle/crypto/Xof;->update([BII)V

    invoke-interface {p0, p7, p8, p9}, Lorg/bouncycastle/crypto/Xof;->update([BII)V

    array-length v1, p1

    const/4 v2, 0x0

    invoke-interface {p0, p1, v2, v1}, Lorg/bouncycastle/crypto/Xof;->doFinal([BII)I

    invoke-static {p1}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->reduce912([B)[B

    move-result-object v1

    new-array v3, v0, [B

    invoke-static {v1, v3, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->scalarMultBaseEncoded([B[BI)V

    invoke-static {p0, p6, p5}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->dom4(Lorg/bouncycastle/crypto/Xof;B[B)V

    invoke-interface {p0, v3, v2, v0}, Lorg/bouncycastle/crypto/Xof;->update([BII)V

    invoke-interface {p0, p3, p4, v0}, Lorg/bouncycastle/crypto/Xof;->update([BII)V

    invoke-interface {p0, p7, p8, p9}, Lorg/bouncycastle/crypto/Xof;->update([BII)V

    array-length p3, p1

    invoke-interface {p0, p1, v2, p3}, Lorg/bouncycastle/crypto/Xof;->doFinal([BII)I

    invoke-static {p1}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->reduce912([B)[B

    move-result-object p0

    invoke-static {v1, p0, p2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->calculateS([B[B[B)[B

    move-result-object p0

    invoke-static {v3, v2, p10, p11, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p11, v0

    invoke-static {p0, v2, p10, p11, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method private static implSign([BI[BB[BII[BI)V
    .registers 22

    invoke-static {p2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->checkContextVar([B)Z

    move-result v0

    if-eqz v0, :cond_38

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->createXof()Lorg/bouncycastle/crypto/Xof;

    move-result-object v1

    const/16 v0, 0x72

    new-array v2, v0, [B

    const/16 v3, 0x39

    move-object v4, p0

    move v5, p1

    invoke-interface {v1, p0, p1, v3}, Lorg/bouncycastle/crypto/Xof;->update([BII)V

    const/4 v4, 0x0

    invoke-interface {v1, v2, v4, v0}, Lorg/bouncycastle/crypto/Xof;->doFinal([BII)I

    new-array v0, v3, [B

    invoke-static {v2, v4, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pruneScalar([BI[B)V

    new-array v5, v3, [B

    invoke-static {v0, v5, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->scalarMultBaseEncoded([B[BI)V

    const/4 v6, 0x0

    move-object v3, v0

    move-object v4, v5

    move v5, v6

    move-object v6, p2

    move/from16 v7, p3

    move-object/from16 v8, p4

    move/from16 v9, p5

    move/from16 v10, p6

    move-object/from16 v11, p7

    move/from16 v12, p8

    invoke-static/range {v1 .. v12}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->implSign(Lorg/bouncycastle/crypto/Xof;[B[B[BI[BB[BII[BI)V

    return-void

    :cond_38
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "ctx"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static implSign([BI[BI[BB[BII[BI)V
    .registers 24

    invoke-static/range {p4 .. p4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->checkContextVar([B)Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->createXof()Lorg/bouncycastle/crypto/Xof;

    move-result-object v1

    const/16 v0, 0x72

    new-array v2, v0, [B

    const/16 v3, 0x39

    move-object v4, p0

    move v5, p1

    invoke-interface {v1, p0, p1, v3}, Lorg/bouncycastle/crypto/Xof;->update([BII)V

    const/4 v4, 0x0

    invoke-interface {v1, v2, v4, v0}, Lorg/bouncycastle/crypto/Xof;->doFinal([BII)I

    new-array v3, v3, [B

    invoke-static {v2, v4, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pruneScalar([BI[B)V

    move-object v4, p2

    move/from16 v5, p3

    move-object/from16 v6, p4

    move/from16 v7, p5

    move-object/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    move-object/from16 v11, p9

    move/from16 v12, p10

    invoke-static/range {v1 .. v12}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->implSign(Lorg/bouncycastle/crypto/Xof;[B[B[BI[BB[BII[BI)V

    return-void

    :cond_33
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "ctx"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static implVerify([BILorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;[BB[BII)Z
    .registers 22

    move-object v0, p0

    move v1, p1

    move-object/from16 v2, p2

    invoke-static/range {p3 .. p3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->checkContextVar([B)Z

    move-result v3

    if-eqz v3, :cond_a6

    const/16 v3, 0x39

    invoke-static {p0, p1, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->copy([BII)[B

    move-result-object v4

    add-int/2addr v1, v3

    invoke-static {p0, v1, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->copy([BII)[B

    move-result-object v0

    invoke-static {v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->checkPointVar([B)Z

    move-result v1

    const/4 v5, 0x0

    if-nez v1, :cond_1d

    return v5

    :cond_1d
    const/16 v1, 0xe

    new-array v6, v1, [I

    invoke-static {v0, v6}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->checkVar([B[I)Z

    move-result v0

    if-nez v0, :cond_28

    return v5

    :cond_28
    new-instance v0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    const/4 v7, 0x0

    invoke-direct {v0, v7}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    const/4 v8, 0x1

    invoke-static {v4, v8, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->decodePointVar([BZLorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)Z

    move-result v8

    if-nez v8, :cond_36

    return v5

    :cond_36
    new-instance v8, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    invoke-direct {v8, v7}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    iget-object v9, v2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;->data:[I

    iget-object v10, v8, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    invoke-static {v9, v10}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->negate([I[I)V

    iget-object v9, v2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;->data:[I

    const/16 v10, 0x10

    iget-object v11, v8, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    invoke-static {v9, v10, v11, v5}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    new-array v9, v3, [B

    invoke-static {v2, v9, v5}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->encodePublicPoint(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;[BI)V

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->createXof()Lorg/bouncycastle/crypto/Xof;

    move-result-object v2

    const/16 v10, 0x72

    new-array v11, v10, [B

    move-object/from16 v12, p3

    move/from16 v13, p4

    invoke-static {v2, v13, v12}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->dom4(Lorg/bouncycastle/crypto/Xof;B[B)V

    invoke-interface {v2, v4, v5, v3}, Lorg/bouncycastle/crypto/Xof;->update([BII)V

    invoke-interface {v2, v9, v5, v3}, Lorg/bouncycastle/crypto/Xof;->update([BII)V

    move-object/from16 v3, p5

    move/from16 v4, p6

    move/from16 v9, p7

    invoke-interface {v2, v3, v4, v9}, Lorg/bouncycastle/crypto/Xof;->update([BII)V

    invoke-interface {v2, v11, v5, v10}, Lorg/bouncycastle/crypto/Xof;->doFinal([BII)I

    invoke-static {v11}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->reduce912([B)[B

    move-result-object v2

    new-array v1, v1, [I

    invoke-static {v2, v1}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->decode([B[I)V

    const/16 v2, 0x8

    new-array v3, v2, [I

    new-array v2, v2, [I

    invoke-static {v1, v3, v2}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->reduceBasisVar([I[I[I)Z

    move-result v1

    if-eqz v1, :cond_a0

    invoke-static {v6, v2, v6}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->multiply225Var([I[I[I)V

    new-instance v1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    invoke-direct {v1, v7}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    move-object p0, v6

    move-object p1, v3

    move-object/from16 p2, v8

    move-object/from16 p3, v2

    move-object/from16 p4, v0

    move-object/from16 p5, v1

    invoke-static/range {p0 .. p5}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->scalarMultStraus225Var([I[ILorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;[ILorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    invoke-static {v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->normalizeToNeutralElementVar(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)Z

    move-result v0

    return v0

    :cond_a0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :cond_a6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "ctx"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static implVerify([BI[BI[BB[BII)Z
    .registers 23

    move-object v0, p0

    move v1, p1

    invoke-static/range {p4 .. p4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->checkContextVar([B)Z

    move-result v2

    if-eqz v2, :cond_a5

    const/16 v2, 0x39

    invoke-static {p0, p1, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->copy([BII)[B

    move-result-object v3

    add-int/2addr v1, v2

    invoke-static {p0, v1, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->copy([BII)[B

    move-result-object v0

    move-object/from16 v1, p2

    move/from16 v4, p3

    invoke-static {v1, v4, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->copy([BII)[B

    move-result-object v1

    invoke-static {v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->checkPointVar([B)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_23

    return v5

    :cond_23
    const/16 v4, 0xe

    new-array v6, v4, [I

    invoke-static {v0, v6}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->checkVar([B[I)Z

    move-result v0

    if-nez v0, :cond_2e

    return v5

    :cond_2e
    invoke-static {v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->checkPointFullVar([B)Z

    move-result v0

    if-nez v0, :cond_35

    return v5

    :cond_35
    new-instance v0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    const/4 v7, 0x0

    invoke-direct {v0, v7}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    const/4 v8, 0x1

    invoke-static {v3, v8, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->decodePointVar([BZLorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)Z

    move-result v9

    if-nez v9, :cond_43

    return v5

    :cond_43
    new-instance v9, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    invoke-direct {v9, v7}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    invoke-static {v1, v8, v9}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->decodePointVar([BZLorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)Z

    move-result v8

    if-nez v8, :cond_4f

    return v5

    :cond_4f
    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->createXof()Lorg/bouncycastle/crypto/Xof;

    move-result-object v8

    const/16 v10, 0x72

    new-array v11, v10, [B

    move-object/from16 v12, p4

    move/from16 v13, p5

    invoke-static {v8, v13, v12}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->dom4(Lorg/bouncycastle/crypto/Xof;B[B)V

    invoke-interface {v8, v3, v5, v2}, Lorg/bouncycastle/crypto/Xof;->update([BII)V

    invoke-interface {v8, v1, v5, v2}, Lorg/bouncycastle/crypto/Xof;->update([BII)V

    move-object/from16 v1, p6

    move/from16 v2, p7

    move/from16 v3, p8

    invoke-interface {v8, v1, v2, v3}, Lorg/bouncycastle/crypto/Xof;->update([BII)V

    invoke-interface {v8, v11, v5, v10}, Lorg/bouncycastle/crypto/Xof;->doFinal([BII)I

    invoke-static {v11}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->reduce912([B)[B

    move-result-object v1

    new-array v2, v4, [I

    invoke-static {v1, v2}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->decode([B[I)V

    const/16 v1, 0x8

    new-array v3, v1, [I

    new-array v1, v1, [I

    invoke-static {v2, v3, v1}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->reduceBasisVar([I[I[I)Z

    move-result v2

    if-eqz v2, :cond_9f

    invoke-static {v6, v1, v6}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->multiply225Var([I[I[I)V

    new-instance v2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    invoke-direct {v2, v7}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    move-object p0, v6

    move-object p1, v3

    move-object/from16 p2, v9

    move-object/from16 p3, v1

    move-object/from16 p4, v0

    move-object/from16 p5, v2

    invoke-static/range {p0 .. p5}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->scalarMultStraus225Var([I[ILorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;[ILorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    invoke-static {v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->normalizeToNeutralElementVar(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)Z

    move-result v0

    return v0

    :cond_9f
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :cond_a5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "ctx"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static invertZs([Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V
    .registers 8

    array-length v0, p0

    invoke-static {v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->createTable(I)[I

    move-result-object v1

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v2

    const/4 v3, 0x0

    aget-object v4, p0, v3

    iget-object v4, v4, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v4, v3, v2, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    invoke-static {v2, v3, v1, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    move v4, v3

    :goto_15
    add-int/lit8 v5, v4, 0x1

    if-ge v5, v0, :cond_27

    aget-object v4, p0, v5

    iget-object v4, v4, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v2, v4, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    mul-int/lit8 v4, v5, 0x10

    invoke-static {v2, v3, v1, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    move v4, v5

    goto :goto_15

    :cond_27
    invoke-static {v2, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->invVar([I[I)V

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v0

    :goto_2e
    if-lez v4, :cond_4a

    add-int/lit8 v5, v4, -0x1

    mul-int/lit8 v6, v5, 0x10

    invoke-static {v1, v6, v0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    invoke-static {v0, v2, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    aget-object v6, p0, v4

    iget-object v6, v6, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v2, v6, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    aget-object v4, p0, v4

    iget-object v4, v4, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v0, v3, v4, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    move v4, v5

    goto :goto_2e

    :cond_4a
    aget-object p0, p0, v3

    iget-object p0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v2, v3, p0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    return-void
.end method

.method private static normalizeToAffine(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)V
    .registers 5

    iget-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    iget-object v1, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    invoke-static {v0, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->inv([I[I)V

    iget-object v0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    iget-object v1, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    iget-object v2, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    invoke-static {v0, v1, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object v0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    iget-object p0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    iget-object v1, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    invoke-static {v0, p0, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object p0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    invoke-static {p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->normalize([I)V

    iget-object p0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    invoke-static {p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->normalize([I)V

    return-void
.end method

.method private static normalizeToNeutralElementVar(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)Z
    .registers 2

    iget-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->normalize([I)V

    iget-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->normalize([I)V

    iget-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->normalize([I)V

    iget-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->isZeroVar([I)Z

    move-result v0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->isZeroVar([I)Z

    move-result v0

    if-nez v0, :cond_2b

    iget-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    iget-object p0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v0, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->areEqualVar([I[I)Z

    move-result p0

    if-eqz p0, :cond_2b

    const/4 p0, 0x1

    goto :goto_2c

    :cond_2b
    const/4 p0, 0x0

    :goto_2c
    return p0
.end method

.method private static pointAdd(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V
    .registers 11

    iget-object v0, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r1:[I

    iget-object v1, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r2:[I

    iget-object v2, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r3:[I

    iget-object v3, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r4:[I

    iget-object v4, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r5:[I

    iget-object v5, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r6:[I

    iget-object p2, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r7:[I

    iget-object v6, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v6, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sqr([I[I)V

    iget-object v6, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    iget-object v7, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {v6, v7, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object v6, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    iget-object v7, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {v6, v7, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    invoke-static {v1, v2, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    const v6, 0x98a9

    invoke-static {v3, v6, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([II[I)V

    invoke-static {v0, v3, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    invoke-static {v0, v3, v5}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sub([I[I[I)V

    iget-object v6, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    iget-object p0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    invoke-static {v6, p0, p2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    iget-object p0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    iget-object v6, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {p0, v6, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    invoke-static {p2, v3, p2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    invoke-static {v2, v1, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    invoke-static {v2, v1, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sub([I[I[I)V

    invoke-static {v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->carry([I)V

    invoke-static {p2, v0, p2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sub([I[I[I)V

    iget-object p0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {p2, p0, p2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object p0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v3, p0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object p0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {v4, p2, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object p0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {v3, v5, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object p0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v4, v5, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    return-void
.end method

.method private static pointAdd(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V
    .registers 12

    iget-object v0, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r0:[I

    iget-object v1, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r1:[I

    iget-object v2, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r2:[I

    iget-object v3, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r3:[I

    iget-object v4, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r4:[I

    iget-object v5, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r5:[I

    iget-object v6, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r6:[I

    iget-object p2, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r7:[I

    iget-object v7, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    iget-object v8, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v7, v8, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    invoke-static {v0, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sqr([I[I)V

    iget-object v7, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    iget-object v8, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {v7, v8, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object v7, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    iget-object v8, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {v7, v8, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    invoke-static {v2, v3, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    const v7, 0x98a9

    invoke-static {v4, v7, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([II[I)V

    invoke-static {v1, v4, v5}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    invoke-static {v1, v4, v6}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sub([I[I[I)V

    iget-object v7, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    iget-object p0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {v7, p0, p2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    iget-object p0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    iget-object v7, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {p0, v7, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    invoke-static {p2, v4, p2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    invoke-static {v3, v2, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    invoke-static {v3, v2, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sub([I[I[I)V

    invoke-static {v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->carry([I)V

    invoke-static {p2, v1, p2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sub([I[I[I)V

    invoke-static {p2, v0, p2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    invoke-static {v4, v0, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object p0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {v5, p2, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object p0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {v4, v6, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object p0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v5, v6, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    return-void
.end method

.method private static pointAddVar(ZLorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V
    .registers 15

    iget-object v0, p3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r1:[I

    iget-object v1, p3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r2:[I

    iget-object v2, p3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r3:[I

    iget-object v3, p3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r4:[I

    iget-object v4, p3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r5:[I

    iget-object v5, p3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r6:[I

    iget-object p3, p3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r7:[I

    if-eqz p0, :cond_1c

    iget-object p0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    iget-object v6, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    invoke-static {p0, v6, p3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sub([I[I[I)V

    move-object v8, v0

    move-object v7, v3

    move-object v6, v4

    move-object p0, v5

    goto :goto_27

    :cond_1c
    iget-object p0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    iget-object v6, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    invoke-static {p0, v6, p3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    move-object v7, v0

    move-object v8, v3

    move-object p0, v4

    move-object v6, v5

    :goto_27
    iget-object v9, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v9, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sqr([I[I)V

    iget-object v9, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    iget-object v10, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {v9, v10, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object p1, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    iget-object v9, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {p1, v9, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    invoke-static {v1, v2, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    const p1, 0x98a9

    invoke-static {v3, p1, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([II[I)V

    invoke-static {v0, v3, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    invoke-static {v0, v3, v6}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sub([I[I[I)V

    iget-object p0, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    iget-object p1, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {p0, p1, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    invoke-static {p3, v3, p3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    invoke-static {v2, v1, v7}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    invoke-static {v2, v1, v8}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sub([I[I[I)V

    invoke-static {v7}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->carry([I)V

    invoke-static {p3, v0, p3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sub([I[I[I)V

    iget-object p0, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {p3, p0, p3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object p0, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v3, p0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object p0, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {v4, p3, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object p0, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {v3, v5, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object p0, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v4, v5, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    return-void
.end method

.method private static pointAddVar(ZLorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V
    .registers 16

    iget-object v0, p3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r0:[I

    iget-object v1, p3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r1:[I

    iget-object v2, p3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r2:[I

    iget-object v3, p3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r3:[I

    iget-object v4, p3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r4:[I

    iget-object v5, p3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r5:[I

    iget-object v6, p3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r6:[I

    iget-object p3, p3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r7:[I

    if-eqz p0, :cond_1e

    iget-object p0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    iget-object v7, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {p0, v7, p3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sub([I[I[I)V

    move-object v9, v1

    move-object v8, v4

    move-object v7, v5

    move-object p0, v6

    goto :goto_29

    :cond_1e
    iget-object p0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    iget-object v7, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {p0, v7, p3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    move-object v8, v1

    move-object v9, v4

    move-object p0, v5

    move-object v7, v6

    :goto_29
    iget-object v10, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    iget-object v11, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v10, v11, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    invoke-static {v0, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sqr([I[I)V

    iget-object v10, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    iget-object v11, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {v10, v11, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object p1, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    iget-object v10, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {p1, v10, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    invoke-static {v2, v3, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    const p1, 0x98a9

    invoke-static {v4, p1, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([II[I)V

    invoke-static {v1, v4, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    invoke-static {v1, v4, v7}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sub([I[I[I)V

    iget-object p0, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    iget-object p1, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {p0, p1, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    invoke-static {p3, v4, p3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    invoke-static {v3, v2, v8}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    invoke-static {v3, v2, v9}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sub([I[I[I)V

    invoke-static {v8}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->carry([I)V

    invoke-static {p3, v1, p3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sub([I[I[I)V

    invoke-static {p3, v0, p3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    invoke-static {v4, v0, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object p0, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {v5, p3, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object p0, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {v4, v6, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object p0, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v5, v6, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    return-void
.end method

.method private static pointCopy(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V
    .registers 5

    iget-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    iget-object v1, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    const/4 v2, 0x0

    invoke-static {v0, v2, v1, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    iget-object p0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    iget-object v0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {p0, v2, v0, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    iget-object p0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->one([I)V

    return-void
.end method

.method private static pointCopy(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V
    .registers 5

    iget-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    iget-object v1, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    const/4 v2, 0x0

    invoke-static {v0, v2, v1, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    iget-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    iget-object v1, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {v0, v2, v1, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    iget-object p0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    iget-object p1, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {p0, v2, p1, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    return-void
.end method

.method private static pointDouble(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V
    .registers 9

    iget-object v0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r1:[I

    iget-object v1, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r2:[I

    iget-object v2, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r3:[I

    iget-object v3, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r4:[I

    iget-object v4, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r7:[I

    iget-object p1, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r0:[I

    iget-object v5, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    iget-object v6, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {v5, v6, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    invoke-static {v0, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sqr([I[I)V

    iget-object v5, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {v5, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sqr([I[I)V

    iget-object v5, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {v5, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sqr([I[I)V

    invoke-static {v1, v2, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    invoke-static {v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->carry([I)V

    iget-object v5, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v5, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sqr([I[I)V

    invoke-static {v4, v4, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->add([I[I[I)V

    invoke-static {v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->carry([I)V

    invoke-static {v3, v4, p1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sub([I[I[I)V

    invoke-static {v0, v3, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sub([I[I[I)V

    invoke-static {v1, v2, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->sub([I[I[I)V

    iget-object v2, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {v0, p1, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {v3, v1, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object p0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v3, p1, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    return-void
.end method

.method private static pointLookup(IILorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)V
    .registers 9

    mul-int/lit16 p0, p0, 0x200

    const/4 v0, 0x0

    move v1, v0

    :goto_4
    const/16 v2, 0x10

    if-ge v1, v2, :cond_23

    xor-int v2, v1, p1

    add-int/lit8 v2, v2, -0x1

    shr-int/lit8 v2, v2, 0x1f

    sget-object v3, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->PRECOMP_BASE_COMB:[I

    iget-object v4, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    invoke-static {v2, v3, p0, v4, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->cmov(I[II[II)V

    add-int/lit8 v3, p0, 0x10

    sget-object v4, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->PRECOMP_BASE_COMB:[I

    iget-object v5, p2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    invoke-static {v2, v4, v3, v5, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->cmov(I[II[II)V

    add-int/lit8 p0, p0, 0x20

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_23
    return-void
.end method

.method private static pointLookup([II[ILorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V
    .registers 10

    invoke-static {p0, p1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->getWindow4([II)I

    move-result p0

    ushr-int/lit8 p1, p0, 0x3

    xor-int/lit8 p1, p1, 0x1

    neg-int v0, p1

    xor-int/2addr p0, v0

    and-int/lit8 p0, p0, 0x7

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_f
    const/16 v3, 0x8

    if-ge v1, v3, :cond_31

    xor-int v3, v1, p0

    add-int/lit8 v3, v3, -0x1

    shr-int/lit8 v3, v3, 0x1f

    iget-object v4, p3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {v3, p2, v2, v4, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->cmov(I[II[II)V

    add-int/lit8 v4, v2, 0x10

    iget-object v5, p3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {v3, p2, v4, v5, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->cmov(I[II[II)V

    add-int/lit8 v4, v2, 0x20

    iget-object v5, p3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v3, p2, v4, v5, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->cmov(I[II[II)V

    add-int/lit8 v2, v2, 0x30

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_31
    iget-object p0, p3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {p1, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->cnegate(I[I)V

    return-void
.end method

.method private static pointLookup15([ILorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V
    .registers 5

    iget-object v0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    const/16 v1, 0x150

    const/4 v2, 0x0

    invoke-static {p0, v1, v0, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    const/16 v0, 0x160

    iget-object v1, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {p0, v0, v1, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    const/16 v0, 0x170

    iget-object p1, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {p0, v0, p1, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    return-void
.end method

.method private static pointPrecompute(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;[Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;IILorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V
    .registers 10

    new-instance v0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    invoke-static {p0, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointCopy(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    invoke-static {v0, p4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointDouble(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    new-instance v2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    invoke-direct {v2, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    aput-object v2, p1, p2

    invoke-static {p0, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointCopy(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    const/4 p0, 0x1

    :goto_17
    if-ge p0, p3, :cond_31

    add-int v2, p2, p0

    new-instance v3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    invoke-direct {v3, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    aput-object v3, p1, v2

    add-int/lit8 v4, v2, -0x1

    aget-object v4, p1, v4

    invoke-static {v4, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointCopy(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    aget-object v2, p1, v2

    invoke-static {v0, v2, p4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointAdd(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    add-int/lit8 p0, p0, 0x1

    goto :goto_17

    :cond_31
    return-void
.end method

.method private static pointPrecompute(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;ILorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)[I
    .registers 10

    new-instance v0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    invoke-static {p0, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointCopy(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    new-instance v2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    invoke-direct {v2, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    invoke-static {p0, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointCopy(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    invoke-static {v2, p2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointDouble(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    mul-int/lit8 p0, p1, 0x3

    invoke-static {p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->createTable(I)[I

    move-result-object p0

    const/4 v1, 0x0

    move v3, v1

    move v4, v3

    :goto_1d
    iget-object v5, v0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {v5, v1, p0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    add-int/lit8 v5, v3, 0x10

    iget-object v6, v0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {v6, v1, p0, v5}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    add-int/lit8 v5, v3, 0x20

    iget-object v6, v0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {v6, v1, p0, v5}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    add-int/lit8 v3, v3, 0x30

    add-int/lit8 v4, v4, 0x1

    if-ne v4, p1, :cond_37

    return-object p0

    :cond_37
    invoke-static {v2, v0, p2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointAdd(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    goto :goto_1d
.end method

.method private static pointSetNeutral(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V
    .registers 2

    iget-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->zero([I)V

    iget-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->one([I)V

    iget-object p0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    invoke-static {p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->one([I)V

    return-void
.end method

.method public static precompute()V
    .registers 17

    sget-object v1, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->PRECOMP_LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->PRECOMP_BASE_COMB:[I

    if-eqz v0, :cond_9

    monitor-exit v1

    return-void

    :cond_9
    const/16 v0, 0x90

    new-array v2, v0, [Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    new-instance v3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    new-instance v5, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    invoke-direct {v5, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    sget-object v6, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->B_x:[I

    iget-object v7, v5, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    const/4 v8, 0x0

    invoke-static {v6, v8, v7, v8}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    sget-object v6, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->B_y:[I

    iget-object v7, v5, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    invoke-static {v6, v8, v7, v8}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    const/16 v6, 0x20

    invoke-static {v5, v2, v8, v6, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointPrecompute(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;[Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;IILorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    new-instance v7, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    invoke-direct {v7, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    sget-object v9, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->B225_x:[I

    iget-object v10, v7, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    invoke-static {v9, v8, v10, v8}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    sget-object v9, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->B225_y:[I

    iget-object v10, v7, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    invoke-static {v9, v8, v10, v8}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    invoke-static {v7, v2, v6, v6, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointPrecompute(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;[Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;IILorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    new-instance v7, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    invoke-direct {v7, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    invoke-static {v5, v7}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointCopy(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    const/4 v5, 0x5

    new-array v9, v5, [Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    move v10, v8

    :goto_4e
    if-ge v10, v5, :cond_5a

    new-instance v11, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    invoke-direct {v11, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    aput-object v11, v9, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_4e

    :cond_5a
    move v11, v8

    const/16 v12, 0x40

    :goto_5d
    if-ge v11, v5, :cond_c5

    add-int/lit8 v13, v12, 0x1

    new-instance v14, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    invoke-direct {v14, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    aput-object v14, v2, v12

    move v12, v8

    :goto_69
    const/4 v15, 0x1

    if-ge v12, v5, :cond_91

    if-nez v12, :cond_72

    invoke-static {v7, v14}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointCopy(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    goto :goto_75

    :cond_72
    invoke-static {v7, v14, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointAdd(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    :goto_75
    invoke-static {v7, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointDouble(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    aget-object v5, v9, v12

    invoke-static {v7, v5}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointCopy(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    add-int v5, v11, v12

    const/16 v10, 0x8

    if-eq v5, v10, :cond_8d

    :goto_83
    const/16 v5, 0x12

    if-ge v15, v5, :cond_8d

    invoke-static {v7, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointDouble(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    add-int/lit8 v15, v15, 0x1

    goto :goto_83

    :cond_8d
    add-int/lit8 v12, v12, 0x1

    const/4 v5, 0x5

    goto :goto_69

    :cond_91
    iget-object v5, v14, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    iget-object v10, v14, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {v5, v10}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->negate([I[I)V

    move v5, v8

    move v12, v13

    :goto_9a
    const/4 v10, 0x4

    if-ge v5, v10, :cond_c1

    shl-int v10, v15, v5

    move v13, v8

    :goto_a0
    if-ge v13, v10, :cond_bd

    new-instance v14, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    invoke-direct {v14, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    aput-object v14, v2, v12

    sub-int v16, v12, v10

    aget-object v15, v2, v16

    invoke-static {v15, v14}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointCopy(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    aget-object v14, v9, v5

    aget-object v15, v2, v12

    invoke-static {v14, v15, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointAdd(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    add-int/lit8 v13, v13, 0x1

    add-int/lit8 v12, v12, 0x1

    const/4 v15, 0x1

    goto :goto_a0

    :cond_bd
    add-int/lit8 v5, v5, 0x1

    const/4 v15, 0x1

    goto :goto_9a

    :cond_c1
    add-int/lit8 v11, v11, 0x1

    const/4 v5, 0x5

    goto :goto_5d

    :cond_c5
    invoke-static {v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->invertZs([Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    new-array v3, v6, [Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    sput-object v3, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->PRECOMP_BASE_WNAF:[Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    move v3, v8

    :goto_cd
    if-ge v3, v6, :cond_f9

    aget-object v5, v2, v3

    sget-object v7, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->PRECOMP_BASE_WNAF:[Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    new-instance v9, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    invoke-direct {v9, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    aput-object v9, v7, v3

    iget-object v7, v5, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    iget-object v10, v5, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    iget-object v11, v9, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    invoke-static {v7, v10, v11}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object v7, v9, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    invoke-static {v7}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->normalize([I)V

    iget-object v7, v5, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    iget-object v5, v5, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    iget-object v10, v9, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    invoke-static {v7, v5, v10}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object v5, v9, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    invoke-static {v5}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->normalize([I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_cd

    :cond_f9
    new-array v3, v6, [Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    sput-object v3, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->PRECOMP_BASE225_WNAF:[Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    move v3, v8

    :goto_fe
    if-ge v3, v6, :cond_12c

    add-int v5, v6, v3

    aget-object v5, v2, v5

    sget-object v7, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->PRECOMP_BASE225_WNAF:[Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    new-instance v9, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    invoke-direct {v9, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    aput-object v9, v7, v3

    iget-object v7, v5, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    iget-object v10, v5, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    iget-object v11, v9, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    invoke-static {v7, v10, v11}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object v7, v9, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    invoke-static {v7}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->normalize([I)V

    iget-object v7, v5, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    iget-object v5, v5, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    iget-object v10, v9, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    invoke-static {v7, v5, v10}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object v5, v9, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    invoke-static {v5}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->normalize([I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_fe

    :cond_12c
    const/16 v3, 0xa0

    invoke-static {v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->createTable(I)[I

    move-result-object v3

    sput-object v3, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->PRECOMP_BASE_COMB:[I

    move v3, v8

    const/16 v10, 0x40

    :goto_137
    if-ge v10, v0, :cond_16c

    aget-object v4, v2, v10

    iget-object v5, v4, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    iget-object v6, v4, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    iget-object v7, v4, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {v5, v6, v7}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object v5, v4, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {v5}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->normalize([I)V

    iget-object v5, v4, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    iget-object v6, v4, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    iget-object v7, v4, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {v5, v6, v7}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->mul([I[I[I)V

    iget-object v5, v4, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {v5}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->normalize([I)V

    iget-object v5, v4, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    sget-object v6, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->PRECOMP_BASE_COMB:[I

    invoke-static {v5, v8, v6, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    add-int/lit8 v5, v3, 0x10

    iget-object v4, v4, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    sget-object v6, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->PRECOMP_BASE_COMB:[I

    invoke-static {v4, v8, v6, v5}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    add-int/lit8 v3, v3, 0x20

    add-int/lit8 v10, v10, 0x1

    goto :goto_137

    :cond_16c
    monitor-exit v1

    return-void

    :catchall_16e
    move-exception v0

    monitor-exit v1
    :try_end_170
    .catchall {:try_start_3 .. :try_end_170} :catchall_16e

    throw v0
.end method

.method private static pruneScalar([BI[B)V
    .registers 5

    const/4 v0, 0x0

    const/16 v1, 0x38

    invoke-static {p0, p1, p2, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aget-byte p0, p2, v0

    and-int/lit16 p0, p0, 0xfc

    int-to-byte p0, p0

    aput-byte p0, p2, v0

    const/16 p0, 0x37

    aget-byte p1, p2, p0

    or-int/lit16 p1, p1, 0x80

    int-to-byte p1, p1

    aput-byte p1, p2, p0

    aput-byte v0, p2, v1

    return-void
.end method

.method private static scalarMult([BLorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V
    .registers 8

    const/16 v0, 0xf

    new-array v0, v0, [I

    invoke-static {p0, v0}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->decode([B[I)V

    const/16 p0, 0x1c1

    invoke-static {p0, v0, v0}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->toSignedDigits(I[I[I)V

    new-instance p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    new-instance v2, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;

    invoke-direct {v2, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    const/16 v1, 0x8

    invoke-static {p1, v1, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointPrecompute(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;ILorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)[I

    move-result-object v1

    invoke-static {v1, p2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointLookup15([ILorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    invoke-static {p1, p2, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointAdd(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    const/16 p1, 0x6f

    :cond_25
    invoke-static {v0, p1, v1, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointLookup([II[ILorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    invoke-static {p0, p2, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointAdd(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    add-int/lit8 p1, p1, -0x1

    if-gez p1, :cond_30

    return-void

    :cond_30
    const/4 v3, 0x0

    :goto_31
    const/4 v4, 0x4

    if-ge v3, v4, :cond_25

    invoke-static {p2, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointDouble(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_31
.end method

.method private static scalarMultBase([BLorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V
    .registers 15

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->precompute()V

    const/16 v0, 0xf

    new-array v1, v0, [I

    invoke-static {p0, v1}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->decode([B[I)V

    const/16 p0, 0x1c2

    invoke-static {p0, v1, v1}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->toSignedDigits(I[I[I)V

    new-instance p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    new-instance v3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;

    invoke-direct {v3, v2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    invoke-static {p1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointSetNeutral(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    const/16 v2, 0x11

    :goto_1f
    const/4 v4, 0x0

    move v6, v2

    move v5, v4

    :goto_22
    const/4 v7, 0x5

    if-ge v5, v7, :cond_50

    move v8, v4

    move v9, v8

    :goto_27
    const/4 v10, 0x1

    if-ge v8, v7, :cond_3c

    ushr-int/lit8 v11, v6, 0x5

    aget v11, v1, v11

    and-int/lit8 v12, v6, 0x1f

    ushr-int/2addr v11, v12

    shl-int/2addr v10, v8

    not-int v10, v10

    and-int/2addr v9, v10

    shl-int v10, v11, v8

    xor-int/2addr v9, v10

    add-int/lit8 v6, v6, 0x12

    add-int/lit8 v8, v8, 0x1

    goto :goto_27

    :cond_3c
    ushr-int/lit8 v7, v9, 0x4

    and-int/2addr v7, v10

    neg-int v8, v7

    xor-int/2addr v8, v9

    and-int/2addr v8, v0

    invoke-static {v5, v8, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointLookup(IILorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)V

    iget-object v8, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    invoke-static {v7, v8}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->cnegate(I[I)V

    invoke-static {p0, p1, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointAdd(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_22

    :cond_50
    add-int/lit8 v2, v2, -0x1

    if-gez v2, :cond_55

    return-void

    :cond_55
    invoke-static {p1, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointDouble(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    goto :goto_1f
.end method

.method private static scalarMultBaseEncoded([B[BI)V
    .registers 5

    new-instance v0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    invoke-static {p0, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->scalarMultBase([BLorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    invoke-static {v0, p1, p2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->encodeResult(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;[BI)I

    move-result p0

    if-eqz p0, :cond_10

    return-void

    :cond_10
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public static scalarMultBaseXY(Lorg/bouncycastle/math/ec/rfc7748/X448$Friend;[BI[I[I)V
    .registers 5

    if-eqz p0, :cond_2a

    const/16 p0, 0x39

    new-array p0, p0, [B

    invoke-static {p1, p2, p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pruneScalar([BI[B)V

    new-instance p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    invoke-static {p0, p1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->scalarMultBase([BLorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    invoke-static {p1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->checkPoint(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)I

    move-result p0

    if-eqz p0, :cond_24

    iget-object p0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    const/4 p2, 0x0

    invoke-static {p0, p2, p3, p2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    iget-object p0, p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {p0, p2, p4, p2}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->copy([II[II)V

    return-void

    :cond_24
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    :cond_2a
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "This method is only for use by X448"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static scalarMultOrderVar(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V
    .registers 9

    const/16 v0, 0x1bf

    new-array v0, v0, [B

    const/4 v1, 0x5

    invoke-static {v1, v0}, Lorg/bouncycastle/math/ec/rfc8032/Scalar448;->getOrderWnafVar(I[B)V

    const/16 v1, 0x8

    new-array v2, v1, [Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    new-instance v3, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    const/4 v4, 0x0

    invoke-static {p0, v2, v4, v1, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointPrecompute(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;[Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;IILorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    invoke-static {p1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointSetNeutral(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    const/16 p0, 0x1be

    :goto_1b
    aget-byte v1, v0, p0

    if-eqz v1, :cond_2e

    shr-int/lit8 v5, v1, 0x1

    shr-int/lit8 v6, v1, 0x1f

    xor-int/2addr v5, v6

    if-gez v1, :cond_28

    const/4 v1, 0x1

    goto :goto_29

    :cond_28
    move v1, v4

    :goto_29
    aget-object v5, v2, v5

    invoke-static {v1, v5, p1, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointAddVar(ZLorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    :cond_2e
    add-int/lit8 p0, p0, -0x1

    if-gez p0, :cond_33

    return-void

    :cond_33
    invoke-static {p1, v3}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointDouble(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    goto :goto_1b
.end method

.method private static scalarMultStraus225Var([I[ILorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;[ILorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V
    .registers 13

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->precompute()V

    const/16 v0, 0x1c2

    new-array v0, v0, [B

    const/16 v1, 0xe1

    new-array v2, v1, [B

    new-array v3, v1, [B

    const/4 v4, 0x7

    invoke-static {p0, v4, v0}, Lorg/bouncycastle/math/ec/rfc8032/Wnaf;->getSignedVar([II[B)V

    const/4 p0, 0x5

    invoke-static {p1, p0, v2}, Lorg/bouncycastle/math/ec/rfc8032/Wnaf;->getSignedVar([II[B)V

    invoke-static {p3, p0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Wnaf;->getSignedVar([II[B)V

    const/16 p0, 0x8

    new-array p1, p0, [Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    new-array p3, p0, [Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;

    new-instance v4, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    const/4 v5, 0x0

    invoke-static {p2, p1, v5, p0, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointPrecompute(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;[Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;IILorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    invoke-static {p4, p3, v5, p0, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointPrecompute(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;[Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;IILorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    invoke-static {p5}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointSetNeutral(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;)V

    :goto_2e
    add-int/lit8 p0, v1, -0x1

    if-ltz p0, :cond_44

    aget-byte p2, v0, p0

    add-int/lit16 v1, v1, 0xe0

    aget-byte p4, v0, v1

    or-int/2addr p2, p4

    aget-byte p4, v2, p0

    or-int/2addr p2, p4

    aget-byte p4, v3, p0

    or-int/2addr p2, p4

    if-eqz p2, :cond_42

    goto :goto_44

    :cond_42
    move v1, p0

    goto :goto_2e

    :cond_44
    :goto_44
    if-ltz p0, :cond_9e

    aget-byte p2, v0, p0

    const/4 p4, 0x1

    if-eqz p2, :cond_5c

    shr-int/lit8 v1, p2, 0x1

    shr-int/lit8 v6, p2, 0x1f

    xor-int/2addr v1, v6

    if-gez p2, :cond_54

    move p2, p4

    goto :goto_55

    :cond_54
    move p2, v5

    :goto_55
    sget-object v6, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->PRECOMP_BASE_WNAF:[Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    aget-object v1, v6, v1

    invoke-static {p2, v1, p5, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointAddVar(ZLorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    :cond_5c
    add-int/lit16 p2, p0, 0xe1

    aget-byte p2, v0, p2

    if-eqz p2, :cond_73

    shr-int/lit8 v1, p2, 0x1

    shr-int/lit8 v6, p2, 0x1f

    xor-int/2addr v1, v6

    if-gez p2, :cond_6b

    move p2, p4

    goto :goto_6c

    :cond_6b
    move p2, v5

    :goto_6c
    sget-object v6, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->PRECOMP_BASE225_WNAF:[Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    aget-object v1, v6, v1

    invoke-static {p2, v1, p5, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointAddVar(ZLorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    :cond_73
    aget-byte p2, v2, p0

    if-eqz p2, :cond_86

    shr-int/lit8 v1, p2, 0x1

    shr-int/lit8 v6, p2, 0x1f

    xor-int/2addr v1, v6

    if-gez p2, :cond_80

    move p2, p4

    goto :goto_81

    :cond_80
    move p2, v5

    :goto_81
    aget-object v1, p1, v1

    invoke-static {p2, v1, p5, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointAddVar(ZLorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    :cond_86
    aget-byte p2, v3, p0

    if-eqz p2, :cond_98

    shr-int/lit8 v1, p2, 0x1

    shr-int/lit8 v6, p2, 0x1f

    xor-int/2addr v1, v6

    if-gez p2, :cond_92

    goto :goto_93

    :cond_92
    move p4, v5

    :goto_93
    aget-object p2, p3, v1

    invoke-static {p4, p2, p5, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointAddVar(ZLorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    :cond_98
    invoke-static {p5, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointDouble(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    add-int/lit8 p0, p0, -0x1

    goto :goto_44

    :cond_9e
    invoke-static {p5, v4}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->pointDouble(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;)V

    return-void
.end method

.method public static sign([BI[BI[B[BII[BI)V
    .registers 21

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move-object/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    invoke-static/range {v0 .. v10}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->implSign([BI[BI[BB[BII[BI)V

    return-void
.end method

.method public static sign([BI[B[BII[BI)V
    .registers 17

    const/4 v3, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    move-object v7, p6

    move/from16 v8, p7

    invoke-static/range {v0 .. v8}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->implSign([BI[BB[BII[BI)V

    return-void
.end method

.method public static signPrehash([BI[BI[BLorg/bouncycastle/crypto/Xof;[BI)V
    .registers 19

    const/16 v8, 0x40

    new-array v6, v8, [B

    const/4 v0, 0x0

    const/16 v1, 0x40

    move-object/from16 v2, p5

    invoke-interface {v2, v6, v0, v1}, Lorg/bouncycastle/crypto/Xof;->doFinal([BII)I

    move-result v0

    if-ne v1, v0, :cond_1e

    const/4 v5, 0x1

    const/4 v7, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move-object/from16 v9, p6

    move/from16 v10, p7

    invoke-static/range {v0 .. v10}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->implSign([BI[BI[BB[BII[BI)V

    return-void

    :cond_1e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "ph"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static signPrehash([BI[BI[B[BI[BI)V
    .registers 20

    const/4 v5, 0x1

    const/16 v8, 0x40

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move-object/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v9, p7

    move/from16 v10, p8

    invoke-static/range {v0 .. v10}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->implSign([BI[BI[BB[BII[BI)V

    return-void
.end method

.method public static signPrehash([BI[BLorg/bouncycastle/crypto/Xof;[BI)V
    .registers 15

    const/16 v6, 0x40

    new-array v4, v6, [B

    const/4 v0, 0x0

    const/16 v1, 0x40

    invoke-interface {p3, v4, v0, v1}, Lorg/bouncycastle/crypto/Xof;->doFinal([BII)I

    move-result p3

    if-ne v1, p3, :cond_18

    const/4 v3, 0x1

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v7, p4

    move v8, p5

    invoke-static/range {v0 .. v8}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->implSign([BI[BB[BII[BI)V

    return-void

    :cond_18
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ph"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static signPrehash([BI[B[BI[BI)V
    .registers 16

    const/4 v3, 0x1

    const/16 v6, 0x40

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v4, p3

    move v5, p4

    move-object v7, p5

    move v8, p6

    invoke-static/range {v0 .. v8}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->implSign([BI[BB[BII[BI)V

    return-void
.end method

.method public static validatePublicKeyFull([BI)Z
    .registers 4

    const/16 v0, 0x39

    invoke-static {p0, p1, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->copy([BII)[B

    move-result-object p0

    invoke-static {p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->checkPointFullVar([B)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_e

    return v0

    :cond_e
    new-instance p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    const/4 v1, 0x0

    invoke-direct {p1, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    invoke-static {p0, v0, p1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->decodePointVar([BZLorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)Z

    move-result p0

    if-nez p0, :cond_1b

    return v0

    :cond_1b
    invoke-static {p1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->checkPointOrderVar(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)Z

    move-result p0

    return p0
.end method

.method public static validatePublicKeyFullExport([BI)Lorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;
    .registers 4

    const/16 v0, 0x39

    invoke-static {p0, p1, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->copy([BII)[B

    move-result-object p0

    invoke-static {p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->checkPointFullVar([B)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_e

    return-object v0

    :cond_e
    new-instance p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    invoke-direct {p1, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    const/4 v1, 0x0

    invoke-static {p0, v1, p1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->decodePointVar([BZLorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)Z

    move-result p0

    if-nez p0, :cond_1b

    return-object v0

    :cond_1b
    invoke-static {p1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->checkPointOrderVar(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)Z

    move-result p0

    if-nez p0, :cond_22

    return-object v0

    :cond_22
    invoke-static {p1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->exportPoint(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)Lorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;

    move-result-object p0

    return-object p0
.end method

.method public static validatePublicKeyPartial([BI)Z
    .registers 4

    const/16 v0, 0x39

    invoke-static {p0, p1, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->copy([BII)[B

    move-result-object p0

    invoke-static {p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->checkPointFullVar([B)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_e

    return v0

    :cond_e
    new-instance p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    const/4 v1, 0x0

    invoke-direct {p1, v1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    invoke-static {p0, v0, p1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->decodePointVar([BZLorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)Z

    move-result p0

    return p0
.end method

.method public static validatePublicKeyPartialExport([BI)Lorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;
    .registers 4

    const/16 v0, 0x39

    invoke-static {p0, p1, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->copy([BII)[B

    move-result-object p0

    invoke-static {p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->checkPointFullVar([B)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_e

    return-object v0

    :cond_e
    new-instance p1, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;

    invoke-direct {p1, v0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;-><init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V

    const/4 v1, 0x0

    invoke-static {p0, v1, p1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->decodePointVar([BZLorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)Z

    move-result p0

    if-nez p0, :cond_1b

    return-object v0

    :cond_1b
    invoke-static {p1}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->exportPoint(Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;)Lorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;

    move-result-object p0

    return-object p0
.end method

.method public static verify([BILorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;[B[BII)Z
    .registers 15

    const/4 v4, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    move v6, p5

    move v7, p6

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->implVerify([BILorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;[BB[BII)Z

    move-result p0

    return p0
.end method

.method public static verify([BI[BI[B[BII)Z
    .registers 17

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move-object v6, p5

    move v7, p6

    move/from16 v8, p7

    invoke-static/range {v0 .. v8}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->implVerify([BI[BI[BB[BII)Z

    move-result v0

    return v0
.end method

.method public static verifyPrehash([BILorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;[BLorg/bouncycastle/crypto/Xof;)Z
    .registers 13

    const/16 v7, 0x40

    new-array v5, v7, [B

    const/4 v0, 0x0

    const/16 v1, 0x40

    invoke-interface {p4, v5, v0, v1}, Lorg/bouncycastle/crypto/Xof;->doFinal([BII)I

    move-result p4

    if-ne v1, p4, :cond_18

    const/4 v4, 0x1

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->implVerify([BILorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;[BB[BII)Z

    move-result p0

    return p0

    :cond_18
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ph"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static verifyPrehash([BILorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;[B[BI)Z
    .registers 14

    const/4 v4, 0x1

    const/16 v7, 0x40

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    move v6, p5

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->implVerify([BILorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;[BB[BII)Z

    move-result p0

    return p0
.end method

.method public static verifyPrehash([BI[BI[BLorg/bouncycastle/crypto/Xof;)Z
    .registers 15

    const/16 v8, 0x40

    new-array v6, v8, [B

    const/4 v0, 0x0

    const/16 v1, 0x40

    invoke-interface {p5, v6, v0, v1}, Lorg/bouncycastle/crypto/Xof;->doFinal([BII)I

    move-result p5

    if-ne v1, p5, :cond_19

    const/4 v5, 0x1

    const/4 v7, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v8}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->implVerify([BI[BI[BB[BII)Z

    move-result p0

    return p0

    :cond_19
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ph"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static verifyPrehash([BI[BI[B[BI)Z
    .registers 16

    const/4 v5, 0x1

    const/16 v8, 0x40

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move-object v6, p5

    move v7, p6

    invoke-static/range {v0 .. v8}, Lorg/bouncycastle/math/ec/rfc8032/Ed448;->implVerify([BI[BI[BB[BII)Z

    move-result p0

    return p0
.end method

###### Class org.bouncycastle.math.ec.rfc8032.Ed448.AnonymousClass1 (org.bouncycastle.math.ec.rfc8032.Ed448$1)
.class synthetic Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/math/ec/rfc8032/Ed448;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class org.bouncycastle.math.ec.rfc8032.Ed448.Algorithm (org.bouncycastle.math.ec.rfc8032.Ed448$Algorithm)
.class public final Lorg/bouncycastle/math/ec/rfc8032/Ed448$Algorithm;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/math/ec/rfc8032/Ed448;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Algorithm"
.end annotation


# static fields
.field public static final Ed448:I = 0x0

.field public static final Ed448ph:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class org.bouncycastle.math.ec.rfc8032.Ed448.F (org.bouncycastle.math.ec.rfc8032.Ed448$F)
.class Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;
.super Lorg/bouncycastle/math/ec/rfc7748/X448Field;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/math/ec/rfc8032/Ed448;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "F"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/bouncycastle/math/ec/rfc7748/X448Field;-><init>()V

    return-void
.end method

###### Class org.bouncycastle.math.ec.rfc8032.Ed448.PointAffine (org.bouncycastle.math.ec.rfc8032.Ed448$PointAffine)
.class Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/math/ec/rfc8032/Ed448;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PointAffine"
.end annotation


# instance fields
.field x:[I

.field y:[I


# direct methods
.method private constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->x:[I

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;->y:[I

    return-void
.end method

.method synthetic constructor <init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V
    .registers 2

    invoke-direct {p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointAffine;-><init>()V

    return-void
.end method

###### Class org.bouncycastle.math.ec.rfc8032.Ed448.PointProjective (org.bouncycastle.math.ec.rfc8032.Ed448$PointProjective)
.class Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/math/ec/rfc8032/Ed448;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PointProjective"
.end annotation


# instance fields
.field x:[I

.field y:[I

.field z:[I


# direct methods
.method private constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->x:[I

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->y:[I

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;->z:[I

    return-void
.end method

.method synthetic constructor <init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V
    .registers 2

    invoke-direct {p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointProjective;-><init>()V

    return-void
.end method

###### Class org.bouncycastle.math.ec.rfc8032.Ed448.PointTemp (org.bouncycastle.math.ec.rfc8032.Ed448$PointTemp)
.class Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/math/ec/rfc8032/Ed448;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PointTemp"
.end annotation


# instance fields
.field r0:[I

.field r1:[I

.field r2:[I

.field r3:[I

.field r4:[I

.field r5:[I

.field r6:[I

.field r7:[I


# direct methods
.method private constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r0:[I

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r1:[I

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r2:[I

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r3:[I

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r4:[I

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r5:[I

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r6:[I

    invoke-static {}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$F;->create()[I

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;->r7:[I

    return-void
.end method

.method synthetic constructor <init>(Lorg/bouncycastle/math/ec/rfc8032/Ed448$1;)V
    .registers 2

    invoke-direct {p0}, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PointTemp;-><init>()V

    return-void
.end method

###### Class org.bouncycastle.math.ec.rfc8032.Ed448.PublicPoint (org.bouncycastle.math.ec.rfc8032.Ed448$PublicPoint)
.class public final Lorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/math/ec/rfc8032/Ed448;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PublicPoint"
.end annotation


# instance fields
.field final data:[I


# direct methods
.method constructor <init>([I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/bouncycastle/math/ec/rfc8032/Ed448$PublicPoint;->data:[I

    return-void
.end method
