###### Class org.bouncycastle.pqc.crypto.mayo.MayoSigner (org.bouncycastle.pqc.crypto.mayo.MayoSigner)
.class public Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/pqc/crypto/MessageSigner;


# static fields
.field private static final EVEN_2BYTES:J = 0xffff0000ffffL

.field private static final EVEN_BYTES:J = 0xff00ff00ff00ffL

.field private static final F_TAIL_LEN:I = 0x4


# instance fields
.field private params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

.field private privKey:Lorg/bouncycastle/pqc/crypto/mayo/MayoPrivateKeyParameters;

.field private pubKey:Lorg/bouncycastle/pqc/crypto/mayo/MayoPublicKeyParameters;

.field private random:Ljava/security/SecureRandom;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static ctCompare64(II)J
    .registers 3

    xor-int/2addr p0, p1

    int-to-long p0, p0

    neg-long p0, p0

    const/16 v0, 0x3f

    shr-long/2addr p0, v0

    return-wide p0
.end method

.method private static mVecMultiplyBins(II[J[J)V
    .registers 42

    move/from16 v0, p0

    add-int v1, v0, v0

    add-int v2, v1, v0

    add-int v3, v2, v0

    add-int v4, v3, v0

    add-int v5, v4, v0

    add-int v6, v5, v0

    add-int v7, v6, v0

    add-int v8, v7, v0

    add-int v9, v8, v0

    add-int v10, v9, v0

    add-int v11, v10, v0

    add-int v12, v11, v0

    add-int v13, v12, v0

    add-int v14, v13, v0

    move/from16 v15, p1

    move/from16 v16, v1

    const/4 v1, 0x0

    const/16 v17, 0x0

    :goto_25
    if-ge v1, v15, :cond_168

    move/from16 v18, v17

    const/4 v15, 0x0

    :goto_2a
    if-ge v15, v0, :cond_15e

    add-int v19, v18, v4

    aget-wide v19, p2, v19

    const-wide v21, 0x1111111111111111L

    and-long v23, v19, v21

    add-int v25, v18, v9

    aget-wide v25, p2, v25

    const-wide v27, -0x1111111111111112L    # -2.289989454992704E226

    and-long v19, v19, v27

    const/16 v29, 0x1

    ushr-long v19, v19, v29

    xor-long v19, v25, v19

    const/16 v25, 0x3

    shl-long v30, v23, v25

    add-long v30, v30, v23

    xor-long v19, v19, v30

    add-int v23, v18, v10

    aget-wide v23, p2, v23

    const-wide v30, -0x7777777777777778L    # -1.48603973805866E-267

    and-long v32, v23, v30

    ushr-long v32, v32, v25

    add-int v26, v18, v11

    aget-wide v34, p2, v26

    const-wide v36, 0x7777777777777777L    # 3.0266874179647486E267

    and-long v23, v23, v36

    shl-long v23, v23, v29

    xor-long v23, v34, v23

    shl-long v34, v32, v29

    add-long v34, v34, v32

    xor-long v23, v23, v34

    and-long v32, v19, v21

    add-int v26, v18, v6

    aget-wide v34, p2, v26

    and-long v19, v19, v27

    ushr-long v19, v19, v29

    xor-long v19, v34, v19

    shl-long v34, v32, v25

    add-long v34, v34, v32

    xor-long v19, v19, v34

    and-long v32, v23, v30

    ushr-long v32, v32, v25

    add-int v26, v18, v5

    aget-wide v34, p2, v26

    and-long v23, v23, v36

    shl-long v23, v23, v29

    xor-long v23, v34, v23

    shl-long v34, v32, v29

    add-long v34, v34, v32

    xor-long v23, v23, v34

    and-long v32, v19, v21

    add-int v26, v18, v13

    aget-wide v34, p2, v26

    and-long v19, v19, v27

    ushr-long v19, v19, v29

    xor-long v19, v34, v19

    shl-long v34, v32, v25

    add-long v34, v34, v32

    xor-long v19, v19, v34

    and-long v32, v23, v30

    ushr-long v32, v32, v25

    add-int v26, v18, v2

    aget-wide v34, p2, v26

    and-long v23, v23, v36

    shl-long v23, v23, v29

    xor-long v23, v34, v23

    shl-long v34, v32, v29

    add-long v34, v34, v32

    xor-long v23, v23, v34

    and-long v32, v19, v21

    add-int v26, v18, v14

    aget-wide v34, p2, v26

    and-long v19, v19, v27

    ushr-long v19, v19, v29

    xor-long v19, v34, v19

    shl-long v34, v32, v25

    add-long v34, v34, v32

    xor-long v19, v19, v34

    and-long v32, v23, v30

    ushr-long v32, v32, v25

    add-int v26, v18, v7

    aget-wide v34, p2, v26

    and-long v23, v23, v36

    shl-long v23, v23, v29

    xor-long v23, v34, v23

    shl-long v34, v32, v29

    add-long v34, v34, v32

    xor-long v23, v23, v34

    and-long v32, v19, v21

    add-int v26, v18, v12

    aget-wide v34, p2, v26

    and-long v19, v19, v27

    ushr-long v19, v19, v29

    xor-long v19, v34, v19

    shl-long v34, v32, v25

    add-long v34, v34, v32

    xor-long v19, v19, v34

    and-long v32, v23, v30

    ushr-long v32, v32, v25

    add-int v26, v18, v3

    aget-wide v34, p2, v26

    and-long v23, v23, v36

    shl-long v23, v23, v29

    xor-long v23, v34, v23

    shl-long v34, v32, v29

    add-long v34, v34, v32

    xor-long v23, v23, v34

    and-long v32, v19, v21

    add-int v26, v18, v8

    aget-wide v34, p2, v26

    and-long v19, v19, v27

    ushr-long v19, v19, v29

    xor-long v19, v34, v19

    shl-long v34, v32, v25

    add-long v34, v34, v32

    xor-long v19, v19, v34

    and-long v32, v23, v30

    ushr-long v32, v32, v25

    add-int v26, v18, v16

    aget-wide v34, p2, v26

    and-long v23, v23, v36

    shl-long v23, v23, v29

    xor-long v23, v34, v23

    shl-long v34, v32, v29

    add-long v34, v34, v32

    xor-long v23, v23, v34

    and-long v21, v19, v21

    add-int v26, v18, v0

    aget-wide v32, p2, v26

    and-long v19, v19, v27

    ushr-long v19, v19, v29

    xor-long v19, v32, v19

    shl-long v26, v21, v25

    add-long v26, v26, v21

    xor-long v19, v19, v26

    and-long v21, v23, v30

    ushr-long v21, v21, v25

    shr-int/lit8 v25, v17, 0x4

    add-int v25, v25, v15

    and-long v23, v23, v36

    shl-long v23, v23, v29

    xor-long v19, v19, v23

    shl-long v23, v21, v29

    add-long v23, v23, v21

    xor-long v19, v19, v23

    aput-wide v19, p3, v25

    add-int/lit8 v15, v15, 0x1

    add-int/lit8 v18, v18, 0x1

    goto/16 :goto_2a

    :cond_15e
    add-int/lit8 v1, v1, 0x1

    shl-int/lit8 v15, v0, 0x4

    add-int v17, v17, v15

    move/from16 v15, p1

    goto/16 :goto_25

    :cond_168
    return-void
.end method

.method private static mayoGenericMCalculatePS(Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;[JII[BIII[J)V
    .registers 28

    move-object/from16 v0, p1

    move/from16 v1, p5

    move/from16 v2, p6

    move/from16 v3, p7

    add-int v4, v2, v1

    invoke-virtual/range {p0 .. p0}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getMVecLimbs()I

    move-result v5

    invoke-virtual/range {p0 .. p0}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getK()I

    move-result v6

    mul-int/2addr v6, v5

    invoke-virtual/range {p0 .. p0}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getN()I

    move-result v7

    mul-int/2addr v6, v7

    mul-int/2addr v6, v5

    shl-int/lit8 v6, v6, 0x4

    new-array v6, v6, [J

    mul-int v7, v2, v5

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_23
    if-ge v9, v1, :cond_7d

    move v13, v9

    :goto_26
    if-ge v13, v1, :cond_45

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_2a
    if-ge v14, v3, :cond_41

    add-int v16, v12, v14

    shl-int/lit8 v16, v16, 0x4

    add-int v17, v15, v13

    aget-byte v8, p4, v17

    and-int/lit16 v8, v8, 0xff

    add-int v16, v16, v8

    mul-int v8, v16, v5

    invoke-static {v5, v0, v11, v6, v8}, Lorg/bouncycastle/util/Longs;->xorTo(I[JI[JI)V

    add-int/lit8 v14, v14, 0x1

    add-int/2addr v15, v4

    goto :goto_2a

    :cond_41
    add-int/2addr v11, v5

    add-int/lit8 v13, v13, 0x1

    goto :goto_26

    :cond_45
    move v13, v10

    const/4 v8, 0x0

    :goto_47
    if-ge v8, v2, :cond_74

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_4b
    if-ge v14, v3, :cond_6c

    add-int v2, p2, v13

    add-int v16, v12, v14

    shl-int/lit8 v16, v16, 0x4

    add-int v17, v15, v8

    add-int v17, v17, v1

    move/from16 v18, v11

    aget-byte v11, p4, v17

    and-int/lit16 v11, v11, 0xff

    add-int v16, v16, v11

    mul-int v11, v16, v5

    invoke-static {v5, v0, v2, v6, v11}, Lorg/bouncycastle/util/Longs;->xorTo(I[JI[JI)V

    add-int/lit8 v14, v14, 0x1

    add-int/2addr v15, v4

    move/from16 v2, p6

    move/from16 v11, v18

    goto :goto_4b

    :cond_6c
    move/from16 v18, v11

    add-int/lit8 v8, v8, 0x1

    add-int/2addr v13, v5

    move/from16 v2, p6

    goto :goto_47

    :cond_74
    move/from16 v18, v11

    add-int/lit8 v9, v9, 0x1

    add-int/2addr v12, v3

    add-int/2addr v10, v7

    move/from16 v2, p6

    goto :goto_23

    :cond_7d
    mul-int v2, v1, v3

    const/4 v7, 0x0

    :goto_80
    if-ge v1, v4, :cond_a6

    move v8, v1

    :goto_83
    if-ge v8, v4, :cond_a2

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_87
    if-ge v9, v3, :cond_9e

    add-int v11, p3, v7

    add-int v12, v2, v9

    shl-int/lit8 v12, v12, 0x4

    add-int v13, v10, v8

    aget-byte v13, p4, v13

    and-int/lit16 v13, v13, 0xff

    add-int/2addr v12, v13

    mul-int/2addr v12, v5

    invoke-static {v5, v0, v11, v6, v12}, Lorg/bouncycastle/util/Longs;->xorTo(I[JI[JI)V

    add-int/lit8 v9, v9, 0x1

    add-int/2addr v10, v4

    goto :goto_87

    :cond_9e
    add-int/2addr v7, v5

    add-int/lit8 v8, v8, 0x1

    goto :goto_83

    :cond_a2
    add-int/lit8 v1, v1, 0x1

    add-int/2addr v2, v3

    goto :goto_80

    :cond_a6
    mul-int/2addr v4, v3

    move-object/from16 v0, p8

    invoke-static {v5, v4, v6, v0}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->mVecMultiplyBins(II[J[J)V

    return-void
.end method

.method private static mayoGenericMCalculateSPS([J[BIII[J)V
    .registers 23

    move/from16 v0, p2

    move/from16 v1, p3

    move/from16 v2, p4

    mul-int v3, v1, v1

    mul-int v4, v0, v3

    shl-int/lit8 v4, v4, 0x4

    new-array v4, v4, [J

    mul-int v5, v1, v0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_13
    if-ge v7, v1, :cond_49

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_17
    if-ge v10, v2, :cond_3e

    add-int v12, v8, v10

    aget-byte v12, p1, v12

    and-int/lit16 v12, v12, 0xff

    mul-int/2addr v12, v0

    add-int/2addr v12, v9

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_23
    if-ge v13, v1, :cond_36

    add-int v15, v11, v14

    shl-int/lit8 v16, v14, 0x4

    add-int v6, v12, v16

    move-object/from16 v1, p0

    invoke-static {v0, v1, v15, v4, v6}, Lorg/bouncycastle/util/Longs;->xorTo(I[JI[JI)V

    add-int/lit8 v13, v13, 0x1

    add-int/2addr v14, v0

    move/from16 v1, p3

    goto :goto_23

    :cond_36
    move-object/from16 v1, p0

    add-int/lit8 v10, v10, 0x1

    add-int/2addr v11, v5

    move/from16 v1, p3

    goto :goto_17

    :cond_3e
    move-object/from16 v1, p0

    add-int/lit8 v7, v7, 0x1

    add-int/2addr v8, v2

    shl-int/lit8 v6, v5, 0x4

    add-int/2addr v9, v6

    move/from16 v1, p3

    goto :goto_13

    :cond_49
    move-object/from16 v6, p5

    invoke-static {v0, v3, v4, v6}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->mVecMultiplyBins(II[J[J)V

    return-void
.end method

.method private static mulTable(I)I
    .registers 3

    const v0, 0x8040201

    mul-int/2addr p0, v0

    const v0, -0xf0f0f10

    and-int/2addr v0, p0

    ushr-int/lit8 v1, v0, 0x4

    xor-int/2addr p0, v1

    ushr-int/lit8 v0, v0, 0x3

    xor-int/2addr p0, v0

    return p0
.end method

.method private static transpose16x16Nibbles([JI)V
    .registers 21

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/4 v2, 0x4

    const/16 v3, 0x10

    if-ge v1, v3, :cond_25

    add-int v3, p1, v1

    add-int/lit8 v4, v3, 0x1

    aget-wide v5, p0, v3

    ushr-long v7, v5, v2

    aget-wide v9, p0, v4

    xor-long/2addr v7, v9

    const-wide v9, 0xf0f0f0f0f0f0f0fL    # 3.815736827118017E-236

    and-long/2addr v7, v9

    shl-long v9, v7, v2

    xor-long/2addr v5, v9

    aput-wide v5, p0, v3

    aget-wide v2, p0, v4

    xor-long/2addr v2, v7

    aput-wide v2, p0, v4

    add-int/lit8 v1, v1, 0x2

    goto :goto_2

    :cond_25
    move/from16 v4, p1

    move v1, v0

    :goto_28
    const/16 v5, 0x8

    if-ge v1, v3, :cond_65

    aget-wide v6, p0, v4

    ushr-long v8, v6, v5

    add-int/lit8 v10, v4, 0x2

    aget-wide v10, p0, v10

    xor-long/2addr v8, v10

    const-wide v10, 0xff00ff00ff00ffL

    and-long/2addr v8, v10

    add-int/lit8 v12, v4, 0x1

    aget-wide v13, p0, v12

    ushr-long/2addr v13, v5

    add-int/lit8 v15, v4, 0x3

    aget-wide v15, p0, v15

    xor-long/2addr v13, v15

    and-long/2addr v10, v13

    shl-long v13, v8, v5

    xor-long/2addr v6, v13

    aput-wide v6, p0, v4

    add-int/lit8 v6, v4, 0x2

    aget-wide v13, p0, v12

    shl-long v15, v10, v5

    xor-long/2addr v13, v15

    aput-wide v13, p0, v12

    add-int/lit8 v5, v4, 0x3

    aget-wide v12, p0, v6

    xor-long v7, v12, v8

    aput-wide v7, p0, v6

    add-int/2addr v4, v2

    aget-wide v6, p0, v5

    xor-long/2addr v6, v10

    aput-wide v6, p0, v5

    add-int/lit8 v1, v1, 0x4

    goto :goto_28

    :cond_65
    move v1, v0

    :goto_66
    if-ge v1, v2, :cond_9e

    add-int v4, p1, v1

    aget-wide v6, p0, v4

    ushr-long v8, v6, v3

    add-int/lit8 v10, v4, 0x4

    aget-wide v11, p0, v10

    xor-long/2addr v8, v11

    const-wide v11, 0xffff0000ffffL

    and-long/2addr v8, v11

    add-int/lit8 v13, v4, 0x8

    aget-wide v14, p0, v13

    ushr-long/2addr v14, v3

    add-int/lit8 v16, v4, 0xc

    aget-wide v17, p0, v16

    xor-long v14, v14, v17

    and-long/2addr v11, v14

    shl-long v14, v8, v3

    xor-long/2addr v6, v14

    aput-wide v6, p0, v4

    aget-wide v6, p0, v13

    shl-long v14, v11, v3

    xor-long/2addr v6, v14

    aput-wide v6, p0, v13

    aget-wide v6, p0, v10

    xor-long/2addr v6, v8

    aput-wide v6, p0, v10

    aget-wide v6, p0, v16

    xor-long/2addr v6, v11

    aput-wide v6, p0, v16

    add-int/lit8 v1, v1, 0x1

    goto :goto_66

    :cond_9e
    :goto_9e
    if-ge v0, v5, :cond_c0

    add-int v1, p1, v0

    aget-wide v2, p0, v1

    const/16 v4, 0x20

    ushr-long v6, v2, v4

    add-int/lit8 v8, v1, 0x8

    aget-wide v9, p0, v8

    xor-long/2addr v6, v9

    const-wide v9, 0xffffffffL

    and-long/2addr v6, v9

    shl-long v9, v6, v4

    xor-long/2addr v2, v9

    aput-wide v2, p0, v1

    aget-wide v1, p0, v8

    xor-long/2addr v1, v6

    aput-wide v1, p0, v8

    add-int/lit8 v0, v0, 0x1

    goto :goto_9e

    :cond_c0
    return-void
.end method

.method private static vecMulAddU64(I[JB[J)V
    .registers 15

    and-int/lit16 p2, p2, 0xff

    invoke-static {p2}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->mulTable(I)I

    move-result p2

    const/4 v0, 0x0

    :goto_7
    if-ge v0, p0, :cond_3e

    aget-wide v1, p1, v0

    const-wide v3, 0x1111111111111111L

    and-long v5, v1, v3

    and-int/lit16 v7, p2, 0xff

    int-to-long v7, v7

    mul-long/2addr v5, v7

    const/4 v7, 0x1

    ushr-long v7, v1, v7

    and-long/2addr v7, v3

    ushr-int/lit8 v9, p2, 0x8

    and-int/lit8 v9, v9, 0xf

    int-to-long v9, v9

    mul-long/2addr v7, v9

    xor-long/2addr v5, v7

    const/4 v7, 0x2

    ushr-long v7, v1, v7

    and-long/2addr v7, v3

    ushr-int/lit8 v9, p2, 0x10

    and-int/lit8 v9, v9, 0xf

    int-to-long v9, v9

    mul-long/2addr v7, v9

    xor-long/2addr v5, v7

    const/4 v7, 0x3

    ushr-long/2addr v1, v7

    and-long/2addr v1, v3

    ushr-int/lit8 v3, p2, 0x18

    and-int/lit8 v3, v3, 0xf

    int-to-long v3, v3

    mul-long/2addr v1, v3

    xor-long/2addr v1, v5

    aget-wide v3, p3, v0

    xor-long/2addr v1, v3

    aput-wide v1, p3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_3e
    return-void
.end method

.method private static vecMulAddU64(I[JB[JI)V
    .registers 16

    and-int/lit16 p2, p2, 0xff

    invoke-static {p2}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->mulTable(I)I

    move-result p2

    const/4 v0, 0x0

    :goto_7
    if-ge v0, p0, :cond_40

    aget-wide v1, p1, v0

    const-wide v3, 0x1111111111111111L

    and-long v5, v1, v3

    and-int/lit16 v7, p2, 0xff

    int-to-long v7, v7

    mul-long/2addr v5, v7

    const/4 v7, 0x1

    ushr-long v7, v1, v7

    and-long/2addr v7, v3

    ushr-int/lit8 v9, p2, 0x8

    and-int/lit8 v9, v9, 0xf

    int-to-long v9, v9

    mul-long/2addr v7, v9

    xor-long/2addr v5, v7

    const/4 v7, 0x2

    ushr-long v7, v1, v7

    and-long/2addr v7, v3

    ushr-int/lit8 v9, p2, 0x10

    and-int/lit8 v9, v9, 0xf

    int-to-long v9, v9

    mul-long/2addr v7, v9

    xor-long/2addr v5, v7

    const/4 v7, 0x3

    ushr-long/2addr v1, v7

    and-long/2addr v1, v3

    ushr-int/lit8 v3, p2, 0x18

    and-int/lit8 v3, v3, 0xf

    int-to-long v3, v3

    mul-long/2addr v1, v3

    xor-long/2addr v1, v5

    add-int v3, p4, v0

    aget-wide v4, p3, v3

    xor-long/2addr v1, v4

    aput-wide v1, p3, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_40
    return-void
.end method


# virtual methods
.method computeA([J[B)V
    .registers 34

    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getK()I

    move-result v1

    iget-object v2, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v2}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getO()I

    move-result v2

    iget-object v3, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v3}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getM()I

    move-result v3

    iget-object v4, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v4}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getMVecLimbs()I

    move-result v4

    iget-object v5, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v5}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getACols()I

    move-result v5

    iget-object v0, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getFTail()[I

    move-result-object v0

    add-int/lit8 v6, v3, 0x7

    const/4 v7, 0x3

    ushr-int/2addr v6, v7

    mul-int v8, v2, v1

    mul-int v9, v2, v4

    add-int/lit8 v10, v8, 0xf

    const/4 v11, 0x4

    shr-int/2addr v10, v11

    shl-int/2addr v10, v11

    mul-int/2addr v6, v10

    shl-int/2addr v6, v11

    new-array v6, v6, [J

    and-int/lit8 v12, v3, 0xf

    const/4 v13, 0x2

    if-eqz v12, :cond_52

    shl-int/2addr v12, v13

    const-wide/16 v15, 0x1

    shl-long v17, v15, v12

    sub-long v17, v17, v15

    add-int/lit8 v12, v4, -0x1

    const/4 v15, 0x0

    :goto_46
    if-ge v15, v8, :cond_52

    aget-wide v19, p1, v12

    and-long v19, v19, v17

    aput-wide v19, p1, v12

    add-int/lit8 v15, v15, 0x1

    add-int/2addr v12, v4

    goto :goto_46

    :cond_52
    const/4 v8, 0x0

    const/4 v12, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    :goto_59
    if-ge v8, v1, :cond_f4

    add-int/lit8 v18, v1, -0x1

    mul-int v19, v18, v9

    mul-int v20, v18, v2

    move/from16 v14, v18

    :goto_63
    if-lt v14, v8, :cond_eb

    const/4 v7, 0x0

    const/16 v21, 0x0

    :goto_68
    if-ge v7, v2, :cond_9c

    const/4 v13, 0x0

    const/16 v23, 0x0

    :goto_6d
    if-ge v13, v4, :cond_96

    add-int v24, v19, v13

    add-int v24, v24, v21

    aget-wide v24, p1, v24

    add-int v26, v12, v7

    add-int v26, v26, v17

    add-int v26, v26, v23

    aget-wide v27, v6, v26

    shl-long v29, v24, v16

    xor-long v27, v27, v29

    aput-wide v27, v6, v26

    if-lez v16, :cond_91

    add-int v26, v26, v10

    aget-wide v27, v6, v26

    rsub-int/lit8 v29, v16, 0x40

    ushr-long v24, v24, v29

    xor-long v24, v27, v24

    aput-wide v24, v6, v26

    :cond_91
    add-int/lit8 v13, v13, 0x1

    add-int v23, v23, v10

    goto :goto_6d

    :cond_96
    add-int/lit8 v7, v7, 0x1

    add-int v21, v21, v4

    const/4 v13, 0x2

    goto :goto_68

    :cond_9c
    if-eq v8, v14, :cond_d3

    const/4 v7, 0x0

    const/4 v13, 0x0

    :goto_a0
    if-ge v7, v2, :cond_d3

    const/4 v11, 0x0

    const/16 v23, 0x0

    :goto_a5
    if-ge v11, v4, :cond_ce

    add-int v24, v15, v11

    add-int v24, v24, v13

    aget-wide v24, p1, v24

    add-int v26, v20, v7

    add-int v26, v26, v17

    add-int v26, v26, v23

    aget-wide v27, v6, v26

    shl-long v29, v24, v16

    xor-long v27, v27, v29

    aput-wide v27, v6, v26

    if-lez v16, :cond_c9

    add-int v26, v26, v10

    aget-wide v27, v6, v26

    rsub-int/lit8 v29, v16, 0x40

    ushr-long v24, v24, v29

    xor-long v24, v27, v24

    aput-wide v24, v6, v26

    :cond_c9
    add-int/lit8 v11, v11, 0x1

    add-int v23, v23, v10

    goto :goto_a5

    :cond_ce
    add-int/lit8 v7, v7, 0x1

    add-int/2addr v13, v4

    const/4 v11, 0x4

    goto :goto_a0

    :cond_d3
    add-int/lit8 v7, v16, 0x4

    const/16 v11, 0x40

    if-ne v7, v11, :cond_de

    add-int v17, v17, v10

    const/16 v16, 0x0

    goto :goto_e0

    :cond_de
    move/from16 v16, v7

    :goto_e0
    add-int/lit8 v14, v14, -0x1

    sub-int v19, v19, v9

    sub-int v20, v20, v2

    const/4 v7, 0x3

    const/4 v11, 0x4

    const/4 v13, 0x2

    goto/16 :goto_63

    :cond_eb
    add-int/lit8 v8, v8, 0x1

    add-int/2addr v12, v2

    add-int/2addr v15, v9

    const/4 v7, 0x3

    const/4 v11, 0x4

    const/4 v13, 0x2

    goto/16 :goto_59

    :cond_f4
    const/4 v2, 0x0

    :goto_f5
    add-int/lit8 v4, v1, 0x1

    mul-int/2addr v4, v1

    shr-int/lit8 v7, v4, 0x1

    add-int/2addr v7, v3

    add-int/lit8 v7, v7, 0xf

    const/4 v8, 0x4

    ushr-int/2addr v7, v8

    mul-int/2addr v7, v10

    if-ge v2, v7, :cond_108

    invoke-static {v6, v2}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->transpose16x16Nibbles([JI)V

    add-int/lit8 v2, v2, 0x10

    goto :goto_f5

    :cond_108
    const/16 v1, 0x10

    new-array v2, v1, [B

    const/4 v7, 0x0

    const/4 v9, 0x0

    :goto_10e
    const/4 v11, 0x1

    if-ge v7, v8, :cond_13e

    aget v8, v0, v7

    add-int/lit8 v12, v9, 0x1

    invoke-static {v8, v11}, Lorg/bouncycastle/util/GF16;->mul(II)I

    move-result v11

    int-to-byte v11, v11

    aput-byte v11, v2, v9

    add-int/lit8 v11, v9, 0x2

    const/4 v13, 0x2

    invoke-static {v8, v13}, Lorg/bouncycastle/util/GF16;->mul(II)I

    move-result v14

    int-to-byte v13, v14

    aput-byte v13, v2, v12

    add-int/lit8 v12, v9, 0x3

    const/4 v13, 0x4

    invoke-static {v8, v13}, Lorg/bouncycastle/util/GF16;->mul(II)I

    move-result v14

    int-to-byte v14, v14

    aput-byte v14, v2, v11

    add-int/2addr v9, v13

    const/16 v11, 0x8

    invoke-static {v8, v11}, Lorg/bouncycastle/util/GF16;->mul(II)I

    move-result v8

    int-to-byte v8, v8

    aput-byte v8, v2, v12

    add-int/lit8 v7, v7, 0x1

    const/4 v8, 0x4

    goto :goto_10e

    :cond_13e
    const/4 v0, 0x0

    :goto_13f
    if-ge v0, v10, :cond_1bb

    move v7, v3

    :goto_142
    ushr-int/lit8 v8, v4, 0x1

    add-int/2addr v8, v3

    if-ge v7, v8, :cond_1b1

    ushr-int/lit8 v8, v7, 0x4

    mul-int/2addr v8, v10

    add-int/2addr v8, v0

    and-int/lit8 v9, v7, 0xf

    add-int/2addr v8, v9

    aget-wide v8, v6, v8

    const-wide v12, 0x1111111111111111L

    and-long v14, v8, v12

    ushr-long v16, v8, v11

    and-long v16, v16, v12

    const/16 v19, 0x2

    ushr-long v22, v8, v19

    and-long v22, v22, v12

    const/16 v18, 0x3

    ushr-long v8, v8, v18

    and-long/2addr v8, v12

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_169
    if-ge v12, v11, :cond_1a9

    add-int v11, v7, v12

    sub-int/2addr v11, v3

    shr-int/lit8 v20, v11, 0x4

    mul-int v20, v20, v10

    add-int v20, v20, v0

    and-int/lit8 v11, v11, 0xf

    add-int v20, v20, v11

    aget-wide v24, v6, v20

    aget-byte v11, v2, v13

    move-object/from16 v27, v2

    int-to-long v1, v11

    mul-long/2addr v1, v14

    add-int/lit8 v11, v13, 0x1

    aget-byte v11, v27, v11

    move-wide/from16 v28, v14

    int-to-long v14, v11

    mul-long v14, v14, v16

    xor-long/2addr v1, v14

    add-int/lit8 v11, v13, 0x2

    aget-byte v11, v27, v11

    int-to-long v14, v11

    mul-long v14, v14, v22

    xor-long/2addr v1, v14

    add-int/lit8 v11, v13, 0x3

    aget-byte v11, v27, v11

    int-to-long v14, v11

    mul-long/2addr v14, v8

    xor-long/2addr v1, v14

    xor-long v1, v24, v1

    aput-wide v1, v6, v20

    add-int/lit8 v12, v12, 0x1

    const/4 v1, 0x4

    add-int/2addr v13, v1

    move v11, v1

    move-object/from16 v2, v27

    move-wide/from16 v14, v28

    const/16 v1, 0x10

    goto :goto_169

    :cond_1a9
    move-object/from16 v27, v2

    add-int/lit8 v7, v7, 0x1

    const/16 v1, 0x10

    const/4 v11, 0x1

    goto :goto_142

    :cond_1b1
    move-object/from16 v27, v2

    const/16 v19, 0x2

    add-int/lit8 v0, v0, 0x10

    const/16 v1, 0x10

    const/4 v11, 0x1

    goto :goto_13f

    :cond_1bb
    invoke-static {v6}, Lorg/bouncycastle/util/Pack;->longToLittleEndian([J)[B

    move-result-object v0

    const/4 v1, 0x0

    :goto_1c0
    if-ge v1, v3, :cond_1f8

    const/4 v2, 0x0

    :goto_1c3
    add-int/lit8 v4, v5, -0x1

    if-ge v2, v4, :cond_1ef

    const/4 v6, 0x0

    :goto_1c8
    add-int v7, v6, v1

    if-ge v7, v3, :cond_1e6

    mul-int v8, v1, v10

    const/4 v9, 0x4

    shr-int/2addr v8, v9

    add-int/2addr v8, v2

    add-int/2addr v8, v6

    const/4 v11, 0x3

    shl-int/2addr v8, v11

    mul-int/2addr v7, v5

    add-int/2addr v7, v2

    sub-int v12, v4, v2

    const/16 v13, 0x10

    invoke-static {v13, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    move-object/from16 v14, p2

    invoke-static {v0, v8, v14, v7, v12}, Lorg/bouncycastle/util/GF16;->decode([BI[BII)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_1c8

    :cond_1e6
    move-object/from16 v14, p2

    const/4 v9, 0x4

    const/4 v11, 0x3

    const/16 v13, 0x10

    add-int/lit8 v2, v2, 0x10

    goto :goto_1c3

    :cond_1ef
    move-object/from16 v14, p2

    const/4 v9, 0x4

    const/4 v11, 0x3

    const/16 v13, 0x10

    add-int/lit8 v1, v1, 0x10

    goto :goto_1c0

    :cond_1f8
    return-void
.end method

.method computeRHS([J[B[B)V
    .registers 29

    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getM()I

    move-result v1

    iget-object v2, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v2}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getMVecLimbs()I

    move-result v2

    iget-object v3, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v3}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getK()I

    move-result v3

    iget-object v0, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getFTail()[I

    move-result-object v0

    add-int/lit8 v4, v1, -0x1

    and-int/lit8 v4, v4, 0xf

    shl-int/lit8 v4, v4, 0x2

    and-int/lit8 v5, v1, 0xf

    if-eqz v5, :cond_3b

    shl-int/lit8 v5, v5, 0x2

    const-wide/16 v7, 0x1

    shl-long v9, v7, v5

    sub-long/2addr v9, v7

    mul-int v5, v3, v3

    add-int/lit8 v7, v2, -0x1

    const/4 v8, 0x0

    :goto_30
    if-ge v8, v5, :cond_3b

    aget-wide v11, p1, v7

    and-long/2addr v11, v9

    aput-wide v11, p1, v7

    add-int/lit8 v8, v8, 0x1

    add-int/2addr v7, v2

    goto :goto_30

    :cond_3b
    new-array v5, v2, [J

    shl-int/lit8 v7, v2, 0x3

    new-array v7, v7, [B

    mul-int v8, v3, v2

    add-int/lit8 v9, v3, -0x1

    mul-int v10, v9, v2

    mul-int v11, v10, v3

    :goto_49
    const/4 v12, 0x4

    if-ltz v9, :cond_fc

    move v13, v9

    move v14, v10

    move v15, v11

    :goto_4f
    if-ge v13, v3, :cond_f2

    add-int/lit8 v16, v2, -0x1

    aget-wide v17, v5, v16

    ushr-long v19, v17, v4

    const-wide/16 v21, 0xf

    move-object/from16 v23, v7

    and-long v6, v19, v21

    long-to-int v6, v6

    shl-long v17, v17, v12

    aput-wide v17, v5, v16

    add-int/lit8 v7, v2, -0x2

    :goto_64
    if-ltz v7, :cond_7d

    add-int/lit8 v16, v7, 0x1

    aget-wide v17, v5, v16

    aget-wide v19, v5, v7

    const/16 v24, 0x3c

    ushr-long v19, v19, v24

    xor-long v17, v17, v19

    aput-wide v17, v5, v16

    aget-wide v16, v5, v7

    shl-long v16, v16, v12

    aput-wide v16, v5, v7

    add-int/lit8 v7, v7, -0x1

    goto :goto_64

    :cond_7d
    move-object/from16 v7, v23

    const/4 v12, 0x0

    invoke-static {v5, v7, v12}, Lorg/bouncycastle/util/Pack;->longToLittleEndian([J[BI)V

    move/from16 v17, v3

    const/4 v3, 0x4

    const/4 v12, 0x0

    :goto_87
    if-ge v12, v3, :cond_c0

    aget v3, v0, v12

    if-nez v3, :cond_90

    move/from16 v18, v4

    goto :goto_ba

    :cond_90
    invoke-static {v6, v3}, Lorg/bouncycastle/util/GF16;->mul(II)I

    move-result v3

    move/from16 v18, v4

    int-to-long v3, v3

    and-int/lit8 v19, v12, 0x1

    if-nez v19, :cond_a9

    shr-int/lit8 v19, v12, 0x1

    aget-byte v20, v7, v19

    and-long v3, v3, v21

    long-to-int v3, v3

    int-to-byte v3, v3

    xor-int v3, v20, v3

    int-to-byte v3, v3

    aput-byte v3, v7, v19

    goto :goto_ba

    :cond_a9
    shr-int/lit8 v19, v12, 0x1

    aget-byte v20, v7, v19

    and-long v3, v3, v21

    const/16 v16, 0x4

    shl-long v3, v3, v16

    long-to-int v3, v3

    int-to-byte v3, v3

    xor-int v3, v20, v3

    int-to-byte v3, v3

    aput-byte v3, v7, v19

    :goto_ba
    add-int/lit8 v12, v12, 0x1

    move/from16 v4, v18

    const/4 v3, 0x4

    goto :goto_87

    :cond_c0
    move/from16 v18, v4

    const/4 v3, 0x0

    invoke-static {v7, v3, v5}, Lorg/bouncycastle/util/Pack;->littleEndianToLong([BI[J)V

    add-int v3, v11, v14

    add-int v4, v15, v10

    if-ne v9, v13, :cond_ce

    const/4 v12, 0x1

    goto :goto_cf

    :cond_ce
    const/4 v12, 0x0

    :goto_cf
    const/4 v6, 0x0

    :goto_d0
    if-ge v6, v2, :cond_e7

    add-int v19, v3, v6

    aget-wide v19, p1, v19

    if-nez v12, :cond_de

    add-int v21, v4, v6

    aget-wide v21, p1, v21

    xor-long v19, v19, v21

    :cond_de
    aget-wide v21, v5, v6

    xor-long v19, v21, v19

    aput-wide v19, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_d0

    :cond_e7
    add-int/lit8 v13, v13, 0x1

    add-int/2addr v14, v2

    add-int/2addr v15, v8

    move/from16 v3, v17

    move/from16 v4, v18

    const/4 v12, 0x4

    goto/16 :goto_4f

    :cond_f2
    move/from16 v17, v3

    move/from16 v18, v4

    add-int/lit8 v9, v9, -0x1

    sub-int/2addr v10, v2

    sub-int/2addr v11, v8

    goto/16 :goto_49

    :cond_fc
    const/4 v3, 0x0

    invoke-static {v5, v7, v3}, Lorg/bouncycastle/util/Pack;->longToLittleEndian([J[BI)V

    move v6, v3

    :goto_101
    if-ge v6, v1, :cond_120

    shr-int/lit8 v0, v6, 0x1

    aget-byte v2, p2, v6

    aget-byte v3, v7, v0

    and-int/lit8 v3, v3, 0xf

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, p3, v6

    add-int/lit8 v2, v6, 0x1

    aget-byte v3, p2, v2

    aget-byte v0, v7, v0

    const/4 v4, 0x4

    ushr-int/2addr v0, v4

    and-int/lit8 v0, v0, 0xf

    xor-int/2addr v0, v3

    int-to-byte v0, v0

    aput-byte v0, p3, v2

    add-int/lit8 v6, v6, 0x2

    goto :goto_101

    :cond_120
    return-void
.end method

.method ef([BII)V
    .registers 36

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    add-int/lit8 v4, v3, 0xf

    shr-int/lit8 v4, v4, 0x4

    new-array v5, v4, [J

    new-array v6, v4, [J

    mul-int v7, v2, v4

    new-array v7, v7, [J

    iget-object v8, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v8}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getO()I

    move-result v8

    iget-object v0, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getK()I

    move-result v0

    mul-int/2addr v8, v0

    const/16 v0, 0x10

    add-int/2addr v8, v0

    shr-int/lit8 v9, v8, 0x1

    new-array v9, v9, [B

    shr-int/lit8 v8, v8, 0x4

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_2d
    if-ge v11, v2, :cond_66

    const/4 v10, 0x0

    :goto_30
    if-ge v10, v4, :cond_5d

    const-wide/16 v16, 0x0

    const/4 v14, 0x0

    :goto_35
    if-ge v14, v0, :cond_52

    shl-int/lit8 v15, v10, 0x4

    add-int/2addr v15, v14

    if-ge v15, v3, :cond_4b

    add-int/2addr v15, v12

    aget-byte v15, v1, v15

    int-to-long v0, v15

    const-wide/16 v18, 0xf

    and-long v0, v0, v18

    shl-int/lit8 v15, v14, 0x2

    shl-long/2addr v0, v15

    or-long v0, v16, v0

    move-wide/from16 v16, v0

    :cond_4b
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p1

    const/16 v0, 0x10

    goto :goto_35

    :cond_52
    add-int v0, v10, v13

    aput-wide v16, v7, v0

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v1, p1

    const/16 v0, 0x10

    goto :goto_30

    :cond_5d
    add-int/lit8 v11, v11, 0x1

    add-int/2addr v12, v3

    add-int/2addr v13, v4

    move-object/from16 v1, p1

    const/16 v0, 0x10

    goto :goto_2d

    :cond_66
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_68
    if-ge v0, v3, :cond_14f

    add-int v10, v0, v2

    sub-int/2addr v10, v3

    const/4 v11, 0x0

    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    add-int/lit8 v11, v2, -0x1

    invoke-static {v11, v0}, Ljava/lang/Math;->min(II)I

    move-result v12

    invoke-static {v5}, Lorg/bouncycastle/util/Arrays;->clear([J)V

    invoke-static {v6}, Lorg/bouncycastle/util/Arrays;->clear([J)V

    add-int/lit8 v13, v12, 0x20

    invoke-static {v11, v13}, Ljava/lang/Math;->min(II)I

    move-result v11

    mul-int v13, v10, v4

    const-wide/16 v14, -0x1

    move/from16 v16, v8

    move/from16 v17, v10

    move/from16 v20, v13

    move-wide/from16 v30, v14

    move-object v15, v9

    move-wide/from16 v8, v30

    const/4 v14, 0x0

    :goto_94
    if-gt v10, v11, :cond_dd

    move/from16 v21, v13

    invoke-static {v10, v1}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->ctCompare64(II)J

    move-result-wide v13

    not-long v13, v13

    int-to-long v2, v1

    move/from16 v23, v11

    move/from16 v22, v12

    int-to-long v11, v10

    sub-long/2addr v2, v11

    const/16 v11, 0x3f

    shr-long/2addr v2, v11

    const/4 v12, 0x0

    :goto_a8
    if-ge v12, v4, :cond_bd

    aget-wide v24, v5, v12

    and-long v26, v2, v8

    or-long v26, v13, v26

    add-int v28, v20, v12

    aget-wide v28, v7, v28

    and-long v26, v26, v28

    xor-long v24, v24, v26

    aput-wide v24, v5, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_a8

    :cond_bd
    ushr-int/lit8 v2, v0, 0x4

    aget-wide v2, v5, v2

    and-int/lit8 v8, v0, 0xf

    shl-int/lit8 v8, v8, 0x2

    ushr-long/2addr v2, v8

    const-wide/16 v8, 0xf

    and-long/2addr v2, v8

    long-to-int v14, v2

    int-to-long v2, v14

    neg-long v2, v2

    shr-long/2addr v2, v11

    not-long v8, v2

    add-int/lit8 v10, v10, 0x1

    add-int v20, v20, v4

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v13, v21

    move/from16 v12, v22

    move/from16 v11, v23

    goto :goto_94

    :cond_dd
    move/from16 v22, v12

    move/from16 v21, v13

    int-to-byte v2, v14

    invoke-static {v2}, Lorg/bouncycastle/util/GF16;->inv(B)B

    move-result v2

    invoke-static {v4, v5, v2, v6}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->vecMulAddU64(I[JB[J)V

    move/from16 v3, v17

    move/from16 v10, v21

    :goto_ed
    move/from16 v2, v22

    if-gt v3, v2, :cond_119

    invoke-static {v3, v1}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->ctCompare64(II)J

    move-result-wide v11

    not-long v11, v11

    move/from16 v20, v14

    not-long v13, v8

    and-long/2addr v11, v13

    not-long v13, v11

    move/from16 v22, v2

    move/from16 v23, v10

    const/4 v2, 0x0

    :goto_100
    if-ge v2, v4, :cond_113

    aget-wide v24, v7, v23

    and-long v24, v13, v24

    aget-wide v26, v6, v2

    and-long v26, v11, v26

    or-long v24, v24, v26

    aput-wide v24, v7, v23

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v23, v23, 0x1

    goto :goto_100

    :cond_113
    add-int/lit8 v3, v3, 0x1

    add-int/2addr v10, v4

    move/from16 v14, v20

    goto :goto_ed

    :cond_119
    move/from16 v20, v14

    move/from16 v2, p2

    move/from16 v10, v17

    move/from16 v13, v21

    :goto_121
    if-ge v10, v2, :cond_140

    if-le v10, v1, :cond_127

    const/4 v11, -0x1

    goto :goto_128

    :cond_127
    const/4 v11, 0x0

    :goto_128
    ushr-int/lit8 v3, v0, 0x4

    add-int/2addr v3, v13

    aget-wide v8, v7, v3

    and-int/lit8 v3, v0, 0xf

    shl-int/lit8 v3, v3, 0x2

    ushr-long/2addr v8, v3

    const-wide/16 v17, 0xf

    and-long v8, v8, v17

    long-to-int v3, v8

    and-int/2addr v3, v11

    int-to-byte v3, v3

    invoke-static {v4, v6, v3, v7, v13}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->vecMulAddU64(I[JB[JI)V

    add-int/lit8 v10, v10, 0x1

    add-int/2addr v13, v4

    goto :goto_121

    :cond_140
    const-wide/16 v17, 0xf

    if-eqz v20, :cond_146

    add-int/lit8 v1, v1, 0x1

    :cond_146
    add-int/lit8 v0, v0, 0x1

    move/from16 v3, p3

    move-object v9, v15

    move/from16 v8, v16

    goto/16 :goto_68

    :cond_14f
    move/from16 v16, v8

    move-object v15, v9

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v11, 0x0

    :goto_155
    if-ge v11, v2, :cond_16a

    move-object v3, v15

    move/from16 v5, v16

    const/4 v6, 0x0

    invoke-static {v7, v0, v5, v3, v6}, Lorg/bouncycastle/util/Pack;->longToLittleEndian([JII[BI)V

    move-object/from16 v8, p1

    move/from16 v9, p3

    invoke-static {v3, v6, v8, v1, v9}, Lorg/bouncycastle/util/GF16;->decode([BI[BII)V

    add-int/2addr v1, v9

    add-int/lit8 v11, v11, 0x1

    add-int/2addr v0, v4

    goto :goto_155

    :cond_16a
    return-void
.end method

.method public generateSignature([B)[B
    .registers 64

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v2}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getK()I

    move-result v2

    iget-object v3, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v3}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getV()I

    move-result v11

    iget-object v3, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v3}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getO()I

    move-result v12

    iget-object v3, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v3}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getN()I

    move-result v13

    iget-object v3, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v3}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getM()I

    move-result v3

    iget-object v4, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v4}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getVBytes()I

    move-result v14

    iget-object v4, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v4}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getOBytes()I

    move-result v4

    iget-object v5, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v5}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getSaltBytes()I

    move-result v15

    iget-object v5, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v5}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getMVecLimbs()I

    move-result v22

    iget-object v5, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v5}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getP1Limbs()I

    move-result v23

    iget-object v5, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v5}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getPkSeedBytes()I

    move-result v5

    iget-object v6, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v6}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getDigestBytes()I

    move-result v6

    iget-object v7, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v7}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getSkSeedBytes()I

    move-result v7

    iget-object v8, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v8}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getMBytes()I

    move-result v8

    new-array v10, v8, [B

    new-array v9, v3, [B

    new-array v8, v3, [B

    move-object/from16 v24, v8

    new-array v8, v15, [B

    move-object/from16 v25, v9

    mul-int v9, v2, v14

    move/from16 v26, v14

    iget-object v14, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v14}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getRBytes()I

    move-result v14

    add-int/2addr v14, v9

    move/from16 v27, v9

    new-array v9, v14, [B

    move-object/from16 v28, v9

    mul-int v9, v11, v2

    move/from16 v29, v14

    new-array v14, v9, [B

    move-object/from16 v30, v14

    mul-int v14, v2, v12

    move/from16 v31, v9

    mul-int v9, v2, v13

    add-int/lit8 v16, v3, 0x7

    div-int/lit8 v16, v16, 0x8

    mul-int/lit8 v16, v16, 0x8

    move/from16 v32, v13

    add-int/lit8 v13, v14, 0x1

    move/from16 v33, v3

    mul-int v3, v16, v13

    new-array v3, v3, [B

    move-object/from16 v34, v3

    new-array v3, v9, [B

    new-array v13, v13, [B

    move-object/from16 v35, v13

    new-array v13, v9, [B

    move-object/from16 v36, v3

    add-int v3, v6, v15

    move-object/from16 v37, v13

    add-int v13, v3, v7

    move/from16 v38, v9

    add-int/lit8 v9, v13, 0x1

    move-object/from16 v39, v10

    new-array v10, v9, [B

    move/from16 v40, v9

    iget-object v9, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v9}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getSigBytes()I

    move-result v9

    move/from16 v41, v13

    new-array v13, v9, [B

    move/from16 v42, v9

    iget-object v9, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v9}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getP2Limbs()I

    move-result v9

    add-int v9, v23, v9

    new-array v9, v9, [J

    move-object/from16 v43, v13

    mul-int v13, v11, v12

    move/from16 v44, v3

    new-array v3, v13, [B

    move/from16 v45, v7

    mul-int v7, v14, v22

    new-array v7, v7, [J

    mul-int v16, v2, v2

    move-object/from16 v46, v7

    mul-int v7, v16, v22

    new-array v7, v7, [J

    move/from16 v47, v14

    new-instance v14, Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    move-object/from16 v48, v7

    const/16 v7, 0x100

    invoke-direct {v14, v7}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;-><init>(I)V

    :try_start_e6
    iget-object v7, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->privKey:Lorg/bouncycastle/pqc/crypto/mayo/MayoPrivateKeyParameters;

    invoke-virtual {v7}, Lorg/bouncycastle/pqc/crypto/mayo/MayoPrivateKeyParameters;->getSeedSk()[B

    move-result-object v7

    add-int/2addr v4, v5

    move/from16 v50, v2

    new-array v2, v4, [B

    move/from16 v51, v15

    array-length v15, v7
    :try_end_f4
    .catchall {:try_start_e6 .. :try_end_f4} :catchall_3fd

    move-object/from16 v52, v8

    const/4 v8, 0x0

    :try_start_f7
    invoke-virtual {v14, v7, v8, v15}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->update([BII)V

    invoke-virtual {v14, v2, v8, v4}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->doFinal([BII)I

    invoke-static {v2, v5, v3, v8, v13}, Lorg/bouncycastle/util/GF16;->decode([BI[BII)V
    :try_end_100
    .catchall {:try_start_f7 .. :try_end_100} :catchall_3e5

    :try_start_100
    iget-object v4, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-static {v4, v9, v2}, Lorg/bouncycastle/pqc/crypto/mayo/Utils;->expandP1P2(Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;[J[B)V

    mul-int v4, v12, v22

    const/4 v5, 0x0

    const/4 v8, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    :goto_10b
    if-ge v5, v11, :cond_15f

    move-object/from16 v53, v7

    move/from16 v54, v8

    move/from16 v55, v13

    move v7, v5

    :goto_114
    if-ge v7, v11, :cond_156

    if-ne v7, v5, :cond_11d

    add-int v15, v15, v22

    move/from16 v56, v11

    goto :goto_14d

    :cond_11d
    move/from16 v56, v11

    move/from16 v57, v23

    const/4 v11, 0x0

    :goto_122
    if-ge v11, v12, :cond_14b

    add-int v16, v54, v11

    aget-byte v19, v3, v16

    add-int v21, v13, v57

    move/from16 v16, v22

    move-object/from16 v17, v9

    move/from16 v18, v15

    move-object/from16 v20, v9

    invoke-static/range {v16 .. v21}, Lorg/bouncycastle/pqc/crypto/mayo/GF16Utils;->mVecMulAdd(I[JII[JI)V

    add-int v16, v8, v11

    aget-byte v19, v3, v16

    add-int v21, v55, v57

    move/from16 v16, v22

    move-object/from16 v17, v9

    move/from16 v18, v15

    move-object/from16 v20, v9

    invoke-static/range {v16 .. v21}, Lorg/bouncycastle/pqc/crypto/mayo/GF16Utils;->mVecMulAdd(I[JII[JI)V
    :try_end_146
    .catchall {:try_start_100 .. :try_end_146} :catchall_3ce

    add-int/lit8 v11, v11, 0x1

    add-int v57, v57, v22

    goto :goto_122

    :cond_14b
    add-int v15, v15, v22

    :goto_14d
    add-int/lit8 v7, v7, 0x1

    add-int v54, v54, v12

    add-int v55, v55, v4

    move/from16 v11, v56

    goto :goto_114

    :cond_156
    move/from16 v56, v11

    add-int/lit8 v5, v5, 0x1

    add-int/2addr v8, v12

    add-int/2addr v13, v4

    move-object/from16 v7, v53

    goto :goto_10b

    :cond_15f
    move-object/from16 v53, v7

    move/from16 v56, v11

    const/4 v5, 0x0

    :try_start_164
    invoke-static {v2, v5}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    array-length v2, v1

    invoke-virtual {v14, v1, v5, v2}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->update([BII)V

    invoke-virtual {v14, v10, v5, v6}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->doFinal([BII)I

    iget-object v2, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->random:Ljava/security/SecureRandom;
    :try_end_170
    .catchall {:try_start_164 .. :try_end_170} :catchall_3cb

    move-object/from16 v8, v52

    :try_start_172
    invoke-virtual {v2, v8}, Ljava/security/SecureRandom;->nextBytes([B)V

    move/from16 v2, v51

    invoke-static {v8, v5, v10, v6, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move/from16 v15, v44

    move/from16 v4, v45

    move-object/from16 v7, v53

    invoke-static {v7, v5, v10, v15, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move/from16 v11, v41

    invoke-virtual {v14, v10, v5, v11}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->update([BII)V

    invoke-virtual {v14, v8, v5, v2}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->doFinal([BII)I

    invoke-static {v8, v5, v10, v6, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {v14, v10, v5, v15}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->update([BII)V

    iget-object v4, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v4}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getMBytes()I

    move-result v4
    :try_end_197
    .catchall {:try_start_172 .. :try_end_197} :catchall_3b4

    move-object/from16 v13, v39

    :try_start_199
    invoke-virtual {v14, v13, v5, v4}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->doFinal([BII)I
    :try_end_19c
    .catchall {:try_start_199 .. :try_end_19c} :catchall_39d

    move-object/from16 v15, v25

    move/from16 v4, v33

    :try_start_1a0
    invoke-static {v13, v15, v4}, Lorg/bouncycastle/util/GF16;->decode([B[BI)V

    mul-int v4, v31, v22

    new-array v7, v4, [J

    move/from16 v6, v56

    new-array v5, v6, [B
    :try_end_1ab
    .catchall {:try_start_1a0 .. :try_end_1ab} :catchall_388

    move-object/from16 v16, v3

    const/4 v4, 0x0

    :goto_1ae
    const/16 v3, 0xff

    if-gt v4, v3, :cond_2e4

    int-to-byte v3, v4

    :try_start_1b3
    aput-byte v3, v10, v11

    move/from16 v41, v11

    move/from16 v11, v40

    const/4 v3, 0x0

    invoke-virtual {v14, v10, v3, v11}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->update([BII)V
    :try_end_1bd
    .catchall {:try_start_1b3 .. :try_end_1bd} :catchall_2c5

    move-object/from16 v17, v10

    move/from16 v40, v11

    move-object/from16 v10, v28

    move/from16 v11, v29

    :try_start_1c5
    invoke-virtual {v14, v10, v3, v11}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->doFinal([BII)I
    :try_end_1c8
    .catchall {:try_start_1c5 .. :try_end_1c8} :catchall_2b9

    move/from16 v29, v11

    move/from16 v11, v50

    :goto_1cc
    if-ge v3, v11, :cond_1f2

    move/from16 v18, v4

    mul-int v4, v3, v26

    move-object/from16 v19, v5

    mul-int v5, v3, v6

    move-object/from16 v39, v13

    move-object/from16 v13, v30

    :try_start_1da
    invoke-static {v10, v4, v13, v5, v6}, Lorg/bouncycastle/util/GF16;->decode([BI[BII)V
    :try_end_1dd
    .catchall {:try_start_1da .. :try_end_1dd} :catchall_1e8

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v30, v13

    move/from16 v4, v18

    move-object/from16 v5, v19

    move-object/from16 v13, v39

    goto :goto_1cc

    :catchall_1e8
    move-exception v0

    move-object v4, v8

    move-object v14, v10

    move-object v2, v15

    move-object/from16 v7, v17

    move-object/from16 v1, v24

    goto/16 :goto_408

    :cond_1f2
    move/from16 v18, v4

    move-object/from16 v19, v5

    move-object/from16 v39, v13

    move-object/from16 v13, v30

    move-object/from16 v5, v34

    move-object/from16 v4, v36

    const/16 v20, 0x0

    move/from16 v3, v22

    move-object/from16 v21, v14

    move/from16 v49, v18

    move-object v14, v4

    move-object v4, v13

    move-object/from16 v25, v15

    move-object/from16 v18, v19

    move-object v15, v5

    move-object v5, v9

    move/from16 v19, v6

    move/from16 v6, v23

    move/from16 v1, v20

    move-object/from16 v20, v7

    move-object/from16 v7, v46

    move-object/from16 v58, v8

    move-object/from16 v1, v24

    move v8, v11

    move/from16 v51, v2

    move-object/from16 v36, v14

    move/from16 v2, v27

    move/from16 v59, v38

    move/from16 v24, v40

    move-object/from16 v27, v9

    move-object v14, v10

    move-object/from16 v10, v25

    move/from16 v25, v42

    move/from16 v9, v19

    move-object/from16 v61, v17

    move-object/from16 v60, v39

    move/from16 v17, v2

    move-object v2, v10

    move v10, v12

    :try_start_238
    invoke-static/range {v3 .. v10}, Lorg/bouncycastle/pqc/crypto/mayo/GF16Utils;->mulAddMatXMMat(I[B[JI[JIII)V

    move/from16 v3, v22

    move-object/from16 v4, v27

    move-object v5, v13

    move-object/from16 v6, v20

    move/from16 v7, v19

    move v8, v11

    invoke-static/range {v3 .. v8}, Lorg/bouncycastle/pqc/crypto/mayo/GF16Utils;->mulAddMUpperTriangularMatXMatTrans(I[J[B[JII)V

    move/from16 v3, v22

    move-object v4, v13

    move-object/from16 v5, v20

    move-object/from16 v6, v48

    move v7, v11

    move/from16 v8, v19

    invoke-static/range {v3 .. v8}, Lorg/bouncycastle/pqc/crypto/mayo/GF16Utils;->mulAddMatXMMat(I[B[J[JII)V

    move-object/from16 v3, v48

    invoke-virtual {v0, v3, v2, v1}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->computeRHS([J[B[B)V

    move-object/from16 v4, v46

    invoke-virtual {v0, v4, v15}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->computeA([J[B)V
    :try_end_25f
    .catchall {:try_start_238 .. :try_end_25f} :catchall_2b7

    move/from16 v5, v17

    move-object/from16 v10, v35

    move/from16 v6, v47

    const/4 v7, 0x0

    :try_start_266
    invoke-static {v14, v5, v10, v7, v6}, Lorg/bouncycastle/util/GF16;->decode([BI[BII)V
    :try_end_269
    .catchall {:try_start_266 .. :try_end_269} :catchall_2b5

    move-object/from16 v9, v36

    :try_start_26b
    invoke-virtual {v0, v15, v1, v10, v9}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->sampleSolution([B[B[B[B)Z

    move-result v7

    if-eqz v7, :cond_273

    goto/16 :goto_303

    :cond_273
    const-wide/16 v7, 0x0

    invoke-static {v4, v7, v8}, Lorg/bouncycastle/util/Arrays;->fill([JJ)V

    invoke-static {v3, v7, v8}, Lorg/bouncycastle/util/Arrays;->fill([JJ)V
    :try_end_27b
    .catchall {:try_start_26b .. :try_end_27b} :catchall_2b3

    add-int/lit8 v7, v49, 0x1

    move-object/from16 v48, v3

    move-object/from16 v46, v4

    move/from16 v47, v6

    move v4, v7

    move-object/from16 v36, v9

    move-object/from16 v35, v10

    move/from16 v50, v11

    move-object/from16 v30, v13

    move-object/from16 v28, v14

    move-object/from16 v34, v15

    move/from16 v6, v19

    move-object/from16 v7, v20

    move-object/from16 v14, v21

    move/from16 v40, v24

    move/from16 v42, v25

    move-object/from16 v9, v27

    move/from16 v11, v41

    move-object/from16 v8, v58

    move/from16 v38, v59

    move-object/from16 v13, v60

    move-object/from16 v10, v61

    move-object/from16 v24, v1

    move-object v15, v2

    move/from16 v27, v5

    move-object/from16 v5, v18

    move/from16 v2, v51

    move-object/from16 v1, p1

    goto/16 :goto_1ae

    :catchall_2b3
    move-exception v0

    goto :goto_2d9

    :catchall_2b5
    move-exception v0

    goto :goto_2d7

    :catchall_2b7
    move-exception v0

    goto :goto_2d5

    :catchall_2b9
    move-exception v0

    move-object/from16 v58, v8

    move-object v14, v10

    move-object/from16 v60, v13

    move-object v2, v15

    move-object/from16 v61, v17

    move-object/from16 v1, v24

    goto :goto_2d1

    :catchall_2c5
    move-exception v0

    move-object/from16 v58, v8

    move-object/from16 v61, v10

    move-object/from16 v60, v13

    move-object v2, v15

    move-object/from16 v1, v24

    move-object/from16 v14, v28

    :goto_2d1
    move-object/from16 v13, v30

    move-object/from16 v15, v34

    :goto_2d5
    move-object/from16 v10, v35

    :goto_2d7
    move-object/from16 v9, v36

    :goto_2d9
    move-object v11, v9

    :goto_2da
    move-object/from16 v5, v37

    :goto_2dc
    move-object/from16 v4, v58

    move-object/from16 v3, v60

    move-object/from16 v7, v61

    goto/16 :goto_412

    :cond_2e4
    move/from16 v51, v2

    move-object/from16 v18, v5

    move/from16 v19, v6

    move-object/from16 v58, v8

    move-object/from16 v61, v10

    move-object/from16 v60, v13

    move-object v2, v15

    move-object/from16 v1, v24

    move-object/from16 v14, v28

    move-object/from16 v13, v30

    move-object/from16 v15, v34

    move-object/from16 v10, v35

    move-object/from16 v9, v36

    move/from16 v59, v38

    move/from16 v25, v42

    move/from16 v11, v50

    :goto_303
    const/4 v0, 0x0

    const/4 v3, 0x0

    const/16 v17, 0x0

    const/16 v20, 0x0

    :goto_309
    if-ge v0, v11, :cond_33e

    move-object/from16 v4, v16

    move-object v5, v9

    move v6, v3

    move-object/from16 v7, v18

    move v8, v12

    move/from16 v50, v11

    move-object v11, v9

    move/from16 v9, v19

    :try_start_317
    invoke-static/range {v4 .. v9}, Lorg/bouncycastle/pqc/crypto/mayo/GF16Utils;->matMul([B[BI[BII)V

    move/from16 v4, v19

    move-object v5, v13

    move/from16 v6, v17

    move-object/from16 v7, v18

    move-object/from16 v8, v37

    move/from16 v9, v20

    invoke-static/range {v4 .. v9}, Lorg/bouncycastle/util/Bytes;->xor(I[BI[B[BI)V
    :try_end_328
    .catchall {:try_start_317 .. :try_end_328} :catchall_33c

    add-int v4, v20, v19

    move-object/from16 v5, v37

    :try_start_32c
    invoke-static {v11, v3, v5, v4, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v0, v0, 0x1

    add-int/2addr v3, v12

    add-int v20, v20, v32

    add-int v17, v17, v19

    move-object/from16 v37, v5

    move-object v9, v11

    move/from16 v11, v50

    goto :goto_309

    :catchall_33c
    move-exception v0

    goto :goto_2da

    :cond_33e
    move-object v11, v9

    move-object/from16 v5, v37

    move-object/from16 v3, v43

    move/from16 v0, v59

    invoke-static {v5, v3, v0}, Lorg/bouncycastle/util/GF16;->encode([B[BI)V
    :try_end_348
    .catchall {:try_start_32c .. :try_end_348} :catchall_385

    sub-int v9, v25, v51

    move/from16 v0, v51

    move-object/from16 v4, v58

    const/4 v6, 0x0

    :try_start_34f
    invoke-static {v4, v6, v3, v9, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object/from16 v0, p1

    invoke-static {v3, v0}, Lorg/bouncycastle/util/Arrays;->concatenate([B[B)[B

    move-result-object v0
    :try_end_358
    .catchall {:try_start_34f .. :try_end_358} :catchall_37e

    move-object/from16 v3, v60

    invoke-static {v3, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    invoke-static {v2, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    invoke-static {v1, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    invoke-static {v4, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    invoke-static {v14, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    invoke-static {v13, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    invoke-static {v15, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    invoke-static {v11, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    invoke-static {v10, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    invoke-static {v5, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    move-object/from16 v7, v61

    invoke-static {v7, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    return-object v0

    :catchall_37e
    move-exception v0

    move-object/from16 v3, v60

    move-object/from16 v7, v61

    goto/16 :goto_413

    :catchall_385
    move-exception v0

    goto/16 :goto_2dc

    :catchall_388
    move-exception v0

    move-object v4, v8

    move-object v7, v10

    move-object v3, v13

    move-object v2, v15

    move-object/from16 v1, v24

    move-object/from16 v14, v28

    move-object/from16 v13, v30

    move-object/from16 v15, v34

    move-object/from16 v10, v35

    move-object/from16 v11, v36

    move-object/from16 v5, v37

    goto/16 :goto_412

    :catchall_39d
    move-exception v0

    move v6, v5

    move-object v4, v8

    move-object v7, v10

    move-object v3, v13

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    move-object/from16 v14, v28

    move-object/from16 v13, v30

    move-object/from16 v15, v34

    move-object/from16 v10, v35

    move-object/from16 v11, v36

    move-object/from16 v5, v37

    goto/16 :goto_413

    :catchall_3b4
    move-exception v0

    move v6, v5

    move-object v4, v8

    move-object v7, v10

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    move-object/from16 v14, v28

    move-object/from16 v13, v30

    move-object/from16 v15, v34

    move-object/from16 v10, v35

    move-object/from16 v11, v36

    move-object/from16 v5, v37

    move-object/from16 v3, v39

    goto :goto_413

    :catchall_3cb
    move-exception v0

    move v6, v5

    goto :goto_3e7

    :catchall_3ce
    move-exception v0

    move-object v7, v10

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    move-object/from16 v14, v28

    move-object/from16 v13, v30

    move-object/from16 v15, v34

    move-object/from16 v10, v35

    move-object/from16 v11, v36

    move-object/from16 v5, v37

    move-object/from16 v3, v39

    move-object/from16 v4, v52

    goto :goto_412

    :catchall_3e5
    move-exception v0

    move v6, v8

    :goto_3e7
    move-object v7, v10

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    move-object/from16 v14, v28

    move-object/from16 v13, v30

    move-object/from16 v15, v34

    move-object/from16 v10, v35

    move-object/from16 v11, v36

    move-object/from16 v5, v37

    move-object/from16 v3, v39

    move-object/from16 v4, v52

    goto :goto_413

    :catchall_3fd
    move-exception v0

    move-object v4, v8

    move-object v7, v10

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    move-object/from16 v14, v28

    move-object/from16 v13, v30

    :goto_408
    move-object/from16 v15, v34

    move-object/from16 v10, v35

    move-object/from16 v11, v36

    move-object/from16 v5, v37

    move-object/from16 v3, v39

    :goto_412
    const/4 v6, 0x0

    :goto_413
    invoke-static {v3, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    invoke-static {v2, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    invoke-static {v1, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    invoke-static {v4, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    invoke-static {v14, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    invoke-static {v13, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    invoke-static {v15, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    invoke-static {v11, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    invoke-static {v10, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    invoke-static {v5, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    invoke-static {v7, v6}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    throw v0
.end method

.method public init(ZLorg/bouncycastle/crypto/CipherParameters;)V
    .registers 4

    const/4 v0, 0x0

    if-eqz p1, :cond_2b

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->pubKey:Lorg/bouncycastle/pqc/crypto/mayo/MayoPublicKeyParameters;

    instance-of p1, p2, Lorg/bouncycastle/crypto/params/ParametersWithRandom;

    if-eqz p1, :cond_18

    check-cast p2, Lorg/bouncycastle/crypto/params/ParametersWithRandom;

    invoke-virtual {p2}, Lorg/bouncycastle/crypto/params/ParametersWithRandom;->getParameters()Lorg/bouncycastle/crypto/CipherParameters;

    move-result-object p1

    check-cast p1, Lorg/bouncycastle/pqc/crypto/mayo/MayoPrivateKeyParameters;

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->privKey:Lorg/bouncycastle/pqc/crypto/mayo/MayoPrivateKeyParameters;

    invoke-virtual {p2}, Lorg/bouncycastle/crypto/params/ParametersWithRandom;->getRandom()Ljava/security/SecureRandom;

    move-result-object p1

    goto :goto_20

    :cond_18
    check-cast p2, Lorg/bouncycastle/pqc/crypto/mayo/MayoPrivateKeyParameters;

    iput-object p2, p0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->privKey:Lorg/bouncycastle/pqc/crypto/mayo/MayoPrivateKeyParameters;

    invoke-static {}, Lorg/bouncycastle/crypto/CryptoServicesRegistrar;->getSecureRandom()Ljava/security/SecureRandom;

    move-result-object p1

    :goto_20
    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->random:Ljava/security/SecureRandom;

    iget-object p1, p0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->privKey:Lorg/bouncycastle/pqc/crypto/mayo/MayoPrivateKeyParameters;

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/crypto/mayo/MayoPrivateKeyParameters;->getParameters()Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    goto :goto_39

    :cond_2b
    check-cast p2, Lorg/bouncycastle/pqc/crypto/mayo/MayoPublicKeyParameters;

    iput-object p2, p0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->pubKey:Lorg/bouncycastle/pqc/crypto/mayo/MayoPublicKeyParameters;

    invoke-virtual {p2}, Lorg/bouncycastle/pqc/crypto/mayo/MayoPublicKeyParameters;->getParameters()Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->privKey:Lorg/bouncycastle/pqc/crypto/mayo/MayoPrivateKeyParameters;

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->random:Ljava/security/SecureRandom;

    :goto_39
    return-void
.end method

.method sampleSolution([B[B[B[B)Z
    .registers 30

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p4

    iget-object v1, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getK()I

    move-result v1

    iget-object v2, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v2}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getO()I

    move-result v2

    iget-object v3, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v3}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getM()I

    move-result v9

    iget-object v3, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v3}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getACols()I

    move-result v10

    mul-int v11, v1, v2

    const/4 v12, 0x0

    move-object/from16 v2, p3

    invoke-static {v2, v12, v8, v12, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-array v13, v9, [B

    add-int/lit8 v14, v11, 0x1

    const/4 v3, 0x0

    move-object/from16 v1, p1

    move-object v4, v13

    move v5, v14

    move v6, v9

    invoke-static/range {v1 .. v6}, Lorg/bouncycastle/pqc/crypto/mayo/GF16Utils;->matMul([B[BI[BII)V

    move v2, v11

    move v1, v12

    :goto_35
    if-ge v1, v9, :cond_43

    aget-byte v3, p2, v1

    aget-byte v4, v13, v1

    xor-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, v7, v2

    add-int/lit8 v1, v1, 0x1

    add-int/2addr v2, v14

    goto :goto_35

    :cond_43
    invoke-virtual {v0, v7, v9, v10}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->ef([BII)V

    add-int/lit8 v0, v9, -0x1

    mul-int v1, v0, v10

    move v4, v1

    move v2, v12

    move v3, v2

    :goto_4d
    add-int/lit8 v5, v10, -0x1

    const/4 v6, 0x1

    if-ge v2, v5, :cond_5e

    aget-byte v5, v7, v4

    if-eqz v5, :cond_57

    goto :goto_58

    :cond_57
    move v6, v12

    :goto_58
    or-int/2addr v3, v6

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_4d

    :cond_5e
    if-nez v3, :cond_61

    return v12

    :cond_61
    :goto_61
    if-ltz v0, :cond_112

    const/16 v2, 0x20

    sub-int v3, v9, v0

    div-int/2addr v2, v3

    add-int/2addr v2, v0

    invoke-static {v2, v11}, Ljava/lang/Math;->min(II)I

    move-result v2

    move v3, v0

    move v4, v12

    :goto_6f
    if-gt v3, v2, :cond_107

    add-int v13, v1, v3

    aget-byte v13, v7, v13

    and-int/lit16 v13, v13, 0xff

    neg-int v13, v13

    shr-int/lit8 v13, v13, 0x1f

    int-to-byte v13, v13

    not-int v14, v4

    and-int/2addr v14, v13

    add-int v15, v1, v10

    sub-int/2addr v15, v6

    aget-byte v15, v7, v15

    and-int/2addr v14, v15

    int-to-byte v14, v14

    aget-byte v15, v8, v3

    xor-int/2addr v15, v14

    int-to-byte v15, v15

    aput-byte v15, v8, v3

    move/from16 v16, v3

    move/from16 v17, v5

    move v15, v12

    :goto_8f
    if-ge v15, v0, :cond_f2

    const-wide/16 v18, 0x0

    move/from16 p3, v2

    move v6, v12

    move/from16 p0, v13

    move-wide/from16 v12, v18

    move/from16 v18, v6

    :goto_9c
    const/16 v2, 0x8

    if-ge v6, v2, :cond_b6

    add-int v2, v16, v18

    aget-byte v2, v7, v2

    and-int/lit16 v2, v2, 0xff

    move/from16 v19, v9

    int-to-long v8, v2

    shl-int/lit8 v2, v6, 0x3

    shl-long/2addr v8, v2

    xor-long/2addr v12, v8

    add-int/lit8 v6, v6, 0x1

    add-int v18, v18, v10

    move-object/from16 v8, p4

    move/from16 v9, v19

    goto :goto_9c

    :cond_b6
    move/from16 v19, v9

    invoke-static {v14, v12, v13}, Lorg/bouncycastle/pqc/crypto/mayo/GF16Utils;->mulFx8(BJ)J

    move-result-wide v8

    const/4 v6, 0x0

    const/4 v12, 0x0

    :goto_be
    if-ge v6, v2, :cond_dd

    add-int v13, v17, v12

    aget-byte v18, v7, v13

    shl-int/lit8 v20, v6, 0x3

    shr-long v20, v8, v20

    const-wide/16 v22, 0xf

    move/from16 v24, v3

    and-long v2, v20, v22

    long-to-int v2, v2

    int-to-byte v2, v2

    xor-int v2, v18, v2

    int-to-byte v2, v2

    aput-byte v2, v7, v13

    add-int/lit8 v6, v6, 0x1

    add-int/2addr v12, v10

    move/from16 v3, v24

    const/16 v2, 0x8

    goto :goto_be

    :cond_dd
    move/from16 v24, v3

    add-int/lit8 v15, v15, 0x8

    shl-int/lit8 v2, v10, 0x3

    add-int v16, v16, v2

    add-int v17, v17, v2

    move/from16 v13, p0

    move/from16 v2, p3

    move-object/from16 v8, p4

    move/from16 v9, v19

    const/4 v6, 0x1

    const/4 v12, 0x0

    goto :goto_8f

    :cond_f2
    move/from16 p3, v2

    move/from16 v24, v3

    move/from16 v19, v9

    move/from16 p0, v13

    or-int v2, v4, p0

    int-to-byte v4, v2

    add-int/lit8 v3, v24, 0x1

    move/from16 v2, p3

    move-object/from16 v8, p4

    const/4 v6, 0x1

    const/4 v12, 0x0

    goto/16 :goto_6f

    :cond_107
    move/from16 v19, v9

    add-int/lit8 v0, v0, -0x1

    sub-int/2addr v1, v10

    move-object/from16 v8, p4

    const/4 v6, 0x1

    const/4 v12, 0x0

    goto/16 :goto_61

    :cond_112
    move v0, v6

    return v0
.end method

.method public verifySignature([B[B)Z
    .registers 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v3}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getM()I

    move-result v3

    iget-object v4, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v4}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getN()I

    move-result v10

    iget-object v4, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v4}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getK()I

    move-result v20

    mul-int v11, v20, v10

    iget-object v4, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v4}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getP1Limbs()I

    move-result v13

    iget-object v4, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v4}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getP2Limbs()I

    move-result v4

    iget-object v5, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v5}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getP3Limbs()I

    move-result v5

    iget-object v6, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v6}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getMBytes()I

    move-result v12

    iget-object v6, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v6}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getSigBytes()I

    move-result v14

    iget-object v6, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v6}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getDigestBytes()I

    move-result v15

    iget-object v6, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v6}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getSaltBytes()I

    move-result v9

    iget-object v6, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v6}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getMVecLimbs()I

    move-result v21

    new-array v8, v12, [B

    new-array v7, v3, [B

    shl-int/lit8 v6, v3, 0x1

    new-array v6, v6, [B

    move/from16 v22, v10

    new-array v10, v11, [B

    add-int v16, v13, v4

    add-int v4, v16, v5

    new-array v4, v4, [J

    move-object/from16 v17, v6

    add-int v6, v15, v9

    new-array v6, v6, [B

    move-object/from16 v18, v6

    iget-object v6, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->pubKey:Lorg/bouncycastle/pqc/crypto/mayo/MayoPublicKeyParameters;

    invoke-virtual {v6}, Lorg/bouncycastle/pqc/crypto/mayo/MayoPublicKeyParameters;->getEncoded()[B

    move-result-object v6

    move-object/from16 v19, v7

    iget-object v7, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-static {v7, v4, v6}, Lorg/bouncycastle/pqc/crypto/mayo/Utils;->expandP1P2(Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;[J[B)V

    iget-object v7, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v7}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getPkSeedBytes()I

    move-result v7

    div-int v23, v5, v21

    move-object/from16 v24, v4

    move-object v4, v6

    move v5, v7

    move-object/from16 v7, v17

    move/from16 v17, v13

    move-object/from16 v13, v18

    move-object/from16 v6, v24

    move-object/from16 v25, v7

    move-object/from16 v0, v19

    move/from16 v7, v16

    move-object/from16 v26, v10

    move-object v10, v8

    move/from16 v8, v23

    move/from16 v18, v11

    move v11, v9

    move v9, v3

    invoke-static/range {v4 .. v9}, Lorg/bouncycastle/pqc/crypto/mayo/Utils;->unpackMVecs([BI[JIII)V

    new-instance v4, Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    const/16 v5, 0x100

    invoke-direct {v4, v5}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;-><init>(I)V

    array-length v5, v1

    const/4 v9, 0x0

    invoke-virtual {v4, v1, v9, v5}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->update([BII)V

    invoke-virtual {v4, v13, v9, v15}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->doFinal([BII)I

    invoke-virtual {v4, v13, v9, v15}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->update([BII)V

    sub-int/2addr v14, v11

    invoke-virtual {v4, v2, v14, v11}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->update([BII)V

    invoke-virtual {v4, v10, v9, v12}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->doFinal([BII)I

    invoke-static {v10, v0, v3}, Lorg/bouncycastle/util/GF16;->decode([B[BI)V

    move/from16 v10, v18

    move-object/from16 v1, v26

    invoke-static {v2, v1, v10}, Lorg/bouncycastle/util/GF16;->decode([B[BI)V

    mul-int v2, v20, v20

    mul-int v2, v2, v21

    new-array v2, v2, [J

    mul-int v11, v10, v21

    new-array v5, v11, [J

    move-object v4, v0

    move-object/from16 v0, p0

    iget-object v11, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v11}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getV()I

    move-result v6

    iget-object v7, v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-virtual {v7}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getO()I

    move-result v7

    move-object/from16 v12, v24

    move/from16 v13, v17

    move/from16 v14, v16

    move-object v15, v1

    move/from16 v16, v6

    move/from16 v17, v7

    move/from16 v18, v20

    move-object/from16 v19, v5

    invoke-static/range {v11 .. v19}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->mayoGenericMCalculatePS(Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;[JII[BIII[J)V

    move-object v6, v1

    move/from16 v7, v21

    move/from16 v8, v20

    move v1, v9

    move/from16 v9, v22

    move-object v10, v2

    invoke-static/range {v5 .. v10}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->mayoGenericMCalculateSPS([J[BIII[J)V

    new-array v5, v3, [B

    move-object/from16 v6, v25

    invoke-virtual {v0, v2, v5, v6}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->computeRHS([J[B[B)V

    invoke-static {v3, v6, v1, v4, v1}, Lorg/bouncycastle/util/Arrays;->constantTimeAreEqual(I[BI[BI)Z

    move-result v0

    return v0
.end method
