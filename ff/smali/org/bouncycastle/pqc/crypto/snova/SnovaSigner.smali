###### Class org.bouncycastle.pqc.crypto.snova.SnovaSigner (org.bouncycastle.pqc.crypto.snova.SnovaSigner)
.class public Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/pqc/crypto/MessageSigner;


# instance fields
.field private engine:Lorg/bouncycastle/pqc/crypto/snova/SnovaEngine;

.field private params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

.field private privKey:Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;

.field private pubKey:Lorg/bouncycastle/pqc/crypto/snova/SnovaPublicKeyParameters;

.field private random:Ljava/security/SecureRandom;

.field private final shake:Lorg/bouncycastle/crypto/digests/SHAKEDigest;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;-><init>(I)V

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->shake:Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    return-void
.end method

.method private evaluation([BLorg/bouncycastle/pqc/crypto/snova/MapGroup1;[[[[B[B)V
    .registers 34

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    iget-object v0, v6, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getM()I

    move-result v8

    iget-object v0, v6, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getAlpha()I

    move-result v9

    iget-object v0, v6, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getN()I

    move-result v10

    iget-object v0, v6, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getL()I

    move-result v5

    iget-object v0, v6, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getLsq()I

    move-result v4

    iget-object v0, v6, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getO()I

    move-result v3

    const/4 v0, 0x3

    new-array v1, v0, [I

    const/4 v2, 0x2

    aput v4, v1, v2

    const/16 v21, 0x1

    aput v10, v1, v21

    const/16 v22, 0x0

    aput v9, v1, v22

    sget-object v11, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v11, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v23, v1

    check-cast v23, [[[B

    new-array v0, v0, [I

    aput v4, v0, v2

    aput v10, v0, v21

    aput v9, v0, v22

    sget-object v1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v24, v0

    check-cast v24, [[[B

    new-array v2, v4, [B

    move/from16 v0, v22

    move v1, v0

    :goto_57
    if-ge v1, v8, :cond_132

    move/from16 v15, v22

    move/from16 v25, v15

    :goto_5d
    if-ge v15, v10, :cond_a8

    move/from16 v14, v22

    :goto_61
    if-ge v14, v9, :cond_a1

    iget-object v11, v7, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->aAlpha:[[[B

    aget-object v11, v11, v1

    aget-object v13, v11, v14

    iget-object v11, v7, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->bAlpha:[[[B

    aget-object v11, v11, v1

    aget-object v16, v11, v14

    iget-object v11, v7, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->qAlpha1:[[[B

    aget-object v11, v11, v1

    aget-object v17, v11, v14

    iget-object v11, v7, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->qAlpha2:[[[B

    aget-object v11, v11, v1

    aget-object v18, v11, v14

    aget-object v11, v23, v14

    aget-object v19, v11, v15

    aget-object v11, v24, v14

    aget-object v20, v11, v15

    move-object/from16 v11, p4

    move/from16 v12, v25

    move/from16 v26, v14

    move-object/from16 v14, v16

    move/from16 v27, v15

    move-object/from16 v15, v17

    move-object/from16 v16, v18

    move-object/from16 v17, v2

    move-object/from16 v18, v19

    move-object/from16 v19, v20

    move/from16 v20, v5

    invoke-static/range {v11 .. v20}, Lorg/bouncycastle/pqc/crypto/snova/GF16Utils;->gf16mTranMulMul([BI[B[B[B[B[B[B[BI)V

    add-int/lit8 v14, v26, 0x1

    move/from16 v15, v27

    goto :goto_61

    :cond_a1
    move/from16 v27, v15

    add-int/lit8 v15, v27, 0x1

    add-int v25, v25, v4

    goto :goto_5d

    :cond_a8
    move v12, v1

    move/from16 v11, v22

    :goto_ab
    if-ge v11, v9, :cond_11c

    if-lt v12, v3, :cond_b0

    sub-int/2addr v12, v3

    :cond_b0
    move/from16 v13, v22

    :goto_b2
    if-ge v13, v10, :cond_108

    const/4 v14, 0x0

    move v15, v0

    move-object/from16 v0, p0

    move/from16 v16, v1

    move-object/from16 v1, p2

    move-object/from16 v28, v2

    move-object/from16 v2, p3

    move/from16 v17, v3

    move v3, v12

    move/from16 v18, v4

    move v4, v13

    move v6, v5

    move v5, v14

    invoke-direct/range {v0 .. v5}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->getPMatrix(Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;[[[[BIII)[B

    move-result-object v0

    aget-object v1, v24, v11

    aget-object v1, v1, v22

    move-object/from16 v14, v28

    invoke-static {v0, v1, v14, v6}, Lorg/bouncycastle/pqc/crypto/snova/GF16Utils;->gf16mMul([B[B[BI)V

    move/from16 v5, v21

    :goto_d7
    if-ge v5, v10, :cond_f1

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move v3, v12

    move v4, v13

    move/from16 v19, v5

    invoke-direct/range {v0 .. v5}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->getPMatrix(Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;[[[[BIII)[B

    move-result-object v0

    aget-object v1, v24, v11

    aget-object v1, v1, v19

    invoke-static {v0, v1, v14, v6}, Lorg/bouncycastle/pqc/crypto/snova/GF16Utils;->gf16mMulTo([B[B[BI)V

    add-int/lit8 v5, v19, 0x1

    goto :goto_d7

    :cond_f1
    aget-object v0, v23, v11

    aget-object v0, v0, v13

    move-object/from16 v1, p1

    invoke-static {v0, v14, v1, v15, v6}, Lorg/bouncycastle/pqc/crypto/snova/GF16Utils;->gf16mMulTo([B[B[BII)V

    add-int/lit8 v13, v13, 0x1

    move v5, v6

    move-object v2, v14

    move v0, v15

    move/from16 v1, v16

    move/from16 v3, v17

    move/from16 v4, v18

    move-object/from16 v6, p0

    goto :goto_b2

    :cond_108
    move v15, v0

    move/from16 v16, v1

    move-object v14, v2

    move/from16 v17, v3

    move/from16 v18, v4

    move v6, v5

    move-object/from16 v1, p1

    add-int/lit8 v11, v11, 0x1

    add-int/lit8 v12, v12, 0x1

    move/from16 v1, v16

    move-object/from16 v6, p0

    goto :goto_ab

    :cond_11c
    move v15, v0

    move/from16 v16, v1

    move-object v14, v2

    move/from16 v17, v3

    move/from16 v18, v4

    move v6, v5

    move-object/from16 v1, p1

    add-int/lit8 v0, v16, 0x1

    add-int v2, v15, v18

    move v1, v0

    move v0, v2

    move-object v2, v14

    move-object/from16 v6, p0

    goto/16 :goto_57

    :cond_132
    return-void
.end method

.method private getMessageHash([B)[B
    .registers 6

    iget-object v0, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->shake:Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->getDigestSize()I

    move-result v0

    new-array v0, v0, [B

    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->shake:Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    array-length v2, p1

    const/4 v3, 0x0

    invoke-virtual {v1, p1, v3, v2}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->update([BII)V

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->shake:Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    invoke-virtual {p0, v0, v3}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->doFinal([BI)I

    return-object v0
.end method

.method private getPMatrix(Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;[[[[BIII)[B
    .registers 6

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {p0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getV()I

    move-result p0

    if-ge p4, p0, :cond_1d

    if-ge p5, p0, :cond_13

    iget-object p0, p1, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->p11:[[[[B

    aget-object p0, p0, p3

    aget-object p0, p0, p4

    aget-object p0, p0, p5

    return-object p0

    :cond_13
    iget-object p1, p1, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->p12:[[[[B

    aget-object p1, p1, p3

    aget-object p1, p1, p4

    sub-int/2addr p5, p0

    aget-object p0, p1, p5

    return-object p0

    :cond_1d
    if-ge p5, p0, :cond_29

    iget-object p1, p1, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->p21:[[[[B

    aget-object p1, p1, p3

    sub-int/2addr p4, p0

    aget-object p0, p1, p4

    aget-object p0, p0, p5

    return-object p0

    :cond_29
    aget-object p1, p2, p3

    sub-int/2addr p4, p0

    aget-object p1, p1, p4

    sub-int/2addr p5, p0

    aget-object p0, p1, p5

    return-object p0
.end method

.method private performGaussianElimination([[B[BI)I
    .registers 13

    add-int/lit8 p0, p3, 0x1

    const/4 v0, 0x0

    move v1, v0

    :goto_4
    if-ge v1, p3, :cond_5e

    move v2, v1

    :goto_7
    if-ge v2, p3, :cond_12

    aget-object v3, p1, v2

    aget-byte v3, v3, v1

    if-nez v3, :cond_12

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_12
    if-lt v2, p3, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    if-eq v2, v1, :cond_20

    aget-object v3, p1, v1

    aget-object v4, p1, v2

    aput-object v4, p1, v1

    aput-object v3, p1, v2

    :cond_20
    aget-object v2, p1, v1

    aget-byte v2, v2, v1

    invoke-static {v2}, Lorg/bouncycastle/util/GF16;->inv(B)B

    move-result v2

    move v3, v1

    :goto_29
    if-ge v3, p0, :cond_38

    aget-object v4, p1, v1

    aget-byte v5, v4, v3

    invoke-static {v5, v2}, Lorg/bouncycastle/util/GF16;->mul(BB)B

    move-result v5

    aput-byte v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_29

    :cond_38
    add-int/lit8 v2, v1, 0x1

    move v3, v2

    :goto_3b
    if-ge v3, p3, :cond_5c

    aget-object v4, p1, v3

    aget-byte v4, v4, v1

    if-eqz v4, :cond_59

    move v5, v1

    :goto_44
    if-ge v5, p0, :cond_59

    aget-object v6, p1, v3

    aget-byte v7, v6, v5

    aget-object v8, p1, v1

    aget-byte v8, v8, v5

    invoke-static {v8, v4}, Lorg/bouncycastle/util/GF16;->mul(BB)B

    move-result v8

    xor-int/2addr v7, v8

    int-to-byte v7, v7

    aput-byte v7, v6, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_44

    :cond_59
    add-int/lit8 v3, v3, 0x1

    goto :goto_3b

    :cond_5c
    move v1, v2

    goto :goto_4

    :cond_5e
    add-int/lit8 p0, p3, -0x1

    :goto_60
    if-ltz p0, :cond_7e

    aget-object v1, p1, p0

    aget-byte v1, v1, p3

    add-int/lit8 v2, p0, 0x1

    :goto_68
    if-ge v2, p3, :cond_79

    aget-object v3, p1, p0

    aget-byte v3, v3, v2

    aget-byte v4, p2, v2

    invoke-static {v3, v4}, Lorg/bouncycastle/util/GF16;->mul(BB)B

    move-result v3

    xor-int/2addr v1, v3

    int-to-byte v1, v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_68

    :cond_79
    aput-byte v1, p2, p0

    add-int/lit8 p0, p0, -0x1

    goto :goto_60

    :cond_7e
    return v0
.end method


# virtual methods
.method createSignedHash([BI[BI[BII[BI)V
    .registers 12

    iget-object v0, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->shake:Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, p2}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->update([BII)V

    iget-object p1, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->shake:Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    invoke-virtual {p1, p3, v1, p4}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->update([BII)V

    iget-object p1, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->shake:Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    invoke-virtual {p1, p5, p6, p7}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->update([BII)V

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->shake:Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    invoke-virtual {p0, p8, v1, p9}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->doFinal([BII)I

    return-void
.end method

.method public generateSignature([B)[B
    .registers 17

    move-object v0, p0

    invoke-direct/range {p0 .. p1}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->getMessageHash([B)[B

    move-result-object v2

    iget-object v1, v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getSaltLength()I

    move-result v1

    new-array v3, v1, [B

    iget-object v1, v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->random:Ljava/security/SecureRandom;

    invoke-virtual {v1, v3}, Ljava/security/SecureRandom;->nextBytes([B)V

    iget-object v1, v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getN()I

    move-result v1

    iget-object v4, v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v4}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getLsq()I

    move-result v4

    mul-int/2addr v1, v4

    add-int/lit8 v1, v1, 0x1

    ushr-int/lit8 v1, v1, 0x1

    iget-object v4, v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v4}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getSaltLength()I

    move-result v4

    add-int/2addr v1, v4

    new-array v14, v1, [B

    new-instance v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;

    iget-object v4, v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {v1, v4}, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    iget-object v4, v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v4}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->isSkIsSeed()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_53

    iget-object v4, v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->privKey:Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;

    invoke-virtual {v4}, Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;->getPrivateKey()[B

    move-result-object v4

    const/16 v6, 0x10

    invoke-static {v4, v5, v6}, Lorg/bouncycastle/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    array-length v7, v4

    invoke-static {v4, v6, v7}, Lorg/bouncycastle/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    iget-object v6, v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->engine:Lorg/bouncycastle/pqc/crypto/snova/SnovaEngine;

    invoke-virtual {v6, v1, v5, v4}, Lorg/bouncycastle/pqc/crypto/snova/SnovaEngine;->genMap1T12Map2(Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;[B[B)V

    goto :goto_b2

    :cond_53
    iget-object v4, v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->privKey:Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;

    invoke-virtual {v4}, Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;->getPrivateKey()[B

    move-result-object v4

    array-length v6, v4

    add-int/lit8 v6, v6, -0x30

    shl-int/lit8 v6, v6, 0x1

    new-array v7, v6, [B

    invoke-static {v4, v7, v6}, Lorg/bouncycastle/pqc/crypto/snova/GF16Utils;->decodeMergeInHalf([B[BI)V

    iget-object v6, v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map1:Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;

    iget-object v6, v6, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->aAlpha:[[[B

    invoke-static {v7, v5, v6}, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->copy3d([BI[[[B)I

    move-result v5

    iget-object v6, v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map1:Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;

    iget-object v6, v6, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->bAlpha:[[[B

    invoke-static {v7, v5, v6}, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->copy3d([BI[[[B)I

    move-result v5

    iget-object v6, v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map1:Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;

    iget-object v6, v6, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->qAlpha1:[[[B

    invoke-static {v7, v5, v6}, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->copy3d([BI[[[B)I

    move-result v5

    iget-object v6, v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map1:Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;

    iget-object v6, v6, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->qAlpha2:[[[B

    invoke-static {v7, v5, v6}, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->copy3d([BI[[[B)I

    move-result v5

    iget-object v6, v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->T12:[[[B

    invoke-static {v7, v5, v6}, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->copy3d([BI[[[B)I

    move-result v5

    iget-object v6, v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map2:Lorg/bouncycastle/pqc/crypto/snova/MapGroup2;

    iget-object v6, v6, Lorg/bouncycastle/pqc/crypto/snova/MapGroup2;->f11:[[[[B

    invoke-static {v7, v5, v6}, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->copy4d([BI[[[[B)I

    move-result v5

    iget-object v6, v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map2:Lorg/bouncycastle/pqc/crypto/snova/MapGroup2;

    iget-object v6, v6, Lorg/bouncycastle/pqc/crypto/snova/MapGroup2;->f12:[[[[B

    invoke-static {v7, v5, v6}, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->copy4d([BI[[[[B)I

    move-result v5

    iget-object v6, v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map2:Lorg/bouncycastle/pqc/crypto/snova/MapGroup2;

    iget-object v6, v6, Lorg/bouncycastle/pqc/crypto/snova/MapGroup2;->f21:[[[[B

    invoke-static {v7, v5, v6}, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->copy4d([BI[[[[B)I

    array-length v5, v4

    add-int/lit8 v5, v5, -0x30

    array-length v6, v4

    add-int/lit8 v6, v6, -0x20

    invoke-static {v4, v5, v6}, Lorg/bouncycastle/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    array-length v6, v4

    add-int/lit8 v6, v6, -0x20

    array-length v7, v4

    invoke-static {v4, v6, v7}, Lorg/bouncycastle/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    :goto_b2
    move-object v13, v4

    move-object v12, v5

    iget-object v4, v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map1:Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;

    iget-object v4, v4, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->aAlpha:[[[B

    iget-object v5, v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map1:Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;

    iget-object v5, v5, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->bAlpha:[[[B

    iget-object v6, v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map1:Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;

    iget-object v6, v6, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->qAlpha1:[[[B

    iget-object v7, v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map1:Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;

    iget-object v7, v7, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->qAlpha2:[[[B

    iget-object v8, v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->T12:[[[B

    iget-object v9, v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map2:Lorg/bouncycastle/pqc/crypto/snova/MapGroup2;

    iget-object v9, v9, Lorg/bouncycastle/pqc/crypto/snova/MapGroup2;->f11:[[[[B

    iget-object v10, v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map2:Lorg/bouncycastle/pqc/crypto/snova/MapGroup2;

    iget-object v10, v10, Lorg/bouncycastle/pqc/crypto/snova/MapGroup2;->f12:[[[[B

    iget-object v1, v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map2:Lorg/bouncycastle/pqc/crypto/snova/MapGroup2;

    iget-object v11, v1, Lorg/bouncycastle/pqc/crypto/snova/MapGroup2;->f21:[[[[B

    move-object v0, p0

    move-object v1, v14

    invoke-virtual/range {v0 .. v13}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->signDigestCore([B[B[B[[[B[[[B[[[B[[[B[[[B[[[[B[[[[B[[[[B[B[B)V

    move-object/from16 v0, p1

    invoke-static {v14, v0}, Lorg/bouncycastle/util/Arrays;->concatenate([B[B)[B

    move-result-object v0

    return-object v0
.end method

.method public init(ZLorg/bouncycastle/crypto/CipherParameters;)V
    .registers 4

    const/4 v0, 0x0

    if-eqz p1, :cond_2b

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->pubKey:Lorg/bouncycastle/pqc/crypto/snova/SnovaPublicKeyParameters;

    instance-of p1, p2, Lorg/bouncycastle/crypto/params/ParametersWithRandom;

    if-eqz p1, :cond_18

    check-cast p2, Lorg/bouncycastle/crypto/params/ParametersWithRandom;

    invoke-virtual {p2}, Lorg/bouncycastle/crypto/params/ParametersWithRandom;->getParameters()Lorg/bouncycastle/crypto/CipherParameters;

    move-result-object p1

    check-cast p1, Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->privKey:Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;

    invoke-virtual {p2}, Lorg/bouncycastle/crypto/params/ParametersWithRandom;->getRandom()Ljava/security/SecureRandom;

    move-result-object p1

    goto :goto_20

    :cond_18
    check-cast p2, Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;

    iput-object p2, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->privKey:Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;

    invoke-static {}, Lorg/bouncycastle/crypto/CryptoServicesRegistrar;->getSecureRandom()Ljava/security/SecureRandom;

    move-result-object p1

    :goto_20
    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->random:Ljava/security/SecureRandom;

    iget-object p1, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->privKey:Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;->getParameters()Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    goto :goto_39

    :cond_2b
    check-cast p2, Lorg/bouncycastle/pqc/crypto/snova/SnovaPublicKeyParameters;

    iput-object p2, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->pubKey:Lorg/bouncycastle/pqc/crypto/snova/SnovaPublicKeyParameters;

    invoke-virtual {p2}, Lorg/bouncycastle/pqc/crypto/snova/SnovaPublicKeyParameters;->getParameters()Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->privKey:Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->random:Ljava/security/SecureRandom;

    :goto_39
    new-instance p1, Lorg/bouncycastle/pqc/crypto/snova/SnovaEngine;

    iget-object p2, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p1, p2}, Lorg/bouncycastle/pqc/crypto/snova/SnovaEngine;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->engine:Lorg/bouncycastle/pqc/crypto/snova/SnovaEngine;

    return-void
.end method

.method signDigestCore([B[B[B[[[B[[[B[[[B[[[B[[[B[[[[B[[[[B[[[[B[B[B)V
    .registers 63

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    move-object/from16 v13, p3

    move-object/from16 v14, p13

    iget-object v0, v10, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getM()I

    move-result v15

    iget-object v0, v10, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getL()I

    move-result v9

    iget-object v0, v10, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getLsq()I

    move-result v8

    iget-object v0, v10, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getAlpha()I

    move-result v7

    iget-object v0, v10, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getV()I

    move-result v6

    iget-object v0, v10, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getO()I

    move-result v5

    iget-object v0, v10, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getN()I

    move-result v0

    mul-int v4, v15, v8

    mul-int v3, v5, v8

    mul-int v2, v6, v8

    add-int/lit8 v1, v3, 0x1

    const/16 v26, 0x1

    ushr-int/lit8 v1, v1, 0x1

    add-int/lit8 v16, v4, 0x1

    move/from16 v17, v3

    const/4 v3, 0x2

    move/from16 v18, v5

    new-array v5, v3, [I

    aput v16, v5, v26

    const/4 v3, 0x0

    aput v4, v5, v3

    sget-object v3, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v5}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, [[B

    move-object/from16 v16, v5

    const/4 v3, 0x2

    new-array v5, v3, [I

    aput v8, v5, v26

    const/16 v19, 0x0

    aput v8, v5, v19

    sget-object v3, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v5}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v27, v3

    check-cast v27, [[B

    new-array v5, v4, [B

    const/4 v3, 0x3

    move-object/from16 v21, v5

    new-array v5, v3, [I

    const/16 v20, 0x2

    aput v8, v5, v20

    aput v6, v5, v26

    aput v7, v5, v19

    sget-object v3, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v5}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v28, v3

    check-cast v28, [[[B

    const/4 v3, 0x3

    new-array v3, v3, [I

    aput v8, v3, v20

    aput v6, v3, v26

    aput v7, v3, v19

    sget-object v5, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v29, v3

    check-cast v29, [[[B

    new-array v5, v8, [B

    new-array v3, v8, [B

    move/from16 v20, v6

    new-array v6, v8, [B

    move-object/from16 v22, v6

    new-array v6, v4, [B

    mul-int/2addr v0, v8

    move-object/from16 v23, v6

    new-array v6, v0, [B

    move-object/from16 v24, v6

    new-array v6, v1, [B

    add-int/lit8 v25, v2, 0x1

    move-object/from16 v30, v6

    ushr-int/lit8 v6, v25, 0x1

    new-array v11, v6, [B

    move/from16 v25, v6

    new-array v6, v9, [B

    move/from16 v31, v1

    move/from16 v32, v2

    move-object/from16 v1, p12

    array-length v2, v1

    move/from16 v33, v4

    array-length v4, v12

    const/16 v34, 0x0

    move-object/from16 v35, v6

    array-length v6, v13

    move/from16 v36, v0

    move-object/from16 v0, p0

    move/from16 v37, v32

    move-object/from16 v32, v3

    move/from16 v38, v17

    move-object/from16 v3, p2

    move/from16 v39, v33

    move-object/from16 v42, v5

    move/from16 v33, v15

    move-object/from16 v15, v16

    move/from16 v40, v18

    move-object/from16 v41, v21

    move-object/from16 v5, p3

    move/from16 v16, v6

    move/from16 v43, v20

    move-object/from16 v44, v22

    move-object/from16 v45, v24

    move/from16 v46, v25

    move-object/from16 p12, v30

    move-object/from16 v30, v11

    move-object/from16 v11, v23

    move/from16 v6, v34

    move/from16 v47, v7

    move/from16 v7, v16

    move/from16 v48, v8

    move-object/from16 v8, p12

    move/from16 v34, v9

    move/from16 v9, v31

    invoke-virtual/range {v0 .. v9}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->createSignedHash([BI[BI[BII[BI)V

    move-object/from16 v1, p12

    move/from16 v0, v39

    const/4 v7, 0x0

    invoke-static {v1, v7, v11, v7, v0}, Lorg/bouncycastle/util/GF16;->decode([BI[BII)V

    move v3, v7

    :goto_10c
    move v1, v7

    :goto_10d
    array-length v2, v15

    if-ge v1, v2, :cond_118

    aget-object v2, v15, v1

    invoke-static {v2, v7}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_10d

    :cond_118
    add-int/lit8 v3, v3, 0x1

    int-to-byte v8, v3

    move v3, v7

    :goto_11c
    if-ge v3, v0, :cond_127

    aget-object v1, v15, v3

    aget-byte v2, v11, v3

    aput-byte v2, v1, v0

    add-int/lit8 v3, v3, 0x1

    goto :goto_11c

    :cond_127
    iget-object v1, v10, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->shake:Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    array-length v2, v14

    invoke-virtual {v1, v14, v7, v2}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->update([BII)V

    iget-object v1, v10, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->shake:Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    array-length v2, v12

    invoke-virtual {v1, v12, v7, v2}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->update([BII)V

    iget-object v1, v10, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->shake:Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    array-length v2, v13

    invoke-virtual {v1, v13, v7, v2}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->update([BII)V

    iget-object v1, v10, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->shake:Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    invoke-virtual {v1, v8}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->update(B)V

    iget-object v1, v10, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->shake:Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    move-object/from16 v6, v30

    move/from16 v9, v46

    invoke-virtual {v1, v6, v7, v9}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->doFinal([BII)I

    shl-int/lit8 v1, v9, 0x1

    move-object/from16 v5, v45

    invoke-static {v6, v5, v1}, Lorg/bouncycastle/util/GF16;->decode([B[BI)V

    move v4, v7

    move/from16 v30, v4

    move/from16 v3, v33

    :goto_153
    if-ge v4, v3, :cond_37e

    move-object/from16 v2, v44

    invoke-static {v2, v7}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    move v2, v4

    move v1, v7

    move/from16 v7, v47

    :goto_15e
    if-ge v1, v7, :cond_217

    move/from16 v31, v8

    move/from16 v8, v40

    if-lt v2, v8, :cond_167

    sub-int/2addr v2, v8

    :cond_167
    move/from16 v33, v2

    move/from16 v46, v9

    move/from16 v9, v43

    const/4 v2, 0x0

    const/16 v39, 0x0

    :goto_170
    if-ge v2, v9, :cond_1a0

    aget-object v16, p4, v4

    aget-object v18, v16, v1

    aget-object v16, p5, v4

    aget-object v19, v16, v1

    aget-object v16, p6, v4

    aget-object v20, v16, v1

    aget-object v16, p7, v4

    aget-object v21, v16, v1

    aget-object v16, v28, v1

    aget-object v23, v16, v2

    aget-object v16, v29, v1

    aget-object v24, v16, v2

    move-object/from16 v16, v5

    move/from16 v17, v39

    move-object/from16 v22, v35

    move/from16 v25, v34

    invoke-static/range {v16 .. v25}, Lorg/bouncycastle/pqc/crypto/snova/GF16Utils;->gf16mTranMulMul([BI[B[B[B[B[B[B[BI)V

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v23, v11

    move/from16 v11, v48

    add-int v39, v39, v11

    move-object/from16 v11, v23

    goto :goto_170

    :cond_1a0
    move-object/from16 v23, v11

    move/from16 v11, v48

    const/4 v2, 0x0

    :goto_1a5
    if-ge v2, v9, :cond_1f7

    const/4 v12, 0x0

    :goto_1a8
    if-ge v12, v9, :cond_1e4

    aget-object v16, v28, v1

    aget-object v16, v16, v2

    aget-object v17, p9, v33

    aget-object v17, v17, v2

    aget-object v17, v17, v12

    aget-object v18, v29, v1

    aget-object v18, v18, v12

    move/from16 v19, v1

    move-object/from16 v1, v16

    move/from16 v20, v2

    move-object/from16 v16, v44

    move-object/from16 v2, v17

    move/from16 v17, v3

    move-object/from16 v3, v18

    move/from16 v18, v4

    move-object/from16 v4, v35

    move-object/from16 v45, v5

    move-object/from16 v5, v16

    move-object/from16 v21, v6

    move/from16 v6, v34

    invoke-static/range {v1 .. v6}, Lorg/bouncycastle/pqc/crypto/snova/GF16Utils;->gf16mMulMulTo([B[B[B[B[BI)V

    add-int/lit8 v12, v12, 0x1

    move/from16 v3, v17

    move/from16 v4, v18

    move/from16 v1, v19

    move/from16 v2, v20

    move-object/from16 v6, v21

    move-object/from16 v5, v45

    goto :goto_1a8

    :cond_1e4
    move/from16 v19, v1

    move/from16 v20, v2

    move/from16 v17, v3

    move/from16 v18, v4

    move-object/from16 v45, v5

    move-object/from16 v21, v6

    move-object/from16 v16, v44

    add-int/lit8 v2, v20, 0x1

    move-object/from16 v12, p2

    goto :goto_1a5

    :cond_1f7
    move/from16 v19, v1

    move/from16 v17, v3

    move/from16 v18, v4

    move-object/from16 v45, v5

    move-object/from16 v21, v6

    move-object/from16 v16, v44

    add-int/lit8 v1, v19, 0x1

    add-int/lit8 v2, v33, 0x1

    move-object/from16 v12, p2

    move/from16 v40, v8

    move/from16 v43, v9

    move/from16 v48, v11

    move-object/from16 v11, v23

    move/from16 v8, v31

    move/from16 v9, v46

    goto/16 :goto_15e

    :cond_217
    move/from16 v17, v3

    move/from16 v18, v4

    move-object/from16 v45, v5

    move-object/from16 v21, v6

    move/from16 v31, v8

    move/from16 v46, v9

    move-object/from16 v23, v11

    move/from16 v8, v40

    move/from16 v9, v43

    move-object/from16 v16, v44

    move/from16 v11, v48

    move/from16 v12, v34

    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_231
    if-ge v3, v12, :cond_24b

    const/4 v2, 0x0

    :goto_234
    if-ge v2, v12, :cond_248

    add-int v4, v30, v1

    aget-object v4, v15, v4

    aget-byte v5, v4, v0

    add-int/lit8 v6, v1, 0x1

    aget-byte v1, v16, v1

    xor-int/2addr v1, v5

    int-to-byte v1, v1

    aput-byte v1, v4, v0

    add-int/lit8 v2, v2, 0x1

    move v1, v6

    goto :goto_234

    :cond_248
    add-int/lit8 v3, v3, 0x1

    goto :goto_231

    :cond_24b
    const/4 v6, 0x0

    const/16 v19, 0x0

    :goto_24e
    if-ge v6, v8, :cond_35b

    move/from16 v4, v18

    const/4 v5, 0x0

    :goto_253
    if-ge v5, v7, :cond_34f

    if-lt v4, v8, :cond_258

    sub-int/2addr v4, v8

    :cond_258
    move/from16 v20, v4

    const/4 v3, 0x0

    :goto_25b
    if-ge v3, v11, :cond_266

    aget-object v1, v27, v3

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_25b

    :cond_266
    const/4 v4, 0x0

    :goto_267
    if-ge v4, v9, :cond_321

    aget-object v1, v28, v5

    aget-object v1, v1, v4

    aget-object v2, p10, v20

    aget-object v2, v2, v4

    aget-object v2, v2, v6

    aget-object v3, p7, v18

    aget-object v3, v3, v5

    move/from16 v22, v4

    move-object/from16 v4, v35

    move/from16 v24, v5

    move-object/from16 v5, v42

    move/from16 v25, v6

    move v6, v12

    invoke-static/range {v1 .. v6}, Lorg/bouncycastle/pqc/crypto/snova/GF16Utils;->gf16mMulMul([B[B[B[B[BI)V

    aget-object v1, p6, v18

    aget-object v1, v1, v24

    aget-object v2, p11, v20

    aget-object v2, v2, v25

    aget-object v2, v2, v22

    aget-object v3, v29, v24

    aget-object v3, v3, v22

    move-object/from16 v5, v32

    invoke-static/range {v1 .. v6}, Lorg/bouncycastle/pqc/crypto/snova/GF16Utils;->gf16mMulMul([B[B[B[B[BI)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_29b
    if-ge v3, v11, :cond_315

    if-ne v1, v12, :cond_2a1

    add-int/2addr v2, v12

    const/4 v1, 0x0

    :cond_2a1
    aget-byte v4, v42, v2

    aget-byte v5, v32, v1

    move/from16 v39, v4

    move/from16 v40, v5

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    :goto_2b0
    if-ge v4, v11, :cond_30a

    if-ne v5, v12, :cond_2cb

    add-int/lit8 v6, v6, 0x1

    add-int v33, v33, v12

    add-int v5, v2, v6

    aget-byte v5, v42, v5

    add-int v34, v33, v1

    aget-byte v34, v32, v34

    move/from16 p12, v6

    move/from16 v47, v7

    move/from16 v7, v34

    const/16 v34, 0x0

    move v6, v5

    const/4 v5, 0x0

    goto :goto_2d3

    :cond_2cb
    move/from16 p12, v6

    move/from16 v47, v7

    move/from16 v6, v39

    move/from16 v7, v40

    :goto_2d3
    aget-object v39, p5, v18

    aget-object v39, v39, v24

    add-int v40, v34, v1

    aget-byte v14, v39, v40

    aget-object v39, p4, v18

    aget-object v39, v39, v24

    add-int v40, v2, v5

    move/from16 v43, v2

    aget-byte v2, v39, v40

    aget-object v39, v27, v3

    aget-byte v40, v39, v4

    invoke-static {v6, v14}, Lorg/bouncycastle/util/GF16;->mul(BB)B

    move-result v14

    invoke-static {v2, v7}, Lorg/bouncycastle/util/GF16;->mul(BB)B

    move-result v2

    xor-int/2addr v2, v14

    xor-int v2, v40, v2

    int-to-byte v2, v2

    aput-byte v2, v39, v4

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v5, v5, 0x1

    add-int v34, v34, v12

    move-object/from16 v14, p13

    move/from16 v39, v6

    move/from16 v40, v7

    move/from16 v2, v43

    move/from16 v7, v47

    move/from16 v6, p12

    goto :goto_2b0

    :cond_30a
    move/from16 v43, v2

    move/from16 v47, v7

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v1, v1, 0x1

    move-object/from16 v14, p13

    goto :goto_29b

    :cond_315
    move/from16 v47, v7

    add-int/lit8 v4, v22, 0x1

    move-object/from16 v14, p13

    move/from16 v5, v24

    move/from16 v6, v25

    goto/16 :goto_267

    :cond_321
    move/from16 v24, v5

    move/from16 v25, v6

    move/from16 v47, v7

    const/4 v3, 0x0

    :goto_328
    if-ge v3, v11, :cond_343

    const/4 v1, 0x0

    :goto_32b
    if-ge v1, v11, :cond_340

    add-int v2, v30, v3

    aget-object v2, v15, v2

    add-int v4, v19, v1

    aget-byte v5, v2, v4

    aget-object v6, v27, v3

    aget-byte v6, v6, v1

    xor-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, v2, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_32b

    :cond_340
    add-int/lit8 v3, v3, 0x1

    goto :goto_328

    :cond_343
    add-int/lit8 v5, v24, 0x1

    add-int/lit8 v4, v20, 0x1

    move-object/from16 v14, p13

    move/from16 v6, v25

    move/from16 v7, v47

    goto/16 :goto_253

    :cond_34f
    move/from16 v25, v6

    move/from16 v47, v7

    add-int/lit8 v6, v25, 0x1

    add-int v19, v19, v11

    move-object/from16 v14, p13

    goto/16 :goto_24e

    :cond_35b
    move/from16 v47, v7

    add-int/lit8 v4, v18, 0x1

    add-int v30, v30, v11

    move-object/from16 v14, p13

    move/from16 v40, v8

    move/from16 v43, v9

    move/from16 v48, v11

    move/from16 v34, v12

    move-object/from16 v44, v16

    move/from16 v3, v17

    move-object/from16 v6, v21

    move-object/from16 v11, v23

    move/from16 v8, v31

    move-object/from16 v5, v45

    move/from16 v9, v46

    const/4 v7, 0x0

    move-object/from16 v12, p2

    goto/16 :goto_153

    :cond_37e
    move/from16 v17, v3

    move-object/from16 v45, v5

    move-object/from16 v21, v6

    move/from16 v31, v8

    move/from16 v46, v9

    move-object/from16 v23, v11

    move/from16 v12, v34

    move/from16 v8, v40

    move-object/from16 v7, v41

    move/from16 v9, v43

    move-object/from16 v16, v44

    move/from16 v11, v48

    invoke-direct {v10, v15, v7, v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->performGaussianElimination([[B[BI)I

    move-result v1

    if-nez v1, :cond_3d2

    const/4 v0, 0x0

    const/4 v10, 0x0

    :goto_39e
    if-ge v0, v9, :cond_3b9

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_3a2
    if-ge v14, v8, :cond_3b5

    aget-object v1, p8, v0

    aget-object v1, v1, v14

    move-object v2, v7

    move v3, v15

    move-object/from16 v4, v45

    move v5, v10

    move v6, v12

    invoke-static/range {v1 .. v6}, Lorg/bouncycastle/pqc/crypto/snova/GF16Utils;->gf16mMulTo([B[BI[BII)V

    add-int/lit8 v14, v14, 0x1

    add-int/2addr v15, v11

    goto :goto_3a2

    :cond_3b5
    add-int/lit8 v0, v0, 0x1

    add-int/2addr v10, v11

    goto :goto_39e

    :cond_3b9
    move/from16 v6, v37

    move/from16 v5, v38

    move-object/from16 v1, v45

    const/4 v2, 0x0

    invoke-static {v7, v2, v1, v6, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object/from16 v3, p1

    move/from16 v4, v36

    invoke-static {v1, v3, v4}, Lorg/bouncycastle/util/GF16;->encode([B[BI)V

    array-length v0, v3

    const/16 v1, 0x10

    sub-int/2addr v0, v1

    invoke-static {v13, v2, v3, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    :cond_3d2
    move-object/from16 v3, p1

    move-object/from16 v14, p13

    move-object/from16 v41, v7

    move/from16 v40, v8

    move/from16 v43, v9

    move/from16 v48, v11

    move/from16 v34, v12

    move-object/from16 v44, v16

    move/from16 v33, v17

    move-object/from16 v30, v21

    move-object/from16 v11, v23

    move/from16 v3, v31

    const/4 v7, 0x0

    move-object/from16 v12, p2

    goto/16 :goto_10c
.end method

.method public verifySignature([B[B)Z
    .registers 12

    invoke-direct {p0, p1}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->getMessageHash([B)[B

    move-result-object v1

    new-instance v4, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;

    iget-object p1, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {v4, p1}, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    iget-object p1, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->pubKey:Lorg/bouncycastle/pqc/crypto/snova/SnovaPublicKeyParameters;

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/crypto/snova/SnovaPublicKeyParameters;->getEncoded()[B

    move-result-object p1

    const/16 v0, 0x10

    invoke-static {p1, v0}, Lorg/bouncycastle/util/Arrays;->copyOf([BI)[B

    move-result-object v3

    array-length v2, p1

    invoke-static {p1, v0, v2}, Lorg/bouncycastle/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    iget-object v0, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->engine:Lorg/bouncycastle/pqc/crypto/snova/SnovaEngine;

    invoke-virtual {v0, v4, v3}, Lorg/bouncycastle/pqc/crypto/snova/SnovaEngine;->genABQP(Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;[B)V

    iget-object v0, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getM()I

    move-result v0

    iget-object v2, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v2}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getO()I

    move-result v2

    iget-object v5, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v5}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getO()I

    move-result v5

    iget-object v6, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v6}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getLsq()I

    move-result v6

    const/4 v7, 0x4

    new-array v7, v7, [I

    const/4 v8, 0x3

    aput v6, v7, v8

    const/4 v6, 0x2

    aput v5, v7, v6

    const/4 v5, 0x1

    aput v2, v7, v5

    const/4 v2, 0x0

    aput v0, v7, v2

    sget-object v0, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v7}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, [[[[B

    iget-object v0, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getLsq()I

    move-result v0

    and-int/2addr v0, v5

    if-nez v0, :cond_60

    array-length v0, p1

    shl-int/2addr v0, v5

    invoke-static {p1, v2, v6, v0}, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->decodeP([BI[[[[BI)I

    goto :goto_6a

    :cond_60
    array-length v0, p1

    shl-int/2addr v0, v5

    new-array v5, v0, [B

    invoke-static {p1, v5, v0}, Lorg/bouncycastle/util/GF16;->decode([B[BI)V

    invoke-static {v5, v2, v6, v0}, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->fillP([BI[[[[BI)I

    :goto_6a
    move-object v0, p0

    move-object v2, p2

    move-object v5, v6

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->verifySignatureCore([B[B[BLorg/bouncycastle/pqc/crypto/snova/MapGroup1;[[[[B)Z

    move-result p0

    return p0
.end method

.method verifySignatureCore([B[B[BLorg/bouncycastle/pqc/crypto/snova/MapGroup1;[[[[B)Z
    .registers 22

    move-object/from16 v10, p0

    iget-object v0, v10, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getLsq()I

    move-result v11

    iget-object v0, v10, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getO()I

    move-result v0

    mul-int v12, v0, v11

    add-int/lit8 v0, v12, 0x1

    ushr-int/lit8 v13, v0, 0x1

    iget-object v0, v10, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getSaltLength()I

    move-result v7

    iget-object v0, v10, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getM()I

    move-result v14

    iget-object v0, v10, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getN()I

    move-result v0

    mul-int v15, v0, v11

    add-int/lit8 v0, v15, 0x1

    ushr-int/lit8 v6, v0, 0x1

    new-array v9, v13, [B

    move-object/from16 v1, p3

    array-length v2, v1

    move-object/from16 v3, p1

    array-length v4, v3

    move-object/from16 v0, p0

    move-object/from16 v5, p2

    move-object v8, v9

    move-object v10, v9

    move v9, v13

    invoke-virtual/range {v0 .. v9}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->createSignedHash([BI[BI[BII[BI)V

    and-int/lit8 v0, v12, 0x1

    if-eqz v0, :cond_4b

    add-int/lit8 v0, v13, -0x1

    aget-byte v1, v10, v0

    and-int/lit8 v1, v1, 0xf

    int-to-byte v1, v1

    aput-byte v1, v10, v0

    :cond_4b
    new-array v0, v15, [B

    const/4 v1, 0x0

    move-object/from16 v2, p2

    invoke-static {v2, v1, v0, v1, v15}, Lorg/bouncycastle/util/GF16;->decode([BI[BII)V

    mul-int/2addr v14, v11

    new-array v1, v14, [B

    move-object/from16 v2, p0

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object v5, v10

    invoke-direct {v2, v1, v3, v4, v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->evaluation([BLorg/bouncycastle/pqc/crypto/snova/MapGroup1;[[[[B[B)V

    new-array v0, v13, [B

    invoke-static {v1, v0, v14}, Lorg/bouncycastle/util/GF16;->encode([B[BI)V

    invoke-static {v5, v0}, Lorg/bouncycastle/util/Arrays;->areEqual([B[B)Z

    move-result v0

    return v0
.end method
