###### Class org.bouncycastle.crypto.engines.SparkleEngine (org.bouncycastle.crypto.engines.SparkleEngine)
.class public Lorg/bouncycastle/crypto/engines/SparkleEngine;
.super Lorg/bouncycastle/crypto/engines/AEADBaseEngine;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;
    }
.end annotation


# static fields
.field private static final RCON:[I


# instance fields
.field private final CAP_MASK:I

.field private final KEY_WORDS:I

.field private final RATE_WORDS:I

.field private final SPARKLE_STEPS_BIG:I

.field private final SPARKLE_STEPS_SLIM:I

.field private final STATE_WORDS:I

.field private final TAG_WORDS:I

.field private final _A0:I

.field private final _A1:I

.field private final _M2:I

.field private final _M3:I

.field private encrypted:Z

.field private final k:[I

.field private final npub:[I

.field private final state:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_a

    sput-object v0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RCON:[I

    return-void

    :array_a
    .array-data 4
        -0x481eae9e
        -0x408ea780
        0x38b4da56
        0x324e7738
        -0x44ee7a15
        0x4f7c7b57
        -0x30405e38
        -0x3d4cd6c3
    .end array-data
.end method

.method public constructor <init>(Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;)V
    .registers 10

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;-><init>()V

    sget-object v0, Lorg/bouncycastle/crypto/engines/SparkleEngine$1;->$SwitchMap$org$bouncycastle$crypto$engines$SparkleEngine$SparkleParameters:[I

    invoke-virtual {p1}, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x7

    const/4 v1, 0x1

    const/4 v2, 0x3

    const/16 v3, 0x100

    const/16 v4, 0x80

    if-eq p1, v1, :cond_51

    const/16 v5, 0xb

    const/16 v6, 0x180

    const/4 v7, 0x2

    if-eq p1, v7, :cond_46

    if-eq p1, v2, :cond_38

    const/4 v0, 0x4

    if-ne p1, v0, :cond_30

    const/16 p1, 0x8

    iput p1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->SPARKLE_STEPS_SLIM:I

    const/16 p1, 0xc

    iput p1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->SPARKLE_STEPS_BIG:I

    const-string p1, "SCHWAEMM256-256"

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->algorithmName:Ljava/lang/String;

    const/16 p1, 0x200

    move v6, p1

    goto :goto_42

    :cond_30
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid definition of SCHWAEMM instance"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_38
    iput v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->SPARKLE_STEPS_SLIM:I

    iput v5, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->SPARKLE_STEPS_BIG:I

    const-string p1, "SCHWAEMM192-192"

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->algorithmName:Ljava/lang/String;

    const/16 v3, 0xc0

    :goto_42
    move p1, v3

    move v0, p1

    move v4, v0

    goto :goto_5f

    :cond_46
    iput v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->SPARKLE_STEPS_SLIM:I

    iput v5, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->SPARKLE_STEPS_BIG:I

    const-string p1, "SCHWAEMM256-128"

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->algorithmName:Ljava/lang/String;

    move p1, v3

    move v0, v4

    goto :goto_5e

    :cond_51
    iput v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->SPARKLE_STEPS_SLIM:I

    const/16 p1, 0xa

    iput p1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->SPARKLE_STEPS_BIG:I

    const-string p1, "SCHWAEMM128-128"

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->algorithmName:Ljava/lang/String;

    move v6, v3

    move p1, v4

    move v0, p1

    :goto_5e
    move v3, v0

    :goto_5f
    ushr-int/lit8 v5, v3, 0x5

    iput v5, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->KEY_WORDS:I

    ushr-int/2addr v3, v2

    iput v3, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->KEY_SIZE:I

    ushr-int/lit8 v3, v4, 0x5

    iput v3, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->TAG_WORDS:I

    ushr-int/lit8 v3, v4, 0x3

    iput v3, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->MAC_SIZE:I

    ushr-int/lit8 v3, v6, 0x5

    iput v3, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->STATE_WORDS:I

    ushr-int/lit8 v4, p1, 0x5

    iput v4, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RATE_WORDS:I

    ushr-int/2addr p1, v2

    iput p1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->IV_SIZE:I

    ushr-int/lit8 p1, v0, 0x6

    ushr-int/lit8 v0, v0, 0x5

    if-le v4, v0, :cond_81

    sub-int/2addr v0, v1

    goto :goto_82

    :cond_81
    const/4 v0, -0x1

    :goto_82
    iput v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->CAP_MASK:I

    shl-int p1, v1, p1

    shl-int/lit8 v0, p1, 0x18

    iput v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->_A0:I

    xor-int/lit8 v0, p1, 0x1

    shl-int/lit8 v0, v0, 0x18

    iput v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->_A1:I

    xor-int/lit8 v0, p1, 0x2

    shl-int/lit8 v0, v0, 0x18

    iput v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->_M2:I

    xor-int/2addr p1, v2

    shl-int/lit8 p1, p1, 0x18

    iput p1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->_M3:I

    new-array p1, v3, [I

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    new-array p1, v5, [I

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->k:[I

    new-array p1, v4, [I

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->npub:[I

    iget p1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->IV_SIZE:I

    iput p1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->BlockSize:I

    iput p1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->AADBufferSize:I

    sget-object p1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$ProcessingBufferType;->Buffered:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$ProcessingBufferType;

    sget-object v0, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperatorType;->Default:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperatorType;

    sget-object v1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperatorType;->Default:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperatorType;

    invoke-virtual {p0, p1, v0, v1}, Lorg/bouncycastle/crypto/engines/SparkleEngine;->setInnerMembers(Lorg/bouncycastle/crypto/engines/AEADBaseEngine$ProcessingBufferType;Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperatorType;Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperatorType;)V

    return-void
.end method

.method private static ELL(I)I
    .registers 3

    const/16 v0, 0x10

    invoke-static {p0, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v0

    const v1, 0xffff

    and-int/2addr p0, v1

    xor-int/2addr p0, v0

    return p0
.end method

.method private static sparkle_opt([II)V
    .registers 4

    array-length v0, p0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_1b

    const/16 v1, 0xc

    if-eq v0, v1, :cond_17

    const/16 v1, 0x10

    if-ne v0, v1, :cond_11

    invoke-static {p0, p1}, Lorg/bouncycastle/crypto/engines/SparkleEngine;->sparkle_opt16([II)V

    goto :goto_1e

    :cond_11
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    :cond_17
    invoke-static {p0, p1}, Lorg/bouncycastle/crypto/engines/SparkleEngine;->sparkle_opt12([II)V

    goto :goto_1e

    :cond_1b
    invoke-static {p0, p1}, Lorg/bouncycastle/crypto/engines/SparkleEngine;->sparkle_opt8([II)V

    :goto_1e
    return-void
.end method

.method public static sparkle_opt12(Lorg/bouncycastle/crypto/digests/SparkleDigest$Friend;[II)V
    .registers 3

    if-eqz p0, :cond_6

    invoke-static {p1, p2}, Lorg/bouncycastle/crypto/engines/SparkleEngine;->sparkle_opt12([II)V

    return-void

    :cond_6
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "This method is only for use by SparkleDigest"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static sparkle_opt12([II)V
    .registers 33

    const/4 v0, 0x0

    aget v1, p0, v0

    const/4 v2, 0x1

    aget v3, p0, v2

    const/4 v4, 0x2

    aget v5, p0, v4

    const/4 v6, 0x3

    aget v7, p0, v6

    const/4 v8, 0x4

    aget v9, p0, v8

    const/4 v10, 0x5

    aget v11, p0, v10

    const/4 v12, 0x6

    aget v13, p0, v12

    const/4 v14, 0x7

    aget v15, p0, v14

    const/16 v16, 0x8

    aget v17, p0, v16

    const/16 v18, 0x9

    aget v19, p0, v18

    const/16 v20, 0xa

    aget v21, p0, v20

    const/16 v22, 0xb

    aget v23, p0, v22

    move/from16 v10, p1

    move v8, v0

    move/from16 v14, v19

    move/from16 v12, v23

    :goto_2f
    if-ge v8, v10, :cond_1b0

    sget-object v24, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RCON:[I

    and-int/lit8 v25, v8, 0x7

    aget v25, v24, v25

    xor-int v3, v3, v25

    xor-int/2addr v7, v8

    aget v25, v24, v0

    const/16 v0, 0x1f

    invoke-static {v3, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v26

    add-int v1, v1, v26

    const/16 v6, 0x18

    invoke-static {v1, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v27

    xor-int v3, v3, v27

    xor-int v1, v1, v25

    const/16 v4, 0x11

    invoke-static {v3, v4}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v28

    add-int v1, v1, v28

    invoke-static {v1, v4}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v28

    xor-int v3, v3, v28

    xor-int v1, v1, v25

    add-int/2addr v1, v3

    invoke-static {v1, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v28

    xor-int v3, v3, v28

    xor-int v1, v1, v25

    invoke-static {v3, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v28

    add-int v1, v1, v28

    const/16 v4, 0x10

    invoke-static {v1, v4}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v29

    xor-int v3, v3, v29

    xor-int v1, v1, v25

    aget v25, v24, v2

    invoke-static {v7, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v29

    add-int v5, v5, v29

    invoke-static {v5, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v29

    xor-int v7, v7, v29

    xor-int v5, v5, v25

    const/16 v2, 0x11

    invoke-static {v7, v2}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v28

    add-int v5, v5, v28

    invoke-static {v5, v2}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v30

    xor-int v2, v7, v30

    xor-int v5, v5, v25

    add-int/2addr v5, v2

    invoke-static {v5, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v7

    xor-int/2addr v2, v7

    xor-int v5, v5, v25

    invoke-static {v2, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v7

    add-int/2addr v5, v7

    invoke-static {v5, v4}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v7

    xor-int/2addr v2, v7

    xor-int v5, v5, v25

    const/4 v7, 0x2

    aget v25, v24, v7

    invoke-static {v11, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v7

    add-int/2addr v9, v7

    invoke-static {v9, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v7

    xor-int/2addr v7, v11

    xor-int v9, v9, v25

    const/16 v11, 0x11

    invoke-static {v7, v11}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v28

    add-int v9, v9, v28

    invoke-static {v9, v11}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v30

    xor-int v7, v7, v30

    xor-int v9, v9, v25

    add-int/2addr v9, v7

    invoke-static {v9, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v11

    xor-int/2addr v7, v11

    xor-int v9, v9, v25

    invoke-static {v7, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v11

    add-int/2addr v9, v11

    invoke-static {v9, v4}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v11

    xor-int/2addr v7, v11

    xor-int v9, v9, v25

    const/4 v11, 0x3

    aget v25, v24, v11

    invoke-static {v15, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v11

    add-int/2addr v13, v11

    invoke-static {v13, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v11

    xor-int/2addr v11, v15

    xor-int v13, v13, v25

    const/16 v15, 0x11

    invoke-static {v11, v15}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v28

    add-int v13, v13, v28

    invoke-static {v13, v15}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v30

    xor-int v11, v11, v30

    xor-int v13, v13, v25

    add-int/2addr v13, v11

    invoke-static {v13, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v15

    xor-int/2addr v11, v15

    xor-int v13, v13, v25

    invoke-static {v11, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v15

    add-int/2addr v13, v15

    invoke-static {v13, v4}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v15

    xor-int/2addr v11, v15

    xor-int v13, v13, v25

    const/4 v15, 0x4

    aget v25, v24, v15

    invoke-static {v14, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v15

    add-int v15, v17, v15

    invoke-static {v15, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v17

    xor-int v14, v14, v17

    xor-int v15, v15, v25

    const/16 v4, 0x11

    invoke-static {v14, v4}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v17

    add-int v15, v15, v17

    invoke-static {v15, v4}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v17

    xor-int v4, v14, v17

    xor-int v14, v15, v25

    add-int/2addr v14, v4

    invoke-static {v14, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v15

    xor-int/2addr v4, v15

    xor-int v14, v14, v25

    invoke-static {v4, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v15

    add-int/2addr v14, v15

    const/16 v15, 0x10

    invoke-static {v14, v15}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v17

    xor-int v4, v4, v17

    xor-int v14, v14, v25

    const/4 v15, 0x5

    aget v17, v24, v15

    invoke-static {v12, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v15

    add-int v15, v21, v15

    invoke-static {v15, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    xor-int v12, v12, v21

    xor-int v15, v15, v17

    const/16 v6, 0x11

    invoke-static {v12, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    add-int v15, v15, v21

    invoke-static {v15, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v6

    xor-int/2addr v6, v12

    xor-int v12, v15, v17

    add-int/2addr v12, v6

    invoke-static {v12, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v0

    xor-int/2addr v0, v6

    xor-int v6, v12, v17

    const/16 v12, 0x18

    invoke-static {v0, v12}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v12

    add-int/2addr v6, v12

    const/16 v12, 0x10

    invoke-static {v6, v12}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v12

    xor-int/2addr v0, v12

    xor-int v6, v6, v17

    xor-int v12, v1, v5

    xor-int/2addr v12, v9

    invoke-static {v12}, Lorg/bouncycastle/crypto/engines/SparkleEngine;->ELL(I)I

    move-result v12

    xor-int v15, v3, v2

    xor-int/2addr v15, v7

    invoke-static {v15}, Lorg/bouncycastle/crypto/engines/SparkleEngine;->ELL(I)I

    move-result v15

    xor-int/2addr v13, v1

    xor-int/2addr v11, v3

    xor-int/2addr v14, v5

    xor-int/2addr v4, v2

    xor-int/2addr v6, v9

    xor-int/2addr v0, v7

    xor-int/2addr v14, v15

    xor-int/2addr v4, v12

    xor-int/2addr v6, v15

    xor-int/2addr v0, v12

    xor-int/2addr v13, v15

    xor-int/2addr v11, v12

    add-int/lit8 v8, v8, 0x1

    move v15, v3

    move v3, v4

    move/from16 v17, v5

    move v5, v6

    move v12, v7

    move/from16 v21, v9

    move v9, v13

    const/4 v4, 0x2

    const/4 v6, 0x3

    move v7, v0

    move v13, v1

    move v1, v14

    const/4 v0, 0x0

    move v14, v2

    const/4 v2, 0x1

    goto/16 :goto_2f

    :cond_1b0
    aput v1, p0, v0

    const/4 v0, 0x1

    aput v3, p0, v0

    const/4 v0, 0x2

    aput v5, p0, v0

    const/4 v0, 0x3

    aput v7, p0, v0

    const/4 v0, 0x4

    aput v9, p0, v0

    const/4 v0, 0x5

    aput v11, p0, v0

    const/4 v0, 0x6

    aput v13, p0, v0

    const/4 v0, 0x7

    aput v15, p0, v0

    aput v17, p0, v16

    aput v14, p0, v18

    aput v21, p0, v20

    aput v12, p0, v22

    return-void
.end method

.method public static sparkle_opt16(Lorg/bouncycastle/crypto/digests/SparkleDigest$Friend;[II)V
    .registers 3

    if-eqz p0, :cond_6

    invoke-static {p1, p2}, Lorg/bouncycastle/crypto/engines/SparkleEngine;->sparkle_opt16([II)V

    return-void

    :cond_6
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "This method is only for use by SparkleDigest"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static sparkle_opt16([II)V
    .registers 43

    const/4 v0, 0x0

    aget v1, p0, v0

    const/4 v2, 0x1

    aget v3, p0, v2

    const/4 v4, 0x2

    aget v5, p0, v4

    const/4 v6, 0x3

    aget v7, p0, v6

    const/4 v8, 0x4

    aget v9, p0, v8

    const/4 v10, 0x5

    aget v11, p0, v10

    const/4 v12, 0x6

    aget v13, p0, v12

    const/4 v14, 0x7

    aget v15, p0, v14

    const/16 v16, 0x8

    aget v17, p0, v16

    const/16 v18, 0x9

    aget v19, p0, v18

    const/16 v20, 0xa

    aget v21, p0, v20

    const/16 v22, 0xb

    aget v23, p0, v22

    const/16 v24, 0xc

    aget v25, p0, v24

    const/16 v26, 0xd

    aget v27, p0, v26

    const/16 v28, 0xe

    aget v29, p0, v28

    const/16 v30, 0xf

    aget v31, p0, v30

    move/from16 v10, p1

    move v8, v0

    move/from16 v14, v19

    move/from16 v12, v23

    move/from16 v32, v27

    move/from16 v33, v31

    :goto_43
    if-ge v8, v10, :cond_267

    sget-object v34, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RCON:[I

    and-int/lit8 v35, v8, 0x7

    aget v35, v34, v35

    xor-int v3, v3, v35

    xor-int/2addr v7, v8

    aget v35, v34, v0

    const/16 v0, 0x1f

    invoke-static {v3, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v36

    add-int v1, v1, v36

    const/16 v6, 0x18

    invoke-static {v1, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v37

    xor-int v3, v3, v37

    xor-int v1, v1, v35

    const/16 v4, 0x11

    invoke-static {v3, v4}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v38

    add-int v1, v1, v38

    invoke-static {v1, v4}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v38

    xor-int v3, v3, v38

    xor-int v1, v1, v35

    add-int/2addr v1, v3

    invoke-static {v1, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v38

    xor-int v3, v3, v38

    xor-int v1, v1, v35

    invoke-static {v3, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v38

    add-int v1, v1, v38

    const/16 v4, 0x10

    invoke-static {v1, v4}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v39

    xor-int v3, v3, v39

    xor-int v1, v1, v35

    aget v35, v34, v2

    invoke-static {v7, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v39

    add-int v5, v5, v39

    invoke-static {v5, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v39

    xor-int v7, v7, v39

    xor-int v5, v5, v35

    const/16 v2, 0x11

    invoke-static {v7, v2}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v38

    add-int v5, v5, v38

    invoke-static {v5, v2}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v40

    xor-int v2, v7, v40

    xor-int v5, v5, v35

    add-int/2addr v5, v2

    invoke-static {v5, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v7

    xor-int/2addr v2, v7

    xor-int v5, v5, v35

    invoke-static {v2, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v7

    add-int/2addr v5, v7

    invoke-static {v5, v4}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v7

    xor-int/2addr v2, v7

    xor-int v5, v5, v35

    const/4 v7, 0x2

    aget v35, v34, v7

    invoke-static {v11, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v7

    add-int/2addr v9, v7

    invoke-static {v9, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v7

    xor-int/2addr v7, v11

    xor-int v9, v9, v35

    const/16 v11, 0x11

    invoke-static {v7, v11}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v38

    add-int v9, v9, v38

    invoke-static {v9, v11}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v40

    xor-int v7, v7, v40

    xor-int v9, v9, v35

    add-int/2addr v9, v7

    invoke-static {v9, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v11

    xor-int/2addr v7, v11

    xor-int v9, v9, v35

    invoke-static {v7, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v11

    add-int/2addr v9, v11

    invoke-static {v9, v4}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v11

    xor-int/2addr v7, v11

    xor-int v9, v9, v35

    const/4 v11, 0x3

    aget v35, v34, v11

    invoke-static {v15, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v11

    add-int/2addr v13, v11

    invoke-static {v13, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v11

    xor-int/2addr v11, v15

    xor-int v13, v13, v35

    const/16 v15, 0x11

    invoke-static {v11, v15}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v38

    add-int v13, v13, v38

    invoke-static {v13, v15}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v40

    xor-int v11, v11, v40

    xor-int v13, v13, v35

    add-int/2addr v13, v11

    invoke-static {v13, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v15

    xor-int/2addr v11, v15

    xor-int v13, v13, v35

    invoke-static {v11, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v15

    add-int/2addr v13, v15

    invoke-static {v13, v4}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v15

    xor-int/2addr v11, v15

    xor-int v13, v13, v35

    const/4 v15, 0x4

    aget v35, v34, v15

    invoke-static {v14, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v15

    add-int v15, v17, v15

    invoke-static {v15, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v17

    xor-int v14, v14, v17

    xor-int v15, v15, v35

    const/16 v4, 0x11

    invoke-static {v14, v4}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v17

    add-int v15, v15, v17

    invoke-static {v15, v4}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v17

    xor-int v4, v14, v17

    xor-int v14, v15, v35

    add-int/2addr v14, v4

    invoke-static {v14, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v15

    xor-int/2addr v4, v15

    xor-int v14, v14, v35

    invoke-static {v4, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v15

    add-int/2addr v14, v15

    const/16 v15, 0x10

    invoke-static {v14, v15}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v17

    xor-int v4, v4, v17

    xor-int v14, v14, v35

    const/4 v15, 0x5

    aget v17, v34, v15

    invoke-static {v12, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v15

    add-int v15, v21, v15

    invoke-static {v15, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    xor-int v12, v12, v21

    xor-int v15, v15, v17

    const/16 v6, 0x11

    invoke-static {v12, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    add-int v15, v15, v21

    invoke-static {v15, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    xor-int v6, v12, v21

    xor-int v12, v15, v17

    add-int/2addr v12, v6

    invoke-static {v12, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v15

    xor-int/2addr v6, v15

    xor-int v12, v12, v17

    const/16 v15, 0x18

    invoke-static {v6, v15}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    add-int v12, v12, v21

    const/16 v15, 0x10

    invoke-static {v12, v15}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    xor-int v6, v6, v21

    xor-int v12, v12, v17

    const/4 v15, 0x6

    aget v17, v34, v15

    move/from16 v15, v32

    invoke-static {v15, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    add-int v0, v25, v21

    const/16 v10, 0x18

    invoke-static {v0, v10}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    xor-int v10, v15, v21

    xor-int v0, v0, v17

    const/16 v15, 0x11

    invoke-static {v10, v15}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    add-int v0, v0, v21

    invoke-static {v0, v15}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    xor-int v10, v10, v21

    xor-int v0, v0, v17

    add-int/2addr v0, v10

    const/16 v15, 0x1f

    invoke-static {v0, v15}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    xor-int v10, v10, v21

    xor-int v0, v0, v17

    const/16 v15, 0x18

    invoke-static {v10, v15}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    add-int v0, v0, v21

    const/16 v15, 0x10

    invoke-static {v0, v15}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    xor-int v10, v10, v21

    xor-int v0, v0, v17

    const/4 v15, 0x7

    aget v17, v34, v15

    move/from16 v32, v8

    move/from16 v15, v33

    const/16 v8, 0x1f

    invoke-static {v15, v8}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    add-int v8, v29, v21

    move/from16 v21, v10

    const/16 v10, 0x18

    invoke-static {v8, v10}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v29

    xor-int v10, v15, v29

    xor-int v8, v8, v17

    const/16 v15, 0x11

    invoke-static {v10, v15}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v29

    add-int v8, v8, v29

    invoke-static {v8, v15}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v15

    xor-int/2addr v10, v15

    xor-int v8, v8, v17

    add-int/2addr v8, v10

    const/16 v15, 0x1f

    invoke-static {v8, v15}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v15

    xor-int/2addr v10, v15

    xor-int v8, v8, v17

    const/16 v15, 0x18

    invoke-static {v10, v15}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v15

    add-int/2addr v8, v15

    const/16 v15, 0x10

    invoke-static {v8, v15}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v15

    xor-int/2addr v10, v15

    xor-int v8, v8, v17

    xor-int v15, v1, v5

    xor-int/2addr v15, v9

    xor-int/2addr v15, v13

    invoke-static {v15}, Lorg/bouncycastle/crypto/engines/SparkleEngine;->ELL(I)I

    move-result v15

    xor-int v17, v3, v2

    xor-int v17, v17, v7

    xor-int v17, v17, v11

    invoke-static/range {v17 .. v17}, Lorg/bouncycastle/crypto/engines/SparkleEngine;->ELL(I)I

    move-result v17

    xor-int/2addr v14, v1

    xor-int/2addr v4, v3

    xor-int/2addr v12, v5

    xor-int/2addr v6, v2

    xor-int/2addr v0, v9

    xor-int v21, v7, v21

    xor-int/2addr v8, v13

    xor-int/2addr v10, v11

    xor-int v12, v12, v17

    xor-int/2addr v6, v15

    xor-int v0, v0, v17

    xor-int v21, v21, v15

    xor-int v8, v8, v17

    xor-int/2addr v10, v15

    xor-int v14, v14, v17

    xor-int/2addr v15, v4

    add-int/lit8 v4, v32, 0x1

    move/from16 v17, v1

    move/from16 v32, v7

    move/from16 v25, v9

    move/from16 v33, v11

    move v1, v12

    move/from16 v29, v13

    move v13, v14

    move/from16 v7, v21

    move v12, v2

    move v14, v3

    move/from16 v21, v5

    move v3, v6

    move v9, v8

    move v11, v10

    const/4 v2, 0x1

    const/4 v6, 0x3

    move/from16 v10, p1

    move v5, v0

    move v8, v4

    const/4 v0, 0x0

    const/4 v4, 0x2

    goto/16 :goto_43

    :cond_267
    move v4, v0

    move/from16 v0, v32

    move/from16 v2, v33

    aput v1, p0, v4

    const/4 v1, 0x1

    aput v3, p0, v1

    const/4 v1, 0x2

    aput v5, p0, v1

    const/4 v1, 0x3

    aput v7, p0, v1

    const/4 v1, 0x4

    aput v9, p0, v1

    const/4 v1, 0x5

    aput v11, p0, v1

    const/4 v1, 0x6

    aput v13, p0, v1

    const/4 v1, 0x7

    aput v15, p0, v1

    aput v17, p0, v16

    aput v14, p0, v18

    aput v21, p0, v20

    aput v12, p0, v22

    aput v25, p0, v24

    aput v0, p0, v26

    aput v29, p0, v28

    aput v2, p0, v30

    return-void
.end method

.method static sparkle_opt8([II)V
    .registers 24

    const/4 v0, 0x0

    aget v1, p0, v0

    const/4 v2, 0x1

    aget v3, p0, v2

    const/4 v4, 0x2

    aget v5, p0, v4

    const/4 v6, 0x3

    aget v7, p0, v6

    const/4 v8, 0x4

    aget v9, p0, v8

    const/4 v10, 0x5

    aget v11, p0, v10

    const/4 v12, 0x6

    aget v13, p0, v12

    const/4 v14, 0x7

    aget v15, p0, v14

    move/from16 v14, p1

    move v12, v0

    :goto_1b
    if-ge v12, v14, :cond_124

    sget-object v16, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RCON:[I

    and-int/lit8 v17, v12, 0x7

    aget v17, v16, v17

    xor-int v3, v3, v17

    xor-int/2addr v7, v12

    aget v17, v16, v0

    const/16 v10, 0x1f

    invoke-static {v3, v10}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v18

    add-int v1, v1, v18

    const/16 v8, 0x18

    invoke-static {v1, v8}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v19

    xor-int v3, v3, v19

    xor-int v1, v1, v17

    const/16 v0, 0x11

    invoke-static {v3, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v20

    add-int v1, v1, v20

    invoke-static {v1, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v20

    xor-int v3, v3, v20

    xor-int v1, v1, v17

    add-int/2addr v1, v3

    invoke-static {v1, v10}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v20

    xor-int v3, v3, v20

    xor-int v1, v1, v17

    invoke-static {v3, v8}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v20

    add-int v1, v1, v20

    const/16 v6, 0x10

    invoke-static {v1, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    xor-int v3, v3, v21

    xor-int v1, v1, v17

    aget v17, v16, v2

    invoke-static {v7, v10}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    add-int v5, v5, v21

    invoke-static {v5, v8}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    xor-int v7, v7, v21

    xor-int v5, v5, v17

    invoke-static {v7, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    add-int v5, v5, v21

    invoke-static {v5, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    xor-int v7, v7, v21

    xor-int v5, v5, v17

    add-int/2addr v5, v7

    invoke-static {v5, v10}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    xor-int v7, v7, v21

    xor-int v5, v5, v17

    invoke-static {v7, v8}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    add-int v5, v5, v21

    invoke-static {v5, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    xor-int v7, v7, v21

    xor-int v5, v5, v17

    aget v17, v16, v4

    invoke-static {v11, v10}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    add-int v9, v9, v21

    invoke-static {v9, v8}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    xor-int v11, v11, v21

    xor-int v9, v9, v17

    invoke-static {v11, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    add-int v9, v9, v21

    invoke-static {v9, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    xor-int v11, v11, v21

    xor-int v9, v9, v17

    add-int/2addr v9, v11

    invoke-static {v9, v10}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    xor-int v11, v11, v21

    xor-int v9, v9, v17

    invoke-static {v11, v8}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    add-int v9, v9, v21

    invoke-static {v9, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v21

    xor-int v11, v11, v21

    xor-int v9, v9, v17

    const/16 v17, 0x3

    aget v16, v16, v17

    invoke-static {v15, v10}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v17

    add-int v13, v13, v17

    invoke-static {v13, v8}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v17

    xor-int v15, v15, v17

    xor-int v13, v13, v16

    invoke-static {v15, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v17

    add-int v13, v13, v17

    invoke-static {v13, v0}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v0

    xor-int/2addr v0, v15

    xor-int v13, v13, v16

    add-int/2addr v13, v0

    invoke-static {v13, v10}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v10

    xor-int/2addr v0, v10

    xor-int v10, v13, v16

    invoke-static {v0, v8}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v8

    add-int/2addr v10, v8

    invoke-static {v10, v6}, Lorg/bouncycastle/util/Integers;->rotateRight(II)I

    move-result v6

    xor-int/2addr v0, v6

    xor-int v6, v10, v16

    xor-int v8, v1, v5

    invoke-static {v8}, Lorg/bouncycastle/crypto/engines/SparkleEngine;->ELL(I)I

    move-result v8

    xor-int v10, v3, v7

    invoke-static {v10}, Lorg/bouncycastle/crypto/engines/SparkleEngine;->ELL(I)I

    move-result v10

    xor-int/2addr v9, v1

    xor-int/2addr v11, v3

    xor-int/2addr v6, v5

    xor-int/2addr v0, v7

    xor-int/2addr v6, v10

    xor-int/2addr v0, v8

    xor-int/2addr v9, v10

    xor-int/2addr v8, v11

    add-int/lit8 v12, v12, 0x1

    move v11, v3

    move v13, v5

    move v15, v7

    move v7, v8

    move v5, v9

    const/4 v8, 0x4

    const/4 v10, 0x5

    move v3, v0

    move v9, v1

    move v1, v6

    const/4 v0, 0x0

    const/4 v6, 0x3

    goto/16 :goto_1b

    :cond_124
    aput v1, p0, v0

    aput v3, p0, v2

    aput v5, p0, v4

    const/4 v0, 0x3

    aput v7, p0, v0

    const/4 v0, 0x4

    aput v9, p0, v0

    const/4 v0, 0x5

    aput v11, p0, v0

    const/4 v0, 0x6

    aput v13, p0, v0

    const/4 v0, 0x7

    aput v15, p0, v0

    return-void
.end method


# virtual methods
.method public bridge synthetic doFinal([BI)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Lorg/bouncycastle/crypto/InvalidCipherTextException;
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->doFinal([BI)I

    move-result p0

    return p0
.end method

.method protected finishAAD(Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;Z)V
    .registers 3

    invoke-virtual {p0, p1}, Lorg/bouncycastle/crypto/engines/SparkleEngine;->finishAAD2(Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;)V

    return-void
.end method

.method public bridge synthetic getAlgorithmName()Ljava/lang/String;
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->getAlgorithmName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getIVBytesSize()I
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->getIVBytesSize()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getKeyBytesSize()I
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->getKeyBytesSize()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getMac()[B
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->getMac()[B

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getOutputSize(I)I
    .registers 2

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->getOutputSize(I)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getUpdateOutputSize(I)I
    .registers 2

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->getUpdateOutputSize(I)I

    move-result p0

    return p0
.end method

.method public bridge synthetic init(ZLorg/bouncycastle/crypto/CipherParameters;)V
    .registers 3

    invoke-super {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->init(ZLorg/bouncycastle/crypto/CipherParameters;)V

    return-void
.end method

.method protected init([B[B)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->k:[I

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI[I)V

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->npub:[I

    invoke-static {p2, v1, p0}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI[I)V

    return-void
.end method

.method public bridge synthetic processAADByte(B)V
    .registers 2

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->processAADByte(B)V

    return-void
.end method

.method public bridge synthetic processAADBytes([BII)V
    .registers 4

    invoke-super {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->processAADBytes([BII)V

    return-void
.end method

.method protected processBufferAAD([BI)V
    .registers 12

    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RATE_WORDS:I

    div-int/lit8 v2, v1, 0x2

    if-ge v0, v2, :cond_38

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v0

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    aget v3, v2, v0

    aget v2, v2, v1

    mul-int/lit8 v4, v0, 0x4

    add-int/2addr v4, p2

    invoke-static {p1, v4}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v4

    mul-int/lit8 v5, v1, 0x4

    add-int/2addr v5, p2

    invoke-static {p1, v5}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v5

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    xor-int/2addr v4, v2

    iget v7, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RATE_WORDS:I

    add-int v8, v7, v0

    aget v8, v6, v8

    xor-int/2addr v4, v8

    aput v4, v6, v0

    xor-int/2addr v2, v3

    xor-int/2addr v2, v5

    iget v3, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->CAP_MASK:I

    and-int/2addr v3, v1

    add-int/2addr v7, v3

    aget v3, v6, v7

    xor-int/2addr v2, v3

    aput v2, v6, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_38
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    iget p0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->SPARKLE_STEPS_SLIM:I

    invoke-static {p1, p0}, Lorg/bouncycastle/crypto/engines/SparkleEngine;->sparkle_opt([II)V

    return-void
.end method

.method protected processBufferDecrypt([BI[BI)V
    .registers 20

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    const/4 v3, 0x0

    :goto_6
    iget v4, v0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RATE_WORDS:I

    div-int/lit8 v5, v4, 0x2

    if-ge v3, v5, :cond_4f

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v3

    iget-object v5, v0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    aget v6, v5, v3

    aget v5, v5, v4

    mul-int/lit8 v7, v3, 0x4

    add-int v8, p2, v7

    invoke-static {v1, v8}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v8

    mul-int/lit8 v9, v4, 0x4

    add-int v10, p2, v9

    invoke-static {v1, v10}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v10

    iget-object v11, v0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    xor-int v12, v6, v5

    xor-int/2addr v12, v8

    iget v13, v0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RATE_WORDS:I

    add-int v14, v13, v3

    aget v14, v11, v14

    xor-int/2addr v12, v14

    aput v12, v11, v3

    xor-int v12, v6, v10

    iget v14, v0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->CAP_MASK:I

    and-int/2addr v14, v4

    add-int/2addr v13, v14

    aget v13, v11, v13

    xor-int/2addr v12, v13

    aput v12, v11, v4

    xor-int v4, v8, v6

    add-int v6, p4, v7

    invoke-static {v4, v2, v6}, Lorg/bouncycastle/util/Pack;->intToLittleEndian(I[BI)V

    xor-int v4, v10, v5

    add-int v5, p4, v9

    invoke-static {v4, v2, v5}, Lorg/bouncycastle/util/Pack;->intToLittleEndian(I[BI)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_4f
    iget-object v1, v0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    iget v2, v0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->SPARKLE_STEPS_SLIM:I

    invoke-static {v1, v2}, Lorg/bouncycastle/crypto/engines/SparkleEngine;->sparkle_opt([II)V

    const/4 v1, 0x1

    iput-boolean v1, v0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->encrypted:Z

    return-void
.end method

.method protected processBufferEncrypt([BI[BI)V
    .registers 20

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    const/4 v3, 0x0

    :goto_6
    iget v4, v0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RATE_WORDS:I

    div-int/lit8 v5, v4, 0x2

    if-ge v3, v5, :cond_4f

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v3

    iget-object v5, v0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    aget v6, v5, v3

    aget v5, v5, v4

    mul-int/lit8 v7, v3, 0x4

    add-int v8, p2, v7

    invoke-static {v1, v8}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v8

    mul-int/lit8 v9, v4, 0x4

    add-int v10, p2, v9

    invoke-static {v1, v10}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v10

    iget-object v11, v0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    xor-int v12, v5, v8

    iget v13, v0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RATE_WORDS:I

    add-int v14, v13, v3

    aget v14, v11, v14

    xor-int/2addr v12, v14

    aput v12, v11, v3

    xor-int v12, v6, v5

    xor-int/2addr v12, v10

    iget v14, v0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->CAP_MASK:I

    and-int/2addr v14, v4

    add-int/2addr v13, v14

    aget v13, v11, v13

    xor-int/2addr v12, v13

    aput v12, v11, v4

    xor-int v4, v8, v6

    add-int v6, p4, v7

    invoke-static {v4, v2, v6}, Lorg/bouncycastle/util/Pack;->intToLittleEndian(I[BI)V

    xor-int v4, v10, v5

    add-int v5, p4, v9

    invoke-static {v4, v2, v5}, Lorg/bouncycastle/util/Pack;->intToLittleEndian(I[BI)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_4f
    iget-object v1, v0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    iget v2, v0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->SPARKLE_STEPS_SLIM:I

    invoke-static {v1, v2}, Lorg/bouncycastle/crypto/engines/SparkleEngine;->sparkle_opt([II)V

    const/4 v1, 0x1

    iput-boolean v1, v0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->encrypted:Z

    return-void
.end method

.method public bridge synthetic processByte(B[BI)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/bouncycastle/crypto/DataLengthException;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->processByte(B[BI)I

    move-result p0

    return p0
.end method

.method public bridge synthetic processBytes([BII[BI)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/bouncycastle/crypto/DataLengthException;
        }
    .end annotation

    invoke-super/range {p0 .. p5}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->processBytes([BII[BI)I

    move-result p0

    return p0
.end method

.method protected processFinalAAD()V
    .registers 10

    iget v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->m_aadPos:I

    iget v1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->BlockSize:I

    const/4 v2, 0x0

    if-ge v0, v1, :cond_2a

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    iget v1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->STATE_WORDS:I

    add-int/lit8 v1, v1, -0x1

    aget v3, v0, v1

    iget v4, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->_A0:I

    xor-int/2addr v3, v4

    aput v3, v0, v1

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->m_aad:[B

    iget v1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->m_aadPos:I

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->m_aadPos:I

    const/16 v3, -0x80

    aput-byte v3, v0, v1

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->m_aad:[B

    iget v1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->m_aadPos:I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->BlockSize:I

    invoke-static {v0, v1, v3, v2}, Lorg/bouncycastle/util/Arrays;->fill([BIIB)V

    goto :goto_37

    :cond_2a
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    iget v1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->STATE_WORDS:I

    add-int/lit8 v1, v1, -0x1

    aget v3, v0, v1

    iget v4, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->_A1:I

    xor-int/2addr v3, v4

    aput v3, v0, v1

    :goto_37
    iget v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RATE_WORDS:I

    div-int/lit8 v1, v0, 0x2

    if-ge v2, v1, :cond_70

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v2

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    aget v3, v1, v2

    aget v1, v1, v0

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->m_aad:[B

    mul-int/lit8 v5, v2, 0x4

    invoke-static {v4, v5}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v4

    iget-object v5, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->m_aad:[B

    mul-int/lit8 v6, v0, 0x4

    invoke-static {v5, v6}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v5

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    xor-int/2addr v4, v1

    iget v7, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RATE_WORDS:I

    add-int v8, v7, v2

    aget v8, v6, v8

    xor-int/2addr v4, v8

    aput v4, v6, v2

    xor-int/2addr v1, v3

    xor-int/2addr v1, v5

    iget v3, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->CAP_MASK:I

    and-int/2addr v3, v0

    add-int/2addr v7, v3

    aget v3, v6, v7

    xor-int/2addr v1, v3

    aput v1, v6, v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_37

    :cond_70
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    iget p0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->SPARKLE_STEPS_BIG:I

    invoke-static {v0, p0}, Lorg/bouncycastle/crypto/engines/SparkleEngine;->sparkle_opt([II)V

    return-void
.end method

.method protected processFinalBlock([BI)V
    .registers 13

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->encrypted:Z

    const/4 v1, 0x0

    if-nez v0, :cond_9

    iget v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->m_bufPos:I

    if-lez v0, :cond_fa

    :cond_9
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    iget v2, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->STATE_WORDS:I

    add-int/lit8 v2, v2, -0x1

    aget v3, v0, v2

    iget v4, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->m_bufPos:I

    iget v5, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->IV_SIZE:I

    if-ge v4, v5, :cond_1a

    iget v4, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->_M2:I

    goto :goto_1c

    :cond_1a
    iget v4, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->_M3:I

    :goto_1c
    xor-int/2addr v3, v4

    aput v3, v0, v2

    iget v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RATE_WORDS:I

    new-array v0, v0, [I

    move v2, v1

    :goto_24
    iget v3, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->m_bufPos:I

    if-ge v2, v3, :cond_3d

    ushr-int/lit8 v3, v2, 0x2

    aget v4, v0, v3

    iget-object v5, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->m_buf:[B

    aget-byte v5, v5, v2

    and-int/lit16 v5, v5, 0xff

    and-int/lit8 v6, v2, 0x3

    shl-int/lit8 v6, v6, 0x3

    shl-int/2addr v5, v6

    or-int/2addr v4, v5

    aput v4, v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_24

    :cond_3d
    iget v2, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->m_bufPos:I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->IV_SIZE:I

    if-ge v2, v3, :cond_82

    iget-boolean v2, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->forEncryption:Z

    if-nez v2, :cond_6f

    iget v2, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->m_bufPos:I

    and-int/lit8 v2, v2, 0x3

    shl-int/lit8 v2, v2, 0x3

    iget v3, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->m_bufPos:I

    ushr-int/lit8 v3, v3, 0x2

    aget v4, v0, v3

    iget-object v5, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    iget v6, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->m_bufPos:I

    ushr-int/lit8 v6, v6, 0x2

    aget v5, v5, v6

    ushr-int/2addr v5, v2

    shl-int v2, v5, v2

    or-int/2addr v2, v4

    aput v2, v0, v3

    iget v2, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->m_bufPos:I

    ushr-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, 0x1

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    iget v4, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RATE_WORDS:I

    sub-int/2addr v4, v2

    invoke-static {v3, v2, v0, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_6f
    iget v2, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->m_bufPos:I

    ushr-int/lit8 v2, v2, 0x2

    aget v3, v0, v2

    iget v4, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->m_bufPos:I

    and-int/lit8 v4, v4, 0x3

    shl-int/lit8 v4, v4, 0x3

    const/16 v5, 0x80

    shl-int v4, v5, v4

    xor-int/2addr v3, v4

    aput v3, v0, v2

    :cond_82
    move v2, v1

    :goto_83
    iget v3, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RATE_WORDS:I

    div-int/lit8 v4, v3, 0x2

    if-ge v2, v4, :cond_dc

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v2

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    aget v5, v4, v2

    aget v4, v4, v3

    iget-boolean v6, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->forEncryption:Z

    if-eqz v6, :cond_b3

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    aget v7, v0, v2

    xor-int/2addr v7, v4

    iget v8, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RATE_WORDS:I

    add-int v9, v8, v2

    aget v9, v6, v9

    xor-int/2addr v7, v9

    aput v7, v6, v2

    xor-int v7, v5, v4

    aget v9, v0, v3

    xor-int/2addr v7, v9

    iget v9, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->CAP_MASK:I

    and-int/2addr v9, v3

    add-int/2addr v8, v9

    aget v8, v6, v8

    xor-int/2addr v7, v8

    aput v7, v6, v3

    goto :goto_cf

    :cond_b3
    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    xor-int v7, v5, v4

    aget v8, v0, v2

    xor-int/2addr v7, v8

    iget v8, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RATE_WORDS:I

    add-int v9, v8, v2

    aget v9, v6, v9

    xor-int/2addr v7, v9

    aput v7, v6, v2

    aget v7, v0, v3

    xor-int/2addr v7, v5

    iget v9, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->CAP_MASK:I

    and-int/2addr v9, v3

    add-int/2addr v8, v9

    aget v8, v6, v8

    xor-int/2addr v7, v8

    aput v7, v6, v3

    :goto_cf
    aget v6, v0, v2

    xor-int/2addr v5, v6

    aput v5, v0, v2

    aget v5, v0, v3

    xor-int/2addr v4, v5

    aput v4, v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_83

    :cond_dc
    move v2, v1

    :goto_dd
    iget v3, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->m_bufPos:I

    if-ge v2, v3, :cond_f3

    add-int/lit8 v3, p2, 0x1

    ushr-int/lit8 v4, v2, 0x2

    aget v4, v0, v4

    and-int/lit8 v5, v2, 0x3

    shl-int/lit8 v5, v5, 0x3

    ushr-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, p1, p2

    add-int/lit8 v2, v2, 0x1

    move p2, v3

    goto :goto_dd

    :cond_f3
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    iget p2, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->SPARKLE_STEPS_BIG:I

    invoke-static {p1, p2}, Lorg/bouncycastle/crypto/engines/SparkleEngine;->sparkle_opt([II)V

    :cond_fa
    move p1, v1

    :goto_fb
    iget p2, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->KEY_WORDS:I

    if-ge p1, p2, :cond_110

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    iget v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RATE_WORDS:I

    add-int/2addr v0, p1

    aget v2, p2, v0

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->k:[I

    aget v3, v3, p1

    xor-int/2addr v2, v3

    aput v2, p2, v0

    add-int/lit8 p1, p1, 0x1

    goto :goto_fb

    :cond_110
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    iget p2, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RATE_WORDS:I

    iget v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->TAG_WORDS:I

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->mac:[B

    invoke-static {p1, p2, v0, p0, v1}, Lorg/bouncycastle/util/Pack;->intToLittleEndian([III[BI)V

    return-void
.end method

.method public bridge synthetic reset()V
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->reset()V

    return-void
.end method

.method protected reset(Z)V
    .registers 7

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->encrypted:Z

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->npub:[I

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RATE_WORDS:I

    invoke-static {v1, v0, v2, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->k:[I

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->RATE_WORDS:I

    iget v4, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->KEY_WORDS:I

    invoke-static {v1, v0, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->state:[I

    iget v1, p0, Lorg/bouncycastle/crypto/engines/SparkleEngine;->SPARKLE_STEPS_BIG:I

    invoke-static {v0, v1}, Lorg/bouncycastle/crypto/engines/SparkleEngine;->sparkle_opt([II)V

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->reset(Z)V

    return-void
.end method

###### Class org.bouncycastle.crypto.engines.SparkleEngine.AnonymousClass1 (org.bouncycastle.crypto.engines.SparkleEngine$1)
.class synthetic Lorg/bouncycastle/crypto/engines/SparkleEngine$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/SparkleEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$org$bouncycastle$crypto$engines$SparkleEngine$SparkleParameters:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;->values()[Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lorg/bouncycastle/crypto/engines/SparkleEngine$1;->$SwitchMap$org$bouncycastle$crypto$engines$SparkleEngine$SparkleParameters:[I

    :try_start_9
    sget-object v1, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;->SCHWAEMM128_128:Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lorg/bouncycastle/crypto/engines/SparkleEngine$1;->$SwitchMap$org$bouncycastle$crypto$engines$SparkleEngine$SparkleParameters:[I

    sget-object v1, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;->SCHWAEMM256_128:Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lorg/bouncycastle/crypto/engines/SparkleEngine$1;->$SwitchMap$org$bouncycastle$crypto$engines$SparkleEngine$SparkleParameters:[I

    sget-object v1, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;->SCHWAEMM192_192:Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lorg/bouncycastle/crypto/engines/SparkleEngine$1;->$SwitchMap$org$bouncycastle$crypto$engines$SparkleEngine$SparkleParameters:[I

    sget-object v1, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;->SCHWAEMM256_256:Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    return-void
.end method

###### Class org.bouncycastle.crypto.engines.SparkleEngine.SparkleParameters (org.bouncycastle.crypto.engines.SparkleEngine$SparkleParameters)
.class public final enum Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/SparkleEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SparkleParameters"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

.field public static final enum SCHWAEMM128_128:Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

.field public static final enum SCHWAEMM192_192:Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

.field public static final enum SCHWAEMM256_128:Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

.field public static final enum SCHWAEMM256_256:Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

    const-string v1, "SCHWAEMM128_128"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;->SCHWAEMM128_128:Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

    new-instance v1, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

    const-string v2, "SCHWAEMM256_128"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;->SCHWAEMM256_128:Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

    new-instance v2, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

    const-string v3, "SCHWAEMM192_192"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;->SCHWAEMM192_192:Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

    new-instance v3, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

    const-string v4, "SCHWAEMM256_256"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;->SCHWAEMM256_256:Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

    filled-new-array {v0, v1, v2, v3}, [Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

    move-result-object v0

    sput-object v0, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;->$VALUES:[Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;
    .registers 2

    const-class v0, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

    return-object p0
.end method

.method public static values()[Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;
    .registers 1

    sget-object v0, Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;->$VALUES:[Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

    invoke-virtual {v0}, [Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/bouncycastle/crypto/engines/SparkleEngine$SparkleParameters;

    return-object v0
.end method
