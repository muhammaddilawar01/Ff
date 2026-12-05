###### Class org.bouncycastle.crypto.engines.ElephantEngine (org.bouncycastle.crypto.engines.ElephantEngine)
.class public Lorg/bouncycastle/crypto/engines/ElephantEngine;
.super Lorg/bouncycastle/crypto/engines/AEADBaseEngine;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;,
        Lorg/bouncycastle/crypto/engines/ElephantEngine$Dumbo;,
        Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;,
        Lorg/bouncycastle/crypto/engines/ElephantEngine$Jumbo;,
        Lorg/bouncycastle/crypto/engines/ElephantEngine$Permutation;,
        Lorg/bouncycastle/crypto/engines/ElephantEngine$Spongent;
    }
.end annotation


# instance fields
.field private ad:[B

.field private adOff:I

.field private adlen:I

.field private final buffer:[B

.field private current_mask:[B

.field private expanded_key:[B

.field private final instance:Lorg/bouncycastle/crypto/engines/ElephantEngine$Permutation;

.field private nb_its:I

.field private next_mask:[B

.field private npub:[B

.field private previous_mask:[B

.field private final previous_outputMessage:[B

.field private final tag_buffer:[B


# direct methods
.method public constructor <init>(Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;)V
    .registers 5

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;-><init>()V

    const/16 v0, 0x10

    iput v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->KEY_SIZE:I

    const/16 v1, 0xc

    iput v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->IV_SIZE:I

    sget-object v1, Lorg/bouncycastle/crypto/engines/ElephantEngine$1;->$SwitchMap$org$bouncycastle$crypto$engines$ElephantEngine$ElephantParameters:[I

    invoke-virtual {p1}, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;->ordinal()I

    move-result p1

    aget p1, v1, p1

    const/4 v1, 0x1

    const/16 v2, 0x8

    if-eq p1, v1, :cond_4b

    const/4 v1, 0x2

    if-eq p1, v1, :cond_39

    const/4 v1, 0x3

    if-ne p1, v1, :cond_31

    const/16 p1, 0x19

    iput p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    new-instance p1, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;

    const/4 v1, 0x0

    invoke-direct {p1, p0, v1}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;-><init>(Lorg/bouncycastle/crypto/engines/ElephantEngine;Lorg/bouncycastle/crypto/engines/ElephantEngine$1;)V

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->instance:Lorg/bouncycastle/crypto/engines/ElephantEngine$Permutation;

    const-string p1, "Elephant 200 AEAD"

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->algorithmName:Ljava/lang/String;

    iput v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->MAC_SIZE:I

    goto :goto_5c

    :cond_31
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid parameter settings for Elephant"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_39
    const/16 p1, 0x16

    iput p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    new-instance p1, Lorg/bouncycastle/crypto/engines/ElephantEngine$Jumbo;

    invoke-direct {p1, p0}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Jumbo;-><init>(Lorg/bouncycastle/crypto/engines/ElephantEngine;)V

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->instance:Lorg/bouncycastle/crypto/engines/ElephantEngine$Permutation;

    const-string p1, "Elephant 176 AEAD"

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->algorithmName:Ljava/lang/String;

    iput v2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->MAC_SIZE:I

    goto :goto_5c

    :cond_4b
    const/16 p1, 0x14

    iput p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    new-instance p1, Lorg/bouncycastle/crypto/engines/ElephantEngine$Dumbo;

    invoke-direct {p1, p0}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Dumbo;-><init>(Lorg/bouncycastle/crypto/engines/ElephantEngine;)V

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->instance:Lorg/bouncycastle/crypto/engines/ElephantEngine$Permutation;

    iput v2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->MAC_SIZE:I

    const-string p1, "Elephant 160 AEAD"

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->algorithmName:Ljava/lang/String;

    :goto_5c
    iget p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->tag_buffer:[B

    iget p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->previous_mask:[B

    iget p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->current_mask:[B

    iget p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->next_mask:[B

    iget p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    iget p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->previous_outputMessage:[B

    sget-object p1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$ProcessingBufferType;->Immediate:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$ProcessingBufferType;

    sget-object v0, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperatorType;->Stream:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperatorType;

    sget-object v1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperatorType;->Counter:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperatorType;

    invoke-virtual {p0, p1, v0, v1}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->setInnerMembers(Lorg/bouncycastle/crypto/engines/AEADBaseEngine$ProcessingBufferType;Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperatorType;Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperatorType;)V

    return-void
.end method

.method private absorbAAD()V
    .registers 4

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    invoke-direct {p0, v0}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->processAADBytes([B)V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->next_mask:[B

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    invoke-static {v0, v1, v2}, Lorg/bouncycastle/util/Bytes;->xorTo(I[B[B)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->instance:Lorg/bouncycastle/crypto/engines/ElephantEngine$Permutation;

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    invoke-interface {v0, v1}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Permutation;->permutation([B)V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->next_mask:[B

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    invoke-static {v0, v1, v2}, Lorg/bouncycastle/util/Bytes;->xorTo(I[B[B)V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->tag_buffer:[B

    invoke-static {v0, v1, p0}, Lorg/bouncycastle/util/Bytes;->xorTo(I[B[B)V

    return-void
.end method

.method private absorbCiphertext()V
    .registers 5

    iget v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->previous_mask:[B

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->next_mask:[B

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    invoke-static {v0, v1, v2, v3}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->xorTo(I[B[B[B)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->instance:Lorg/bouncycastle/crypto/engines/ElephantEngine$Permutation;

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    invoke-interface {v0, v1}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Permutation;->permutation([B)V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->previous_mask:[B

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->next_mask:[B

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    invoke-static {v0, v1, v2, v3}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->xorTo(I[B[B[B)V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->tag_buffer:[B

    invoke-static {v0, v1, p0}, Lorg/bouncycastle/util/Bytes;->xorTo(I[B[B)V

    return-void
.end method

.method static synthetic access$100(Lorg/bouncycastle/crypto/engines/ElephantEngine;)[B
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->next_mask:[B

    return-object p0
.end method

.method static synthetic access$200(Lorg/bouncycastle/crypto/engines/ElephantEngine;)[B
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->current_mask:[B

    return-object p0
.end method

.method static synthetic access$300(Lorg/bouncycastle/crypto/engines/ElephantEngine;B)B
    .registers 2

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->rotl(B)B

    move-result p0

    return p0
.end method

.method private computeCipherBlock([BII[BI)V
    .registers 11

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->npub:[B

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    iget v2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->IV_SIZE:I

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    iget v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->IV_SIZE:I

    iget v2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    invoke-static {v0, v1, v2, v3}, Ljava/util/Arrays;->fill([BIIB)V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->current_mask:[B

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->next_mask:[B

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    invoke-static {v0, v1, v2, v4}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->xorTo(I[B[B[B)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->instance:Lorg/bouncycastle/crypto/engines/ElephantEngine$Permutation;

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    invoke-interface {v0, v1}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Permutation;->permutation([B)V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->current_mask:[B

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->next_mask:[B

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    invoke-static {v0, v1, v2, v4}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->xorTo(I[B[B[B)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    invoke-static {p3, p1, p2, v0}, Lorg/bouncycastle/util/Bytes;->xorTo(I[BI[B)V

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    invoke-static {p0, v3, p4, p5, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method private lfsr_step()V
    .registers 5

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->instance:Lorg/bouncycastle/crypto/engines/ElephantEngine$Permutation;

    invoke-interface {v0}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Permutation;->lfsr_step()V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->current_mask:[B

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->next_mask:[B

    iget p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    const/4 v2, 0x1

    sub-int/2addr p0, v2

    const/4 v3, 0x0

    invoke-static {v0, v2, v1, v3, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method private processAADBytes([B)V
    .registers 11

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;->ord:I

    const/4 v1, 0x6

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v0, v3, :cond_37

    if-eq v0, v2, :cond_27

    const/4 v5, 0x5

    if-eq v0, v5, :cond_12

    if-eq v0, v1, :cond_27

    goto :goto_35

    :cond_12
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->expanded_key:[B

    iget-object v5, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->current_mask:[B

    iget v6, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    invoke-static {v0, v4, v5, v4, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->npub:[B

    iget v5, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->IV_SIZE:I

    invoke-static {v0, v4, p1, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->IV_SIZE:I

    sget-object v5, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;->DecAad:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    goto :goto_4b

    :cond_27
    iget v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->adOff:I

    iget v5, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->adlen:I

    if-ne v0, v5, :cond_35

    iget p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    invoke-static {p1, v4, p0, v4}, Ljava/util/Arrays;->fill([BIIB)V

    aput-byte v3, p1, v4

    return-void

    :cond_35
    :goto_35
    move v0, v4

    goto :goto_4d

    :cond_37
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->expanded_key:[B

    iget-object v5, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->current_mask:[B

    iget v6, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    invoke-static {v0, v4, v5, v4, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->npub:[B

    iget v5, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->IV_SIZE:I

    invoke-static {v0, v4, p1, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->IV_SIZE:I

    sget-object v5, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;->EncAad:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    :goto_4b
    iput-object v5, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    :goto_4d
    iget v5, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    sub-int/2addr v5, v0

    iget v6, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->adlen:I

    iget v7, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->adOff:I

    sub-int/2addr v6, v7

    if-gt v5, v6, :cond_62

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->ad:[B

    invoke-static {v1, v7, p1, v0, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->adOff:I

    add-int/2addr p1, v5

    iput p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->adOff:I

    goto :goto_85

    :cond_62
    if-lez v6, :cond_6e

    iget-object v8, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->ad:[B

    invoke-static {v8, v7, p1, v0, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v7, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->adOff:I

    add-int/2addr v7, v6

    iput v7, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->adOff:I

    :cond_6e
    add-int/2addr v6, v0

    add-int/2addr v0, v5

    invoke-static {p1, v6, v0, v4}, Ljava/util/Arrays;->fill([BIIB)V

    aput-byte v3, p1, v6

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    iget p1, p1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;->ord:I

    if-eq p1, v2, :cond_81

    if-eq p1, v1, :cond_7e

    goto :goto_85

    :cond_7e
    sget-object p1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;->DecData:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    goto :goto_83

    :cond_81
    sget-object p1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;->EncData:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    :goto_83
    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    :goto_85
    return-void
.end method

.method private processBuffer([BI[BILorg/bouncycastle/crypto/engines/AEADBaseEngine$State;)V
    .registers 14

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    sget-object v1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;->DecInit:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    if-eq v0, v1, :cond_c

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    sget-object v1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;->EncInit:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    if-ne v0, v1, :cond_f

    :cond_c
    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->processFinalAAD()V

    :cond_f
    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->lfsr_step()V

    iget v5, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v6, p3

    move v7, p4

    invoke-direct/range {v2 .. v7}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->computeCipherBlock([BII[BI)V

    iget p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->nb_its:I

    if-lez p1, :cond_2d

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->previous_outputMessage:[B

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    iget p3, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    const/4 p4, 0x0

    invoke-static {p1, p4, p2, p4, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->absorbCiphertext()V

    :cond_2d
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    if-eq p1, p5, :cond_34

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->absorbAAD()V

    :cond_34
    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->swapMasks()V

    iget p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->nb_its:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->nb_its:I

    return-void
.end method

.method private processBytes([B[BIIIIII)V
    .registers 25

    move-object/from16 v6, p0

    move/from16 v7, p5

    move/from16 v8, p7

    iget v0, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    new-array v9, v0, [B

    iget v0, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->nb_its:I

    const/4 v10, 0x0

    move/from16 v11, p3

    move/from16 v13, p4

    move v12, v0

    move v14, v10

    :goto_13
    if-ge v12, v13, :cond_9f

    add-int/lit8 v0, v7, -0x1

    if-ne v12, v0, :cond_1f

    iget v0, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    mul-int/2addr v0, v12

    sub-int v0, v8, v0

    goto :goto_21

    :cond_1f
    iget v0, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    :goto_21
    move v15, v0

    invoke-direct/range {p0 .. p0}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->lfsr_step()V

    if-ge v12, v7, :cond_47

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v14

    move v3, v15

    move-object/from16 v4, p2

    move v5, v11

    invoke-direct/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->computeCipherBlock([BII[BI)V

    iget-boolean v0, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->forEncryption:Z

    if-eqz v0, :cond_3f

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    invoke-static {v0, v10, v9, v10, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object/from16 v0, p1

    goto :goto_44

    :cond_3f
    move-object/from16 v0, p1

    invoke-static {v0, v14, v9, v10, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_44
    add-int/2addr v11, v15

    add-int/2addr v14, v15

    goto :goto_49

    :cond_47
    move-object/from16 v0, p1

    :goto_49
    move/from16 v1, p6

    if-lez v12, :cond_8a

    if-gt v12, v1, :cond_8a

    add-int/lit8 v2, v12, -0x1

    iget v3, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    mul-int/2addr v2, v3

    const/4 v3, 0x1

    if-ne v2, v8, :cond_63

    iget-object v2, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    iget v4, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    invoke-static {v2, v3, v4, v10}, Ljava/util/Arrays;->fill([BIIB)V

    iget-object v2, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    aput-byte v3, v2, v10

    goto :goto_87

    :cond_63
    sub-int v2, v8, v2

    iget v4, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    if-gt v4, v2, :cond_73

    iget-object v2, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->previous_outputMessage:[B

    iget-object v3, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    iget v4, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    invoke-static {v2, v10, v3, v10, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_87

    :cond_73
    if-lez v2, :cond_87

    iget-object v4, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->previous_outputMessage:[B

    iget-object v5, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    invoke-static {v4, v10, v5, v10, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v4, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    iget v5, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    invoke-static {v4, v2, v5, v10}, Ljava/util/Arrays;->fill([BIIB)V

    iget-object v4, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->buffer:[B

    aput-byte v3, v4, v2

    :cond_87
    :goto_87
    invoke-direct/range {p0 .. p0}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->absorbCiphertext()V

    :cond_8a
    add-int/lit8 v12, v12, 0x1

    move/from16 v2, p8

    if-ge v12, v2, :cond_93

    invoke-direct/range {p0 .. p0}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->absorbAAD()V

    :cond_93
    invoke-direct/range {p0 .. p0}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->swapMasks()V

    iget-object v3, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->previous_outputMessage:[B

    iget v4, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    invoke-static {v9, v10, v3, v10, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_13

    :cond_9f
    iput v12, v6, Lorg/bouncycastle/crypto/engines/ElephantEngine;->nb_its:I

    return-void
.end method

.method private rotl(B)B
    .registers 2

    shl-int/lit8 p0, p1, 0x1

    and-int/lit16 p1, p1, 0xff

    ushr-int/lit8 p1, p1, 0x7

    or-int/2addr p0, p1

    int-to-byte p0, p0

    return p0
.end method

.method private swapMasks()V
    .registers 3

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->previous_mask:[B

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->current_mask:[B

    iput-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->previous_mask:[B

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->next_mask:[B

    iput-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->current_mask:[B

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->next_mask:[B

    return-void
.end method

.method public static xorTo(I[B[B[B)V
    .registers 8

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p0, :cond_11

    aget-byte v1, p3, v0

    aget-byte v2, p1, v0

    aget-byte v3, p2, v0

    xor-int/2addr v2, v3

    xor-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, p3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_11
    return-void
.end method


# virtual methods
.method protected checkAAD()V
    .registers 3

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;->ord:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_40

    const/4 v1, 0x4

    if-eq v0, v1, :cond_27

    const/4 v1, 0x7

    if-eq v0, v1, :cond_e

    return-void

    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->algorithmName:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " cannot process AAD when the length of the plaintext to be processed exceeds the a block size"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_27
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->algorithmName:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " cannot be reused for encryption"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_40
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->algorithmName:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " cannot process AAD when the length of the ciphertext to be processed exceeds the a block size"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected checkData(Z)Z
    .registers 3

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    iget p1, p1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;->ord:I

    packed-switch p1, :pswitch_data_42

    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->getAlgorithmName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " needs to be initialized"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_22
    const/4 p0, 0x0

    return p0

    :pswitch_24
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->getAlgorithmName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " cannot be reused for encryption"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_3f
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_42
    .packed-switch 0x1
        :pswitch_3f
        :pswitch_3f
        :pswitch_3f
        :pswitch_24
        :pswitch_22
        :pswitch_22
        :pswitch_22
    .end packed-switch
.end method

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

    invoke-virtual {p0, p1}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->finishAAD2(Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;)V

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

.method public getOutputSize(I)I
    .registers 5

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;->ord:I

    if-eqz v0, :cond_2a

    const/4 v1, 0x1

    if-eq v0, v1, :cond_23

    const/4 v1, 0x2

    if-eq v0, v1, :cond_23

    const/4 v1, 0x3

    if-eq v0, v1, :cond_23

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-eq v0, v1, :cond_22

    const/16 v1, 0x8

    if-eq v0, v1, :cond_22

    iget v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->m_bufPos:I

    add-int/2addr p1, v0

    iget p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->MAC_SIZE:I

    sub-int/2addr p1, p0

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    :cond_22
    return v2

    :cond_23
    iget v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->m_bufPos:I

    add-int/2addr p1, v0

    iget p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->MAC_SIZE:I

    add-int/2addr p1, p0

    return p1

    :cond_2a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->algorithmName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " needs call init function before getUpdateOutputSize"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getUpdateOutputSize(I)I
    .registers 4

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;->ord:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_46

    iget v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->m_bufPos:I

    add-int/2addr p1, v0

    iget p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->MAC_SIZE:I

    sub-int/2addr p1, p0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    :pswitch_13
    iget v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->m_bufPos:I

    add-int/2addr v0, p1

    iget p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->MAC_SIZE:I

    sub-int/2addr v0, p1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    rem-int p0, p1, p0

    sub-int/2addr p1, p0

    return p1

    :pswitch_23
    return v1

    :pswitch_24
    iget v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->m_bufPos:I

    add-int/2addr v0, p1

    iget p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    rem-int p0, v0, p0

    sub-int/2addr v0, p0

    return v0

    :pswitch_2d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->algorithmName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " needs call init function before getUpdateOutputSize"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_data_46
    .packed-switch 0x0
        :pswitch_2d
        :pswitch_24
        :pswitch_24
        :pswitch_24
        :pswitch_23
        :pswitch_13
        :pswitch_13
        :pswitch_13
        :pswitch_23
    .end packed-switch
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

    iput-object p2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->npub:[B

    iget p2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    new-array p2, p2, [B

    iput-object p2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->expanded_key:[B

    const/4 v0, 0x0

    iget v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->KEY_SIZE:I

    invoke-static {p1, v0, p2, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->instance:Lorg/bouncycastle/crypto/engines/ElephantEngine$Permutation;

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->expanded_key:[B

    invoke-interface {p1, p0}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Permutation;->permutation([B)V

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
    .registers 3

    return-void
.end method

.method protected processBufferDecrypt([BI[BI)V
    .registers 11

    sget-object v5, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;->DecData:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->processBuffer([BI[BILorg/bouncycastle/crypto/engines/AEADBaseEngine$State;)V

    iget-object p3, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->previous_outputMessage:[B

    const/4 p4, 0x0

    iget p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    invoke-static {p1, p2, p3, p4, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method protected processBufferEncrypt([BI[BI)V
    .registers 11

    sget-object v5, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;->EncData:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->processBuffer([BI[BILorg/bouncycastle/crypto/engines/AEADBaseEngine$State;)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->previous_outputMessage:[B

    const/4 p2, 0x0

    iget p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    invoke-static {p3, p4, p1, p2, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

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
    .registers 3

    iget v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->adOff:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1f

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->aadOperator:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperator;

    check-cast v0, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$StreamAADOperator;

    invoke-virtual {v0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$StreamAADOperator;->getBytes()[B

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->ad:[B

    const/4 v0, 0x0

    iput v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->adOff:I

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->aadOperator:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperator;

    invoke-interface {v0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperator;->getLen()I

    move-result v0

    iput v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->adlen:I

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->aadOperator:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperator;

    invoke-interface {v0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperator;->reset()V

    :cond_1f
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->m_state:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;->ord:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2a

    const/4 v1, 0x5

    if-eq v0, v1, :cond_2a

    goto :goto_2f

    :cond_2a
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->tag_buffer:[B

    invoke-direct {p0, v0}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->processAADBytes([B)V

    :goto_2f
    return-void
.end method

.method protected processFinalBlock([BI)V
    .registers 15

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->dataOperator:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperator;

    invoke-interface {v0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperator;->getLen()I

    move-result v0

    iget-boolean v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->forEncryption:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_d

    move v1, v2

    goto :goto_f

    :cond_d
    iget v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->MAC_SIZE:I

    :goto_f
    sub-int v10, v0, v1

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->processFinalAAD()V

    iget v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    div-int v0, v10, v0

    add-int/lit8 v9, v0, 0x1

    iget v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    rem-int v1, v10, v1

    if-eqz v1, :cond_22

    move v8, v9

    goto :goto_23

    :cond_22
    move v8, v0

    :goto_23
    iget v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->IV_SIZE:I

    iget v3, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->adlen:I

    add-int/2addr v1, v3

    iget v3, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    div-int/2addr v1, v3

    add-int/lit8 v11, v1, 0x1

    add-int/lit8 v0, v0, 0x2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v7

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->m_buf:[B

    move-object v3, p0

    move-object v5, p1

    move v6, p2

    invoke-direct/range {v3 .. v11}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->processBytes([B[BIIIIII)V

    iget p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->expanded_key:[B

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->tag_buffer:[B

    invoke-static {p1, p2, v0}, Lorg/bouncycastle/util/Bytes;->xorTo(I[B[B)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->instance:Lorg/bouncycastle/crypto/engines/ElephantEngine$Permutation;

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->tag_buffer:[B

    invoke-interface {p1, p2}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Permutation;->permutation([B)V

    iget p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->expanded_key:[B

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->tag_buffer:[B

    invoke-static {p1, p2, v0}, Lorg/bouncycastle/util/Bytes;->xorTo(I[B[B)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->tag_buffer:[B

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->mac:[B

    iget p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->MAC_SIZE:I

    invoke-static {p1, v2, p2, v2, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public bridge synthetic reset()V
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->reset()V

    return-void
.end method

.method protected reset(Z)V
    .registers 3

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->reset(Z)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->tag_buffer:[B

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ljava/util/Arrays;->fill([BB)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->previous_outputMessage:[B

    invoke-static {p1, v0}, Ljava/util/Arrays;->fill([BB)V

    iput v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->nb_its:I

    const/4 p1, -0x1

    iput p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine;->adOff:I

    return-void
.end method

###### Class org.bouncycastle.crypto.engines.ElephantEngine.AnonymousClass1 (org.bouncycastle.crypto.engines.ElephantEngine$1)
.class synthetic Lorg/bouncycastle/crypto/engines/ElephantEngine$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/ElephantEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$org$bouncycastle$crypto$engines$ElephantEngine$ElephantParameters:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;->values()[Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lorg/bouncycastle/crypto/engines/ElephantEngine$1;->$SwitchMap$org$bouncycastle$crypto$engines$ElephantEngine$ElephantParameters:[I

    :try_start_9
    sget-object v1, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;->elephant160:Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lorg/bouncycastle/crypto/engines/ElephantEngine$1;->$SwitchMap$org$bouncycastle$crypto$engines$ElephantEngine$ElephantParameters:[I

    sget-object v1, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;->elephant176:Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lorg/bouncycastle/crypto/engines/ElephantEngine$1;->$SwitchMap$org$bouncycastle$crypto$engines$ElephantEngine$ElephantParameters:[I

    sget-object v1, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;->elephant200:Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    return-void
.end method

###### Class org.bouncycastle.crypto.engines.ElephantEngine.Delirium (org.bouncycastle.crypto.engines.ElephantEngine$Delirium)
.class Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/engines/ElephantEngine$Permutation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/ElephantEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Delirium"
.end annotation


# static fields
.field private static final nRounds:I = 0x12


# instance fields
.field private final KeccakRhoOffsets:[I

.field private final KeccakRoundConstants:[B

.field final synthetic this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;


# direct methods
.method private constructor <init>(Lorg/bouncycastle/crypto/engines/ElephantEngine;)V
    .registers 2

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x12

    new-array p1, p1, [B

    fill-array-data p1, :array_18

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->KeccakRoundConstants:[B

    const/16 p1, 0x19

    new-array p1, p1, [I

    fill-array-data p1, :array_26

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->KeccakRhoOffsets:[I

    return-void

    :array_18
    .array-data 1
        0x1t
        -0x7et
        -0x76t
        0x0t
        -0x75t
        0x1t
        -0x7ft
        0x9t
        -0x76t
        -0x78t
        0x9t
        0xat
        -0x75t
        -0x75t
        -0x77t
        0x3t
        0x2t
        -0x80t
    .end array-data

    nop

    :array_26
    .array-data 4
        0x0
        0x1
        0x6
        0x4
        0x3
        0x4
        0x4
        0x6
        0x7
        0x4
        0x3
        0x2
        0x3
        0x1
        0x7
        0x1
        0x5
        0x7
        0x5
        0x0
        0x2
        0x2
        0x5
        0x0
        0x6
    .end array-data
.end method

.method synthetic constructor <init>(Lorg/bouncycastle/crypto/engines/ElephantEngine;Lorg/bouncycastle/crypto/engines/ElephantEngine$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;-><init>(Lorg/bouncycastle/crypto/engines/ElephantEngine;)V

    return-void
.end method

.method private KeccakP200Round([BI)V
    .registers 12

    const/16 v0, 0x19

    new-array v0, v0, [B

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    const/4 v3, 0x5

    if-ge v2, v3, :cond_1e

    move v4, v1

    :goto_a
    if-ge v4, v3, :cond_1b

    aget-byte v5, v0, v2

    invoke-direct {p0, v2, v4}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->index(II)I

    move-result v6

    aget-byte v6, p1, v6

    xor-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, v0, v2

    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    :cond_1b
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_1e
    move v2, v1

    :goto_1f
    if-ge v2, v3, :cond_39

    add-int/lit8 v4, v2, 0x5

    add-int/lit8 v5, v2, 0x1

    rem-int/lit8 v6, v5, 0x5

    aget-byte v6, v0, v6

    const/4 v7, 0x1

    invoke-direct {p0, v6, v7}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->ROL8(BI)B

    move-result v6

    add-int/lit8 v2, v2, 0x4

    rem-int/2addr v2, v3

    aget-byte v2, v0, v2

    xor-int/2addr v2, v6

    int-to-byte v2, v2

    aput-byte v2, v0, v4

    move v2, v5

    goto :goto_1f

    :cond_39
    move v2, v1

    :goto_3a
    if-ge v2, v3, :cond_53

    move v4, v1

    :goto_3d
    if-ge v4, v3, :cond_50

    invoke-direct {p0, v2, v4}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->index(II)I

    move-result v5

    aget-byte v6, p1, v5

    add-int/lit8 v7, v2, 0x5

    aget-byte v7, v0, v7

    xor-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, p1, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_3d

    :cond_50
    add-int/lit8 v2, v2, 0x1

    goto :goto_3a

    :cond_53
    move v2, v1

    :goto_54
    if-ge v2, v3, :cond_77

    move v4, v1

    :goto_57
    if-ge v4, v3, :cond_74

    invoke-direct {p0, v2, v4}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->index(II)I

    move-result v5

    invoke-direct {p0, v2, v4}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->index(II)I

    move-result v6

    aget-byte v6, p1, v6

    iget-object v7, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->KeccakRhoOffsets:[I

    invoke-direct {p0, v2, v4}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->index(II)I

    move-result v8

    aget v7, v7, v8

    invoke-direct {p0, v6, v7}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->ROL8(BI)B

    move-result v6

    aput-byte v6, v0, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_57

    :cond_74
    add-int/lit8 v2, v2, 0x1

    goto :goto_54

    :cond_77
    move v2, v1

    :goto_78
    if-ge v2, v3, :cond_95

    move v4, v1

    :goto_7b
    if-ge v4, v3, :cond_92

    mul-int/lit8 v5, v2, 0x2

    mul-int/lit8 v6, v4, 0x3

    add-int/2addr v5, v6

    rem-int/2addr v5, v3

    invoke-direct {p0, v4, v5}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->index(II)I

    move-result v5

    invoke-direct {p0, v2, v4}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->index(II)I

    move-result v6

    aget-byte v6, v0, v6

    aput-byte v6, p1, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_7b

    :cond_92
    add-int/lit8 v2, v2, 0x1

    goto :goto_78

    :cond_95
    move v2, v1

    :goto_96
    if-ge v2, v3, :cond_cd

    move v4, v1

    :goto_99
    if-ge v4, v3, :cond_bc

    invoke-direct {p0, v4, v2}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->index(II)I

    move-result v5

    aget-byte v5, p1, v5

    add-int/lit8 v6, v4, 0x1

    rem-int/lit8 v7, v6, 0x5

    invoke-direct {p0, v7, v2}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->index(II)I

    move-result v7

    aget-byte v7, p1, v7

    not-int v7, v7

    add-int/lit8 v8, v4, 0x2

    rem-int/2addr v8, v3

    invoke-direct {p0, v8, v2}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->index(II)I

    move-result v8

    aget-byte v8, p1, v8

    and-int/2addr v7, v8

    xor-int/2addr v5, v7

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    move v4, v6

    goto :goto_99

    :cond_bc
    move v4, v1

    :goto_bd
    if-ge v4, v3, :cond_ca

    invoke-direct {p0, v4, v2}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->index(II)I

    move-result v5

    aget-byte v6, v0, v4

    aput-byte v6, p1, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_bd

    :cond_ca
    add-int/lit8 v2, v2, 0x1

    goto :goto_96

    :cond_cd
    aget-byte v0, p1, v1

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->KeccakRoundConstants:[B

    aget-byte p0, p0, p2

    xor-int/2addr p0, v0

    int-to-byte p0, p0

    aput-byte p0, p1, v1

    return-void
.end method

.method private ROL8(BI)B
    .registers 3

    shl-int p0, p1, p2

    and-int/lit16 p1, p1, 0xff

    rsub-int/lit8 p2, p2, 0x8

    ushr-int/2addr p1, p2

    or-int/2addr p0, p1

    int-to-byte p0, p0

    return p0
.end method

.method private index(II)I
    .registers 3

    mul-int/lit8 p2, p2, 0x5

    add-int/2addr p1, p2

    return p1
.end method


# virtual methods
.method public lfsr_step()V
    .registers 7

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->access$100(Lorg/bouncycastle/crypto/engines/ElephantEngine;)[B

    move-result-object v0

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;

    invoke-static {v2}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->access$200(Lorg/bouncycastle/crypto/engines/ElephantEngine;)[B

    move-result-object v3

    const/4 v4, 0x0

    aget-byte v3, v3, v4

    invoke-static {v2, v3}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->access$300(Lorg/bouncycastle/crypto/engines/ElephantEngine;B)B

    move-result v2

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;

    invoke-static {v3}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->access$200(Lorg/bouncycastle/crypto/engines/ElephantEngine;)[B

    move-result-object v4

    const/4 v5, 0x2

    aget-byte v4, v4, v5

    invoke-static {v3, v4}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->access$300(Lorg/bouncycastle/crypto/engines/ElephantEngine;B)B

    move-result v3

    xor-int/2addr v2, v3

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;

    invoke-static {p0}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->access$200(Lorg/bouncycastle/crypto/engines/ElephantEngine;)[B

    move-result-object p0

    const/16 v3, 0xd

    aget-byte p0, p0, v3

    shl-int/lit8 p0, p0, 0x1

    xor-int/2addr p0, v2

    int-to-byte p0, p0

    aput-byte p0, v0, v1

    return-void
.end method

.method public permutation([B)V
    .registers 4

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0x12

    if-ge v0, v1, :cond_b

    invoke-direct {p0, p1, v0}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Delirium;->KeccakP200Round([BI)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_b
    return-void
.end method

###### Class org.bouncycastle.crypto.engines.ElephantEngine.Dumbo (org.bouncycastle.crypto.engines.ElephantEngine$Dumbo)
.class Lorg/bouncycastle/crypto/engines/ElephantEngine$Dumbo;
.super Lorg/bouncycastle/crypto/engines/ElephantEngine$Spongent;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/ElephantEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Dumbo"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;


# direct methods
.method public constructor <init>(Lorg/bouncycastle/crypto/engines/ElephantEngine;)V
    .registers 5

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Dumbo;->this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;

    const/16 p1, 0x50

    const/16 v0, 0x75

    const/16 v1, 0xa0

    const/16 v2, 0x14

    invoke-direct {p0, v1, v2, p1, v0}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Spongent;-><init>(IIIB)V

    return-void
.end method


# virtual methods
.method public lfsr_step()V
    .registers 7

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Dumbo;->this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->access$100(Lorg/bouncycastle/crypto/engines/ElephantEngine;)[B

    move-result-object v0

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Dumbo;->this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Dumbo;->this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;

    invoke-static {v2}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->access$200(Lorg/bouncycastle/crypto/engines/ElephantEngine;)[B

    move-result-object v2

    const/4 v3, 0x0

    aget-byte v2, v2, v3

    and-int/lit16 v2, v2, 0xff

    const/4 v4, 0x3

    shl-int/2addr v2, v4

    iget-object v5, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Dumbo;->this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;

    invoke-static {v5}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->access$200(Lorg/bouncycastle/crypto/engines/ElephantEngine;)[B

    move-result-object v5

    aget-byte v3, v5, v3

    and-int/lit16 v3, v3, 0xff

    ushr-int/lit8 v3, v3, 0x5

    or-int/2addr v2, v3

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Dumbo;->this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;

    invoke-static {v3}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->access$200(Lorg/bouncycastle/crypto/engines/ElephantEngine;)[B

    move-result-object v3

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x7

    xor-int/2addr v2, v3

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Dumbo;->this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;

    invoke-static {p0}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->access$200(Lorg/bouncycastle/crypto/engines/ElephantEngine;)[B

    move-result-object p0

    const/16 v3, 0xd

    aget-byte p0, p0, v3

    and-int/lit16 p0, p0, 0xff

    ushr-int/lit8 p0, p0, 0x7

    xor-int/2addr p0, v2

    int-to-byte p0, p0

    aput-byte p0, v0, v1

    return-void
.end method

###### Class org.bouncycastle.crypto.engines.ElephantEngine.ElephantParameters (org.bouncycastle.crypto.engines.ElephantEngine$ElephantParameters)
.class public final enum Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/ElephantEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ElephantParameters"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;

.field public static final enum elephant160:Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;

.field public static final enum elephant176:Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;

.field public static final enum elephant200:Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;

    const-string v1, "elephant160"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;->elephant160:Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;

    new-instance v1, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;

    const-string v2, "elephant176"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;->elephant176:Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;

    new-instance v2, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;

    const-string v3, "elephant200"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;->elephant200:Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;

    filled-new-array {v0, v1, v2}, [Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;

    move-result-object v0

    sput-object v0, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;->$VALUES:[Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;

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

.method public static valueOf(Ljava/lang/String;)Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;
    .registers 2

    const-class v0, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;

    return-object p0
.end method

.method public static values()[Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;
    .registers 1

    sget-object v0, Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;->$VALUES:[Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;

    invoke-virtual {v0}, [Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/bouncycastle/crypto/engines/ElephantEngine$ElephantParameters;

    return-object v0
.end method

###### Class org.bouncycastle.crypto.engines.ElephantEngine.Jumbo (org.bouncycastle.crypto.engines.ElephantEngine$Jumbo)
.class Lorg/bouncycastle/crypto/engines/ElephantEngine$Jumbo;
.super Lorg/bouncycastle/crypto/engines/ElephantEngine$Spongent;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/ElephantEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Jumbo"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;


# direct methods
.method public constructor <init>(Lorg/bouncycastle/crypto/engines/ElephantEngine;)V
    .registers 5

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Jumbo;->this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;

    const/16 p1, 0x5a

    const/16 v0, 0x45

    const/16 v1, 0xb0

    const/16 v2, 0x16

    invoke-direct {p0, v1, v2, p1, v0}, Lorg/bouncycastle/crypto/engines/ElephantEngine$Spongent;-><init>(IIIB)V

    return-void
.end method


# virtual methods
.method public lfsr_step()V
    .registers 6

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Jumbo;->this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->access$100(Lorg/bouncycastle/crypto/engines/ElephantEngine;)[B

    move-result-object v0

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Jumbo;->this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/ElephantEngine;->BlockSize:I

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Jumbo;->this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;

    invoke-static {v2}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->access$200(Lorg/bouncycastle/crypto/engines/ElephantEngine;)[B

    move-result-object v3

    const/4 v4, 0x0

    aget-byte v3, v3, v4

    invoke-static {v2, v3}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->access$300(Lorg/bouncycastle/crypto/engines/ElephantEngine;B)B

    move-result v2

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Jumbo;->this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;

    invoke-static {v3}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->access$200(Lorg/bouncycastle/crypto/engines/ElephantEngine;)[B

    move-result-object v3

    const/4 v4, 0x3

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x7

    xor-int/2addr v2, v3

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Jumbo;->this$0:Lorg/bouncycastle/crypto/engines/ElephantEngine;

    invoke-static {p0}, Lorg/bouncycastle/crypto/engines/ElephantEngine;->access$200(Lorg/bouncycastle/crypto/engines/ElephantEngine;)[B

    move-result-object p0

    const/16 v3, 0x13

    aget-byte p0, p0, v3

    and-int/lit16 p0, p0, 0xff

    ushr-int/lit8 p0, p0, 0x7

    xor-int/2addr p0, v2

    int-to-byte p0, p0

    aput-byte p0, v0, v1

    return-void
.end method

###### Class org.bouncycastle.crypto.engines.ElephantEngine.Permutation (org.bouncycastle.crypto.engines.ElephantEngine$Permutation)
.class interface abstract Lorg/bouncycastle/crypto/engines/ElephantEngine$Permutation;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/ElephantEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "Permutation"
.end annotation


# virtual methods
.method public abstract lfsr_step()V
.end method

.method public abstract permutation([B)V
.end method

###### Class org.bouncycastle.crypto.engines.ElephantEngine.Spongent (org.bouncycastle.crypto.engines.ElephantEngine$Spongent)
.class abstract Lorg/bouncycastle/crypto/engines/ElephantEngine$Spongent;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/engines/ElephantEngine$Permutation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/ElephantEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "Spongent"
.end annotation


# instance fields
.field private final lfsrIV:B

.field private final nBits:I

.field private final nRounds:I

.field private final nSBox:I

.field private final sBoxLayer:[B


# direct methods
.method public constructor <init>(IIIB)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x100

    new-array v0, v0, [B

    fill-array-data v0, :array_16

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Spongent;->sBoxLayer:[B

    iput p3, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Spongent;->nRounds:I

    iput p2, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Spongent;->nSBox:I

    iput-byte p4, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Spongent;->lfsrIV:B

    iput p1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Spongent;->nBits:I

    return-void

    nop

    :array_16
    .array-data 1
        -0x12t
        -0x13t
        -0x15t
        -0x20t
        -0x1et
        -0x1ft
        -0x1ct
        -0x11t
        -0x19t
        -0x16t
        -0x18t
        -0x1bt
        -0x17t
        -0x14t
        -0x1dt
        -0x1at
        -0x22t
        -0x23t
        -0x25t
        -0x30t
        -0x2et
        -0x2ft
        -0x2ct
        -0x21t
        -0x29t
        -0x26t
        -0x28t
        -0x2bt
        -0x27t
        -0x24t
        -0x2dt
        -0x2at
        -0x42t
        -0x43t
        -0x45t
        -0x50t
        -0x4et
        -0x4ft
        -0x4ct
        -0x41t
        -0x49t
        -0x46t
        -0x48t
        -0x4bt
        -0x47t
        -0x44t
        -0x4dt
        -0x4at
        0xet
        0xdt
        0xbt
        0x0t
        0x2t
        0x1t
        0x4t
        0xft
        0x7t
        0xat
        0x8t
        0x5t
        0x9t
        0xct
        0x3t
        0x6t
        0x2et
        0x2dt
        0x2bt
        0x20t
        0x22t
        0x21t
        0x24t
        0x2ft
        0x27t
        0x2at
        0x28t
        0x25t
        0x29t
        0x2ct
        0x23t
        0x26t
        0x1et
        0x1dt
        0x1bt
        0x10t
        0x12t
        0x11t
        0x14t
        0x1ft
        0x17t
        0x1at
        0x18t
        0x15t
        0x19t
        0x1ct
        0x13t
        0x16t
        0x4et
        0x4dt
        0x4bt
        0x40t
        0x42t
        0x41t
        0x44t
        0x4ft
        0x47t
        0x4at
        0x48t
        0x45t
        0x49t
        0x4ct
        0x43t
        0x46t
        -0x2t
        -0x3t
        -0x5t
        -0x10t
        -0xet
        -0xft
        -0xct
        -0x1t
        -0x9t
        -0x6t
        -0x8t
        -0xbt
        -0x7t
        -0x4t
        -0xdt
        -0xat
        0x7et
        0x7dt
        0x7bt
        0x70t
        0x72t
        0x71t
        0x74t
        0x7ft
        0x77t
        0x7at
        0x78t
        0x75t
        0x79t
        0x7ct
        0x73t
        0x76t
        -0x52t
        -0x53t
        -0x55t
        -0x60t
        -0x5et
        -0x5ft
        -0x5ct
        -0x51t
        -0x59t
        -0x56t
        -0x58t
        -0x5bt
        -0x57t
        -0x54t
        -0x5dt
        -0x5at
        -0x72t
        -0x73t
        -0x75t
        -0x80t
        -0x7et
        -0x7ft
        -0x7ct
        -0x71t
        -0x79t
        -0x76t
        -0x78t
        -0x7bt
        -0x77t
        -0x74t
        -0x7dt
        -0x7at
        0x5et
        0x5dt
        0x5bt
        0x50t
        0x52t
        0x51t
        0x54t
        0x5ft
        0x57t
        0x5at
        0x58t
        0x55t
        0x59t
        0x5ct
        0x53t
        0x56t
        -0x62t
        -0x63t
        -0x65t
        -0x70t
        -0x6et
        -0x6ft
        -0x6ct
        -0x61t
        -0x69t
        -0x66t
        -0x68t
        -0x6bt
        -0x67t
        -0x64t
        -0x6dt
        -0x6at
        -0x32t
        -0x33t
        -0x35t
        -0x40t
        -0x3et
        -0x3ft
        -0x3ct
        -0x31t
        -0x39t
        -0x36t
        -0x38t
        -0x3bt
        -0x37t
        -0x34t
        -0x3dt
        -0x3at
        0x3et
        0x3dt
        0x3bt
        0x30t
        0x32t
        0x31t
        0x34t
        0x3ft
        0x37t
        0x3at
        0x38t
        0x35t
        0x39t
        0x3ct
        0x33t
        0x36t
        0x6et
        0x6dt
        0x6bt
        0x60t
        0x62t
        0x61t
        0x64t
        0x6ft
        0x67t
        0x6at
        0x68t
        0x65t
        0x69t
        0x6ct
        0x63t
        0x66t
    .end array-data
.end method


# virtual methods
.method public permutation([B)V
    .registers 12

    iget-byte v0, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Spongent;->lfsrIV:B

    iget v1, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Spongent;->nSBox:I

    new-array v1, v1, [B

    const/4 v2, 0x0

    move v3, v2

    :goto_8
    iget v4, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Spongent;->nRounds:I

    if-ge v3, v4, :cond_9d

    aget-byte v4, p1, v2

    xor-int/2addr v4, v0

    int-to-byte v4, v4

    aput-byte v4, p1, v2

    iget v4, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Spongent;->nSBox:I

    add-int/lit8 v4, v4, -0x1

    aget-byte v5, p1, v4

    and-int/lit8 v6, v0, 0x1

    shl-int/lit8 v6, v6, 0x7

    and-int/lit8 v7, v0, 0x2

    shl-int/lit8 v7, v7, 0x5

    or-int/2addr v6, v7

    and-int/lit8 v7, v0, 0x4

    shl-int/lit8 v7, v7, 0x3

    or-int/2addr v6, v7

    and-int/lit8 v7, v0, 0x8

    shl-int/lit8 v7, v7, 0x1

    or-int/2addr v6, v7

    and-int/lit8 v7, v0, 0x10

    ushr-int/lit8 v7, v7, 0x1

    or-int/2addr v6, v7

    and-int/lit8 v7, v0, 0x20

    ushr-int/lit8 v8, v7, 0x3

    or-int/2addr v6, v8

    and-int/lit8 v8, v0, 0x40

    ushr-int/lit8 v9, v8, 0x5

    or-int/2addr v6, v9

    and-int/lit16 v9, v0, 0x80

    ushr-int/lit8 v9, v9, 0x7

    or-int/2addr v6, v9

    int-to-byte v6, v6

    xor-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, p1, v4

    shl-int/lit8 v0, v0, 0x1

    ushr-int/lit8 v4, v8, 0x6

    ushr-int/lit8 v5, v7, 0x5

    xor-int/2addr v4, v5

    or-int/2addr v0, v4

    and-int/lit8 v0, v0, 0x7f

    int-to-byte v0, v0

    move v4, v2

    :goto_50
    iget v5, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Spongent;->nSBox:I

    if-ge v4, v5, :cond_61

    iget-object v5, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Spongent;->sBoxLayer:[B

    aget-byte v6, p1, v4

    and-int/lit16 v6, v6, 0xff

    aget-byte v5, v5, v6

    aput-byte v5, p1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_50

    :cond_61
    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([BB)V

    move v4, v2

    :goto_65
    iget v5, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Spongent;->nSBox:I

    if-ge v4, v5, :cond_96

    move v5, v2

    :goto_6a
    const/16 v6, 0x8

    if-ge v5, v6, :cond_93

    shl-int/lit8 v6, v4, 0x3

    add-int/2addr v6, v5

    iget v7, p0, Lorg/bouncycastle/crypto/engines/ElephantEngine$Spongent;->nBits:I

    add-int/lit8 v8, v7, -0x1

    if-eq v6, v8, :cond_7d

    mul-int/2addr v6, v7

    shr-int/lit8 v6, v6, 0x2

    add-int/lit8 v7, v7, -0x1

    rem-int/2addr v6, v7

    :cond_7d
    ushr-int/lit8 v7, v6, 0x3

    aget-byte v8, v1, v7

    aget-byte v9, p1, v4

    and-int/lit16 v9, v9, 0xff

    ushr-int/2addr v9, v5

    and-int/lit8 v9, v9, 0x1

    and-int/lit8 v6, v6, 0x7

    shl-int v6, v9, v6

    xor-int/2addr v6, v8

    int-to-byte v6, v6

    aput-byte v6, v1, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_6a

    :cond_93
    add-int/lit8 v4, v4, 0x1

    goto :goto_65

    :cond_96
    invoke-static {v1, v2, p1, v2, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_8

    :cond_9d
    return-void
.end method
