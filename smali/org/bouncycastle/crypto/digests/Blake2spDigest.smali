###### Class org.bouncycastle.crypto.digests.Blake2spDigest (org.bouncycastle.crypto.digests.Blake2spDigest)
.class public Lorg/bouncycastle/crypto/digests/Blake2spDigest;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/ExtendedDigest;


# instance fields
.field private final BLAKE2S_BLOCKBYTES:I

.field private final BLAKE2S_KEYBYTES:I

.field private final BLAKE2S_OUTBYTES:I

.field private final PARALLELISM_DEGREE:I

.field private S:[Lorg/bouncycastle/crypto/digests/Blake2sDigest;

.field private buffer:[B

.field private bufferPos:I

.field private depth:I

.field private digestLength:I

.field private fanout:I

.field private innerHashLength:J

.field private key:[B

.field private keyLength:I

.field private nodeOffset:I

.field private param:[B

.field private root:Lorg/bouncycastle/crypto/digests/Blake2sDigest;

.field private salt:[B

.field private final singleByte:[B


# direct methods
.method public constructor <init>([B)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->bufferPos:I

    iput v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->keyLength:I

    iput v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->nodeOffset:I

    const/16 v0, 0x8

    new-array v1, v0, [Lorg/bouncycastle/crypto/digests/Blake2sDigest;

    iput-object v1, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->S:[Lorg/bouncycastle/crypto/digests/Blake2sDigest;

    const/4 v1, 0x0

    iput-object v1, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->salt:[B

    iput-object v1, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->key:[B

    const/16 v1, 0x40

    iput v1, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->BLAKE2S_BLOCKBYTES:I

    const/16 v1, 0x20

    iput v1, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->BLAKE2S_KEYBYTES:I

    iput v1, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->BLAKE2S_OUTBYTES:I

    iput v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->PARALLELISM_DEGREE:I

    const/4 v0, 0x1

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->singleByte:[B

    new-array v0, v1, [B

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->param:[B

    const/16 v0, 0x200

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->buffer:[B

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->init([B)V

    return-void
.end method

.method private init([B)V
    .registers 9

    const/16 v0, 0x20

    if-eqz p1, :cond_1b

    array-length v1, p1

    if-lez v1, :cond_1b

    array-length v1, p1

    iput v1, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->keyLength:I

    if-gt v1, v0, :cond_13

    invoke-static {p1}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object v1

    iput-object v1, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->key:[B

    goto :goto_1b

    :cond_13
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Keys > 32 bytes are not supported"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1b
    :goto_1b
    const/4 v1, 0x0

    iput v1, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->bufferPos:I

    iput v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->digestLength:I

    const/16 v2, 0x8

    iput v2, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->fanout:I

    const/4 v3, 0x2

    iput v3, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->depth:I

    const-wide/16 v4, 0x20

    iput-wide v4, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->innerHashLength:J

    iget-object v4, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->param:[B

    int-to-byte v0, v0

    aput-byte v0, v4, v1

    iget v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->keyLength:I

    int-to-byte v0, v0

    const/4 v5, 0x1

    aput-byte v0, v4, v5

    int-to-byte v0, v2

    aput-byte v0, v4, v3

    const/4 v0, 0x3

    int-to-byte v3, v3

    aput-byte v3, v4, v0

    invoke-static {v1, v4, v2}, Lorg/bouncycastle/util/Pack;->intToLittleEndian(I[BI)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->param:[B

    const/16 v3, 0xe

    aput-byte v5, v0, v3

    iget-wide v4, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->innerHashLength:J

    long-to-int v4, v4

    int-to-byte v4, v4

    const/16 v5, 0xf

    aput-byte v4, v0, v5

    new-instance v0, Lorg/bouncycastle/crypto/digests/Blake2sDigest;

    iget-object v4, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->param:[B

    const/4 v5, 0x0

    invoke-direct {v0, v5, v4}, Lorg/bouncycastle/crypto/digests/Blake2sDigest;-><init>([B[B)V

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->root:Lorg/bouncycastle/crypto/digests/Blake2sDigest;

    iget v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->nodeOffset:I

    iget-object v4, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->param:[B

    invoke-static {v0, v4, v2}, Lorg/bouncycastle/util/Pack;->intToLittleEndian(I[BI)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->param:[B

    aput-byte v1, v0, v3

    move v0, v1

    :goto_64
    if-ge v0, v2, :cond_79

    iget-object v3, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->param:[B

    invoke-static {v0, v3, v2}, Lorg/bouncycastle/util/Pack;->intToLittleEndian(I[BI)V

    iget-object v3, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->S:[Lorg/bouncycastle/crypto/digests/Blake2sDigest;

    new-instance v4, Lorg/bouncycastle/crypto/digests/Blake2sDigest;

    iget-object v6, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->param:[B

    invoke-direct {v4, v5, v6}, Lorg/bouncycastle/crypto/digests/Blake2sDigest;-><init>([B[B)V

    aput-object v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_64

    :cond_79
    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->root:Lorg/bouncycastle/crypto/digests/Blake2sDigest;

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/digests/Blake2sDigest;->setAsLastNode()V

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->S:[Lorg/bouncycastle/crypto/digests/Blake2sDigest;

    const/4 v3, 0x7

    aget-object v0, v0, v3

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/digests/Blake2sDigest;->setAsLastNode()V

    if-eqz p1, :cond_a0

    iget v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->keyLength:I

    if-lez v0, :cond_a0

    const/16 v3, 0x40

    new-array v4, v3, [B

    invoke-static {p1, v1, v4, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move p1, v1

    :goto_94
    if-ge p1, v2, :cond_a0

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->S:[Lorg/bouncycastle/crypto/digests/Blake2sDigest;

    aget-object v0, v0, p1

    invoke-virtual {v0, v4, v1, v3}, Lorg/bouncycastle/crypto/digests/Blake2sDigest;->update([BII)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_94

    :cond_a0
    return-void
.end method


# virtual methods
.method public doFinal([BI)I
    .registers 12

    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v1, 0x1

    const/16 v2, 0x20

    aput v2, v0, v1

    const/4 v1, 0x0

    const/16 v3, 0x8

    aput v3, v0, v1

    sget-object v4, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[B

    move v4, v1

    :goto_16
    if-ge v4, v3, :cond_39

    iget v5, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->bufferPos:I

    mul-int/lit8 v6, v4, 0x40

    if-le v5, v6, :cond_2d

    sub-int/2addr v5, v6

    const/16 v7, 0x40

    if-le v5, v7, :cond_24

    move v5, v7

    :cond_24
    iget-object v7, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->S:[Lorg/bouncycastle/crypto/digests/Blake2sDigest;

    aget-object v7, v7, v4

    iget-object v8, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->buffer:[B

    invoke-virtual {v7, v8, v6, v5}, Lorg/bouncycastle/crypto/digests/Blake2sDigest;->update([BII)V

    :cond_2d
    iget-object v5, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->S:[Lorg/bouncycastle/crypto/digests/Blake2sDigest;

    aget-object v5, v5, v4

    aget-object v6, v0, v4

    invoke-virtual {v5, v6, v1}, Lorg/bouncycastle/crypto/digests/Blake2sDigest;->doFinal([BI)I

    add-int/lit8 v4, v4, 0x1

    goto :goto_16

    :cond_39
    move v4, v1

    :goto_3a
    if-ge v4, v3, :cond_46

    iget-object v5, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->root:Lorg/bouncycastle/crypto/digests/Blake2sDigest;

    aget-object v6, v0, v4

    invoke-virtual {v5, v6, v1, v2}, Lorg/bouncycastle/crypto/digests/Blake2sDigest;->update([BII)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_3a

    :cond_46
    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->root:Lorg/bouncycastle/crypto/digests/Blake2sDigest;

    invoke-virtual {v0, p1, p2}, Lorg/bouncycastle/crypto/digests/Blake2sDigest;->doFinal([BI)I

    move-result p1

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->reset()V

    return p1
.end method

.method public getAlgorithmName()Ljava/lang/String;
    .registers 1

    const-string p0, "BLAKE2sp"

    return-object p0
.end method

.method public getByteLength()I
    .registers 1

    const/16 p0, 0x40

    return p0
.end method

.method public getDigestSize()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->digestLength:I

    return p0
.end method

.method public reset()V
    .registers 7

    const/4 v0, 0x0

    iput v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->bufferPos:I

    const/16 v1, 0x20

    iput v1, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->digestLength:I

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->root:Lorg/bouncycastle/crypto/digests/Blake2sDigest;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/digests/Blake2sDigest;->reset()V

    move v1, v0

    :goto_d
    const/16 v2, 0x8

    if-ge v1, v2, :cond_1b

    iget-object v2, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->S:[Lorg/bouncycastle/crypto/digests/Blake2sDigest;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lorg/bouncycastle/crypto/digests/Blake2sDigest;->reset()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_1b
    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->root:Lorg/bouncycastle/crypto/digests/Blake2sDigest;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/digests/Blake2sDigest;->setAsLastNode()V

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->S:[Lorg/bouncycastle/crypto/digests/Blake2sDigest;

    const/4 v3, 0x7

    aget-object v1, v1, v3

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/digests/Blake2sDigest;->setAsLastNode()V

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->key:[B

    if-eqz v1, :cond_42

    const/16 v3, 0x40

    new-array v4, v3, [B

    iget v5, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->keyLength:I

    invoke-static {v1, v0, v4, v0, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move v1, v0

    :goto_36
    if-ge v1, v2, :cond_42

    iget-object v5, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->S:[Lorg/bouncycastle/crypto/digests/Blake2sDigest;

    aget-object v5, v5, v1

    invoke-virtual {v5, v4, v0, v3}, Lorg/bouncycastle/crypto/digests/Blake2sDigest;->update([BII)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_36

    :cond_42
    return-void
.end method

.method public update(B)V
    .registers 4

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->singleByte:[B

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    const/4 p1, 0x1

    invoke-virtual {p0, v0, v1, p1}, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->update([BII)V

    return-void
.end method

.method public update([BII)V
    .registers 12

    iget v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->bufferPos:I

    rsub-int v1, v0, 0x200

    const/16 v2, 0x8

    const/4 v3, 0x0

    const/16 v4, 0x40

    if-eqz v0, :cond_26

    if-lt p3, v1, :cond_26

    iget-object v5, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->buffer:[B

    invoke-static {p1, p2, v5, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move v0, v3

    :goto_13
    if-ge v0, v2, :cond_23

    iget-object v5, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->S:[Lorg/bouncycastle/crypto/digests/Blake2sDigest;

    aget-object v5, v5, v0

    iget-object v6, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->buffer:[B

    mul-int/lit8 v7, v0, 0x40

    invoke-virtual {v5, v6, v7, v4}, Lorg/bouncycastle/crypto/digests/Blake2sDigest;->update([BII)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    :cond_23
    add-int/2addr p2, v1

    sub-int/2addr p3, v1

    move v0, v3

    :cond_26
    :goto_26
    if-ge v3, v2, :cond_3e

    mul-int/lit8 v1, v3, 0x40

    add-int/2addr v1, p2

    move v5, p3

    :goto_2c
    const/16 v6, 0x200

    if-lt v5, v6, :cond_3b

    iget-object v7, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->S:[Lorg/bouncycastle/crypto/digests/Blake2sDigest;

    aget-object v7, v7, v3

    invoke-virtual {v7, p1, v1, v4}, Lorg/bouncycastle/crypto/digests/Blake2sDigest;->update([BII)V

    add-int/2addr v1, v6

    add-int/lit16 v5, v5, -0x200

    goto :goto_2c

    :cond_3b
    add-int/lit8 v3, v3, 0x1

    goto :goto_26

    :cond_3e
    rem-int/lit16 v1, p3, 0x200

    sub-int/2addr p3, v1

    add-int/2addr p2, p3

    if-lez v1, :cond_49

    iget-object p3, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->buffer:[B

    invoke-static {p1, p2, p3, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_49
    add-int/2addr v0, v1

    iput v0, p0, Lorg/bouncycastle/crypto/digests/Blake2spDigest;->bufferPos:I

    return-void
.end method
