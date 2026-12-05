###### Class org.bouncycastle.crypto.digests.PhotonBeetleDigest (org.bouncycastle.crypto.digests.PhotonBeetleDigest)
.class public Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;
.super Lorg/bouncycastle/crypto/digests/BufferBaseDigest;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;
    }
.end annotation


# static fields
.field private static final D:I = 0x8

.field private static final SQUEEZE_RATE_INBYTES:I = 0x10


# instance fields
.field private blockCount:I

.field private final state:[B


# direct methods
.method public constructor <init>()V
    .registers 3

    sget-object v0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;->Buffered:Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;

    const/4 v1, 0x4

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;-><init>(Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;I)V

    const/16 v0, 0x20

    iput v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->DigestSize:I

    iget v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->DigestSize:I

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->state:[B

    const-string v0, "Photon-Beetle Hash"

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->algorithmName:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->blockCount:I

    return-void
.end method


# virtual methods
.method public bridge synthetic doFinal([BI)I
    .registers 3

    invoke-super {p0, p1, p2}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->doFinal([BI)I

    move-result p0

    return p0
.end method

.method protected finish([BI)V
    .registers 11

    iget v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->m_bufPos:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_18

    iget v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->blockCount:I

    if-nez v0, :cond_18

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->state:[B

    iget v3, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->DigestSize:I

    sub-int/2addr v3, v2

    aget-byte v2, v0, v3

    xor-int/lit8 v2, v2, 0x20

    int-to-byte v2, v2

    aput-byte v2, v0, v3

    goto/16 :goto_90

    :cond_18
    iget v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->blockCount:I

    const/4 v3, 0x4

    const/4 v4, 0x2

    if-ge v0, v3, :cond_45

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->m_buf:[B

    iget-object v3, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->state:[B

    iget v5, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->blockCount:I

    shl-int/2addr v5, v4

    iget v6, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->m_bufPos:I

    invoke-static {v0, v1, v3, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->state:[B

    iget v3, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->blockCount:I

    shl-int/2addr v3, v4

    iget v4, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->m_bufPos:I

    add-int/2addr v3, v4

    aget-byte v4, v0, v3

    xor-int/2addr v4, v2

    int-to-byte v4, v4

    aput-byte v4, v0, v3

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->state:[B

    iget v3, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->DigestSize:I

    sub-int/2addr v3, v2

    aget-byte v2, v0, v3

    xor-int/lit8 v2, v2, 0x20

    int-to-byte v2, v2

    aput-byte v2, v0, v3

    goto :goto_90

    :cond_45
    if-ne v0, v3, :cond_58

    iget v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->m_bufPos:I

    if-nez v0, :cond_58

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->state:[B

    iget v3, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->DigestSize:I

    sub-int/2addr v3, v2

    aget-byte v2, v0, v3

    xor-int/lit8 v2, v2, 0x40

    int-to-byte v2, v2

    aput-byte v2, v0, v3

    goto :goto_90

    :cond_58
    invoke-static {}, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;->access$000()Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;

    move-result-object v0

    iget-object v3, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->state:[B

    invoke-static {v0, v3}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->photonPermutation(Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;[B)V

    iget v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->m_bufPos:I

    iget-object v3, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->m_buf:[B

    iget-object v5, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->state:[B

    invoke-static {v0, v3, v5}, Lorg/bouncycastle/util/Bytes;->xorTo(I[B[B)V

    iget v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->m_bufPos:I

    iget v3, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->BlockSize:I

    if-ge v0, v3, :cond_7a

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->state:[B

    iget v3, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->m_bufPos:I

    aget-byte v5, v0, v3

    xor-int/2addr v5, v2

    int-to-byte v5, v5

    aput-byte v5, v0, v3

    :cond_7a
    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->state:[B

    iget v3, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->DigestSize:I

    sub-int/2addr v3, v2

    aget-byte v5, v0, v3

    iget v6, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->m_bufPos:I

    iget v7, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->BlockSize:I

    rem-int/2addr v6, v7

    if-nez v6, :cond_89

    goto :goto_8a

    :cond_89
    move v2, v4

    :goto_8a
    shl-int/lit8 v2, v2, 0x5

    xor-int/2addr v2, v5

    int-to-byte v2, v2

    aput-byte v2, v0, v3

    :goto_90
    invoke-static {}, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;->access$000()Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;

    move-result-object v0

    iget-object v2, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->state:[B

    invoke-static {v0, v2}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->photonPermutation(Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;[B)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->state:[B

    const/16 v2, 0x10

    invoke-static {v0, v1, p1, p2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {}, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;->access$000()Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;

    move-result-object v0

    iget-object v3, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->state:[B

    invoke-static {v0, v3}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->photonPermutation(Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;[B)V

    iget-object p0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->state:[B

    add-int/2addr p2, v2

    invoke-static {p0, v1, p1, p2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public bridge synthetic getAlgorithmName()Ljava/lang/String;
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->getAlgorithmName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getByteLength()I
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->getByteLength()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getDigestSize()I
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->getDigestSize()I

    move-result p0

    return p0
.end method

.method protected processBytes([BI)V
    .registers 6

    iget v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->blockCount:I

    const/4 v1, 0x4

    if-ge v0, v1, :cond_f

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->state:[B

    shl-int/lit8 v0, v0, 0x2

    iget v2, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->BlockSize:I

    invoke-static {p1, p2, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_1f

    :cond_f
    invoke-static {}, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;->access$000()Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;

    move-result-object v0

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->state:[B

    invoke-static {v0, v1}, Lorg/bouncycastle/crypto/engines/PhotonBeetleEngine;->photonPermutation(Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;[B)V

    iget v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->BlockSize:I

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->state:[B

    invoke-static {v0, p1, p2, v1}, Lorg/bouncycastle/util/Bytes;->xorTo(I[BI[B)V

    :goto_1f
    iget p1, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->blockCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->blockCount:I

    return-void
.end method

.method public reset()V
    .registers 3

    invoke-super {p0}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->reset()V

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->state:[B

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/bouncycastle/util/Arrays;->fill([BB)V

    iput v1, p0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;->blockCount:I

    return-void
.end method

.method public bridge synthetic update(B)V
    .registers 2

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->update(B)V

    return-void
.end method

.method public bridge synthetic update([BII)V
    .registers 4

    invoke-super {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->update([BII)V

    return-void
.end method

###### Class org.bouncycastle.crypto.digests.PhotonBeetleDigest.Friend (org.bouncycastle.crypto.digests.PhotonBeetleDigest$Friend)
.class public Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Friend"
.end annotation


# static fields
.field private static final INSTANCE:Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;

    invoke-direct {v0}, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;-><init>()V

    sput-object v0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;->INSTANCE:Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;
    .registers 1

    sget-object v0, Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;->INSTANCE:Lorg/bouncycastle/crypto/digests/PhotonBeetleDigest$Friend;

    return-object v0
.end method
