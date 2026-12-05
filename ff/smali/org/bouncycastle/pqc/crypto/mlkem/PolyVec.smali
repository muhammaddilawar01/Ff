###### Class org.bouncycastle.pqc.crypto.mlkem.PolyVec (org.bouncycastle.pqc.crypto.mlkem.PolyVec)
.class Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;
.super Ljava/lang/Object;


# instance fields
.field private engine:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;

.field private kyberK:I

.field private polyVecBytes:I

.field vec:[Lorg/bouncycastle/pqc/crypto/mlkem/Poly;


# direct methods
.method public constructor <init>()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Requires Parameter"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public constructor <init>(Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->engine:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->getKyberK()I

    move-result v0

    iput v0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->kyberK:I

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->getKyberPolyVecBytes()I

    move-result v0

    iput v0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->polyVecBytes:I

    iget v0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->kyberK:I

    new-array v0, v0, [Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->vec:[Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    const/4 v0, 0x0

    :goto_18
    iget v1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->kyberK:I

    if-ge v0, v1, :cond_28

    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->vec:[Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    new-instance v2, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    invoke-direct {v2, p1}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;-><init>(Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;)V

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_18

    :cond_28
    return-void
.end method

.method public static pointwiseAccountMontgomery(Lorg/bouncycastle/pqc/crypto/mlkem/Poly;Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;)V
    .registers 8

    new-instance v0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    invoke-direct {v0, p3}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;-><init>(Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;)V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    move-result-object v2

    invoke-virtual {p2, v1}, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    move-result-object v1

    invoke-static {p0, v2, v1}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->baseMultMontgomery(Lorg/bouncycastle/pqc/crypto/mlkem/Poly;Lorg/bouncycastle/pqc/crypto/mlkem/Poly;Lorg/bouncycastle/pqc/crypto/mlkem/Poly;)V

    const/4 v1, 0x1

    :goto_12
    invoke-virtual {p3}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->getKyberK()I

    move-result v2

    if-ge v1, v2, :cond_29

    invoke-virtual {p1, v1}, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    move-result-object v2

    invoke-virtual {p2, v1}, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->baseMultMontgomery(Lorg/bouncycastle/pqc/crypto/mlkem/Poly;Lorg/bouncycastle/pqc/crypto/mlkem/Poly;Lorg/bouncycastle/pqc/crypto/mlkem/Poly;)V

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->addCoeffs(Lorg/bouncycastle/pqc/crypto/mlkem/Poly;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    :cond_29
    invoke-virtual {p0}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->reduce()V

    return-void
.end method


# virtual methods
.method public addPoly(Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;)V
    .registers 5

    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->kyberK:I

    if-ge v0, v1, :cond_13

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    move-result-object v1

    invoke-virtual {p1, v0}, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->addCoeffs(Lorg/bouncycastle/pqc/crypto/mlkem/Poly;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_13
    return-void
.end method

.method public compressPolyVec()[B
    .registers 22

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->conditionalSubQ()V

    iget-object v1, v0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->engine:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->getKyberPolyVecCompressedBytes()I

    move-result v1

    new-array v1, v1, [B

    iget-object v2, v0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->engine:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;

    invoke-virtual {v2}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->getKyberPolyVecCompressedBytes()I

    move-result v2

    iget v3, v0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->kyberK:I

    mul-int/lit16 v3, v3, 0x140

    const/16 v4, 0x20

    const/16 v5, 0xa

    const/4 v7, 0x6

    const/16 v8, 0x8

    const/4 v10, 0x4

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-ne v2, v3, :cond_94

    new-array v2, v10, [S

    move v3, v12

    move v13, v3

    :goto_27
    iget v14, v0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->kyberK:I

    if-ge v3, v14, :cond_15e

    move v14, v12

    :goto_2c
    const/16 v15, 0x40

    if-ge v14, v15, :cond_90

    move v15, v12

    :goto_31
    if-ge v15, v10, :cond_57

    invoke-virtual {v0, v3}, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    move-result-object v6

    mul-int/lit8 v17, v14, 0x4

    add-int v10, v17, v15

    invoke-virtual {v6, v10}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v6

    int-to-long v9, v6

    shl-long/2addr v9, v5

    const-wide/16 v19, 0x681

    add-long v9, v9, v19

    const-wide/32 v19, 0x13afb7

    mul-long v9, v9, v19

    shr-long/2addr v9, v4

    const-wide/16 v19, 0x3ff

    and-long v9, v9, v19

    long-to-int v6, v9

    int-to-short v6, v6

    aput-short v6, v2, v15

    add-int/lit8 v15, v15, 0x1

    const/4 v10, 0x4

    goto :goto_31

    :cond_57
    aget-short v6, v2, v12

    int-to-byte v9, v6

    aput-byte v9, v1, v13

    add-int/lit8 v9, v13, 0x1

    shr-int/2addr v6, v8

    aget-short v10, v2, v11

    shl-int/lit8 v15, v10, 0x2

    or-int/2addr v6, v15

    int-to-byte v6, v6

    aput-byte v6, v1, v9

    add-int/lit8 v6, v13, 0x2

    shr-int/lit8 v9, v10, 0x6

    const/4 v10, 0x2

    aget-short v15, v2, v10

    shl-int/lit8 v10, v15, 0x4

    or-int/2addr v9, v10

    int-to-byte v9, v9

    aput-byte v9, v1, v6

    add-int/lit8 v6, v13, 0x3

    const/4 v9, 0x4

    shr-int/lit8 v10, v15, 0x4

    const/4 v9, 0x3

    aget-short v15, v2, v9

    shl-int/lit8 v9, v15, 0x6

    or-int/2addr v9, v10

    int-to-byte v9, v9

    aput-byte v9, v1, v6

    add-int/lit8 v6, v13, 0x4

    const/4 v9, 0x2

    shr-int/lit8 v10, v15, 0x2

    int-to-byte v9, v10

    aput-byte v9, v1, v6

    add-int/lit8 v13, v13, 0x5

    add-int/lit8 v14, v14, 0x1

    const/4 v10, 0x4

    goto :goto_2c

    :cond_90
    add-int/lit8 v3, v3, 0x1

    const/4 v10, 0x4

    goto :goto_27

    :cond_94
    iget-object v2, v0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->engine:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;

    invoke-virtual {v2}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->getKyberPolyVecCompressedBytes()I

    move-result v2

    iget v3, v0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->kyberK:I

    mul-int/lit16 v3, v3, 0x160

    if-ne v2, v3, :cond_15f

    new-array v2, v8, [S

    move v3, v12

    move v6, v3

    :goto_a4
    iget v9, v0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->kyberK:I

    if-ge v3, v9, :cond_15e

    move v9, v12

    :goto_a9
    if-ge v9, v4, :cond_154

    move v10, v12

    :goto_ac
    if-ge v10, v8, :cond_d4

    invoke-virtual {v0, v3}, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    move-result-object v13

    mul-int/lit8 v14, v9, 0x8

    add-int/2addr v14, v10

    invoke-virtual {v13, v14}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v13

    int-to-long v13, v13

    const/16 v15, 0xb

    shl-long/2addr v13, v15

    const-wide/16 v19, 0x680

    add-long v13, v13, v19

    const-wide/32 v19, 0x9d7dc

    mul-long v13, v13, v19

    const/16 v15, 0x1f

    shr-long/2addr v13, v15

    const-wide/16 v19, 0x7ff

    and-long v13, v13, v19

    long-to-int v13, v13

    int-to-short v13, v13

    aput-short v13, v2, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_ac

    :cond_d4
    aget-short v10, v2, v12

    int-to-byte v13, v10

    aput-byte v13, v1, v6

    add-int/lit8 v13, v6, 0x1

    shr-int/2addr v10, v8

    aget-short v14, v2, v11

    shl-int/lit8 v15, v14, 0x3

    or-int/2addr v10, v15

    int-to-byte v10, v10

    aput-byte v10, v1, v13

    add-int/lit8 v10, v6, 0x2

    const/4 v13, 0x5

    shr-int/2addr v14, v13

    const/4 v15, 0x2

    aget-short v17, v2, v15

    shl-int/lit8 v19, v17, 0x6

    or-int v14, v14, v19

    int-to-byte v14, v14

    aput-byte v14, v1, v10

    add-int/lit8 v10, v6, 0x3

    shr-int/lit8 v14, v17, 0x2

    int-to-byte v14, v14

    aput-byte v14, v1, v10

    add-int/lit8 v10, v6, 0x4

    shr-int/lit8 v14, v17, 0xa

    const/16 v16, 0x3

    aget-short v17, v2, v16

    shl-int/lit8 v19, v17, 0x1

    or-int v14, v14, v19

    int-to-byte v14, v14

    aput-byte v14, v1, v10

    add-int/lit8 v10, v6, 0x5

    const/4 v14, 0x7

    shr-int/lit8 v17, v17, 0x7

    const/16 v18, 0x4

    aget-short v19, v2, v18

    shl-int/lit8 v20, v19, 0x4

    or-int v4, v17, v20

    int-to-byte v4, v4

    aput-byte v4, v1, v10

    add-int/lit8 v4, v6, 0x6

    shr-int/lit8 v10, v19, 0x4

    aget-short v13, v2, v13

    shl-int/lit8 v17, v13, 0x7

    or-int v10, v10, v17

    int-to-byte v10, v10

    aput-byte v10, v1, v4

    add-int/lit8 v4, v6, 0x7

    shr-int/lit8 v10, v13, 0x1

    int-to-byte v10, v10

    aput-byte v10, v1, v4

    add-int/lit8 v4, v6, 0x8

    shr-int/lit8 v10, v13, 0x9

    aget-short v13, v2, v7

    shl-int/lit8 v17, v13, 0x2

    or-int v10, v10, v17

    int-to-byte v10, v10

    aput-byte v10, v1, v4

    add-int/lit8 v4, v6, 0x9

    shr-int/lit8 v10, v13, 0x6

    aget-short v13, v2, v14

    shl-int/lit8 v14, v13, 0x5

    or-int/2addr v10, v14

    int-to-byte v10, v10

    aput-byte v10, v1, v4

    add-int/lit8 v4, v6, 0xa

    const/4 v10, 0x3

    shr-int/2addr v13, v10

    int-to-byte v13, v13

    aput-byte v13, v1, v4

    add-int/lit8 v6, v6, 0xb

    add-int/lit8 v9, v9, 0x1

    const/16 v4, 0x20

    goto/16 :goto_a9

    :cond_154
    const/4 v10, 0x3

    const/4 v15, 0x2

    const/16 v18, 0x4

    add-int/lit8 v3, v3, 0x1

    const/16 v4, 0x20

    goto/16 :goto_a4

    :cond_15e
    return-object v1

    :cond_15f
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Kyber PolyVecCompressedBytes neither 320 * KyberK or 352 * KyberK!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public conditionalSubQ()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->kyberK:I

    if-ge v0, v1, :cond_f

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    move-result-object v1

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->conditionalSubQ()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_f
    return-void
.end method

.method public decompressPolyVec([B)V
    .registers 21

    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->engine:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->getKyberPolyVecCompressedBytes()I

    move-result v1

    iget v2, v0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->kyberK:I

    mul-int/lit16 v2, v2, 0x140

    const/4 v3, 0x3

    const/4 v4, 0x6

    const/16 v5, 0x8

    const/4 v6, 0x2

    const/4 v7, 0x4

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-ne v1, v2, :cond_83

    move v1, v9

    move v2, v1

    :goto_18
    iget v10, v0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->kyberK:I

    if-ge v1, v10, :cond_179

    move v10, v9

    :goto_1d
    const/16 v11, 0x40

    if-ge v10, v11, :cond_80

    aget-byte v11, p1, v2

    and-int/lit16 v11, v11, 0xff

    add-int/lit8 v12, v2, 0x1

    aget-byte v12, p1, v12

    and-int/lit16 v13, v12, 0xff

    shl-int/2addr v13, v5

    int-to-short v13, v13

    or-int/2addr v11, v13

    int-to-short v11, v11

    and-int/lit16 v12, v12, 0xff

    shr-int/2addr v12, v6

    add-int/lit8 v13, v2, 0x2

    aget-byte v13, p1, v13

    and-int/lit16 v14, v13, 0xff

    shl-int/2addr v14, v4

    int-to-short v14, v14

    or-int/2addr v12, v14

    int-to-short v12, v12

    and-int/lit16 v13, v13, 0xff

    shr-int/2addr v13, v7

    add-int/lit8 v14, v2, 0x3

    aget-byte v14, p1, v14

    and-int/lit16 v15, v14, 0xff

    shl-int/2addr v15, v7

    int-to-short v15, v15

    or-int/2addr v13, v15

    int-to-short v13, v13

    and-int/lit16 v14, v14, 0xff

    shr-int/2addr v14, v4

    add-int/lit8 v15, v2, 0x4

    aget-byte v15, p1, v15

    and-int/lit16 v15, v15, 0xff

    shl-int/2addr v15, v6

    int-to-short v15, v15

    or-int/2addr v14, v15

    int-to-short v14, v14

    new-array v15, v7, [S

    aput-short v11, v15, v9

    aput-short v12, v15, v8

    aput-short v13, v15, v6

    aput-short v14, v15, v3

    add-int/lit8 v2, v2, 0x5

    move v11, v9

    :goto_63
    if-ge v11, v7, :cond_7d

    iget-object v12, v0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->vec:[Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    aget-object v12, v12, v1

    mul-int/lit8 v13, v10, 0x4

    add-int/2addr v13, v11

    aget-short v14, v15, v11

    and-int/lit16 v14, v14, 0x3ff

    mul-int/lit16 v14, v14, 0xd01

    add-int/lit16 v14, v14, 0x200

    shr-int/lit8 v14, v14, 0xa

    int-to-short v14, v14

    invoke-virtual {v12, v13, v14}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->setCoeffIndex(IS)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_63

    :cond_7d
    add-int/lit8 v10, v10, 0x1

    goto :goto_1d

    :cond_80
    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    :cond_83
    iget-object v1, v0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->engine:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->getKyberPolyVecCompressedBytes()I

    move-result v1

    iget v2, v0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->kyberK:I

    mul-int/lit16 v2, v2, 0x160

    if-ne v1, v2, :cond_17a

    move v1, v9

    move v2, v1

    :goto_91
    iget v10, v0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->kyberK:I

    if-ge v1, v10, :cond_179

    move v10, v9

    :goto_96
    const/16 v11, 0x20

    if-ge v10, v11, :cond_164

    aget-byte v11, p1, v2

    and-int/lit16 v11, v11, 0xff

    add-int/lit8 v12, v2, 0x1

    aget-byte v12, p1, v12

    and-int/lit16 v13, v12, 0xff

    int-to-short v13, v13

    shl-int/2addr v13, v5

    or-int/2addr v11, v13

    int-to-short v11, v11

    and-int/lit16 v12, v12, 0xff

    shr-int/2addr v12, v3

    add-int/lit8 v13, v2, 0x2

    aget-byte v13, p1, v13

    and-int/lit16 v14, v13, 0xff

    int-to-short v14, v14

    const/4 v15, 0x5

    shl-int/2addr v14, v15

    or-int/2addr v12, v14

    int-to-short v12, v12

    and-int/lit16 v13, v13, 0xff

    shr-int/2addr v13, v4

    add-int/lit8 v14, v2, 0x3

    aget-byte v14, p1, v14

    and-int/lit16 v14, v14, 0xff

    int-to-short v14, v14

    shl-int/2addr v14, v6

    or-int/2addr v13, v14

    add-int/lit8 v14, v2, 0x4

    aget-byte v14, p1, v14

    and-int/lit16 v9, v14, 0xff

    shl-int/lit8 v9, v9, 0xa

    int-to-short v9, v9

    or-int/2addr v9, v13

    int-to-short v9, v9

    and-int/lit16 v13, v14, 0xff

    shr-int/2addr v13, v8

    add-int/lit8 v14, v2, 0x5

    aget-byte v14, p1, v14

    and-int/lit16 v5, v14, 0xff

    int-to-short v5, v5

    const/16 v16, 0x7

    shl-int/lit8 v5, v5, 0x7

    or-int/2addr v5, v13

    int-to-short v5, v5

    and-int/lit16 v13, v14, 0xff

    shr-int/2addr v13, v7

    add-int/lit8 v14, v2, 0x6

    aget-byte v14, p1, v14

    and-int/lit16 v3, v14, 0xff

    int-to-short v3, v3

    shl-int/2addr v3, v7

    or-int/2addr v3, v13

    int-to-short v3, v3

    and-int/lit16 v13, v14, 0xff

    shr-int/lit8 v13, v13, 0x7

    add-int/lit8 v14, v2, 0x7

    aget-byte v14, p1, v14

    and-int/lit16 v14, v14, 0xff

    int-to-short v14, v14

    shl-int/2addr v14, v8

    or-int/2addr v13, v14

    add-int/lit8 v14, v2, 0x8

    aget-byte v14, p1, v14

    and-int/lit16 v7, v14, 0xff

    shl-int/lit8 v7, v7, 0x9

    int-to-short v7, v7

    or-int/2addr v7, v13

    int-to-short v7, v7

    and-int/lit16 v13, v14, 0xff

    shr-int/2addr v13, v6

    add-int/lit8 v14, v2, 0x9

    aget-byte v14, p1, v14

    and-int/lit16 v6, v14, 0xff

    int-to-short v6, v6

    shl-int/2addr v6, v4

    or-int/2addr v6, v13

    int-to-short v6, v6

    and-int/lit16 v13, v14, 0xff

    shr-int/2addr v13, v15

    add-int/lit8 v14, v2, 0xa

    aget-byte v14, p1, v14

    and-int/lit16 v14, v14, 0xff

    int-to-short v14, v14

    const/16 v17, 0x3

    shl-int/lit8 v14, v14, 0x3

    or-int/2addr v13, v14

    int-to-short v13, v13

    const/16 v14, 0x8

    new-array v4, v14, [S

    const/4 v14, 0x0

    aput-short v11, v4, v14

    aput-short v12, v4, v8

    const/4 v11, 0x2

    aput-short v9, v4, v11

    aput-short v5, v4, v17

    const/4 v5, 0x4

    aput-short v3, v4, v5

    aput-short v7, v4, v15

    const/4 v3, 0x6

    aput-short v6, v4, v3

    aput-short v13, v4, v16

    add-int/lit8 v2, v2, 0xb

    move v6, v14

    const/16 v7, 0x8

    :goto_13c
    if-ge v6, v7, :cond_156

    iget-object v9, v0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->vec:[Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    aget-object v9, v9, v1

    mul-int/lit8 v12, v10, 0x8

    add-int/2addr v12, v6

    aget-short v13, v4, v6

    and-int/lit16 v13, v13, 0x7ff

    mul-int/lit16 v13, v13, 0xd01

    add-int/lit16 v13, v13, 0x400

    shr-int/lit8 v13, v13, 0xb

    int-to-short v13, v13

    invoke-virtual {v9, v12, v13}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->setCoeffIndex(IS)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_13c

    :cond_156
    add-int/lit8 v10, v10, 0x1

    move v4, v3

    move v6, v11

    move v9, v14

    move/from16 v3, v17

    move/from16 v18, v7

    move v7, v5

    move/from16 v5, v18

    goto/16 :goto_96

    :cond_164
    move/from16 v17, v3

    move v3, v4

    move v11, v6

    move v14, v9

    move/from16 v18, v7

    move v7, v5

    move/from16 v5, v18

    add-int/lit8 v1, v1, 0x1

    move/from16 v3, v17

    move/from16 v18, v7

    move v7, v5

    move/from16 v5, v18

    goto/16 :goto_91

    :cond_179
    return-void

    :cond_17a
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Kyber PolyVecCompressedBytes neither 320 * KyberK or 352 * KyberK!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public fromBytes([B)V
    .registers 6

    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->kyberK:I

    if-ge v0, v1, :cond_17

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    move-result-object v1

    mul-int/lit16 v2, v0, 0x180

    add-int/lit8 v0, v0, 0x1

    mul-int/lit16 v3, v0, 0x180

    invoke-static {p1, v2, v3}, Lorg/bouncycastle/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->fromBytes([B)V

    goto :goto_1

    :cond_17
    return-void
.end method

.method public getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mlkem/Poly;
    .registers 2

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->vec:[Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    aget-object p0, p0, p1

    return-object p0
.end method

.method public polyVecInverseNttToMont()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->kyberK:I

    if-ge v0, v1, :cond_f

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    move-result-object v1

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->polyInverseNttToMont()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_f
    return-void
.end method

.method public polyVecNtt()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->kyberK:I

    if-ge v0, v1, :cond_f

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    move-result-object v1

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->polyNtt()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_f
    return-void
.end method

.method public reducePoly()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->kyberK:I

    if-ge v0, v1, :cond_f

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    move-result-object v1

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->reduce()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_f
    return-void
.end method

.method public toBytes()[B
    .registers 7

    iget v0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->polyVecBytes:I

    new-array v0, v0, [B

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    iget v3, p0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->kyberK:I

    if-ge v2, v3, :cond_1c

    iget-object v3, p0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->vec:[Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->toBytes()[B

    move-result-object v3

    mul-int/lit16 v4, v2, 0x180

    const/16 v5, 0x180

    invoke-static {v3, v1, v0, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_1c
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_8
    iget v2, p0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->kyberK:I

    if-ge v1, v2, :cond_25

    iget-object v2, p0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->vec:[Lorg/bouncycastle/pqc/crypto/mlkem/Poly;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v2, p0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;->kyberK:I

    add-int/lit8 v2, v2, -0x1

    if-eq v1, v2, :cond_22

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_25
    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
