###### Class org.bouncycastle.pqc.crypto.cmce.BENES13 (org.bouncycastle.pqc.crypto.cmce.BENES13)
.class Lorg/bouncycastle/pqc/crypto/cmce/BENES13;
.super Lorg/bouncycastle/pqc/crypto/cmce/BENES;


# direct methods
.method public constructor <init>(III)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lorg/bouncycastle/pqc/crypto/cmce/BENES;-><init>(III)V

    return-void
.end method

.method static layer_ex([J[JI)V
    .registers 14

    const/4 v0, 0x1

    shl-int p2, v0, p2

    const/4 v0, 0x0

    move v1, v0

    :goto_5
    const/16 v2, 0x80

    if-ge v0, v2, :cond_2a

    move v2, v0

    :goto_a
    add-int v3, v0, p2

    if-ge v2, v3, :cond_26

    aget-wide v3, p0, v2

    add-int v5, v2, p2

    aget-wide v6, p0, v5

    xor-long/2addr v6, v3

    add-int/lit8 v8, v1, 0x1

    aget-wide v9, p1, v1

    and-long/2addr v6, v9

    xor-long/2addr v3, v6

    aput-wide v3, p0, v2

    aget-wide v3, p0, v5

    xor-long/2addr v3, v6

    aput-wide v3, p0, v5

    add-int/lit8 v2, v2, 0x1

    move v1, v8

    goto :goto_a

    :cond_26
    mul-int/lit8 v2, p2, 0x2

    add-int/2addr v0, v2

    goto :goto_5

    :cond_2a
    return-void
.end method

.method static layer_in([J[JI)V
    .registers 14

    const/4 v0, 0x1

    shl-int p2, v0, p2

    const/4 v0, 0x0

    move v1, v0

    :goto_5
    const/16 v2, 0x40

    if-ge v0, v2, :cond_3f

    move v2, v0

    :goto_a
    add-int v3, v0, p2

    if-ge v2, v3, :cond_3b

    aget-wide v3, p0, v2

    add-int v5, v2, p2

    aget-wide v6, p0, v5

    xor-long/2addr v6, v3

    add-int/lit8 v8, v1, 0x1

    aget-wide v9, p1, v1

    and-long/2addr v6, v9

    xor-long/2addr v3, v6

    aput-wide v3, p0, v2

    aget-wide v3, p0, v5

    xor-long/2addr v3, v6

    aput-wide v3, p0, v5

    add-int/lit8 v3, v2, 0x40

    aget-wide v4, p0, v3

    add-int v6, v3, p2

    aget-wide v9, p0, v6

    xor-long/2addr v9, v4

    add-int/lit8 v1, v1, 0x2

    aget-wide v7, p1, v8

    and-long/2addr v7, v9

    xor-long/2addr v4, v7

    aput-wide v4, p0, v3

    aget-wide v3, p0, v6

    xor-long/2addr v3, v7

    aput-wide v3, p0, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_3b
    mul-int/lit8 v2, p2, 0x2

    add-int/2addr v0, v2

    goto :goto_5

    :cond_3f
    return-void
.end method


# virtual methods
.method apply_benes([B[BI)V
    .registers 15

    const/16 v0, 0x80

    new-array v1, v0, [J

    new-array v0, v0, [J

    const/16 v2, 0x40

    new-array v3, v2, [J

    new-array v4, v2, [J

    const/4 v5, 0x0

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->SYS_T:I

    mul-int/lit8 p0, p0, 0x2

    if-nez p3, :cond_17

    add-int/lit8 p0, p0, 0x28

    move p3, v5

    goto :goto_1b

    :cond_17
    add-int/lit16 p0, p0, 0x3028

    const/16 p3, -0x400

    :goto_1b
    move v6, v5

    :goto_1c
    if-ge v6, v2, :cond_33

    mul-int/lit8 v7, v6, 0x10

    invoke-static {p1, v7}, Lorg/bouncycastle/pqc/crypto/cmce/Utils;->load8([BI)J

    move-result-wide v8

    aput-wide v8, v1, v6

    add-int/lit8 v8, v6, 0x40

    add-int/lit8 v7, v7, 0x8

    invoke-static {p1, v7}, Lorg/bouncycastle/pqc/crypto/cmce/Utils;->load8([BI)J

    move-result-wide v9

    aput-wide v9, v1, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_1c

    :cond_33
    invoke-static {v0, v1, v5}, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->transpose_64x64([J[JI)V

    invoke-static {v0, v1, v2}, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->transpose_64x64([J[JI)V

    move v6, v5

    :goto_3a
    const/4 v7, 0x6

    if-gt v6, v7, :cond_55

    move v7, v5

    :goto_3e
    if-ge v7, v2, :cond_4b

    invoke-static {p2, p0}, Lorg/bouncycastle/pqc/crypto/cmce/Utils;->load8([BI)J

    move-result-wide v8

    aput-wide v8, v3, v7

    add-int/lit8 p0, p0, 0x8

    add-int/lit8 v7, v7, 0x1

    goto :goto_3e

    :cond_4b
    add-int/2addr p0, p3

    invoke-static {v4, v3}, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->transpose_64x64([J[J)V

    invoke-static {v0, v4, v6}, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->layer_ex([J[JI)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_3a

    :cond_55
    invoke-static {v1, v0, v5}, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->transpose_64x64([J[JI)V

    invoke-static {v1, v0, v2}, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->transpose_64x64([J[JI)V

    move v6, v5

    :goto_5c
    const/4 v8, 0x5

    if-gt v6, v8, :cond_74

    move v8, v5

    :goto_60
    if-ge v8, v2, :cond_6d

    invoke-static {p2, p0}, Lorg/bouncycastle/pqc/crypto/cmce/Utils;->load8([BI)J

    move-result-wide v9

    aput-wide v9, v3, v8

    add-int/lit8 p0, p0, 0x8

    add-int/lit8 v8, v8, 0x1

    goto :goto_60

    :cond_6d
    add-int/2addr p0, p3

    invoke-static {v1, v3, v6}, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->layer_in([J[JI)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_5c

    :cond_74
    const/4 v6, 0x4

    :goto_75
    if-ltz v6, :cond_8c

    move v8, v5

    :goto_78
    if-ge v8, v2, :cond_85

    invoke-static {p2, p0}, Lorg/bouncycastle/pqc/crypto/cmce/Utils;->load8([BI)J

    move-result-wide v9

    aput-wide v9, v3, v8

    add-int/lit8 p0, p0, 0x8

    add-int/lit8 v8, v8, 0x1

    goto :goto_78

    :cond_85
    add-int/2addr p0, p3

    invoke-static {v1, v3, v6}, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->layer_in([J[JI)V

    add-int/lit8 v6, v6, -0x1

    goto :goto_75

    :cond_8c
    invoke-static {v0, v1, v5}, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->transpose_64x64([J[JI)V

    invoke-static {v0, v1, v2}, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->transpose_64x64([J[JI)V

    :goto_92
    if-ltz v7, :cond_ac

    move v6, v5

    :goto_95
    if-ge v6, v2, :cond_a2

    invoke-static {p2, p0}, Lorg/bouncycastle/pqc/crypto/cmce/Utils;->load8([BI)J

    move-result-wide v8

    aput-wide v8, v3, v6

    add-int/lit8 p0, p0, 0x8

    add-int/lit8 v6, v6, 0x1

    goto :goto_95

    :cond_a2
    add-int/2addr p0, p3

    invoke-static {v4, v3}, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->transpose_64x64([J[J)V

    invoke-static {v0, v4, v7}, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->layer_ex([J[JI)V

    add-int/lit8 v7, v7, -0x1

    goto :goto_92

    :cond_ac
    invoke-static {v1, v0, v5}, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->transpose_64x64([J[JI)V

    invoke-static {v1, v0, v2}, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->transpose_64x64([J[JI)V

    :goto_b2
    if-ge v5, v2, :cond_c7

    mul-int/lit8 p0, v5, 0x10

    aget-wide p2, v1, v5

    invoke-static {p1, p0, p2, p3}, Lorg/bouncycastle/pqc/crypto/cmce/Utils;->store8([BIJ)V

    add-int/lit8 p0, p0, 0x8

    add-int/lit8 p2, v5, 0x40

    aget-wide p2, v1, p2

    invoke-static {p1, p0, p2, p3}, Lorg/bouncycastle/pqc/crypto/cmce/Utils;->store8([BIJ)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_b2

    :cond_c7
    return-void
.end method

.method public support_gen([S[B)V
    .registers 14

    iget v0, p0, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->GFBITS:I

    iget v1, p0, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->GFBITS:I

    const/4 v2, 0x1

    shl-int v1, v2, v1

    div-int/lit8 v1, v1, 0x8

    const/4 v3, 0x2

    new-array v3, v3, [I

    aput v1, v3, v2

    const/4 v1, 0x0

    aput v0, v3, v1

    sget-object v0, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[B

    move v3, v1

    :goto_1a
    iget v4, p0, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->GFBITS:I

    if-ge v3, v4, :cond_31

    move v4, v1

    :goto_1f
    iget v5, p0, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->GFBITS:I

    shl-int v5, v2, v5

    div-int/lit8 v5, v5, 0x8

    if-ge v4, v5, :cond_2e

    aget-object v5, v0, v3

    aput-byte v1, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1f

    :cond_2e
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    :cond_31
    move v3, v1

    :goto_32
    iget v4, p0, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->GFBITS:I

    shl-int v4, v2, v4

    if-ge v3, v4, :cond_5a

    int-to-short v4, v3

    iget v5, p0, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->GFBITS:I

    invoke-static {v4, v5}, Lorg/bouncycastle/pqc/crypto/cmce/Utils;->bitrev(SI)S

    move-result v4

    move v5, v1

    :goto_40
    iget v6, p0, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->GFBITS:I

    if-ge v5, v6, :cond_57

    aget-object v6, v0, v5

    div-int/lit8 v7, v3, 0x8

    aget-byte v8, v6, v7

    shr-int v9, v4, v5

    and-int/2addr v9, v2

    rem-int/lit8 v10, v3, 0x8

    shl-int/2addr v9, v10

    or-int/2addr v8, v9

    int-to-byte v8, v8

    aput-byte v8, v6, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_40

    :cond_57
    add-int/lit8 v3, v3, 0x1

    goto :goto_32

    :cond_5a
    move v3, v1

    :goto_5b
    iget v4, p0, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->GFBITS:I

    if-ge v3, v4, :cond_67

    aget-object v4, v0, v3

    invoke-virtual {p0, v4, p2, v1}, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->apply_benes([B[BI)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_5b

    :cond_67
    move p2, v1

    :goto_68
    iget v3, p0, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->SYS_N:I

    if-ge p2, v3, :cond_8d

    aput-short v1, p1, p2

    iget v3, p0, Lorg/bouncycastle/pqc/crypto/cmce/BENES13;->GFBITS:I

    sub-int/2addr v3, v2

    :goto_71
    if-ltz v3, :cond_8a

    aget-short v4, p1, p2

    shl-int/2addr v4, v2

    int-to-short v4, v4

    aput-short v4, p1, p2

    aget-object v5, v0, v3

    div-int/lit8 v6, p2, 0x8

    aget-byte v5, v5, v6

    rem-int/lit8 v6, p2, 0x8

    shr-int/2addr v5, v6

    and-int/2addr v5, v2

    or-int/2addr v4, v5

    int-to-short v4, v4

    aput-short v4, p1, p2

    add-int/lit8 v3, v3, -0x1

    goto :goto_71

    :cond_8a
    add-int/lit8 p2, p2, 0x1

    goto :goto_68

    :cond_8d
    return-void
.end method
