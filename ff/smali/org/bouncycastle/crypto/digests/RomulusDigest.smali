###### Class org.bouncycastle.crypto.digests.RomulusDigest (org.bouncycastle.crypto.digests.RomulusDigest)
.class public Lorg/bouncycastle/crypto/digests/RomulusDigest;
.super Lorg/bouncycastle/crypto/digests/BufferBaseDigest;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/crypto/digests/RomulusDigest$Friend;
    }
.end annotation


# instance fields
.field private final g:[B

.field private final h:[B


# direct methods
.method public constructor <init>()V
    .registers 4

    sget-object v0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;->Immediate:Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;

    const/16 v1, 0x20

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;-><init>(Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;I)V

    const/16 v0, 0x10

    new-array v2, v0, [B

    iput-object v2, p0, Lorg/bouncycastle/crypto/digests/RomulusDigest;->h:[B

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/RomulusDigest;->g:[B

    iput v1, p0, Lorg/bouncycastle/crypto/digests/RomulusDigest;->DigestSize:I

    const-string v0, "Romulus Hash"

    iput-object v0, p0, Lorg/bouncycastle/crypto/digests/RomulusDigest;->algorithmName:Ljava/lang/String;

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
    .registers 8

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/RomulusDigest;->m_buf:[B

    iget v1, p0, Lorg/bouncycastle/crypto/digests/RomulusDigest;->m_bufPos:I

    const/16 v2, 0x1f

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lorg/bouncycastle/util/Arrays;->fill([BIIB)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/RomulusDigest;->m_buf:[B

    iget v1, p0, Lorg/bouncycastle/crypto/digests/RomulusDigest;->m_bufPos:I

    and-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, v0, v2

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/RomulusDigest;->h:[B

    aget-byte v1, v0, v3

    xor-int/lit8 v1, v1, 0x2

    int-to-byte v1, v1

    aput-byte v1, v0, v3

    invoke-static {}, Lorg/bouncycastle/crypto/digests/RomulusDigest$Friend;->access$000()Lorg/bouncycastle/crypto/digests/RomulusDigest$Friend;

    move-result-object v0

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/RomulusDigest;->h:[B

    iget-object v2, p0, Lorg/bouncycastle/crypto/digests/RomulusDigest;->g:[B

    iget-object v4, p0, Lorg/bouncycastle/crypto/digests/RomulusDigest;->m_buf:[B

    invoke-static {v0, v1, v2, v4, v3}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->hirose_128_128_256(Lorg/bouncycastle/crypto/digests/RomulusDigest$Friend;[B[B[BI)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/RomulusDigest;->h:[B

    const/16 v1, 0x10

    invoke-static {v0, v3, p1, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p0, p0, Lorg/bouncycastle/crypto/digests/RomulusDigest;->g:[B

    add-int/2addr p2, v1

    invoke-static {p0, v3, p1, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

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
    .registers 5

    invoke-static {}, Lorg/bouncycastle/crypto/digests/RomulusDigest$Friend;->access$000()Lorg/bouncycastle/crypto/digests/RomulusDigest$Friend;

    move-result-object v0

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/RomulusDigest;->h:[B

    iget-object p0, p0, Lorg/bouncycastle/crypto/digests/RomulusDigest;->g:[B

    invoke-static {v0, v1, p0, p1, p2}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->hirose_128_128_256(Lorg/bouncycastle/crypto/digests/RomulusDigest$Friend;[B[B[BI)V

    return-void
.end method

.method public reset()V
    .registers 2

    invoke-super {p0}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->reset()V

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/RomulusDigest;->h:[B

    invoke-static {v0}, Lorg/bouncycastle/util/Arrays;->clear([B)V

    iget-object p0, p0, Lorg/bouncycastle/crypto/digests/RomulusDigest;->g:[B

    invoke-static {p0}, Lorg/bouncycastle/util/Arrays;->clear([B)V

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

###### Class org.bouncycastle.crypto.digests.RomulusDigest.Friend (org.bouncycastle.crypto.digests.RomulusDigest$Friend)
.class public Lorg/bouncycastle/crypto/digests/RomulusDigest$Friend;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/digests/RomulusDigest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Friend"
.end annotation


# static fields
.field private static final INSTANCE:Lorg/bouncycastle/crypto/digests/RomulusDigest$Friend;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lorg/bouncycastle/crypto/digests/RomulusDigest$Friend;

    invoke-direct {v0}, Lorg/bouncycastle/crypto/digests/RomulusDigest$Friend;-><init>()V

    sput-object v0, Lorg/bouncycastle/crypto/digests/RomulusDigest$Friend;->INSTANCE:Lorg/bouncycastle/crypto/digests/RomulusDigest$Friend;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lorg/bouncycastle/crypto/digests/RomulusDigest$Friend;
    .registers 1

    sget-object v0, Lorg/bouncycastle/crypto/digests/RomulusDigest$Friend;->INSTANCE:Lorg/bouncycastle/crypto/digests/RomulusDigest$Friend;

    return-object v0
.end method
