###### Class org.bouncycastle.pqc.crypto.mlkem.Poly (org.bouncycastle.pqc.crypto.mlkem.Poly)
.class Lorg/bouncycastle/pqc/crypto/mlkem/Poly;
.super Ljava/lang/Object;


# instance fields
.field private coeffs:[S

.field private engine:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;

.field private eta1:I

.field private eta2:I

.field private polyCompressedBytes:I

.field private symmetric:Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;


# direct methods
.method public constructor <init>(Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x100

    new-array v0, v0, [S

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->coeffs:[S

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->engine:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->getKyberPolyCompressedBytes()I

    move-result v0

    iput v0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->polyCompressedBytes:I

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->getKyberEta1()I

    move-result v0

    iput v0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->eta1:I

    invoke-static {}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->getKyberEta2()I

    move-result v0

    iput v0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->eta2:I

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->getSymmetric()Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->symmetric:Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;

    return-void
.end method

.method public static baseMultMontgomery(Lorg/bouncycastle/pqc/crypto/mlkem/Poly;Lorg/bouncycastle/pqc/crypto/mlkem/Poly;Lorg/bouncycastle/pqc/crypto/mlkem/Poly;)V
    .registers 22

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const/4 v2, 0x0

    :goto_5
    const/16 v3, 0x40

    if-ge v2, v3, :cond_4e

    mul-int/lit8 v3, v2, 0x4

    invoke-virtual {v0, v3}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v6

    add-int/lit8 v4, v3, 0x1

    invoke-virtual {v0, v4}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v7

    invoke-virtual {v1, v3}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v8

    invoke-virtual {v1, v4}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v9

    sget-object v4, Lorg/bouncycastle/pqc/crypto/mlkem/Ntt;->nttZetas:[S

    add-int/lit8 v11, v2, 0x40

    aget-short v10, v4, v11

    move-object/from16 v4, p0

    move v5, v3

    invoke-static/range {v4 .. v10}, Lorg/bouncycastle/pqc/crypto/mlkem/Ntt;->baseMult(Lorg/bouncycastle/pqc/crypto/mlkem/Poly;ISSSSS)V

    add-int/lit8 v13, v3, 0x2

    invoke-virtual {v0, v13}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v14

    add-int/lit8 v3, v3, 0x3

    invoke-virtual {v0, v3}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v15

    invoke-virtual {v1, v13}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v16

    invoke-virtual {v1, v3}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v17

    sget-object v3, Lorg/bouncycastle/pqc/crypto/mlkem/Ntt;->nttZetas:[S

    aget-short v3, v3, v11

    mul-int/lit8 v3, v3, -0x1

    int-to-short v3, v3

    move-object/from16 v12, p0

    move/from16 v18, v3

    invoke-static/range {v12 .. v18}, Lorg/bouncycastle/pqc/crypto/mlkem/Ntt;->baseMult(Lorg/bouncycastle/pqc/crypto/mlkem/Poly;ISSSSS)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_4e
    return-void
.end method


# virtual methods
.method public addCoeffs(Lorg/bouncycastle/pqc/crypto/mlkem/Poly;)V
    .registers 5

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0x100

    if-ge v0, v1, :cond_15

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v1

    invoke-virtual {p1, v0}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v2

    add-int/2addr v1, v2

    int-to-short v1, v1

    invoke-virtual {p0, v0, v1}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->setCoeffIndex(IS)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_15
    return-void
.end method

.method public compressPoly()[B
    .registers 18

    move-object/from16 v0, p0

    const/16 v1, 0x8

    new-array v2, v1, [B

    iget v3, v0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->polyCompressedBytes:I

    new-array v3, v3, [B

    invoke-virtual/range {p0 .. p0}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->conditionalSubQ()V

    iget v4, v0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->polyCompressedBytes:I

    const/16 v5, 0x80

    const/16 v6, 0x20

    const/4 v7, 0x7

    const/4 v8, 0x6

    const/4 v9, 0x5

    const/4 v10, 0x2

    const/4 v11, 0x3

    const/4 v12, 0x1

    const/4 v13, 0x4

    const/4 v14, 0x0

    if-ne v4, v5, :cond_76

    move v4, v14

    move v5, v4

    :goto_1f
    if-ge v4, v6, :cond_f2

    move v15, v14

    :goto_22
    if-ge v15, v1, :cond_40

    mul-int/lit8 v16, v4, 0x8

    add-int v1, v16, v15

    invoke-virtual {v0, v1}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v1

    shl-int/2addr v1, v13

    add-int/lit16 v1, v1, 0x681

    const v16, 0x13afb

    mul-int v1, v1, v16

    shr-int/lit8 v1, v1, 0x1c

    and-int/lit8 v1, v1, 0xf

    int-to-byte v1, v1

    aput-byte v1, v2, v15

    add-int/lit8 v15, v15, 0x1

    const/16 v1, 0x8

    goto :goto_22

    :cond_40
    aget-byte v1, v2, v14

    aget-byte v15, v2, v12

    shl-int/2addr v15, v13

    or-int/2addr v1, v15

    int-to-byte v1, v1

    aput-byte v1, v3, v5

    add-int/lit8 v1, v5, 0x1

    aget-byte v15, v2, v10

    aget-byte v16, v2, v11

    shl-int/lit8 v16, v16, 0x4

    or-int v15, v15, v16

    int-to-byte v15, v15

    aput-byte v15, v3, v1

    add-int/lit8 v1, v5, 0x2

    aget-byte v15, v2, v13

    aget-byte v16, v2, v9

    shl-int/lit8 v16, v16, 0x4

    or-int v15, v15, v16

    int-to-byte v15, v15

    aput-byte v15, v3, v1

    add-int/lit8 v1, v5, 0x3

    aget-byte v15, v2, v8

    aget-byte v16, v2, v7

    shl-int/lit8 v16, v16, 0x4

    or-int v15, v15, v16

    int-to-byte v15, v15

    aput-byte v15, v3, v1

    add-int/2addr v5, v13

    add-int/lit8 v4, v4, 0x1

    const/16 v1, 0x8

    goto :goto_1f

    :cond_76
    const/16 v1, 0xa0

    if-ne v4, v1, :cond_f3

    move v1, v14

    move v4, v1

    :goto_7c
    if-ge v1, v6, :cond_f2

    move v5, v14

    const/16 v15, 0x8

    :goto_81
    if-ge v5, v15, :cond_9f

    mul-int/lit8 v16, v1, 0x8

    add-int v6, v16, v5

    invoke-virtual {v0, v6}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v6

    shl-int/2addr v6, v9

    add-int/lit16 v6, v6, 0x680

    const v16, 0x9d7e

    mul-int v6, v6, v16

    shr-int/lit8 v6, v6, 0x1b

    and-int/lit8 v6, v6, 0x1f

    int-to-byte v6, v6

    aput-byte v6, v2, v5

    add-int/lit8 v5, v5, 0x1

    const/16 v6, 0x20

    goto :goto_81

    :cond_9f
    aget-byte v5, v2, v14

    aget-byte v6, v2, v12

    shl-int/2addr v6, v9

    or-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    add-int/lit8 v5, v4, 0x1

    aget-byte v6, v2, v12

    shr-int/2addr v6, v11

    aget-byte v16, v2, v10

    shl-int/lit8 v16, v16, 0x2

    or-int v6, v6, v16

    aget-byte v16, v2, v11

    shl-int/lit8 v16, v16, 0x7

    or-int v6, v6, v16

    int-to-byte v6, v6

    aput-byte v6, v3, v5

    add-int/lit8 v5, v4, 0x2

    aget-byte v6, v2, v11

    shr-int/2addr v6, v12

    aget-byte v16, v2, v13

    shl-int/lit8 v16, v16, 0x4

    or-int v6, v6, v16

    int-to-byte v6, v6

    aput-byte v6, v3, v5

    add-int/lit8 v5, v4, 0x3

    aget-byte v6, v2, v13

    shr-int/2addr v6, v13

    aget-byte v16, v2, v9

    shl-int/lit8 v16, v16, 0x1

    or-int v6, v6, v16

    aget-byte v16, v2, v8

    shl-int/lit8 v16, v16, 0x6

    or-int v6, v6, v16

    int-to-byte v6, v6

    aput-byte v6, v3, v5

    add-int/lit8 v5, v4, 0x4

    aget-byte v6, v2, v8

    shr-int/2addr v6, v10

    aget-byte v16, v2, v7

    shl-int/lit8 v16, v16, 0x3

    or-int v6, v6, v16

    int-to-byte v6, v6

    aput-byte v6, v3, v5

    add-int/2addr v4, v9

    add-int/lit8 v1, v1, 0x1

    const/16 v6, 0x20

    goto :goto_7c

    :cond_f2
    return-object v3

    :cond_f3
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "PolyCompressedBytes is neither 128 or 160!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public conditionalSubQ()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0x100

    if-ge v0, v1, :cond_13

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v1

    invoke-static {v1}, Lorg/bouncycastle/pqc/crypto/mlkem/Reduce;->conditionalSubQ(S)S

    move-result v1

    invoke-virtual {p0, v0, v1}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->setCoeffIndex(IS)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_13
    return-void
.end method

.method public convertToMont()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0x100

    if-ge v0, v1, :cond_15

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v1

    mul-int/lit16 v1, v1, 0x549

    invoke-static {v1}, Lorg/bouncycastle/pqc/crypto/mlkem/Reduce;->montgomeryReduce(I)S

    move-result v1

    invoke-virtual {p0, v0, v1}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->setCoeffIndex(IS)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_15
    return-void
.end method

.method public decompressPoly([B)V
    .registers 20

    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->engine:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->getKyberPolyCompressedBytes()I

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x4

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/16 v6, 0x80

    if-ne v1, v6, :cond_36

    move v1, v5

    :goto_12
    if-ge v5, v6, :cond_c1

    mul-int/lit8 v7, v5, 0x2

    aget-byte v8, p1, v1

    and-int/lit8 v8, v8, 0xf

    int-to-short v8, v8

    mul-int/lit16 v8, v8, 0xd01

    add-int/2addr v8, v2

    shr-int/2addr v8, v3

    int-to-short v8, v8

    invoke-virtual {v0, v7, v8}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->setCoeffIndex(IS)V

    add-int/2addr v7, v4

    aget-byte v8, p1, v1

    and-int/lit16 v8, v8, 0xff

    shr-int/2addr v8, v3

    int-to-short v8, v8

    mul-int/lit16 v8, v8, 0xd01

    add-int/2addr v8, v2

    shr-int/2addr v8, v3

    int-to-short v8, v8

    invoke-virtual {v0, v7, v8}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->setCoeffIndex(IS)V

    add-int/2addr v1, v4

    add-int/lit8 v5, v5, 0x1

    goto :goto_12

    :cond_36
    iget-object v1, v0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->engine:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->getKyberPolyCompressedBytes()I

    move-result v1

    const/16 v6, 0xa0

    if-ne v1, v6, :cond_c2

    move v1, v5

    move v6, v1

    :goto_42
    const/16 v7, 0x20

    if-ge v1, v7, :cond_c1

    aget-byte v7, p1, v6

    and-int/lit16 v8, v7, 0xff

    int-to-byte v8, v8

    and-int/lit16 v7, v7, 0xff

    const/4 v9, 0x5

    shr-int/2addr v7, v9

    add-int/lit8 v10, v6, 0x1

    aget-byte v10, p1, v10

    and-int/lit16 v11, v10, 0xff

    const/4 v12, 0x3

    shl-int/2addr v11, v12

    or-int/2addr v7, v11

    int-to-byte v7, v7

    and-int/lit16 v11, v10, 0xff

    const/4 v13, 0x2

    shr-int/2addr v11, v13

    int-to-byte v11, v11

    and-int/lit16 v10, v10, 0xff

    const/4 v14, 0x7

    shr-int/2addr v10, v14

    add-int/lit8 v15, v6, 0x2

    aget-byte v15, p1, v15

    and-int/lit16 v14, v15, 0xff

    shl-int/2addr v14, v4

    or-int/2addr v10, v14

    int-to-byte v10, v10

    and-int/lit16 v14, v15, 0xff

    shr-int/2addr v14, v3

    add-int/lit8 v15, v6, 0x3

    aget-byte v15, p1, v15

    and-int/lit16 v9, v15, 0xff

    shl-int/2addr v9, v3

    or-int/2addr v9, v14

    int-to-byte v9, v9

    and-int/lit16 v14, v15, 0xff

    shr-int/2addr v14, v4

    int-to-byte v14, v14

    and-int/lit16 v15, v15, 0xff

    const/16 v16, 0x6

    shr-int/lit8 v15, v15, 0x6

    add-int/lit8 v17, v6, 0x4

    aget-byte v3, p1, v17

    and-int/lit16 v4, v3, 0xff

    shl-int/2addr v4, v13

    or-int/2addr v4, v15

    int-to-byte v4, v4

    and-int/lit16 v3, v3, 0xff

    shr-int/2addr v3, v12

    int-to-byte v3, v3

    new-array v15, v2, [B

    aput-byte v8, v15, v5

    const/4 v8, 0x1

    aput-byte v7, v15, v8

    aput-byte v11, v15, v13

    aput-byte v10, v15, v12

    const/4 v7, 0x4

    aput-byte v9, v15, v7

    const/4 v9, 0x5

    aput-byte v14, v15, v9

    aput-byte v4, v15, v16

    const/4 v4, 0x7

    aput-byte v3, v15, v4

    add-int/2addr v6, v9

    move v3, v5

    :goto_a6
    if-ge v3, v2, :cond_bc

    mul-int/lit8 v4, v1, 0x8

    add-int/2addr v4, v3

    aget-byte v9, v15, v3

    and-int/lit8 v9, v9, 0x1f

    mul-int/lit16 v9, v9, 0xd01

    add-int/lit8 v9, v9, 0x10

    const/4 v10, 0x5

    shr-int/2addr v9, v10

    int-to-short v9, v9

    invoke-virtual {v0, v4, v9}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->setCoeffIndex(IS)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_a6

    :cond_bc
    add-int/lit8 v1, v1, 0x1

    move v3, v7

    move v4, v8

    goto :goto_42

    :cond_c1
    return-void

    :cond_c2
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "PolyCompressedBytes is neither 128 or 160!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public fromBytes([B)V
    .registers 9

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0x80

    if-ge v0, v1, :cond_3b

    mul-int/lit8 v1, v0, 0x2

    mul-int/lit8 v2, v0, 0x3

    aget-byte v3, p1, v2

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, v2, 0x1

    aget-byte v5, p1, v4

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v3, v5

    and-int/lit16 v3, v3, 0xfff

    int-to-short v3, v3

    invoke-virtual {p0, v1, v3}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->setCoeffIndex(IS)V

    add-int/lit8 v1, v1, 0x1

    aget-byte v3, p1, v4

    and-int/lit16 v3, v3, 0xff

    shr-int/lit8 v3, v3, 0x4

    int-to-long v3, v3

    add-int/lit8 v2, v2, 0x2

    aget-byte v2, p1, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x4

    int-to-long v5, v2

    or-long v2, v3, v5

    const-wide/16 v4, 0xfff

    and-long/2addr v2, v4

    long-to-int v2, v2

    int-to-short v2, v2

    invoke-virtual {p0, v1, v2}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->setCoeffIndex(IS)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3b
    return-void
.end method

.method public fromMsg([B)V
    .registers 8

    array-length v0, p1

    const/16 v1, 0x20

    if-ne v0, v1, :cond_29

    const/4 v0, 0x0

    move v2, v0

    :goto_7
    if-ge v2, v1, :cond_28

    move v3, v0

    :goto_a
    const/16 v4, 0x8

    if-ge v3, v4, :cond_25

    aget-byte v4, p1, v2

    and-int/lit16 v4, v4, 0xff

    shr-int/2addr v4, v3

    and-int/lit8 v4, v4, 0x1

    int-to-short v4, v4

    mul-int/lit8 v4, v4, -0x1

    int-to-short v4, v4

    mul-int/lit8 v5, v2, 0x8

    add-int/2addr v5, v3

    and-int/lit16 v4, v4, 0x681

    int-to-short v4, v4

    invoke-virtual {p0, v5, v4}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->setCoeffIndex(IS)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_25
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_28
    return-void

    :cond_29
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "KYBER_INDCPA_MSGBYTES must be equal to KYBER_N/8 bytes!"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getCoeffIndex(I)S
    .registers 2

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->coeffs:[S

    aget-short p0, p0, p1

    return p0
.end method

.method public getCoeffs()[S
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->coeffs:[S

    return-object p0
.end method

.method public getEta1Noise([BB)V
    .registers 5

    iget v0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->eta1:I

    mul-int/lit16 v0, v0, 0x100

    div-int/lit8 v0, v0, 0x4

    new-array v0, v0, [B

    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->symmetric:Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;

    invoke-virtual {v1, v0, p1, p2}, Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;->prf([B[BB)V

    iget p1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->eta1:I

    invoke-static {p0, v0, p1}, Lorg/bouncycastle/pqc/crypto/mlkem/CBD;->mlkemCBD(Lorg/bouncycastle/pqc/crypto/mlkem/Poly;[BI)V

    return-void
.end method

.method public getEta2Noise([BB)V
    .registers 5

    iget v0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->eta2:I

    mul-int/lit16 v0, v0, 0x100

    div-int/lit8 v0, v0, 0x4

    new-array v0, v0, [B

    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->symmetric:Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;

    invoke-virtual {v1, v0, p1, p2}, Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;->prf([B[BB)V

    iget p1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->eta2:I

    invoke-static {p0, v0, p1}, Lorg/bouncycastle/pqc/crypto/mlkem/CBD;->mlkemCBD(Lorg/bouncycastle/pqc/crypto/mlkem/Poly;[BI)V

    return-void
.end method

.method public polyInverseNttToMont()V
    .registers 2

    invoke-virtual {p0}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffs()[S

    move-result-object v0

    invoke-static {v0}, Lorg/bouncycastle/pqc/crypto/mlkem/Ntt;->invNtt([S)[S

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->setCoeffs([S)V

    return-void
.end method

.method public polyNtt()V
    .registers 2

    invoke-virtual {p0}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffs()[S

    move-result-object v0

    invoke-static {v0}, Lorg/bouncycastle/pqc/crypto/mlkem/Ntt;->ntt([S)[S

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->setCoeffs([S)V

    invoke-virtual {p0}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->reduce()V

    return-void
.end method

.method public polySubtract(Lorg/bouncycastle/pqc/crypto/mlkem/Poly;)V
    .registers 5

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0x100

    if-ge v0, v1, :cond_15

    invoke-virtual {p1, v0}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v1

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v2

    sub-int/2addr v1, v2

    int-to-short v1, v1

    invoke-virtual {p0, v0, v1}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->setCoeffIndex(IS)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_15
    return-void
.end method

.method public reduce()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0x100

    if-ge v0, v1, :cond_13

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v1

    invoke-static {v1}, Lorg/bouncycastle/pqc/crypto/mlkem/Reduce;->barretReduce(S)S

    move-result v1

    invoke-virtual {p0, v0, v1}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->setCoeffIndex(IS)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_13
    return-void
.end method

.method public setCoeffIndex(IS)V
    .registers 3

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->coeffs:[S

    aput-short p2, p0, p1

    return-void
.end method

.method public setCoeffs([S)V
    .registers 2

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->coeffs:[S

    return-void
.end method

.method public toBytes()[B
    .registers 8

    const/16 v0, 0x180

    new-array v0, v0, [B

    invoke-virtual {p0}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->conditionalSubQ()V

    const/4 v1, 0x0

    :goto_8
    const/16 v2, 0x80

    if-ge v1, v2, :cond_31

    mul-int/lit8 v2, v1, 0x2

    invoke-virtual {p0, v2}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v3

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p0, v2}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v2

    mul-int/lit8 v4, v1, 0x3

    int-to-byte v5, v3

    aput-byte v5, v0, v4

    add-int/lit8 v5, v4, 0x1

    shr-int/lit8 v3, v3, 0x8

    shl-int/lit8 v6, v2, 0x4

    or-int/2addr v3, v6

    int-to-byte v3, v3

    aput-byte v3, v0, v5

    add-int/lit8 v4, v4, 0x2

    shr-int/lit8 v2, v2, 0x4

    int-to-byte v2, v2

    aput-byte v2, v0, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_31
    return-object v0
.end method

.method public toMsg()[B
    .registers 7

    invoke-static {}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->getKyberIndCpaMsgBytes()I

    move-result v0

    new-array v0, v0, [B

    invoke-virtual {p0}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->conditionalSubQ()V

    const/4 v1, 0x0

    move v2, v1

    :goto_b
    const/16 v3, 0x20

    if-ge v2, v3, :cond_32

    aput-byte v1, v0, v2

    move v3, v1

    :goto_12
    const/16 v4, 0x8

    if-ge v3, v4, :cond_2f

    mul-int/lit8 v4, v2, 0x8

    add-int/2addr v4, v3

    invoke-virtual {p0, v4}, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->getCoeffIndex(I)S

    move-result v4

    rsub-int v5, v4, 0x340

    add-int/lit16 v4, v4, -0x9c1

    and-int/2addr v4, v5

    ushr-int/lit8 v4, v4, 0x1f

    aget-byte v5, v0, v2

    shl-int/2addr v4, v3

    int-to-byte v4, v4

    or-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v0, v2

    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_32
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_8
    iget-object v2, p0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->coeffs:[S

    array-length v3, v2

    if-ge v1, v3, :cond_21

    aget-short v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/bouncycastle/pqc/crypto/mlkem/Poly;->coeffs:[S

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    if-eq v1, v2, :cond_1e

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_1e
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_21
    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
