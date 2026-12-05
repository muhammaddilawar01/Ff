###### Class org.bouncycastle.crypto.engines.ISAACEngine (org.bouncycastle.crypto.engines.ISAACEngine)
.class public Lorg/bouncycastle/crypto/engines/ISAACEngine;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/StreamCipher;


# instance fields
.field private a:I

.field private b:I

.field private c:I

.field private engineState:[I

.field private index:I

.field private initialised:Z

.field private keyStream:[B

.field private results:[I

.field private final sizeL:I

.field private final stateArraySize:I

.field private workingKey:[B


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x8

    iput v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->sizeL:I

    const/16 v0, 0x100

    iput v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->stateArraySize:I

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->engineState:[I

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->results:[I

    const/4 v1, 0x0

    iput v1, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->a:I

    iput v1, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->b:I

    iput v1, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->c:I

    iput v1, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->index:I

    const/16 v2, 0x400

    new-array v2, v2, [B

    iput-object v2, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->keyStream:[B

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->workingKey:[B

    iput-boolean v1, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->initialised:Z

    return-void
.end method

.method private isaac()V
    .registers 7

    iget v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->b:I

    iget v1, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->c:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->c:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->b:I

    const/4 v0, 0x0

    :goto_c
    const/16 v1, 0x100

    if-ge v0, v1, :cond_5e

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->engineState:[I

    aget v3, v1, v0

    and-int/lit8 v4, v0, 0x3

    if-eqz v4, :cond_30

    if-eq v4, v2, :cond_2b

    const/4 v5, 0x2

    if-eq v4, v5, :cond_26

    const/4 v5, 0x3

    if-eq v4, v5, :cond_21

    goto :goto_37

    :cond_21
    iget v4, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->a:I

    ushr-int/lit8 v5, v4, 0x10

    goto :goto_34

    :cond_26
    iget v4, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->a:I

    shl-int/lit8 v5, v4, 0x2

    goto :goto_34

    :cond_2b
    iget v4, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->a:I

    ushr-int/lit8 v5, v4, 0x6

    goto :goto_34

    :cond_30
    iget v4, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->a:I

    shl-int/lit8 v5, v4, 0xd

    :goto_34
    xor-int/2addr v4, v5

    iput v4, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->a:I

    :goto_37
    iget v4, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->a:I

    add-int/lit16 v5, v0, 0x80

    and-int/lit16 v5, v5, 0xff

    aget v5, v1, v5

    add-int/2addr v4, v5

    iput v4, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->a:I

    ushr-int/lit8 v5, v3, 0x2

    and-int/lit16 v5, v5, 0xff

    aget v5, v1, v5

    add-int/2addr v5, v4

    iget v4, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->b:I

    add-int/2addr v5, v4

    aput v5, v1, v0

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->results:[I

    ushr-int/lit8 v5, v5, 0xa

    and-int/lit16 v5, v5, 0xff

    aget v1, v1, v5

    add-int/2addr v1, v3

    iput v1, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->b:I

    aput v1, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_5e
    return-void
.end method

.method private mix([I)V
    .registers 14

    const/4 p0, 0x0

    aget v0, p1, p0

    const/4 v1, 0x1

    aget v2, p1, v1

    shl-int/lit8 v3, v2, 0xb

    xor-int/2addr v0, v3

    aput v0, p1, p0

    const/4 v3, 0x3

    aget v4, p1, v3

    add-int/2addr v4, v0

    aput v4, p1, v3

    const/4 v5, 0x2

    aget v6, p1, v5

    add-int/2addr v2, v6

    aput v2, p1, v1

    ushr-int/lit8 v7, v6, 0x2

    xor-int/2addr v2, v7

    aput v2, p1, v1

    const/4 v7, 0x4

    aget v8, p1, v7

    add-int/2addr v8, v2

    aput v8, p1, v7

    add-int/2addr v6, v4

    aput v6, p1, v5

    shl-int/lit8 v9, v4, 0x8

    xor-int/2addr v6, v9

    aput v6, p1, v5

    const/4 v9, 0x5

    aget v10, p1, v9

    add-int/2addr v10, v6

    aput v10, p1, v9

    add-int/2addr v4, v8

    aput v4, p1, v3

    ushr-int/lit8 v11, v8, 0x10

    xor-int/2addr v4, v11

    aput v4, p1, v3

    const/4 v3, 0x6

    aget v11, p1, v3

    add-int/2addr v11, v4

    aput v11, p1, v3

    add-int/2addr v8, v10

    aput v8, p1, v7

    shl-int/lit8 v4, v10, 0xa

    xor-int/2addr v4, v8

    aput v4, p1, v7

    const/4 v7, 0x7

    aget v8, p1, v7

    add-int/2addr v8, v4

    aput v8, p1, v7

    add-int/2addr v10, v11

    aput v10, p1, v9

    ushr-int/lit8 v4, v11, 0x4

    xor-int/2addr v4, v10

    aput v4, p1, v9

    add-int/2addr v0, v4

    aput v0, p1, p0

    add-int/2addr v11, v8

    aput v11, p1, v3

    shl-int/lit8 v4, v8, 0x8

    xor-int/2addr v4, v11

    aput v4, p1, v3

    add-int/2addr v2, v4

    aput v2, p1, v1

    add-int/2addr v8, v0

    aput v8, p1, v7

    ushr-int/lit8 v1, v0, 0x9

    xor-int/2addr v1, v8

    aput v1, p1, v7

    add-int/2addr v6, v1

    aput v6, p1, v5

    add-int/2addr v0, v2

    aput v0, p1, p0

    return-void
.end method

.method private setKey([B)V
    .registers 12

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->workingKey:[B

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->engineState:[I

    const/16 v1, 0x100

    if-nez v0, :cond_c

    new-array v0, v1, [I

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->engineState:[I

    :cond_c
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->results:[I

    if-nez v0, :cond_14

    new-array v0, v1, [I

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->results:[I

    :cond_14
    const/4 v0, 0x0

    move v2, v0

    :goto_16
    if-ge v2, v1, :cond_23

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->engineState:[I

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->results:[I

    aput v0, v4, v2

    aput v0, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_23
    iput v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->c:I

    iput v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->b:I

    iput v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->a:I

    iput v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->index:I

    array-length v2, p1

    array-length v3, p1

    and-int/lit8 v3, v3, 0x3

    add-int/2addr v2, v3

    new-array v3, v2, [B

    array-length v4, p1

    invoke-static {p1, v0, v3, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move p1, v0

    :goto_37
    if-ge p1, v2, :cond_46

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->results:[I

    ushr-int/lit8 v5, p1, 0x2

    invoke-static {v3, p1}, Lorg/bouncycastle/util/Pack;->littleEndianToInt([BI)I

    move-result v6

    aput v6, v4, v5

    add-int/lit8 p1, p1, 0x4

    goto :goto_37

    :cond_46
    const/16 p1, 0x8

    new-array v2, p1, [I

    move v3, v0

    :goto_4b
    if-ge v3, p1, :cond_55

    const v4, -0x61c88647

    aput v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_4b

    :cond_55
    move v3, v0

    :goto_56
    const/4 v4, 0x4

    if-ge v3, v4, :cond_5f

    invoke-direct {p0, v2}, Lorg/bouncycastle/crypto/engines/ISAACEngine;->mix([I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_56

    :cond_5f
    move v3, v0

    :goto_60
    const/4 v4, 0x2

    const/4 v5, 0x1

    if-ge v3, v4, :cond_98

    move v4, v0

    :goto_65
    if-ge v4, v1, :cond_95

    move v6, v0

    :goto_68
    if-ge v6, p1, :cond_81

    aget v7, v2, v6

    if-ge v3, v5, :cond_75

    iget-object v8, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->results:[I

    add-int v9, v4, v6

    aget v8, v8, v9

    goto :goto_7b

    :cond_75
    iget-object v8, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->engineState:[I

    add-int v9, v4, v6

    aget v8, v8, v9

    :goto_7b
    add-int/2addr v7, v8

    aput v7, v2, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_68

    :cond_81
    invoke-direct {p0, v2}, Lorg/bouncycastle/crypto/engines/ISAACEngine;->mix([I)V

    move v6, v0

    :goto_85
    if-ge v6, p1, :cond_92

    iget-object v7, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->engineState:[I

    add-int v8, v4, v6

    aget v9, v2, v6

    aput v9, v7, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_85

    :cond_92
    add-int/lit8 v4, v4, 0x8

    goto :goto_65

    :cond_95
    add-int/lit8 v3, v3, 0x1

    goto :goto_60

    :cond_98
    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/ISAACEngine;->isaac()V

    iput-boolean v5, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->initialised:Z

    return-void
.end method


# virtual methods
.method public getAlgorithmName()Ljava/lang/String;
    .registers 1

    const-string p0, "ISAAC"

    return-object p0
.end method

.method public init(ZLorg/bouncycastle/crypto/CipherParameters;)V
    .registers 7

    instance-of v0, p2, Lorg/bouncycastle/crypto/params/KeyParameter;

    if-eqz v0, :cond_2a

    move-object v0, p2

    check-cast v0, Lorg/bouncycastle/crypto/params/KeyParameter;

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/params/KeyParameter;->getKey()[B

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/bouncycastle/crypto/engines/ISAACEngine;->setKey([B)V

    new-instance v1, Lorg/bouncycastle/crypto/constraints/DefaultServiceProperties;

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/ISAACEngine;->getAlgorithmName()Ljava/lang/String;

    move-result-object p0

    array-length v2, v0

    const/16 v3, 0x20

    if-ge v2, v3, :cond_1d

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x8

    goto :goto_1f

    :cond_1d
    const/16 v0, 0x100

    :goto_1f
    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/Utils;->getPurpose(Z)Lorg/bouncycastle/crypto/CryptoServicePurpose;

    move-result-object p1

    invoke-direct {v1, p0, v0, p2, p1}, Lorg/bouncycastle/crypto/constraints/DefaultServiceProperties;-><init>(Ljava/lang/String;ILjava/lang/Object;Lorg/bouncycastle/crypto/CryptoServicePurpose;)V

    invoke-static {v1}, Lorg/bouncycastle/crypto/CryptoServicesRegistrar;->checkConstraints(Lorg/bouncycastle/crypto/CryptoServiceProperties;)V

    return-void

    :cond_2a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "invalid parameter passed to ISAAC init - "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public processBytes([BII[BI)I
    .registers 11

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->initialised:Z

    if-eqz v0, :cond_4a

    add-int v0, p2, p3

    array-length v1, p1

    if-gt v0, v1, :cond_42

    add-int v0, p5, p3

    array-length v1, p4

    if-gt v0, v1, :cond_3a

    const/4 v0, 0x0

    :goto_f
    if-ge v0, p3, :cond_39

    iget v1, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->index:I

    if-nez v1, :cond_20

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/ISAACEngine;->isaac()V

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->results:[I

    invoke-static {v1}, Lorg/bouncycastle/util/Pack;->intToBigEndian([I)[B

    move-result-object v1

    iput-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->keyStream:[B

    :cond_20
    add-int v1, v0, p5

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->keyStream:[B

    iget v3, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->index:I

    aget-byte v2, v2, v3

    add-int v4, v0, p2

    aget-byte v4, p1, v4

    xor-int/2addr v2, v4

    int-to-byte v2, v2

    aput-byte v2, p4, v1

    add-int/lit8 v3, v3, 0x1

    and-int/lit16 v1, v3, 0x3ff

    iput v1, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->index:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    :cond_39
    return p3

    :cond_3a
    new-instance p0, Lorg/bouncycastle/crypto/OutputLengthException;

    const-string p1, "output buffer too short"

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/OutputLengthException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_42
    new-instance p0, Lorg/bouncycastle/crypto/DataLengthException;

    const-string p1, "input buffer too short"

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/DataLengthException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4a
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/ISAACEngine;->getAlgorithmName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " not initialised"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public reset()V
    .registers 2

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->workingKey:[B

    invoke-direct {p0, v0}, Lorg/bouncycastle/crypto/engines/ISAACEngine;->setKey([B)V

    return-void
.end method

.method public returnByte(B)B
    .registers 4

    iget v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->index:I

    if-nez v0, :cond_f

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/ISAACEngine;->isaac()V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->results:[I

    invoke-static {v0}, Lorg/bouncycastle/util/Pack;->intToBigEndian([I)[B

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->keyStream:[B

    :cond_f
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->keyStream:[B

    iget v1, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->index:I

    aget-byte v0, v0, v1

    xor-int/2addr p1, v0

    int-to-byte p1, p1

    add-int/lit8 v1, v1, 0x1

    and-int/lit16 v0, v1, 0x3ff

    iput v0, p0, Lorg/bouncycastle/crypto/engines/ISAACEngine;->index:I

    return p1
.end method
