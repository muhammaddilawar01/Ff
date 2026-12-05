###### Class org.bouncycastle.crypto.engines.PhotonBeetleEngine (org.bouncycastle.crypto.engines.PhotonBeetleEngine)
.class public Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;
.super Lorg/bouncycastle/crypto/engines/AEADBaseEngine;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;
    }
.end annotation


# static fields
.field private static final D:I = 0x8

.field private static final MixColMatrix:[[B

.field private static final RC:[[B

.field private static final sbox:[B


# instance fields
.field private K:[B

.field private final LAST_THREE_BITS_OFFSET:I

.field private N:[B

.field private final RATE_INBYTES_HALF:I

.field private final STATE_INBYTES:I

.field private input_empty:Z

.field private state:[B


# direct methods
.method static constructor <clinit>()V
    .registers 9

    const/16 v0, 0xc

    new-array v1, v0, [B

    fill-array-data v1, :array_6a

    new-array v2, v0, [B

    fill-array-data v2, :array_74

    new-array v3, v0, [B

    fill-array-data v3, :array_7e

    new-array v4, v0, [B

    fill-array-data v4, :array_88

    new-array v5, v0, [B

    fill-array-data v5, :array_92

    new-array v6, v0, [B

    fill-array-data v6, :array_9c

    new-array v7, v0, [B

    fill-array-data v7, :array_a6

    new-array v8, v0, [B

    fill-array-data v8, :array_b0

    filled-new-array/range {v1 .. v8}, [[B

    move-result-object v0

    sput-object v0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->RC:[[B

    const/16 v0, 0x8

    new-array v1, v0, [B

    fill-array-data v1, :array_ba

    new-array v2, v0, [B

    fill-array-data v2, :array_c2

    new-array v3, v0, [B

    fill-array-data v3, :array_ca

    new-array v4, v0, [B

    fill-array-data v4, :array_d2

    new-array v5, v0, [B

    fill-array-data v5, :array_da

    new-array v6, v0, [B

    fill-array-data v6, :array_e2

    new-array v7, v0, [B

    fill-array-data v7, :array_ea

    new-array v8, v0, [B

    fill-array-data v8, :array_f2

    filled-new-array/range {v1 .. v8}, [[B

    move-result-object v0

    sput-object v0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->MixColMatrix:[[B

    const/16 v0, 0x10

    new-array v0, v0, [B

    fill-array-data v0, :array_fa

    sput-object v0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->sbox:[B

    return-void

    :array_6a
    .array-data 1
        0x1t
        0x3t
        0x7t
        0xet
        0xdt
        0xbt
        0x6t
        0xct
        0x9t
        0x2t
        0x5t
        0xat
    .end array-data

    :array_74
    .array-data 1
        0x0t
        0x2t
        0x6t
        0xft
        0xct
        0xat
        0x7t
        0xdt
        0x8t
        0x3t
        0x4t
        0xbt
    .end array-data

    :array_7e
    .array-data 1
        0x2t
        0x0t
        0x4t
        0xdt
        0xet
        0x8t
        0x5t
        0xft
        0xat
        0x1t
        0x6t
        0x9t
    .end array-data

    :array_88
    .array-data 1
        0x6t
        0x4t
        0x0t
        0x9t
        0xat
        0xct
        0x1t
        0xbt
        0xet
        0x5t
        0x2t
        0xdt
    .end array-data

    :array_92
    .array-data 1
        0xet
        0xct
        0x8t
        0x1t
        0x2t
        0x4t
        0x9t
        0x3t
        0x6t
        0xdt
        0xat
        0x5t
    .end array-data

    :array_9c
    .array-data 1
        0xft
        0xdt
        0x9t
        0x0t
        0x3t
        0x5t
        0x8t
        0x2t
        0x7t
        0xct
        0xbt
        0x4t
    .end array-data

    :array_a6
    .array-data 1
        0xdt
        0xft
        0xbt
        0x2t
        0x1t
        0x7t
        0xat
        0x0t
        0x5t
        0xet
        0x9t
        0x6t
    .end array-data

    :array_b0
    .array-data 1
        0x9t
        0xbt
        0xft
        0x6t
        0x5t
        0x3t
        0xet
        0x4t
        0x1t
        0xat
        0xdt
        0x2t
    .end array-data

    :array_ba
    .array-data 1
        0x2t
        0x4t
        0x2t
        0xbt
        0x2t
        0x8t
        0x5t
        0x6t
    .end array-data

    :array_c2
    .array-data 1
        0xct
        0x9t
        0x8t
        0xdt
        0x7t
        0x7t
        0x5t
        0x2t
    .end array-data

    :array_ca
    .array-data 1
        0x4t
        0x4t
        0xdt
        0xdt
        0x9t
        0x4t
        0xdt
        0x9t
    .end array-data

    :array_d2
    .array-data 1
        0x1t
        0x6t
        0x5t
        0x1t
        0xct
        0xdt
        0xft
        0xet
    .end array-data

    :array_da
    .array-data 1
        0xft
        0xct
        0x9t
        0xdt
        0xet
        0x5t
        0xet
        0xdt
    .end array-data

    :array_e2
    .array-data 1
        0x9t
        0xet
        0x5t
        0xft
        0x4t
        0xct
        0x9t
        0x6t
    .end array-data

    :array_ea
    .array-data 1
        0xct
        0x2t
        0x2t
        0xat
        0x3t
        0x1t
        0x1t
        0xet
    .end array-data

    :array_f2
    .array-data 1
        0xft
        0x1t
        0xdt
        0xat
        0x5t
        0xat
        0x2t
        0x3t
    .end array-data

    :array_fa
    .array-data 1
        0xct
        0x5t
        0x6t
        0xbt
        0x9t
        0x0t
        0xat
        0xdt
        0x3t
        0xet
        0xft
        0x8t
        0x4t
        0x7t
        0x1t
        0x2t
    .end array-data
.end method

.method public constructor <init>(Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;)V
    .registers 5

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;-><init>()V

    const/16 v0, 0x10

    iput v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->MAC_SIZE:I

    iput v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->IV_SIZE:I

    iput v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->KEY_SIZE:I

    sget-object v0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$1;->$SwitchMap$org$bouncycastle$crypto$engines$PhotonBeetleEngine$PhotonBeetleParameters:[I

    invoke-virtual {p1}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1f

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1c

    const/4 p1, 0x0

    :goto_1a
    move v1, p1

    goto :goto_23

    :cond_1c
    const/16 p1, 0x80

    goto :goto_1a

    :cond_1f
    const/16 p1, 0x20

    const/16 v1, 0xe0

    :goto_23
    add-int/lit8 v2, p1, 0x7

    ushr-int/lit8 v2, v2, 0x3

    iput v2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->BlockSize:I

    iput v2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->AADBufferSize:I

    iget v2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->BlockSize:I

    ushr-int/lit8 v0, v2, 0x1

    iput v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->RATE_INBYTES_HALF:I

    add-int/2addr p1, v1

    add-int/lit8 v0, p1, 0x7

    ushr-int/lit8 v0, v0, 0x3

    iput v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->STATE_INBYTES:I

    add-int/lit8 v1, v0, -0x1

    shl-int/lit8 v1, v1, 0x3

    sub-int/2addr p1, v1

    add-int/lit8 p1, p1, -0x3

    iput p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->LAST_THREE_BITS_OFFSET:I

    const-string p1, "Photon-Beetle AEAD"

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->algorithmName:Ljava/lang/String;

    new-array p1, v0, [B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    sget-object p1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$ProcessingBufferType;->Buffered:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$ProcessingBufferType;

    sget-object v0, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperatorType;->Counter:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperatorType;

    sget-object v1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperatorType;->Counter:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperatorType;

    invoke-virtual {p0, p1, v0, v1}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->setInnerMembers(Lorg/bouncycastle/crypto/engines/AEADBaseEngine$ProcessingBufferType;Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperatorType;Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperatorType;)V

    return-void
.end method

.method public static photonPermutation(Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;[B)V
    .registers 2

    if-eqz p0, :cond_6

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->photonPermutation([B)V

    return-void

    :cond_6
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "This method is only for use by PhotonBeetleDigest"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static photonPermutation([B)V
    .registers 14

    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v1, 0x1

    const/16 v2, 0x8

    aput v2, v0, v1

    const/4 v3, 0x0

    aput v2, v0, v3

    sget-object v4, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[B

    move v4, v3

    :goto_14
    const/16 v5, 0x40

    if-ge v4, v5, :cond_31

    ushr-int/lit8 v5, v4, 0x3

    aget-object v5, v0, v5

    and-int/lit8 v6, v4, 0x7

    shr-int/lit8 v7, v4, 0x1

    aget-byte v7, p0, v7

    and-int/lit16 v7, v7, 0xff

    and-int/lit8 v8, v4, 0x1

    mul-int/lit8 v8, v8, 0x4

    ushr-int/2addr v7, v8

    and-int/lit8 v7, v7, 0xf

    int-to-byte v7, v7

    aput-byte v7, v5, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_14

    :cond_31
    move v4, v3

    :goto_32
    const/16 v6, 0xc

    if-ge v4, v6, :cond_c4

    move v6, v3

    :goto_37
    if-ge v6, v2, :cond_4a

    aget-object v7, v0, v6

    aget-byte v8, v7, v3

    sget-object v9, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->RC:[[B

    aget-object v9, v9, v6

    aget-byte v9, v9, v4

    xor-int/2addr v8, v9

    int-to-byte v8, v8

    aput-byte v8, v7, v3

    add-int/lit8 v6, v6, 0x1

    goto :goto_37

    :cond_4a
    move v6, v3

    :goto_4b
    if-ge v6, v2, :cond_60

    move v7, v3

    :goto_4e
    if-ge v7, v2, :cond_5d

    aget-object v8, v0, v6

    sget-object v9, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->sbox:[B

    aget-byte v10, v8, v7

    aget-byte v9, v9, v10

    aput-byte v9, v8, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_4e

    :cond_5d
    add-int/lit8 v6, v6, 0x1

    goto :goto_4b

    :cond_60
    move v6, v1

    :goto_61
    if-ge v6, v2, :cond_77

    aget-object v7, v0, v6

    invoke-static {v7, v3, p0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aget-object v7, v0, v6

    rsub-int/lit8 v8, v6, 0x8

    invoke-static {p0, v6, v7, v3, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aget-object v7, v0, v6

    invoke-static {p0, v3, v7, v8, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_61

    :cond_77
    move v6, v3

    :goto_78
    if-ge v6, v2, :cond_c0

    move v7, v3

    :goto_7b
    if-ge v7, v2, :cond_b1

    move v8, v3

    move v9, v8

    :goto_7f
    if-ge v8, v2, :cond_9d

    sget-object v10, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->MixColMatrix:[[B

    aget-object v10, v10, v7

    aget-byte v10, v10, v8

    aget-object v11, v0, v8

    aget-byte v11, v11, v6

    and-int/lit8 v12, v11, 0x1

    mul-int/2addr v12, v10

    xor-int/2addr v9, v12

    and-int/lit8 v12, v11, 0x2

    mul-int/2addr v12, v10

    xor-int/2addr v9, v12

    and-int/lit8 v12, v11, 0x4

    mul-int/2addr v12, v10

    xor-int/2addr v9, v12

    and-int/2addr v11, v2

    mul-int/2addr v10, v11

    xor-int/2addr v9, v10

    add-int/lit8 v8, v8, 0x1

    goto :goto_7f

    :cond_9d
    ushr-int/lit8 v8, v9, 0x4

    and-int/lit8 v9, v9, 0xf

    xor-int/2addr v9, v8

    shl-int/2addr v8, v1

    xor-int/2addr v8, v9

    ushr-int/lit8 v9, v8, 0x4

    and-int/lit8 v8, v8, 0xf

    xor-int/2addr v8, v9

    shl-int/2addr v9, v1

    xor-int/2addr v8, v9

    int-to-byte v8, v8

    aput-byte v8, p0, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_7b

    :cond_b1
    move v7, v3

    :goto_b2
    if-ge v7, v2, :cond_bd

    aget-object v8, v0, v7

    aget-byte v9, p0, v7

    aput-byte v9, v8, v6

    add-int/lit8 v7, v7, 0x1

    goto :goto_b2

    :cond_bd
    add-int/lit8 v6, v6, 0x1

    goto :goto_78

    :cond_c0
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_32

    :cond_c4
    :goto_c4
    if-ge v3, v5, :cond_e3

    ushr-int/lit8 v1, v3, 0x1

    ushr-int/lit8 v2, v3, 0x3

    aget-object v2, v0, v2

    and-int/lit8 v4, v3, 0x7

    aget-byte v4, v2, v4

    and-int/lit8 v4, v4, 0xf

    add-int/lit8 v6, v3, 0x1

    and-int/lit8 v6, v6, 0x7

    aget-byte v2, v2, v6

    and-int/lit8 v2, v2, 0xf

    shl-int/lit8 v2, v2, 0x4

    or-int/2addr v2, v4

    int-to-byte v2, v2

    aput-byte v2, p0, v1

    add-int/lit8 v3, v3, 0x2

    goto :goto_c4

    :cond_e3
    return-void
.end method

.method private rhoohr([BI[BII)V
    .registers 16

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->photonPermutation([B)V

    const/16 v0, 0x8

    new-array v2, v0, [B

    iget v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->RATE_INBYTES_HALF:I

    invoke-static {p5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    move v3, v1

    :goto_11
    iget v5, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->RATE_INBYTES_HALF:I

    add-int/lit8 v4, v5, -0x1

    if-ge v3, v4, :cond_2d

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    aget-byte v5, v4, v3

    and-int/lit16 v5, v5, 0xff

    ushr-int/lit8 v5, v5, 0x1

    add-int/lit8 v6, v3, 0x1

    aget-byte v4, v4, v6

    and-int/lit8 v4, v4, 0x1

    shl-int/lit8 v4, v4, 0x7

    or-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    move v3, v6

    goto :goto_11

    :cond_2d
    add-int/lit8 v4, v5, -0x1

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    aget-byte v3, v6, v3

    and-int/lit16 v3, v3, 0xff

    ushr-int/lit8 v3, v3, 0x1

    aget-byte v1, v6, v1

    and-int/lit8 v1, v1, 0x1

    shl-int/lit8 v1, v1, 0x7

    or-int/2addr v1, v3

    int-to-byte v1, v1

    aput-byte v1, v2, v4

    move v3, v0

    move-object v4, v6

    move-object v6, p3

    move v7, p4

    move-object v8, p1

    move v9, p2

    invoke-static/range {v3 .. v9}, Lorg/bouncycastle/util/Bytes;->xor(I[BI[BI[BI)V

    sub-int v1, p5, v0

    iget p0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->RATE_INBYTES_HALF:I

    sub-int v3, v0, p0

    add-int v5, p4, v0

    add-int v7, p2, v0

    move-object v4, p3

    move-object v6, p1

    invoke-static/range {v1 .. v7}, Lorg/bouncycastle/util/Bytes;->xor(I[BI[BI[BI)V

    return-void
.end method

.method private select(ZZBB)B
    .registers 5

    if-eqz p1, :cond_6

    if-eqz p2, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    if-eqz p1, :cond_a

    const/4 p0, 0x2

    return p0

    :cond_a
    if-eqz p2, :cond_d

    return p3

    :cond_d
    return p4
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

    invoke-virtual {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->finishAAD3(Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;Z)V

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
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->K:[B

    iput-object p2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->N:[B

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
    .registers 4

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->photonPermutation([B)V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->BlockSize:I

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    invoke-static {v0, p1, p2, p0}, Lorg/bouncycastle/util/Bytes;->xorTo(I[BI[B)V

    return-void
.end method

.method protected processBufferDecrypt([BI[BI)V
    .registers 11

    iget v5, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->BlockSize:I

    move-object v0, p0

    move-object v1, p3

    move v2, p4

    move-object v3, p1

    move v4, p2

    invoke-direct/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->rhoohr([BI[BII)V

    iget p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->BlockSize:I

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    invoke-static {p1, p3, p4, p0}, Lorg/bouncycastle/util/Bytes;->xorTo(I[BI[B)V

    return-void
.end method

.method protected processBufferEncrypt([BI[BI)V
    .registers 11

    iget v5, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->BlockSize:I

    move-object v0, p0

    move-object v1, p3

    move v2, p4

    move-object v3, p1

    move v4, p2

    invoke-direct/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->rhoohr([BI[BII)V

    iget p3, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->BlockSize:I

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    invoke-static {p3, p1, p2, p0}, Lorg/bouncycastle/util/Bytes;->xorTo(I[BI[B)V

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
    .registers 9

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->aadOperator:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperator;

    invoke-interface {v0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperator;->getLen()I

    move-result v0

    if-eqz v0, :cond_5c

    iget v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->m_aadPos:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2b

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    invoke-static {v1}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->photonPermutation([B)V

    iget v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->m_aadPos:I

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->m_aad:[B

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    invoke-static {v1, v3, v4}, Lorg/bouncycastle/util/Bytes;->xorTo(I[B[B)V

    iget v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->m_aadPos:I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->BlockSize:I

    if-ge v1, v3, :cond_2b

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    iget v3, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->m_aadPos:I

    aget-byte v4, v1, v3

    xor-int/2addr v4, v2

    int-to-byte v4, v4

    aput-byte v4, v1, v3

    :cond_2b
    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    iget v3, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->STATE_INBYTES:I

    sub-int/2addr v3, v2

    aget-byte v4, v1, v3

    iget-object v5, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->dataOperator:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperator;

    invoke-interface {v5}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperator;->getLen()I

    move-result v5

    iget-boolean v6, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->forEncryption:Z

    const/4 v7, 0x0

    if-eqz v6, :cond_3f

    move v6, v7

    goto :goto_41

    :cond_3f
    iget v6, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->MAC_SIZE:I

    :goto_41
    sub-int/2addr v5, v6

    if-lez v5, :cond_46

    move v5, v2

    goto :goto_47

    :cond_46
    move v5, v7

    :goto_47
    iget v6, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->BlockSize:I

    rem-int/2addr v0, v6

    if-nez v0, :cond_4d

    goto :goto_4e

    :cond_4d
    move v2, v7

    :goto_4e
    const/4 v0, 0x3

    const/4 v6, 0x4

    invoke-direct {p0, v5, v2, v0, v6}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->select(ZZBB)B

    move-result v0

    iget p0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->LAST_THREE_BITS_OFFSET:I

    shl-int p0, v0, p0

    xor-int/2addr p0, v4

    int-to-byte p0, p0

    aput-byte p0, v1, v3

    :cond_5c
    return-void
.end method

.method protected processFinalBlock([BI)V
    .registers 14

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->dataOperator:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperator;

    invoke-interface {v0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperator;->getLen()I

    move-result v0

    iget-boolean v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->forEncryption:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_d

    move v1, v2

    goto :goto_f

    :cond_d
    iget v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->MAC_SIZE:I

    :goto_f
    sub-int/2addr v0, v1

    iget v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->m_bufPos:I

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->aadOperator:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperator;

    invoke-interface {v3}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperator;->getLen()I

    move-result v3

    if-nez v3, :cond_1c

    if-eqz v0, :cond_1e

    :cond_1c
    iput-boolean v2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->input_empty:Z

    :cond_1e
    const/4 v9, 0x1

    if-eqz v3, :cond_23

    move v3, v9

    goto :goto_24

    :cond_23
    move v3, v2

    :goto_24
    iget v4, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->BlockSize:I

    rem-int v4, v0, v4

    if-nez v4, :cond_2c

    move v4, v9

    goto :goto_2d

    :cond_2c
    move v4, v2

    :goto_2d
    const/4 v5, 0x5

    const/4 v6, 0x6

    invoke-direct {p0, v3, v4, v5, v6}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->select(ZZBB)B

    move-result v10

    if-eqz v0, :cond_6e

    if-eqz v1, :cond_5e

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->m_buf:[B

    const/4 v7, 0x0

    move-object v3, p0

    move-object v4, p1

    move v5, p2

    move v8, v1

    invoke-direct/range {v3 .. v8}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->rhoohr([BI[BII)V

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->forEncryption:Z

    if-eqz v0, :cond_4d

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->m_buf:[B

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    invoke-static {v1, p1, p2}, Lorg/bouncycastle/util/Bytes;->xorTo(I[B[B)V

    goto :goto_52

    :cond_4d
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    invoke-static {v1, p1, p2, v0}, Lorg/bouncycastle/util/Bytes;->xorTo(I[BI[B)V

    :goto_52
    iget p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->BlockSize:I

    if-ge v1, p1, :cond_5e

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    aget-byte p2, p1, v1

    xor-int/2addr p2, v9

    int-to-byte p2, p2

    aput-byte p2, p1, v1

    :cond_5e
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    iget p2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->STATE_INBYTES:I

    sub-int/2addr p2, v9

    aget-byte v0, p1, p2

    iget v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->LAST_THREE_BITS_OFFSET:I

    shl-int v1, v10, v1

    xor-int/2addr v0, v1

    int-to-byte v0, v0

    aput-byte v0, p1, p2

    goto :goto_81

    :cond_6e
    iget-boolean p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->input_empty:Z

    if-eqz p1, :cond_81

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    iget p2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->STATE_INBYTES:I

    sub-int/2addr p2, v9

    aget-byte v0, p1, p2

    iget v1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->LAST_THREE_BITS_OFFSET:I

    shl-int v1, v9, v1

    xor-int/2addr v0, v1

    int-to-byte v0, v0

    aput-byte v0, p1, p2

    :cond_81
    :goto_81
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->photonPermutation([B)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->mac:[B

    iget p0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->MAC_SIZE:I

    invoke-static {p1, v2, p2, v2, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public bridge synthetic reset()V
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->reset()V

    return-void
.end method

.method protected reset(Z)V
    .registers 5

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->reset(Z)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->input_empty:Z

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->K:[B

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->N:[B

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->state:[B

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->K:[B

    array-length p0, p0

    array-length v1, p1

    invoke-static {p1, v2, v0, p0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

###### Class org.bouncycastle.crypto.engines.PhotonBeetleEngine.AnonymousClass1 (org.bouncycastle.crypto.engines.PhotonBeetleEngine$1)
.class synthetic Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$org$bouncycastle$crypto$engines$PhotonBeetleEngine$PhotonBeetleParameters:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;->values()[Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$1;->$SwitchMap$org$bouncycastle$crypto$engines$PhotonBeetleEngine$PhotonBeetleParameters:[I

    :try_start_9
    sget-object v1, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;->pb32:Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$1;->$SwitchMap$org$bouncycastle$crypto$engines$PhotonBeetleEngine$PhotonBeetleParameters:[I

    sget-object v1, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;->pb128:Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    return-void
.end method

###### Class org.bouncycastle.crypto.engines.PhotonBeetleEngine.PhotonBeetleParameters (org.bouncycastle.crypto.engines.PhotonBeetleEngine$PhotonBeetleParameters)
.class public final enum Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PhotonBeetleParameters"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;

.field public static final enum pb128:Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;

.field public static final enum pb32:Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;

    const-string v1, "pb32"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;->pb32:Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;

    new-instance v1, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;

    const-string v2, "pb128"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;->pb128:Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;

    filled-new-array {v0, v1}, [Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;

    move-result-object v0

    sput-object v0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;->$VALUES:[Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;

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

.method public static valueOf(Ljava/lang/String;)Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;
    .registers 2

    const-class v0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;

    return-object p0
.end method

.method public static values()[Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;
    .registers 1

    sget-object v0, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;->$VALUES:[Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;

    invoke-virtual {v0}, [Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine$PhotonBeetleParameters;

    return-object v0
.end method
