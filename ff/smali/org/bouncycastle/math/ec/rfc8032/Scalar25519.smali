###### Class org.bouncycastle.math.ec.rfc8032.Scalar25519 (org.bouncycastle.math.ec.rfc8032.Scalar25519)
.class abstract Lorg/bouncycastle/math/ec/rfc8032/Scalar25519;
.super Ljava/lang/Object;


# static fields
.field private static final L:[I

.field private static final L0:I = -0x30a2c13

.field private static final L1:I = 0x12631a6

.field private static final L2:I = 0x79cd658

.field private static final L3:I = -0x6215d1

.field private static final L4:I = 0x14df

.field private static final LSq:[I

.field private static final M08L:J = 0xffL

.field private static final M28L:J = 0xfffffffL

.field private static final M32L:J = 0xffffffffL

.field private static final SCALAR_BYTES:I = 0x20

.field static final SIZE:I = 0x8

.field private static final TARGET_LENGTH:I = 0xfe


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_14

    sput-object v0, Lorg/bouncycastle/math/ec/rfc8032/Scalar25519;->L:[I

    const/16 v0, 0x10

    new-array v0, v0, [I

    fill-array-data v0, :array_28

    sput-object v0, Lorg/bouncycastle/math/ec/rfc8032/Scalar25519;->LSq:[I

    return-void

    nop

    :array_14
    .array-data 4
        0x5cf5d3ed
        0x5812631a
        -0x5d08632a
        0x14def9de
        0x0
        0x0
        0x0
        0x10000000
    .end array-data

    :array_28
    .array-data 4
        -0x54ed7697
        -0x1d12097b
        0x2298a31d
        0x68039276
        -0x2de80a42
        0x3dceec73
        0x1b7c309a
        -0x5e4c66bf
        0x4b9eba7d    # 2.0804858E7f
        -0x34fdb39d    # -8539235.0f
        -0x2ba10c66
        0x29bdf3b
        0x0
        0x0
        0x0
        0x1000000
    .end array-data
.end method

.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static checkVar([B[I)Z
    .registers 2

    invoke-static {p0, p1}, Lorg/bouncycastle/math/ec/rfc8032/Scalar25519;->decode([B[I)V

    sget-object p0, Lorg/bouncycastle/math/ec/rfc8032/Scalar25519;->L:[I

    invoke-static {p1, p0}, Lorg/bouncycastle/math/raw/Nat256;->gte([I[I)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static decode([B[I)V
    .registers 4

    const/4 v0, 0x0

    const/16 v1, 0x8

    invoke-static {p0, v0, p1, v0, v1}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI[III)V

    return-void
.end method

.method static getOrderWnafVar(I[B)V
    .registers 3

    sget-object v0, Lorg/bouncycastle/math/ec/rfc8032/Scalar25519;->L:[I

    invoke-static {v0, p0, p1}, Lorg/bouncycastle/math/ec/rfc8032/Wnaf;->getSignedVar([II[B)V

    return-void
.end method

.method static multiply128Var([I[I[I)V
    .registers 7

    const/16 v0, 0xc

    new-array v1, v0, [I

    invoke-static {p0, p1, v1}, Lorg/bouncycastle/math/raw/Nat256;->mul128([I[I[I)V

    const/4 v2, 0x3

    aget p1, p1, v2

    const/4 v2, 0x0

    if-gez p1, :cond_16

    sget-object p1, Lorg/bouncycastle/math/ec/rfc8032/Scalar25519;->L:[I

    const/4 v3, 0x4

    invoke-static {p1, v2, v1, v3, v2}, Lorg/bouncycastle/math/raw/Nat256;->addTo([II[III)I

    invoke-static {p0, v2, v1, v3, v2}, Lorg/bouncycastle/math/raw/Nat256;->subFrom([II[III)I

    :cond_16
    const/16 p0, 0x30

    new-array p0, p0, [B

    invoke-static {v1, v2, v0, p0, v2}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->encode32([III[BI)V

    invoke-static {p0}, Lorg/bouncycastle/math/ec/rfc8032/Scalar25519;->reduce384([B)[B

    move-result-object p0

    invoke-static {p0, p2}, Lorg/bouncycastle/math/ec/rfc8032/Scalar25519;->decode([B[I)V

    return-void
.end method

.method static reduce384([B)[B
    .registers 51

    move-object/from16 v0, p0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI)I

    move-result v2

    int-to-long v2, v2

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    const/4 v6, 0x4

    invoke-static {v0, v6}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode24([BI)I

    move-result v7

    shl-int/2addr v7, v6

    int-to-long v7, v7

    and-long/2addr v7, v4

    const/4 v9, 0x7

    invoke-static {v0, v9}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI)I

    move-result v10

    int-to-long v10, v10

    and-long/2addr v10, v4

    const/16 v12, 0xb

    invoke-static {v0, v12}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode24([BI)I

    move-result v12

    shl-int/2addr v12, v6

    int-to-long v12, v12

    and-long/2addr v12, v4

    const/16 v14, 0xe

    invoke-static {v0, v14}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI)I

    move-result v15

    int-to-long v14, v15

    and-long/2addr v14, v4

    const/16 v9, 0x12

    invoke-static {v0, v9}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode24([BI)I

    move-result v9

    shl-int/2addr v9, v6

    move-wide/from16 v16, v2

    int-to-long v1, v9

    and-long/2addr v1, v4

    const/16 v3, 0x15

    invoke-static {v0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI)I

    move-result v9

    move-wide/from16 v19, v7

    int-to-long v6, v9

    and-long/2addr v6, v4

    const/16 v8, 0x19

    invoke-static {v0, v8}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode24([BI)I

    move-result v8

    const/4 v9, 0x4

    shl-int/2addr v8, v9

    move-wide/from16 v21, v10

    int-to-long v9, v8

    and-long v8, v9, v4

    const/16 v10, 0x1c

    invoke-static {v0, v10}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI)I

    move-result v11

    int-to-long v10, v11

    and-long/2addr v10, v4

    const/16 v3, 0x20

    invoke-static {v0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode24([BI)I

    move-result v3

    const/16 v18, 0x4

    shl-int/lit8 v3, v3, 0x4

    move-wide/from16 v24, v12

    int-to-long v12, v3

    and-long v26, v12, v4

    const/16 v3, 0x23

    invoke-static {v0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI)I

    move-result v3

    move-wide/from16 v28, v12

    int-to-long v12, v3

    and-long v30, v12, v4

    const/16 v3, 0x27

    invoke-static {v0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode24([BI)I

    move-result v3

    shl-int/lit8 v3, v3, 0x4

    move-wide/from16 v32, v12

    int-to-long v12, v3

    and-long v34, v12, v4

    const/16 v3, 0x2a

    invoke-static {v0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI)I

    move-result v3

    move-wide/from16 v36, v12

    int-to-long v12, v3

    and-long v38, v12, v4

    const/16 v3, 0x2e

    invoke-static {v0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode16([BI)I

    move-result v0

    shl-int/lit8 v0, v0, 0x4

    move-wide/from16 v40, v10

    int-to-long v10, v0

    and-long v3, v10, v4

    const/16 v0, 0x1c

    shr-long v10, v38, v0

    add-long/2addr v3, v10

    const-wide/32 v10, 0xfffffff

    and-long/2addr v12, v10

    const-wide/32 v38, -0x30a2c13

    mul-long v42, v3, v38

    sub-long v14, v14, v42

    const-wide/32 v42, 0x12631a6

    mul-long v44, v3, v42

    sub-long v1, v1, v44

    const-wide/32 v44, 0x79cd658

    mul-long v46, v3, v44

    sub-long v6, v6, v46

    const-wide/32 v46, -0x6215d1

    mul-long v48, v3, v46

    sub-long v8, v8, v48

    const-wide/16 v48, 0x14df

    mul-long v3, v3, v48

    sub-long v3, v40, v3

    const/16 v0, 0x1c

    shr-long v34, v34, v0

    add-long v12, v12, v34

    and-long v34, v36, v10

    mul-long v36, v12, v38

    sub-long v24, v24, v36

    mul-long v36, v12, v42

    sub-long v14, v14, v36

    mul-long v36, v12, v44

    sub-long v1, v1, v36

    mul-long v36, v12, v46

    sub-long v6, v6, v36

    mul-long v12, v12, v48

    sub-long/2addr v8, v12

    const/16 v0, 0x1c

    shr-long v12, v30, v0

    add-long v34, v34, v12

    and-long v12, v32, v10

    mul-long v30, v34, v38

    sub-long v21, v21, v30

    mul-long v30, v34, v42

    sub-long v24, v24, v30

    mul-long v30, v34, v44

    sub-long v14, v14, v30

    mul-long v30, v34, v46

    sub-long v1, v1, v30

    mul-long v34, v34, v48

    sub-long v6, v6, v34

    const/16 v0, 0x1c

    shr-long v26, v26, v0

    add-long v12, v12, v26

    and-long v26, v28, v10

    mul-long v28, v12, v38

    sub-long v18, v19, v28

    mul-long v28, v12, v42

    sub-long v21, v21, v28

    mul-long v28, v12, v44

    sub-long v24, v24, v28

    mul-long v28, v12, v46

    sub-long v14, v14, v28

    mul-long v12, v12, v48

    sub-long/2addr v1, v12

    const/16 v0, 0x1c

    shr-long v12, v8, v0

    add-long/2addr v3, v12

    and-long/2addr v8, v10

    shr-long v12, v3, v0

    add-long v26, v26, v12

    and-long/2addr v3, v10

    const/16 v0, 0x1b

    ushr-long v12, v3, v0

    add-long v26, v26, v12

    mul-long v28, v26, v38

    sub-long v16, v16, v28

    mul-long v28, v26, v42

    sub-long v18, v18, v28

    mul-long v28, v26, v44

    sub-long v21, v21, v28

    mul-long v28, v26, v46

    sub-long v24, v24, v28

    mul-long v26, v26, v48

    sub-long v14, v14, v26

    const/16 v0, 0x1c

    shr-long v26, v16, v0

    add-long v18, v18, v26

    and-long v16, v16, v10

    shr-long v26, v18, v0

    add-long v21, v21, v26

    and-long v18, v18, v10

    shr-long v26, v21, v0

    add-long v24, v24, v26

    and-long v20, v21, v10

    shr-long v22, v24, v0

    add-long v14, v14, v22

    and-long v24, v24, v10

    shr-long v22, v14, v0

    add-long v1, v1, v22

    and-long/2addr v14, v10

    shr-long v22, v1, v0

    add-long v6, v6, v22

    and-long/2addr v1, v10

    shr-long v22, v6, v0

    add-long v8, v8, v22

    and-long v5, v6, v10

    shr-long v22, v8, v0

    add-long v3, v3, v22

    and-long v7, v8, v10

    shr-long v26, v3, v0

    and-long/2addr v3, v10

    sub-long v26, v26, v12

    and-long v12, v26, v38

    add-long v16, v16, v12

    and-long v12, v26, v42

    add-long v18, v18, v12

    and-long v12, v26, v44

    add-long v20, v20, v12

    and-long v12, v26, v46

    add-long v24, v24, v12

    and-long v12, v26, v48

    add-long/2addr v14, v12

    const/16 v0, 0x1c

    shr-long v12, v16, v0

    add-long v18, v18, v12

    and-long v12, v16, v10

    shr-long v16, v18, v0

    add-long v20, v20, v16

    and-long v16, v18, v10

    shr-long v18, v20, v0

    add-long v24, v24, v18

    and-long v18, v20, v10

    shr-long v20, v24, v0

    add-long v14, v14, v20

    and-long v20, v24, v10

    shr-long v22, v14, v0

    add-long v1, v1, v22

    and-long/2addr v14, v10

    shr-long v22, v1, v0

    add-long v5, v5, v22

    and-long/2addr v1, v10

    shr-long v22, v5, v0

    add-long v7, v7, v22

    and-long/2addr v5, v10

    shr-long v22, v7, v0

    add-long v3, v3, v22

    and-long/2addr v7, v10

    const/16 v9, 0x40

    new-array v9, v9, [B

    shl-long v10, v16, v0

    or-long/2addr v10, v12

    const/4 v12, 0x0

    invoke-static {v10, v11, v9, v12}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->encode56(J[BI)V

    shl-long v10, v20, v0

    or-long v10, v18, v10

    const/4 v12, 0x7

    invoke-static {v10, v11, v9, v12}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->encode56(J[BI)V

    shl-long/2addr v1, v0

    or-long/2addr v1, v14

    const/16 v10, 0xe

    invoke-static {v1, v2, v9, v10}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->encode56(J[BI)V

    shl-long v1, v7, v0

    or-long/2addr v1, v5

    const/16 v5, 0x15

    invoke-static {v1, v2, v9, v5}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->encode56(J[BI)V

    long-to-int v1, v3

    invoke-static {v1, v9, v0}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->encode32(I[BI)V

    return-object v9
.end method

.method static reduce512([B)[B
    .registers 58

    move-object/from16 v0, p0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI)I

    move-result v2

    int-to-long v2, v2

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    const/4 v6, 0x4

    invoke-static {v0, v6}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode24([BI)I

    move-result v7

    shl-int/2addr v7, v6

    int-to-long v7, v7

    and-long/2addr v7, v4

    const/4 v9, 0x7

    invoke-static {v0, v9}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI)I

    move-result v10

    int-to-long v10, v10

    and-long/2addr v10, v4

    const/16 v12, 0xb

    invoke-static {v0, v12}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode24([BI)I

    move-result v12

    shl-int/2addr v12, v6

    int-to-long v12, v12

    and-long/2addr v12, v4

    const/16 v14, 0xe

    invoke-static {v0, v14}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI)I

    move-result v15

    int-to-long v14, v15

    and-long/2addr v14, v4

    const/16 v9, 0x12

    invoke-static {v0, v9}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode24([BI)I

    move-result v9

    shl-int/2addr v9, v6

    move-wide/from16 v16, v2

    int-to-long v1, v9

    and-long/2addr v1, v4

    const/16 v3, 0x15

    invoke-static {v0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI)I

    move-result v9

    move-wide/from16 v19, v7

    int-to-long v6, v9

    and-long/2addr v6, v4

    const/16 v8, 0x19

    invoke-static {v0, v8}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode24([BI)I

    move-result v8

    const/4 v9, 0x4

    shl-int/2addr v8, v9

    move-wide/from16 v21, v10

    int-to-long v9, v8

    and-long v8, v9, v4

    const/16 v10, 0x1c

    invoke-static {v0, v10}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI)I

    move-result v11

    int-to-long v10, v11

    and-long/2addr v10, v4

    const/16 v3, 0x20

    invoke-static {v0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode24([BI)I

    move-result v24

    const/16 v18, 0x4

    shl-int/lit8 v3, v24, 0x4

    move-wide/from16 v25, v12

    int-to-long v12, v3

    and-long/2addr v12, v4

    const/16 v3, 0x23

    invoke-static {v0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI)I

    move-result v3

    move-wide/from16 v27, v14

    int-to-long v14, v3

    and-long/2addr v14, v4

    const/16 v3, 0x27

    invoke-static {v0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode24([BI)I

    move-result v3

    shl-int/lit8 v3, v3, 0x4

    move-wide/from16 v29, v1

    int-to-long v1, v3

    and-long/2addr v1, v4

    const/16 v3, 0x2a

    invoke-static {v0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI)I

    move-result v3

    move-wide/from16 v31, v6

    int-to-long v6, v3

    and-long/2addr v6, v4

    const/16 v3, 0x2e

    invoke-static {v0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode24([BI)I

    move-result v3

    shl-int/lit8 v3, v3, 0x4

    move-wide/from16 v33, v8

    int-to-long v8, v3

    and-long/2addr v8, v4

    const/16 v3, 0x31

    invoke-static {v0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI)I

    move-result v3

    move-wide/from16 v35, v10

    int-to-long v10, v3

    and-long v37, v10, v4

    const/16 v3, 0x35

    invoke-static {v0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode24([BI)I

    move-result v3

    shl-int/lit8 v3, v3, 0x4

    move-wide/from16 v39, v10

    int-to-long v10, v3

    and-long/2addr v10, v4

    const/16 v3, 0x38

    invoke-static {v0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode32([BI)I

    move-result v3

    move-wide/from16 v41, v10

    int-to-long v10, v3

    and-long v43, v10, v4

    const/16 v3, 0x3c

    invoke-static {v0, v3}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->decode24([BI)I

    move-result v3

    shl-int/lit8 v3, v3, 0x4

    move-wide/from16 v45, v10

    int-to-long v10, v3

    and-long v3, v10, v4

    const/16 v5, 0x3f

    aget-byte v0, v0, v5

    int-to-long v10, v0

    const-wide/16 v47, 0xff

    and-long v10, v10, v47

    const-wide/32 v47, -0x30a2c13

    mul-long v49, v10, v47

    sub-long v12, v12, v49

    const-wide/32 v49, 0x12631a6

    mul-long v51, v10, v49

    sub-long v14, v14, v51

    const-wide/32 v51, 0x79cd658

    mul-long v53, v10, v51

    sub-long v1, v1, v53

    const-wide/32 v53, -0x6215d1

    mul-long v55, v10, v53

    sub-long v6, v6, v55

    const-wide/16 v55, 0x14df

    mul-long v10, v10, v55

    sub-long/2addr v8, v10

    const/16 v0, 0x1c

    shr-long v10, v43, v0

    add-long/2addr v3, v10

    const-wide/32 v10, 0xfffffff

    and-long v43, v45, v10

    mul-long v45, v3, v47

    sub-long v35, v35, v45

    mul-long v45, v3, v49

    sub-long v12, v12, v45

    mul-long v45, v3, v51

    sub-long v14, v14, v45

    mul-long v45, v3, v53

    sub-long v1, v1, v45

    mul-long v3, v3, v55

    sub-long/2addr v6, v3

    mul-long v3, v43, v47

    sub-long v3, v33, v3

    mul-long v33, v43, v49

    sub-long v35, v35, v33

    mul-long v33, v43, v51

    sub-long v12, v12, v33

    mul-long v33, v43, v53

    sub-long v14, v14, v33

    mul-long v43, v43, v55

    sub-long v1, v1, v43

    const/16 v0, 0x1c

    shr-long v33, v37, v0

    add-long v33, v41, v33

    and-long v37, v39, v10

    mul-long v39, v33, v47

    sub-long v31, v31, v39

    mul-long v39, v33, v49

    sub-long v3, v3, v39

    mul-long v39, v33, v51

    sub-long v35, v35, v39

    mul-long v39, v33, v53

    sub-long v12, v12, v39

    mul-long v33, v33, v55

    sub-long v14, v14, v33

    mul-long v33, v37, v47

    sub-long v29, v29, v33

    mul-long v33, v37, v49

    sub-long v31, v31, v33

    mul-long v33, v37, v51

    sub-long v3, v3, v33

    mul-long v33, v37, v53

    sub-long v35, v35, v33

    mul-long v37, v37, v55

    sub-long v12, v12, v37

    const/16 v0, 0x1c

    shr-long v33, v6, v0

    add-long v8, v8, v33

    and-long v5, v6, v10

    mul-long v33, v8, v47

    sub-long v27, v27, v33

    mul-long v33, v8, v49

    sub-long v29, v29, v33

    mul-long v33, v8, v51

    sub-long v31, v31, v33

    mul-long v33, v8, v53

    sub-long v3, v3, v33

    mul-long v8, v8, v55

    sub-long v35, v35, v8

    const/16 v0, 0x1c

    shr-long v7, v1, v0

    add-long/2addr v5, v7

    and-long v0, v1, v10

    mul-long v7, v5, v47

    sub-long v7, v25, v7

    mul-long v25, v5, v49

    sub-long v27, v27, v25

    mul-long v25, v5, v51

    sub-long v29, v29, v25

    mul-long v25, v5, v53

    sub-long v31, v31, v25

    mul-long v5, v5, v55

    sub-long/2addr v3, v5

    const/16 v2, 0x1c

    shr-long v5, v14, v2

    add-long/2addr v0, v5

    and-long v5, v14, v10

    mul-long v14, v0, v47

    sub-long v14, v21, v14

    mul-long v21, v0, v49

    sub-long v7, v7, v21

    mul-long v21, v0, v51

    sub-long v27, v27, v21

    mul-long v21, v0, v53

    sub-long v29, v29, v21

    mul-long v0, v0, v55

    sub-long v31, v31, v0

    const/16 v0, 0x1c

    shr-long v1, v12, v0

    add-long/2addr v5, v1

    and-long v0, v12, v10

    mul-long v12, v5, v47

    sub-long v12, v19, v12

    mul-long v18, v5, v49

    sub-long v14, v14, v18

    mul-long v18, v5, v51

    sub-long v7, v7, v18

    mul-long v18, v5, v53

    sub-long v27, v27, v18

    mul-long v5, v5, v55

    sub-long v29, v29, v5

    const/16 v2, 0x1c

    shr-long v5, v3, v2

    add-long v35, v35, v5

    and-long/2addr v3, v10

    shr-long v5, v35, v2

    add-long/2addr v0, v5

    and-long v5, v35, v10

    const/16 v2, 0x1b

    ushr-long v18, v5, v2

    add-long v0, v0, v18

    mul-long v20, v0, v47

    sub-long v16, v16, v20

    mul-long v20, v0, v49

    sub-long v12, v12, v20

    mul-long v20, v0, v51

    sub-long v14, v14, v20

    mul-long v20, v0, v53

    sub-long v7, v7, v20

    mul-long v0, v0, v55

    sub-long v27, v27, v0

    const/16 v0, 0x1c

    shr-long v1, v16, v0

    add-long/2addr v12, v1

    and-long v1, v16, v10

    shr-long v16, v12, v0

    add-long v14, v14, v16

    and-long/2addr v12, v10

    shr-long v16, v14, v0

    add-long v7, v7, v16

    and-long/2addr v14, v10

    shr-long v16, v7, v0

    add-long v27, v27, v16

    and-long/2addr v7, v10

    shr-long v16, v27, v0

    add-long v29, v29, v16

    and-long v16, v27, v10

    shr-long v20, v29, v0

    add-long v31, v31, v20

    and-long v20, v29, v10

    shr-long v22, v31, v0

    add-long v3, v3, v22

    and-long v25, v31, v10

    shr-long v22, v3, v0

    add-long v5, v5, v22

    and-long/2addr v3, v10

    shr-long v27, v5, v0

    and-long/2addr v5, v10

    sub-long v27, v27, v18

    and-long v18, v27, v47

    add-long v1, v1, v18

    and-long v18, v27, v49

    add-long v12, v12, v18

    and-long v18, v27, v51

    add-long v14, v14, v18

    and-long v18, v27, v53

    add-long v7, v7, v18

    and-long v18, v27, v55

    add-long v16, v16, v18

    const/16 v0, 0x1c

    shr-long v18, v1, v0

    add-long v12, v12, v18

    and-long/2addr v1, v10

    shr-long v18, v12, v0

    add-long v14, v14, v18

    and-long/2addr v12, v10

    shr-long v18, v14, v0

    add-long v7, v7, v18

    and-long/2addr v14, v10

    shr-long v18, v7, v0

    add-long v16, v16, v18

    and-long/2addr v7, v10

    shr-long v18, v16, v0

    add-long v20, v20, v18

    and-long v16, v16, v10

    shr-long v18, v20, v0

    add-long v25, v25, v18

    and-long v18, v20, v10

    shr-long v20, v25, v0

    add-long v3, v3, v20

    and-long v20, v25, v10

    shr-long v22, v3, v0

    add-long v5, v5, v22

    and-long/2addr v3, v10

    const/16 v9, 0x20

    new-array v9, v9, [B

    shl-long v10, v12, v0

    or-long/2addr v1, v10

    const/4 v10, 0x0

    invoke-static {v1, v2, v9, v10}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->encode56(J[BI)V

    shl-long v1, v7, v0

    or-long/2addr v1, v14

    const/4 v7, 0x7

    invoke-static {v1, v2, v9, v7}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->encode56(J[BI)V

    shl-long v1, v18, v0

    or-long v1, v16, v1

    const/16 v7, 0xe

    invoke-static {v1, v2, v9, v7}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->encode56(J[BI)V

    shl-long v1, v3, v0

    or-long v1, v20, v1

    const/16 v3, 0x15

    invoke-static {v1, v2, v9, v3}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->encode56(J[BI)V

    long-to-int v1, v5

    invoke-static {v1, v9, v0}, Lorg/bouncycastle/math/ec/rfc8032/Codec;->encode32(I[BI)V

    return-object v9
.end method

.method static reduceBasisVar([I[I[I)Z
    .registers 29

    move-object/from16 v0, p0

    const/16 v1, 0x10

    new-array v2, v1, [I

    sget-object v3, Lorg/bouncycastle/math/ec/rfc8032/Scalar25519;->LSq:[I

    const/4 v4, 0x0

    invoke-static {v3, v4, v2, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-array v3, v1, [I

    invoke-static {v0, v3}, Lorg/bouncycastle/math/raw/Nat256;->square([I[I)V

    aget v5, v3, v4

    const/4 v6, 0x1

    add-int/2addr v5, v6

    aput v5, v3, v4

    new-array v5, v1, [I

    sget-object v7, Lorg/bouncycastle/math/ec/rfc8032/Scalar25519;->L:[I

    invoke-static {v7, v0, v5}, Lorg/bouncycastle/math/raw/Nat256;->mul([I[I[I)V

    new-array v1, v1, [I

    const/4 v13, 0x4

    new-array v8, v13, [I

    invoke-static {v7, v4, v8, v4, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-array v7, v13, [I

    new-array v9, v13, [I

    invoke-static {v0, v4, v9, v4, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-array v0, v13, [I

    aput v6, v0, v4

    const/16 v10, 0xf

    invoke-static {v10, v3}, Lorg/bouncycastle/math/ec/rfc8032/ScalarUtil;->getBitLengthPositive(I[I)I

    move-result v11

    const/16 v12, 0x3f8

    move-object/from16 v20, v7

    move-object/from16 v21, v8

    move-object v15, v9

    move v14, v10

    move v7, v12

    move v12, v11

    :goto_41
    const/16 v8, 0xfe

    if-le v12, v8, :cond_bc

    add-int/lit8 v22, v7, -0x1

    if-gez v22, :cond_4a

    return v4

    :cond_4a
    invoke-static {v14, v5}, Lorg/bouncycastle/math/ec/rfc8032/ScalarUtil;->getBitLength(I[I)I

    move-result v7

    sub-int/2addr v7, v12

    shr-int/lit8 v8, v7, 0x1f

    not-int v8, v8

    and-int v16, v7, v8

    aget v7, v5, v14

    if-gez v7, :cond_78

    move v7, v14

    move/from16 v8, v16

    move-object v9, v2

    move-object v10, v3

    move-object v11, v5

    move/from16 v23, v12

    move-object v12, v1

    invoke-static/range {v7 .. v12}, Lorg/bouncycastle/math/ec/rfc8032/ScalarUtil;->addShifted_NP(II[I[I[I[I)V

    const/4 v7, 0x3

    move v12, v14

    move v14, v7

    move-object v11, v15

    move/from16 v15, v16

    move-object/from16 v16, v21

    move-object/from16 v17, v20

    move-object/from16 v18, v11

    move-object/from16 v19, v0

    invoke-static/range {v14 .. v19}, Lorg/bouncycastle/math/ec/rfc8032/ScalarUtil;->addShifted_UV(II[I[I[I[I)V

    move-object v9, v11

    move v10, v12

    goto :goto_97

    :cond_78
    move/from16 v23, v12

    move v12, v14

    move-object v11, v15

    move v7, v12

    move/from16 v8, v16

    move-object v9, v2

    move-object v10, v3

    move-object v11, v5

    move-object v12, v1

    invoke-static/range {v7 .. v12}, Lorg/bouncycastle/math/ec/rfc8032/ScalarUtil;->subShifted_NP(II[I[I[I[I)V

    const/4 v7, 0x3

    move v10, v14

    move v14, v7

    move-object v9, v15

    move/from16 v15, v16

    move-object/from16 v16, v21

    move-object/from16 v17, v20

    move-object/from16 v18, v9

    move-object/from16 v19, v0

    invoke-static/range {v14 .. v19}, Lorg/bouncycastle/math/ec/rfc8032/ScalarUtil;->subShifted_UV(II[I[I[I[I)V

    :goto_97
    invoke-static {v10, v2, v3}, Lorg/bouncycastle/math/ec/rfc8032/ScalarUtil;->lessThan(I[I[I)Z

    move-result v7

    if-eqz v7, :cond_b5

    ushr-int/lit8 v7, v23, 0x5

    invoke-static {v7, v2}, Lorg/bouncycastle/math/ec/rfc8032/ScalarUtil;->getBitLengthPositive(I[I)I

    move-result v8

    move v14, v7

    move v12, v8

    move-object/from16 v15, v21

    move-object/from16 v21, v9

    move-object/from16 v24, v20

    move-object/from16 v20, v0

    move-object/from16 v0, v24

    move-object/from16 v25, v3

    move-object v3, v2

    move-object/from16 v2, v25

    goto :goto_b9

    :cond_b5
    move-object v15, v9

    move v14, v10

    move/from16 v12, v23

    :goto_b9
    move/from16 v7, v22

    goto :goto_41

    :cond_bc
    move-object/from16 v2, p1

    move-object v9, v15

    invoke-static {v9, v4, v2, v4, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object/from16 v1, p2

    invoke-static {v0, v4, v1, v4, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return v6
.end method

.method static toSignedDigits(I[I)V
    .registers 5

    const/4 p0, 0x0

    aget p0, p1, p0

    not-int p0, p0

    const/4 v0, 0x1

    and-int/2addr p0, v0

    sget-object v1, Lorg/bouncycastle/math/ec/rfc8032/Scalar25519;->L:[I

    const/16 v2, 0x8

    invoke-static {v2, p0, v1, p1}, Lorg/bouncycastle/math/raw/Nat;->caddTo(II[I[I)I

    invoke-static {v2, p1, v0}, Lorg/bouncycastle/math/raw/Nat;->shiftDownBit(I[II)I

    return-void
.end method
