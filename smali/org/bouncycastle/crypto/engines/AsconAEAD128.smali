###### Class org.bouncycastle.crypto.engines.AsconAEAD128 (org.bouncycastle.crypto.engines.AsconAEAD128)
.class public Lorg/bouncycastle/crypto/engines/AsconAEAD128;
.super Lorg/bouncycastle/crypto/engines/AsconBaseEngine;


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;-><init>()V

    const/16 v0, 0x10

    iput v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->BlockSize:I

    iput v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->AADBufferSize:I

    iput v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->MAC_SIZE:I

    iput v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->IV_SIZE:I

    iput v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->KEY_SIZE:I

    const-wide v0, 0x1000808c0001L

    iput-wide v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->ASCON_IV:J

    const-string v0, "Ascon-AEAD128"

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->algorithmName:Ljava/lang/String;

    const/16 v0, 0x8

    iput v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->nr:I

    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->dsep:J

    sget-object v0, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$ProcessingBufferType;->Immediate:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$ProcessingBufferType;

    sget-object v1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperatorType;->Default:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperatorType;

    sget-object v2, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperatorType;->Default:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperatorType;

    invoke-virtual {p0, v0, v1, v2}, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->setInnerMembers(Lorg/bouncycastle/crypto/engines/AEADBaseEngine$ProcessingBufferType;Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperatorType;Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperatorType;)V

    return-void
.end method

.method private finishData(Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;)V
    .registers 7

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v1, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x2:J

    iget-wide v3, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->K0:J

    xor-long/2addr v1, v3

    iput-wide v1, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x2:J

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v1, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x3:J

    iget-wide v3, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->K1:J

    xor-long/2addr v1, v3

    iput-wide v1, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x3:J

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->p(I)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v1, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x3:J

    iget-wide v3, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->K0:J

    xor-long/2addr v1, v3

    iput-wide v1, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x3:J

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v1, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x4:J

    iget-wide v3, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->K1:J

    xor-long/2addr v1, v3

    iput-wide v1, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x4:J

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->m_state:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    return-void
.end method


# virtual methods
.method protected ascon_aeadinit()V
    .registers 12

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->ASCON_IV:J

    iget-wide v3, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->K0:J

    iget-wide v5, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->K1:J

    iget-wide v7, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->N0:J

    iget-wide v9, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->N1:J

    invoke-virtual/range {v0 .. v10}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->set(JJJJJ)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->p(I)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v1, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x3:J

    iget-wide v3, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->K0:J

    xor-long/2addr v1, v3

    iput-wide v1, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x3:J

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v1, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x4:J

    iget-wide v3, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->K1:J

    xor-long/2addr v1, v3

    iput-wide v1, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x4:J

    return-void
.end method

.method public bridge synthetic doFinal([BI)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Lorg/bouncycastle/crypto/InvalidCipherTextException;
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->doFinal([BI)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getAlgorithmName()Ljava/lang/String;
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->getAlgorithmName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getAlgorithmVersion()Ljava/lang/String;
    .registers 1

    const-string p0, "v1.3"

    return-object p0
.end method

.method public bridge synthetic getIVBytesSize()I
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->getIVBytesSize()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getKeyBytesSize()I
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->getKeyBytesSize()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getMac()[B
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->getMac()[B

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getOutputSize(I)I
    .registers 2

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->getOutputSize(I)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getUpdateOutputSize(I)I
    .registers 2

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->getUpdateOutputSize(I)I

    move-result p0

    return p0
.end method

.method public bridge synthetic init(ZLorg/bouncycastle/crypto/CipherParameters;)V
    .registers 3

    invoke-super {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->init(ZLorg/bouncycastle/crypto/CipherParameters;)V

    return-void
.end method

.method protected init([B[B)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lorg/bouncycastle/util/Pack;->littleEndianToLong([BI)J

    move-result-wide v1

    iput-wide v1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->K0:J

    const/16 v1, 0x8

    invoke-static {p1, v1}, Lorg/bouncycastle/util/Pack;->littleEndianToLong([BI)J

    move-result-wide v2

    iput-wide v2, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->K1:J

    invoke-static {p2, v0}, Lorg/bouncycastle/util/Pack;->littleEndianToLong([BI)J

    move-result-wide v2

    iput-wide v2, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->N0:J

    invoke-static {p2, v1}, Lorg/bouncycastle/util/Pack;->littleEndianToLong([BI)J

    move-result-wide p1

    iput-wide p1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->N1:J

    return-void
.end method

.method protected loadBytes([BI)J
    .registers 3

    invoke-static {p1, p2}, Lorg/bouncycastle/util/Pack;->littleEndianToLong([BI)J

    move-result-wide p0

    return-wide p0
.end method

.method protected pad(I)J
    .registers 4

    shl-int/lit8 p0, p1, 0x3

    const-wide/16 v0, 0x1

    shl-long p0, v0, p0

    return-wide p0
.end method

.method public bridge synthetic processAADByte(B)V
    .registers 2

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->processAADByte(B)V

    return-void
.end method

.method public bridge synthetic processAADBytes([BII)V
    .registers 4

    invoke-super {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->processAADBytes([BII)V

    return-void
.end method

.method public bridge synthetic processByte(B[BI)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/bouncycastle/crypto/DataLengthException;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->processByte(B[BI)I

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

    invoke-super/range {p0 .. p5}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->processBytes([BII[BI)I

    move-result p0

    return p0
.end method

.method protected processFinalAAD()V
    .registers 9

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->m_aadPos:I

    iget v1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->BlockSize:I

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-ne v0, v1, :cond_31

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v4, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->m_aad:[B

    invoke-virtual {p0, v1, v3}, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->loadBytes([BI)J

    move-result-wide v6

    xor-long/2addr v4, v6

    iput-wide v4, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v4, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x1:J

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->m_aad:[B

    invoke-virtual {p0, v1, v2}, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->loadBytes([BI)J

    move-result-wide v6

    xor-long/2addr v4, v6

    iput-wide v4, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x1:J

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->m_aadPos:I

    iget v1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->BlockSize:I

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->m_aadPos:I

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget v1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->nr:I

    invoke-virtual {v0, v1}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->p(I)V

    :cond_31
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->m_aad:[B

    iget v1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->m_aadPos:I

    iget v4, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->AADBufferSize:I

    invoke-static {v0, v1, v4, v3}, Lorg/bouncycastle/util/Arrays;->fill([BIIB)V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->m_aadPos:I

    if-lt v0, v2, :cond_61

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v4, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->m_aad:[B

    invoke-static {v1, v3}, Lorg/bouncycastle/util/Pack;->littleEndianToLong([BI)J

    move-result-wide v6

    xor-long v3, v4, v6

    iput-wide v3, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v3, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x1:J

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->m_aad:[B

    invoke-static {v1, v2}, Lorg/bouncycastle/util/Pack;->littleEndianToLong([BI)J

    move-result-wide v1

    iget v5, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->m_aadPos:I

    invoke-virtual {p0, v5}, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->pad(I)J

    move-result-wide v5

    xor-long/2addr v1, v5

    xor-long/2addr v1, v3

    iput-wide v1, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x1:J

    goto :goto_75

    :cond_61
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v1, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->m_aad:[B

    invoke-static {v4, v3}, Lorg/bouncycastle/util/Pack;->littleEndianToLong([BI)J

    move-result-wide v3

    iget v5, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->m_aadPos:I

    invoke-virtual {p0, v5}, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->pad(I)J

    move-result-wide v5

    xor-long/2addr v3, v5

    xor-long/2addr v1, v3

    iput-wide v1, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    :goto_75
    return-void
.end method

.method protected processFinalDecrypt([BI[BI)V
    .registers 15

    const-wide/16 v0, 0x1

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-lt p2, v3, :cond_45

    invoke-static {p1, v2}, Lorg/bouncycastle/util/Pack;->littleEndianToLong([BI)J

    move-result-wide v4

    add-int/lit8 p2, p2, -0x8

    invoke-static {p1, v3, p2}, Lorg/bouncycastle/util/Pack;->littleEndianToLong([BII)J

    move-result-wide v6

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v8, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    xor-long/2addr v8, v4

    invoke-static {v8, v9, p3, p4}, Lorg/bouncycastle/util/Pack;->longToLittleEndian(J[BI)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v8, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x1:J

    xor-long/2addr v8, v6

    add-int/2addr p4, v3

    invoke-static {v8, v9, p3, p4, p2}, Lorg/bouncycastle/util/Pack;->longToLittleEndian(J[BII)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iput-wide v4, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide p3, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x1:J

    shl-int/lit8 v2, p2, 0x3

    shl-long/2addr v0, v2

    neg-long v0, v0

    and-long/2addr p3, v0

    iput-wide p3, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x1:J

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide p3, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x1:J

    or-long/2addr p3, v6

    iput-wide p3, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x1:J

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide p3, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x1:J

    invoke-virtual {p0, p2}, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->pad(I)J

    move-result-wide v0

    xor-long p2, p3, v0

    iput-wide p2, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x1:J

    goto :goto_71

    :cond_45
    if-eqz p2, :cond_65

    invoke-static {p1, v2, p2}, Lorg/bouncycastle/util/Pack;->littleEndianToLong([BII)J

    move-result-wide v2

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v4, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    xor-long/2addr v4, v2

    invoke-static {v4, v5, p3, p4, p2}, Lorg/bouncycastle/util/Pack;->longToLittleEndian(J[BII)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide p3, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    shl-int/lit8 v4, p2, 0x3

    shl-long/2addr v0, v4

    neg-long v0, v0

    and-long/2addr p3, v0

    iput-wide p3, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide p3, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    or-long/2addr p3, v2

    iput-wide p3, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    :cond_65
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide p3, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    invoke-virtual {p0, p2}, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->pad(I)J

    move-result-wide v0

    xor-long p2, p3, v0

    iput-wide p2, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    :goto_71
    sget-object p1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;->DecFinal:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->finishData(Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;)V

    return-void
.end method

.method protected processFinalEncrypt([BI[BI)V
    .registers 12

    const/4 v0, 0x0

    const/16 v1, 0x8

    if-lt p2, v1, :cond_39

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v3, v2, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    invoke-static {p1, v0}, Lorg/bouncycastle/util/Pack;->littleEndianToLong([BI)J

    move-result-wide v5

    xor-long/2addr v3, v5

    iput-wide v3, v2, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    add-int/lit8 p2, p2, -0x8

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v2, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x1:J

    invoke-static {p1, v1, p2}, Lorg/bouncycastle/util/Pack;->littleEndianToLong([BII)J

    move-result-wide v4

    xor-long/2addr v2, v4

    iput-wide v2, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x1:J

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v2, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    invoke-static {v2, v3, p3, p4}, Lorg/bouncycastle/util/Pack;->longToLittleEndian(J[BI)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v2, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x1:J

    add-int/2addr p4, v1

    invoke-static {v2, v3, p3, p4}, Lorg/bouncycastle/util/Pack;->longToLittleEndian(J[BI)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide p3, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x1:J

    invoke-virtual {p0, p2}, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->pad(I)J

    move-result-wide v0

    xor-long p2, p3, v0

    iput-wide p2, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x1:J

    goto :goto_59

    :cond_39
    if-eqz p2, :cond_4d

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v2, v1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    invoke-static {p1, v0, p2}, Lorg/bouncycastle/util/Pack;->littleEndianToLong([BII)J

    move-result-wide v4

    xor-long/2addr v2, v4

    iput-wide v2, v1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v0, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    invoke-static {v0, v1, p3, p4, p2}, Lorg/bouncycastle/util/Pack;->longToLittleEndian(J[BII)V

    :cond_4d
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide p3, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    invoke-virtual {p0, p2}, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->pad(I)J

    move-result-wide v0

    xor-long p2, p3, v0

    iput-wide p2, p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    :goto_59
    sget-object p1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;->EncFinal:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/AsconAEAD128;->finishData(Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;)V

    return-void
.end method

.method public bridge synthetic reset()V
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AsconBaseEngine;->reset()V

    return-void
.end method

.method protected setBytes(J[BI)V
    .registers 5

    invoke-static {p1, p2, p3, p4}, Lorg/bouncycastle/util/Pack;->longToLittleEndian(J[BI)V

    return-void
.end method
