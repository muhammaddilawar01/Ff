###### Class org.bouncycastle.crypto.engines.ISAPEngine (org.bouncycastle.crypto.engines.ISAPEngine)
.class public Lorg/bouncycastle/crypto/engines/ISAPEngine;
.super Lorg/bouncycastle/crypto/engines/AEADBaseEngine;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;,
        Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A_128;,
        Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A_128A;,
        Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;,
        Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128;,
        Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128A;,
        Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;,
        Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;
    }
.end annotation


# static fields
.field private static final ISAP_STATE_SZ:I = 0x28


# instance fields
.field private final ISAPAEAD:Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;

.field private ISAP_rH:I

.field private k:[B

.field private npub:[B


# direct methods
.method public constructor <init>(Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;)V
    .registers 4

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;-><init>()V

    const/16 v0, 0x10

    iput v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->MAC_SIZE:I

    iput v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->IV_SIZE:I

    iput v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->KEY_SIZE:I

    sget-object v0, Lorg/bouncycastle/crypto/engines/ISAPEngine$1;->$SwitchMap$org$bouncycastle$crypto$engines$ISAPEngine$IsapType:[I

    invoke-virtual {p1}, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_45

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3b

    const/4 v0, 0x3

    if-eq p1, v0, :cond_31

    const/4 v0, 0x4

    if-ne p1, v0, :cond_29

    new-instance p1, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128;

    invoke-direct {p1, p0}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128;-><init>(Lorg/bouncycastle/crypto/engines/ISAPEngine;)V

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->ISAPAEAD:Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;

    const-string p1, "ISAP-K-128 AEAD"

    goto :goto_4e

    :cond_29
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Incorrect ISAP parameter"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_31
    new-instance p1, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A_128;

    invoke-direct {p1, p0}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A_128;-><init>(Lorg/bouncycastle/crypto/engines/ISAPEngine;)V

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->ISAPAEAD:Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;

    const-string p1, "ISAP-A-128 AEAD"

    goto :goto_4e

    :cond_3b
    new-instance p1, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128A;

    invoke-direct {p1, p0}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128A;-><init>(Lorg/bouncycastle/crypto/engines/ISAPEngine;)V

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->ISAPAEAD:Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;

    const-string p1, "ISAP-K-128A AEAD"

    goto :goto_4e

    :cond_45
    new-instance p1, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A_128A;

    invoke-direct {p1, p0}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A_128A;-><init>(Lorg/bouncycastle/crypto/engines/ISAPEngine;)V

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->ISAPAEAD:Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;

    const-string p1, "ISAP-A-128A AEAD"

    :goto_4e
    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->algorithmName:Ljava/lang/String;

    iget p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->BlockSize:I

    iput p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->AADBufferSize:I

    sget-object p1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$ProcessingBufferType;->Immediate:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$ProcessingBufferType;

    sget-object v0, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperatorType;->Default:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperatorType;

    sget-object v1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperatorType;->Counter:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperatorType;

    invoke-virtual {p0, p1, v0, v1}, Lorg/bouncycastle/crypto/engines/ISAPEngine;->setInnerMembers(Lorg/bouncycastle/crypto/engines/AEADBaseEngine$ProcessingBufferType;Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperatorType;Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperatorType;)V

    return-void
.end method

.method static synthetic access$000(Lorg/bouncycastle/crypto/engines/ISAPEngine;)I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->ISAP_rH:I

    return p0
.end method

.method static synthetic access$002(Lorg/bouncycastle/crypto/engines/ISAPEngine;I)I
    .registers 2

    iput p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->ISAP_rH:I

    return p1
.end method

.method static synthetic access$100(Lorg/bouncycastle/crypto/engines/ISAPEngine;)[B
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->npub:[B

    return-object p0
.end method

.method static synthetic access$200(Lorg/bouncycastle/crypto/engines/ISAPEngine;)[B
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->k:[B

    return-object p0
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

    invoke-virtual {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/ISAPEngine;->finishAAD3(Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;Z)V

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

    iput-object p2, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->npub:[B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->k:[B

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->ISAPAEAD:Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;

    invoke-interface {p0}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;->init()V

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

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->ISAPAEAD:Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;

    invoke-interface {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;->absorbMacBlock([BI)V

    return-void
.end method

.method protected processBufferDecrypt([BI[BI)V
    .registers 6

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->ISAPAEAD:Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;

    invoke-interface {v0, p1, p2, p3, p4}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;->processEncBlock([BI[BI)V

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->ISAPAEAD:Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;

    invoke-interface {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;->absorbMacBlock([BI)V

    return-void
.end method

.method protected processBufferEncrypt([BI[BI)V
    .registers 6

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->ISAPAEAD:Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;

    invoke-interface {v0, p1, p2, p3, p4}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;->processEncBlock([BI[BI)V

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->ISAPAEAD:Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;

    invoke-interface {p0, p3, p4}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;->absorbMacBlock([BI)V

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
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->ISAPAEAD:Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;

    invoke-interface {p0}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;->absorbFinalAADBlock()V

    return-void
.end method

.method protected processFinalBlock([BI)V
    .registers 5

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->ISAPAEAD:Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;

    invoke-interface {v0, p1, p2}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;->processEncFinalBlock([BI)V

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->forEncryption:Z

    if-eqz v0, :cond_13

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->ISAPAEAD:Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;

    iget v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->m_bufPos:I

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->mac:[B

    invoke-interface {v0, p1, p2, v1, p0}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;->processMACFinal([BII[B)V

    goto :goto_1f

    :cond_13
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->ISAPAEAD:Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->m_buf:[B

    iget v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->m_bufPos:I

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->mac:[B

    const/4 v1, 0x0

    invoke-interface {p1, p2, v1, v0, p0}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;->processMACFinal([BII[B)V

    :goto_1f
    return-void
.end method

.method public bridge synthetic reset()V
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->reset()V

    return-void
.end method

.method protected reset(Z)V
    .registers 2

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->reset(Z)V

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->ISAPAEAD:Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;

    invoke-interface {p0}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;->reset()V

    return-void
.end method

###### Class org.bouncycastle.crypto.engines.ISAPEngine.AnonymousClass1 (org.bouncycastle.crypto.engines.ISAPEngine$1)
.class synthetic Lorg/bouncycastle/crypto/engines/ISAPEngine$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/ISAPEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$org$bouncycastle$crypto$engines$ISAPEngine$IsapType:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;->values()[Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lorg/bouncycastle/crypto/engines/ISAPEngine$1;->$SwitchMap$org$bouncycastle$crypto$engines$ISAPEngine$IsapType:[I

    :try_start_9
    sget-object v1, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;->ISAP_A_128A:Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lorg/bouncycastle/crypto/engines/ISAPEngine$1;->$SwitchMap$org$bouncycastle$crypto$engines$ISAPEngine$IsapType:[I

    sget-object v1, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;->ISAP_K_128A:Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lorg/bouncycastle/crypto/engines/ISAPEngine$1;->$SwitchMap$org$bouncycastle$crypto$engines$ISAPEngine$IsapType:[I

    sget-object v1, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;->ISAP_A_128:Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lorg/bouncycastle/crypto/engines/ISAPEngine$1;->$SwitchMap$org$bouncycastle$crypto$engines$ISAPEngine$IsapType:[I

    sget-object v1, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;->ISAP_K_128:Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    return-void
.end method

###### Class org.bouncycastle.crypto.engines.ISAPEngine.ISAPAEAD_A (org.bouncycastle.crypto.engines.ISAPEngine$ISAPAEAD_A)
.class abstract Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/ISAPEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "ISAPAEAD_A"
.end annotation


# instance fields
.field protected ISAP_IV1_64:J

.field protected ISAP_IV2_64:J

.field protected ISAP_IV3_64:J

.field protected k64:[J

.field mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

.field protected npub64:[J

.field p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

.field final synthetic this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;


# direct methods
.method public constructor <init>(Lorg/bouncycastle/crypto/engines/ISAPEngine;)V
    .registers 3

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x40

    invoke-static {p1, v0}, Lorg/bouncycastle/crypto/engines/ISAPEngine;->access$002(Lorg/bouncycastle/crypto/engines/ISAPEngine;I)I

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/ISAPEngine;->access$000(Lorg/bouncycastle/crypto/engines/ISAPEngine;)I

    move-result v0

    add-int/lit8 v0, v0, 0x7

    shr-int/lit8 v0, v0, 0x3

    iput v0, p1, Lorg/bouncycastle/crypto/engines/ISAPEngine;->BlockSize:I

    new-instance p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    invoke-direct {p1}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;-><init>()V

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    new-instance p1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    invoke-direct {p1}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;-><init>()V

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    return-void
.end method

.method private getLongSize(I)I
    .registers 2

    add-int/lit8 p1, p1, 0x7

    ushr-int/lit8 p0, p1, 0x3

    return p0
.end method

.method private isap_rk(Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;J[BI)V
    .registers 21

    move-object/from16 v11, p1

    move-object v12, p0

    iget-object v0, v12, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->k64:[J

    const/4 v13, 0x0

    aget-wide v1, v0, v13

    const/4 v14, 0x1

    aget-wide v3, v0, v14

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    move-object/from16 v0, p1

    move-wide/from16 v5, p2

    invoke-virtual/range {v0 .. v10}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->set(JJJJJ)V

    const/16 v0, 0xc

    invoke-virtual {v11, v0}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->p(I)V

    :goto_1b
    shl-int/lit8 v1, p5, 0x3

    sub-int/2addr v1, v14

    if-ge v13, v1, :cond_3e

    iget-wide v1, v11, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    ushr-int/lit8 v3, v13, 0x3

    aget-byte v3, p4, v3

    and-int/lit8 v4, v13, 0x7

    rsub-int/lit8 v4, v4, 0x7

    ushr-int/2addr v3, v4

    and-int/2addr v3, v14

    shl-int/lit8 v3, v3, 0x7

    int-to-long v3, v3

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    const/16 v5, 0x38

    shl-long/2addr v3, v5

    xor-long/2addr v1, v3

    iput-wide v1, v11, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    invoke-virtual/range {p0 .. p1}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->PX2(Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_1b

    :cond_3e
    iget-wide v1, v11, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    add-int/lit8 v3, p5, -0x1

    aget-byte v3, p4, v3

    int-to-long v3, v3

    const-wide/16 v5, 0x1

    and-long/2addr v3, v5

    const/16 v5, 0x3f

    shl-long/2addr v3, v5

    xor-long/2addr v1, v3

    iput-wide v1, v11, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    invoke-virtual {v11, v0}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->p(I)V

    return-void
.end method


# virtual methods
.method protected abstract PX1(Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;)V
.end method

.method protected abstract PX2(Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;)V
.end method

.method public absorbFinalAADBlock()V
    .registers 9

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/ISAPEngine;->m_aadPos:I

    if-ge v0, v1, :cond_20

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v2, v1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    iget-object v4, v4, Lorg/bouncycastle/crypto/engines/ISAPEngine;->m_aad:[B

    aget-byte v4, v4, v0

    int-to-long v4, v4

    const-wide/16 v6, 0xff

    and-long/2addr v4, v6

    rsub-int/lit8 v6, v0, 0x7

    shl-int/lit8 v6, v6, 0x3

    shl-long/2addr v4, v6

    xor-long/2addr v2, v4

    iput-wide v2, v1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_20
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v1, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    iget v3, v3, Lorg/bouncycastle/crypto/engines/ISAPEngine;->m_aadPos:I

    rsub-int/lit8 v3, v3, 0x7

    shl-int/lit8 v3, v3, 0x3

    const-wide/16 v4, 0x80

    shl-long v3, v4, v3

    xor-long/2addr v1, v3

    iput-wide v1, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->p(I)V

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v0, p0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x4:J

    const-wide/16 v2, 0x1

    xor-long/2addr v0, v2

    iput-wide v0, p0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x4:J

    return-void
.end method

.method public absorbMacBlock([BI)V
    .registers 6

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v1, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    invoke-static {p1, p2}, Lorg/bouncycastle/util/Pack;->bigEndianToLong([BI)J

    move-result-wide p1

    xor-long/2addr p1, v1

    iput-wide p1, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    const/16 p1, 0xc

    invoke-virtual {p0, p1}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->p(I)V

    return-void
.end method

.method public init()V
    .registers 4

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/ISAPEngine;->access$100(Lorg/bouncycastle/crypto/engines/ISAPEngine;)[B

    move-result-object v0

    array-length v0, v0

    invoke-direct {p0, v0}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->getLongSize(I)I

    move-result v0

    new-array v0, v0, [J

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->npub64:[J

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/ISAPEngine;->access$200(Lorg/bouncycastle/crypto/engines/ISAPEngine;)[B

    move-result-object v0

    array-length v0, v0

    invoke-direct {p0, v0}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->getLongSize(I)I

    move-result v0

    new-array v0, v0, [J

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->k64:[J

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/ISAPEngine;->access$100(Lorg/bouncycastle/crypto/engines/ISAPEngine;)[B

    move-result-object v0

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->npub64:[J

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lorg/bouncycastle/util/Pack;->bigEndianToLong([BI[J)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/ISAPEngine;->access$200(Lorg/bouncycastle/crypto/engines/ISAPEngine;)[B

    move-result-object v0

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->k64:[J

    invoke-static {v0, v2, p0}, Lorg/bouncycastle/util/Pack;->bigEndianToLong([BI[J)V

    return-void
.end method

.method public processEncBlock([BI[BI)V
    .registers 7

    invoke-static {p1, p2}, Lorg/bouncycastle/util/Pack;->bigEndianToLong([BI)J

    move-result-wide p1

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v0, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    xor-long/2addr p1, v0

    invoke-static {p1, p2, p3, p4}, Lorg/bouncycastle/util/Pack;->longToBigEndian(J[BI)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    invoke-virtual {p0, p1}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->PX1(Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;)V

    return-void
.end method

.method public processEncFinalBlock([BI)V
    .registers 12

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v0, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    invoke-static {v0, v1}, Lorg/bouncycastle/util/Pack;->longToLittleEndian(J)[B

    move-result-object v3

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    iget v2, v0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->m_bufPos:I

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->BlockSize:I

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/ISAPEngine;->m_bufPos:I

    sub-int v4, v0, v1

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    iget-object v5, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->m_buf:[B

    const/4 v6, 0x0

    move-object v7, p1

    move v8, p2

    invoke-static/range {v2 .. v8}, Lorg/bouncycastle/util/Bytes;->xor(I[BI[BI[BI)V

    return-void
.end method

.method public processMACFinal([BII[B)V
    .registers 21

    move-object/from16 v6, p0

    move/from16 v0, p3

    move-object/from16 v7, p4

    const/4 v8, 0x0

    move/from16 v1, p2

    move v2, v8

    :goto_a
    if-ge v2, v0, :cond_24

    iget-object v3, v6, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v4, v3, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    add-int/lit8 v9, v1, 0x1

    aget-byte v1, p1, v1

    int-to-long v10, v1

    const-wide/16 v12, 0xff

    and-long/2addr v10, v12

    rsub-int/lit8 v1, v2, 0x7

    shl-int/lit8 v1, v1, 0x3

    shl-long/2addr v10, v1

    xor-long/2addr v4, v10

    iput-wide v4, v3, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    add-int/lit8 v2, v2, 0x1

    move v1, v9

    goto :goto_a

    :cond_24
    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v2, v1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    rsub-int/lit8 v0, v0, 0x7

    shl-int/lit8 v0, v0, 0x3

    const-wide/16 v4, 0x80

    shl-long/2addr v4, v0

    xor-long/2addr v2, v4

    iput-wide v2, v1, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    const/16 v9, 0xc

    invoke-virtual {v0, v9}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->p(I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v0, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    invoke-static {v0, v1, v7, v8}, Lorg/bouncycastle/util/Pack;->longToBigEndian(J[BI)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v0, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x1:J

    const/16 v10, 0x8

    invoke-static {v0, v1, v7, v10}, Lorg/bouncycastle/util/Pack;->longToBigEndian(J[BI)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v11, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x2:J

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v13, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x3:J

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v4, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x4:J

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v2, v6, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->ISAP_IV2_64:J

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    iget v15, v0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->KEY_SIZE:I

    move-object/from16 v0, p0

    move-wide v8, v4

    move-object/from16 v4, p4

    move v5, v15

    invoke-direct/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->isap_rk(Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;J[BI)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iput-wide v11, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x2:J

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iput-wide v13, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x3:J

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iput-wide v8, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x4:J

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->p(I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v0, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x0:J

    const/4 v2, 0x0

    invoke-static {v0, v1, v7, v2}, Lorg/bouncycastle/util/Pack;->longToBigEndian(J[BI)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v0, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x1:J

    invoke-static {v0, v1, v7, v10}, Lorg/bouncycastle/util/Pack;->longToBigEndian(J[BI)V

    return-void
.end method

.method public reset()V
    .registers 16

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-wide v2, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->ISAP_IV3_64:J

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/ISAPEngine;->access$100(Lorg/bouncycastle/crypto/engines/ISAPEngine;)[B

    move-result-object v4

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    iget v5, v0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->IV_SIZE:I

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->isap_rk(Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;J[BI)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->npub64:[J

    const/4 v2, 0x0

    aget-wide v3, v1, v2

    iput-wide v3, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x3:J

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->npub64:[J

    const/4 v3, 0x1

    aget-wide v4, v1, v3

    iput-wide v4, v0, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->x4:J

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    invoke-virtual {p0, v0}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->PX1(Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;)V

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->npub64:[J

    aget-wide v5, v0, v2

    aget-wide v7, v0, v3

    iget-wide v9, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->ISAP_IV1_64:J

    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    invoke-virtual/range {v4 .. v14}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->set(JJJJJ)V

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;->mac:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->p(I)V

    return-void
.end method

###### Class org.bouncycastle.crypto.engines.ISAPEngine.ISAPAEAD_A_128 (org.bouncycastle.crypto.engines.ISAPEngine$ISAPAEAD_A_128)
.class Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A_128;
.super Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/ISAPEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ISAPAEAD_A_128"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;


# direct methods
.method public constructor <init>(Lorg/bouncycastle/crypto/engines/ISAPEngine;)V
    .registers 4

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A_128;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;-><init>(Lorg/bouncycastle/crypto/engines/ISAPEngine;)V

    const-wide v0, 0x18040010c0c0c0cL

    iput-wide v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A_128;->ISAP_IV1_64:J

    const-wide v0, 0x28040010c0c0c0cL

    iput-wide v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A_128;->ISAP_IV2_64:J

    const-wide v0, 0x38040010c0c0c0cL    # 8.14194196761063E-292

    iput-wide v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A_128;->ISAP_IV3_64:J

    return-void
.end method


# virtual methods
.method protected PX1(Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;)V
    .registers 2

    const/16 p0, 0xc

    invoke-virtual {p1, p0}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->p(I)V

    return-void
.end method

.method protected PX2(Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;)V
    .registers 2

    const/16 p0, 0xc

    invoke-virtual {p1, p0}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->p(I)V

    return-void
.end method

###### Class org.bouncycastle.crypto.engines.ISAPEngine.ISAPAEAD_A_128A (org.bouncycastle.crypto.engines.ISAPEngine$ISAPAEAD_A_128A)
.class Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A_128A;
.super Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/ISAPEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ISAPAEAD_A_128A"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;


# direct methods
.method public constructor <init>(Lorg/bouncycastle/crypto/engines/ISAPEngine;)V
    .registers 4

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A_128A;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A;-><init>(Lorg/bouncycastle/crypto/engines/ISAPEngine;)V

    const-wide v0, 0x18040010c01060cL

    iput-wide v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A_128A;->ISAP_IV1_64:J

    const-wide v0, 0x28040010c01060cL

    iput-wide v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A_128A;->ISAP_IV2_64:J

    const-wide v0, 0x38040010c01060cL

    iput-wide v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_A_128A;->ISAP_IV3_64:J

    return-void
.end method


# virtual methods
.method protected PX1(Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;)V
    .registers 2

    const/4 p0, 0x6

    invoke-virtual {p1, p0}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->p(I)V

    return-void
.end method

.method protected PX2(Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;)V
    .registers 4

    const-wide/16 v0, 0x4b

    invoke-virtual {p1, v0, v1}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->round(J)V

    return-void
.end method

###### Class org.bouncycastle.crypto.engines.ISAPEngine.ISAPAEAD_K (org.bouncycastle.crypto.engines.ISAPEngine$ISAPAEAD_K)
.class abstract Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/ISAPEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "ISAPAEAD_K"
.end annotation


# instance fields
.field protected C:[S

.field protected E:[S

.field protected ISAP_IV1_16:[S

.field protected ISAP_IV2_16:[S

.field protected ISAP_IV3_16:[S

.field protected final ISAP_STATE_SZ_CRYPTO_NPUBBYTES:I

.field private final KeccakF400RoundConstants:[I

.field protected SX:[S

.field protected iv16:[S

.field protected k16:[S

.field protected macC:[S

.field protected macE:[S

.field protected macSX:[S

.field final synthetic this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;


# direct methods
.method public constructor <init>(Lorg/bouncycastle/crypto/engines/ISAPEngine;)V
    .registers 5

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget v0, p1, Lorg/bouncycastle/crypto/engines/ISAPEngine;->IV_SIZE:I

    rsub-int/lit8 v0, v0, 0x28

    iput v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ISAP_STATE_SZ_CRYPTO_NPUBBYTES:I

    const/16 v0, 0x14

    new-array v0, v0, [I

    fill-array-data v0, :array_40

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->KeccakF400RoundConstants:[I

    const/16 v0, 0x19

    new-array v1, v0, [S

    iput-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->SX:[S

    new-array v1, v0, [S

    iput-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macSX:[S

    new-array v1, v0, [S

    iput-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->E:[S

    const/4 v1, 0x5

    new-array v2, v1, [S

    iput-object v2, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->C:[S

    new-array v0, v0, [S

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macE:[S

    new-array v0, v1, [S

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macC:[S

    const/16 p0, 0x90

    invoke-static {p1, p0}, Lorg/bouncycastle/crypto/engines/ISAPEngine;->access$002(Lorg/bouncycastle/crypto/engines/ISAPEngine;I)I

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/ISAPEngine;->access$000(Lorg/bouncycastle/crypto/engines/ISAPEngine;)I

    move-result p0

    add-int/lit8 p0, p0, 0x7

    shr-int/lit8 p0, p0, 0x3

    iput p0, p1, Lorg/bouncycastle/crypto/engines/ISAPEngine;->BlockSize:I

    return-void

    nop

    :array_40
    .array-data 4
        0x1
        0x8082
        0x808a
        0x8000
        0x808b
        0x1
        0x8081
        0x8009
        0x8a
        0x88
        0x8009
        0xa
        0x808b
        0x8b
        0x8089
        0x8003
        0x8002
        0x80
        0x800a
        0xa
    .end array-data
.end method

.method private ROL16(SI)S
    .registers 3

    const p0, 0xffff

    and-int/2addr p0, p1

    shl-int p1, p0, p2

    rsub-int/lit8 p2, p2, 0x10

    ushr-int/2addr p0, p2

    xor-int/2addr p0, p1

    int-to-short p0, p0

    return p0
.end method

.method private byteToShortXor([BI[SI)V
    .registers 7

    const/4 p0, 0x0

    :goto_1
    if-ge p0, p4, :cond_13

    aget-short v0, p3, p0

    shl-int/lit8 v1, p0, 0x1

    add-int/2addr v1, p2

    invoke-static {p1, v1}, Lorg/bouncycastle/util/Pack;->littleEndianToShort([BI)S

    move-result v1

    xor-int/2addr v0, v1

    int-to-short v0, v0

    aput-short v0, p3, p0

    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_13
    return-void
.end method


# virtual methods
.method protected abstract PermuteRoundsBX([S[S[S)V
.end method

.method protected abstract PermuteRoundsHX([S[S[S)V
.end method

.method protected abstract PermuteRoundsKX([S[S[S)V
.end method

.method public absorbFinalAADBlock()V
    .registers 7

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/ISAPEngine;->m_aadPos:I

    if-ge v0, v1, :cond_21

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macSX:[S

    shr-int/lit8 v2, v0, 0x1

    aget-short v3, v1, v2

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    iget-object v4, v4, Lorg/bouncycastle/crypto/engines/ISAPEngine;->m_aad:[B

    aget-byte v4, v4, v0

    and-int/lit16 v4, v4, 0xff

    and-int/lit8 v5, v0, 0x1

    shl-int/lit8 v5, v5, 0x3

    shl-int/2addr v4, v5

    xor-int/2addr v3, v4

    int-to-short v3, v3

    aput-short v3, v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_21
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macSX:[S

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/ISAPEngine;->m_aadPos:I

    shr-int/lit8 v1, v1, 0x1

    aget-short v2, v0, v1

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    iget v3, v3, Lorg/bouncycastle/crypto/engines/ISAPEngine;->m_aadPos:I

    and-int/lit8 v3, v3, 0x1

    shl-int/lit8 v3, v3, 0x3

    const/16 v4, 0x80

    shl-int v3, v4, v3

    xor-int/2addr v2, v3

    int-to-short v2, v2

    aput-short v2, v0, v1

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macSX:[S

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macE:[S

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macC:[S

    invoke-virtual {p0, v0, v1, v2}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->PermuteRoundsHX([S[S[S)V

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macSX:[S

    const/16 v0, 0x18

    aget-short v1, p0, v0

    xor-int/lit16 v1, v1, 0x100

    int-to-short v1, v1

    aput-short v1, p0, v0

    return-void
.end method

.method public absorbMacBlock([BI)V
    .registers 5

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macSX:[S

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/ISAPEngine;->BlockSize:I

    shr-int/lit8 v1, v1, 0x1

    invoke-direct {p0, p1, p2, v0, v1}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->byteToShortXor([BI[SI)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macSX:[S

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macE:[S

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macC:[S

    invoke-virtual {p0, p1, p2, v0}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->PermuteRoundsHX([S[S[S)V

    return-void
.end method

.method public init()V
    .registers 5

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/ISAPEngine;->access$200(Lorg/bouncycastle/crypto/engines/ISAPEngine;)[B

    move-result-object v0

    array-length v0, v0

    shr-int/lit8 v0, v0, 0x1

    new-array v0, v0, [S

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->k16:[S

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/ISAPEngine;->access$200(Lorg/bouncycastle/crypto/engines/ISAPEngine;)[B

    move-result-object v0

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->k16:[S

    array-length v2, v1

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Lorg/bouncycastle/util/Pack;->littleEndianToShort([BI[SII)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/ISAPEngine;->access$100(Lorg/bouncycastle/crypto/engines/ISAPEngine;)[B

    move-result-object v0

    array-length v0, v0

    shr-int/lit8 v0, v0, 0x1

    new-array v0, v0, [S

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->iv16:[S

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/ISAPEngine;->access$100(Lorg/bouncycastle/crypto/engines/ISAPEngine;)[B

    move-result-object v0

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->iv16:[S

    array-length v1, p0

    invoke-static {v0, v3, p0, v3, v1}, Lorg/bouncycastle/util/Pack;->littleEndianToShort([BI[SII)V

    return-void
.end method

.method public isap_rk([S[BI[SI[S)V
    .registers 14

    const/16 v0, 0x19

    new-array v1, v0, [S

    new-array v0, v0, [S

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->k16:[S

    const/4 v3, 0x0

    const/16 v4, 0x8

    invoke-static {v2, v3, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v2, 0x4

    invoke-static {p1, v3, v1, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {p0, v1, v0, p6}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->PermuteRoundsKX([S[S[S)V

    move p1, v3

    :goto_16
    shl-int/lit8 v2, p3, 0x3

    add-int/lit8 v2, v2, -0x1

    if-ge p1, v2, :cond_35

    aget-short v2, v1, v3

    shr-int/lit8 v5, p1, 0x3

    aget-byte v5, p2, v5

    and-int/lit8 v6, p1, 0x7

    rsub-int/lit8 v6, v6, 0x7

    ushr-int/2addr v5, v6

    and-int/lit8 v5, v5, 0x1

    shl-int/lit8 v5, v5, 0x7

    xor-int/2addr v2, v5

    int-to-short v2, v2

    aput-short v2, v1, v3

    invoke-virtual {p0, v1, v0, p6}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->PermuteRoundsBX([S[S[S)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_16

    :cond_35
    aget-short p1, v1, v3

    add-int/lit8 p3, p3, -0x1

    aget-byte p2, p2, p3

    and-int/lit8 p2, p2, 0x1

    shl-int/lit8 p2, p2, 0x7

    xor-int/2addr p1, p2

    int-to-short p1, p1

    aput-short p1, v1, v3

    invoke-virtual {p0, v1, v0, p6}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->PermuteRoundsKX([S[S[S)V

    iget p0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ISAP_STATE_SZ_CRYPTO_NPUBBYTES:I

    if-ne p5, p0, :cond_4c

    const/16 v4, 0x11

    :cond_4c
    invoke-static {v1, v3, p4, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method protected prepareThetaX([S[S)V
    .registers 5

    const/4 p0, 0x0

    aget-short v0, p1, p0

    const/4 v1, 0x5

    aget-short v1, p1, v1

    xor-int/2addr v0, v1

    const/16 v1, 0xa

    aget-short v1, p1, v1

    xor-int/2addr v0, v1

    const/16 v1, 0xf

    aget-short v1, p1, v1

    xor-int/2addr v0, v1

    const/16 v1, 0x14

    aget-short v1, p1, v1

    xor-int/2addr v0, v1

    int-to-short v0, v0

    aput-short v0, p2, p0

    const/4 p0, 0x1

    aget-short v0, p1, p0

    const/4 v1, 0x6

    aget-short v1, p1, v1

    xor-int/2addr v0, v1

    const/16 v1, 0xb

    aget-short v1, p1, v1

    xor-int/2addr v0, v1

    const/16 v1, 0x10

    aget-short v1, p1, v1

    xor-int/2addr v0, v1

    const/16 v1, 0x15

    aget-short v1, p1, v1

    xor-int/2addr v0, v1

    int-to-short v0, v0

    aput-short v0, p2, p0

    const/4 p0, 0x2

    aget-short v0, p1, p0

    const/4 v1, 0x7

    aget-short v1, p1, v1

    xor-int/2addr v0, v1

    const/16 v1, 0xc

    aget-short v1, p1, v1

    xor-int/2addr v0, v1

    const/16 v1, 0x11

    aget-short v1, p1, v1

    xor-int/2addr v0, v1

    const/16 v1, 0x16

    aget-short v1, p1, v1

    xor-int/2addr v0, v1

    int-to-short v0, v0

    aput-short v0, p2, p0

    const/4 p0, 0x3

    aget-short v0, p1, p0

    const/16 v1, 0x8

    aget-short v1, p1, v1

    xor-int/2addr v0, v1

    const/16 v1, 0xd

    aget-short v1, p1, v1

    xor-int/2addr v0, v1

    const/16 v1, 0x12

    aget-short v1, p1, v1

    xor-int/2addr v0, v1

    const/16 v1, 0x17

    aget-short v1, p1, v1

    xor-int/2addr v0, v1

    int-to-short v0, v0

    aput-short v0, p2, p0

    const/4 p0, 0x4

    aget-short v0, p1, p0

    const/16 v1, 0x9

    aget-short v1, p1, v1

    xor-int/2addr v0, v1

    const/16 v1, 0xe

    aget-short v1, p1, v1

    xor-int/2addr v0, v1

    const/16 v1, 0x13

    aget-short v1, p1, v1

    xor-int/2addr v0, v1

    const/16 v1, 0x18

    aget-short p1, p1, v1

    xor-int/2addr p1, v0

    int-to-short p1, p1

    aput-short p1, p2, p0

    return-void
.end method

.method public processEncBlock([BI[BI)V
    .registers 9

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/ISAPEngine;->BlockSize:I

    if-ge v0, v1, :cond_21

    add-int/lit8 v1, p4, 0x1

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->SX:[S

    shr-int/lit8 v3, v0, 0x1

    aget-short v2, v2, v3

    and-int/lit8 v3, v0, 0x1

    shl-int/lit8 v3, v3, 0x3

    ushr-int/2addr v2, v3

    add-int/lit8 v3, p2, 0x1

    aget-byte p2, p1, p2

    xor-int/2addr p2, v2

    int-to-byte p2, p2

    aput-byte p2, p3, p4

    add-int/lit8 v0, v0, 0x1

    move p4, v1

    move p2, v3

    goto :goto_1

    :cond_21
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->SX:[S

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->E:[S

    iget-object p3, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->C:[S

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->PermuteRoundsKX([S[S[S)V

    return-void
.end method

.method public processEncFinalBlock([BI)V
    .registers 7

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/ISAPEngine;->m_bufPos:I

    if-ge v0, v1, :cond_22

    add-int/lit8 v1, p2, 0x1

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->SX:[S

    shr-int/lit8 v3, v0, 0x1

    aget-short v2, v2, v3

    and-int/lit8 v3, v0, 0x1

    shl-int/lit8 v3, v3, 0x3

    ushr-int/2addr v2, v3

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    iget-object v3, v3, Lorg/bouncycastle/crypto/engines/ISAPEngine;->m_buf:[B

    aget-byte v3, v3, v0

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, p1, p2

    add-int/lit8 v0, v0, 0x1

    move p2, v1

    goto :goto_1

    :cond_22
    return-void
.end method

.method public processMACFinal([BII[B)V
    .registers 13

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    if-ge v1, p3, :cond_1d

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macSX:[S

    shr-int/lit8 v3, v1, 0x1

    aget-short v4, v2, v3

    add-int/lit8 v5, p2, 0x1

    aget-byte p2, p1, p2

    and-int/lit16 p2, p2, 0xff

    and-int/lit8 v6, v1, 0x1

    shl-int/lit8 v6, v6, 0x3

    shl-int/2addr p2, v6

    xor-int/2addr p2, v4

    int-to-short p2, p2

    aput-short p2, v2, v3

    add-int/lit8 v1, v1, 0x1

    move p2, v5

    goto :goto_2

    :cond_1d
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macSX:[S

    shr-int/lit8 p2, p3, 0x1

    aget-short v1, p1, p2

    and-int/lit8 p3, p3, 0x1

    shl-int/lit8 p3, p3, 0x3

    const/16 v2, 0x80

    shl-int p3, v2, p3

    xor-int/2addr p3, v1

    int-to-short p3, p3

    aput-short p3, p1, p2

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macE:[S

    iget-object p3, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macC:[S

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->PermuteRoundsHX([S[S[S)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macSX:[S

    const/16 p2, 0x8

    invoke-static {p1, v0, p2, p4, v0}, Lorg/bouncycastle/util/Pack;->shortToLittleEndian([SII[BI)V

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ISAP_IV2_16:[S

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    iget v4, p1, Lorg/bouncycastle/crypto/engines/ISAPEngine;->KEY_SIZE:I

    iget-object v5, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macSX:[S

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    iget v6, p1, Lorg/bouncycastle/crypto/engines/ISAPEngine;->KEY_SIZE:I

    iget-object v7, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macC:[S

    move-object v1, p0

    move-object v3, p4

    invoke-virtual/range {v1 .. v7}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->isap_rk([S[BI[SI[S)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macSX:[S

    iget-object p3, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macE:[S

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macC:[S

    invoke-virtual {p0, p1, p3, v1}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->PermuteRoundsHX([S[S[S)V

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macSX:[S

    invoke-static {p0, v0, p2, p4, v0}, Lorg/bouncycastle/util/Pack;->shortToLittleEndian([SII[BI)V

    return-void
.end method

.method public reset()V
    .registers 10

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->SX:[S

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/bouncycastle/util/Arrays;->fill([SS)V

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ISAP_IV3_16:[S

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/ISAPEngine;->access$100(Lorg/bouncycastle/crypto/engines/ISAPEngine;)[B

    move-result-object v4

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    iget v5, v0, Lorg/bouncycastle/crypto/engines/ISAPEngine;->IV_SIZE:I

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->SX:[S

    iget v7, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ISAP_STATE_SZ_CRYPTO_NPUBBYTES:I

    iget-object v8, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->C:[S

    move-object v2, p0

    invoke-virtual/range {v2 .. v8}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->isap_rk([S[BI[SI[S)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->iv16:[S

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->SX:[S

    const/16 v3, 0x11

    const/16 v4, 0x8

    invoke-static {v0, v1, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->SX:[S

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->E:[S

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->C:[S

    invoke-virtual {p0, v0, v2, v3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->PermuteRoundsKX([S[S[S)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macSX:[S

    const/16 v2, 0xc

    const/16 v3, 0x19

    invoke-static {v0, v2, v3, v1}, Lorg/bouncycastle/util/Arrays;->fill([SIIS)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->iv16:[S

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macSX:[S

    invoke-static {v0, v1, v2, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ISAP_IV1_16:[S

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macSX:[S

    const/4 v3, 0x4

    invoke-static {v0, v1, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macSX:[S

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macE:[S

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->macC:[S

    invoke-virtual {p0, v0, v1, v2}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->PermuteRoundsHX([S[S[S)V

    return-void
.end method

.method protected rounds12X([S[S[S)V
    .registers 4

    invoke-virtual {p0, p1, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->prepareThetaX([S[S)V

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->rounds_8_18([S[S[S)V

    return-void
.end method

.method protected rounds_12_18([S[S[S)V
    .registers 5

    const/16 v0, 0xc

    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V

    const/16 v0, 0xd

    invoke-virtual {p0, v0, p2, p1, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V

    const/16 v0, 0xe

    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V

    const/16 v0, 0xf

    invoke-virtual {p0, v0, p2, p1, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V

    const/16 v0, 0x10

    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V

    const/16 v0, 0x11

    invoke-virtual {p0, v0, p2, p1, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V

    const/16 v0, 0x12

    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V

    invoke-virtual {p0, p2, p1, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->thetaRhoPiChiIota([S[S[S)V

    return-void
.end method

.method protected rounds_4_18([S[S[S)V
    .registers 5

    const/4 v0, 0x4

    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V

    const/4 v0, 0x5

    invoke-virtual {p0, v0, p2, p1, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V

    const/4 v0, 0x6

    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V

    const/4 v0, 0x7

    invoke-virtual {p0, v0, p2, p1, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->rounds_8_18([S[S[S)V

    return-void
.end method

.method protected rounds_8_18([S[S[S)V
    .registers 5

    const/16 v0, 0x8

    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V

    const/16 v0, 0x9

    invoke-virtual {p0, v0, p2, p1, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V

    const/16 v0, 0xa

    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V

    const/16 v0, 0xb

    invoke-virtual {p0, v0, p2, p1, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->rounds_12_18([S[S[S)V

    return-void
.end method

.method protected thetaRhoPiChiIota([S[S[S)V
    .registers 30

    move-object/from16 v0, p0

    const/4 v1, 0x4

    aget-short v2, p3, v1

    const/4 v3, 0x1

    aget-short v4, p3, v3

    invoke-direct {v0, v4, v3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v4

    xor-int/2addr v2, v4

    int-to-short v2, v2

    const/4 v4, 0x0

    aget-short v5, p3, v4

    const/4 v6, 0x2

    aget-short v7, p3, v6

    invoke-direct {v0, v7, v3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v7

    xor-int/2addr v5, v7

    int-to-short v5, v5

    aget-short v7, p3, v3

    const/4 v8, 0x3

    aget-short v9, p3, v8

    invoke-direct {v0, v9, v3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v9

    xor-int/2addr v7, v9

    int-to-short v7, v7

    aget-short v9, p3, v6

    aget-short v10, p3, v1

    invoke-direct {v0, v10, v3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v10

    xor-int/2addr v9, v10

    int-to-short v9, v9

    aget-short v10, p3, v8

    aget-short v11, p3, v4

    invoke-direct {v0, v11, v3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v11

    xor-int/2addr v10, v11

    int-to-short v10, v10

    aget-short v11, p1, v4

    xor-int/2addr v11, v2

    int-to-short v11, v11

    aput-short v11, p1, v4

    const/4 v12, 0x6

    aget-short v13, p1, v12

    xor-int/2addr v13, v5

    int-to-short v13, v13

    aput-short v13, p1, v12

    const/16 v14, 0xc

    invoke-direct {v0, v13, v14}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v13

    aget-short v15, p1, v14

    xor-int/2addr v15, v7

    int-to-short v15, v15

    aput-short v15, p1, v14

    const/16 v12, 0xb

    invoke-direct {v0, v15, v12}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v15

    const/16 v16, 0x12

    aget-short v17, p1, v16

    xor-int v12, v17, v9

    int-to-short v12, v12

    aput-short v12, p1, v16

    const/4 v14, 0x5

    invoke-direct {v0, v12, v14}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v12

    const/16 v19, 0x18

    aget-short v20, p1, v19

    xor-int v14, v20, v10

    int-to-short v14, v14

    aput-short v14, p1, v19

    const/16 v1, 0xe

    invoke-direct {v0, v14, v1}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v14

    not-int v1, v13

    and-int/2addr v1, v15

    xor-int/2addr v1, v11

    iget-object v8, v0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->KeccakF400RoundConstants:[I

    const/16 v23, 0x13

    aget v8, v8, v23

    xor-int/2addr v1, v8

    int-to-short v1, v1

    aput-short v1, p2, v4

    not-int v1, v15

    and-int/2addr v1, v12

    xor-int/2addr v1, v13

    int-to-short v1, v1

    aput-short v1, p2, v3

    not-int v1, v12

    and-int/2addr v1, v14

    xor-int/2addr v1, v15

    int-to-short v1, v1

    aput-short v1, p2, v6

    not-int v1, v14

    and-int/2addr v1, v11

    xor-int/2addr v1, v12

    int-to-short v1, v1

    const/4 v4, 0x3

    aput-short v1, p2, v4

    not-int v1, v11

    and-int/2addr v1, v13

    xor-int/2addr v1, v14

    int-to-short v1, v1

    const/4 v8, 0x4

    aput-short v1, p2, v8

    aget-short v1, p1, v4

    xor-int/2addr v1, v9

    int-to-short v1, v1

    aput-short v1, p1, v4

    const/16 v4, 0xc

    invoke-direct {v0, v1, v4}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v1

    const/16 v4, 0x9

    aget-short v11, p1, v4

    xor-int/2addr v11, v10

    int-to-short v11, v11

    aput-short v11, p1, v4

    invoke-direct {v0, v11, v8}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v11

    const/16 v8, 0xa

    aget-short v12, p1, v8

    xor-int/2addr v12, v2

    int-to-short v12, v12

    aput-short v12, p1, v8

    const/4 v13, 0x3

    invoke-direct {v0, v12, v13}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v12

    const/16 v13, 0x10

    aget-short v14, p1, v13

    xor-int/2addr v14, v5

    int-to-short v14, v14

    aput-short v14, p1, v13

    const/16 v15, 0xd

    invoke-direct {v0, v14, v15}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v14

    const/16 v22, 0x16

    aget-short v24, p1, v22

    xor-int v13, v24, v7

    int-to-short v13, v13

    aput-short v13, p1, v22

    invoke-direct {v0, v13, v15}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v13

    not-int v8, v11

    and-int/2addr v8, v12

    xor-int/2addr v8, v1

    int-to-short v8, v8

    const/16 v21, 0x5

    aput-short v8, p2, v21

    not-int v8, v12

    and-int/2addr v8, v14

    xor-int/2addr v8, v11

    int-to-short v8, v8

    const/16 v25, 0x6

    aput-short v8, p2, v25

    not-int v8, v14

    and-int/2addr v8, v13

    xor-int/2addr v8, v12

    int-to-short v8, v8

    const/4 v12, 0x7

    aput-short v8, p2, v12

    not-int v8, v13

    and-int/2addr v8, v1

    xor-int/2addr v8, v14

    int-to-short v8, v8

    const/16 v14, 0x8

    aput-short v8, p2, v14

    not-int v1, v1

    and-int/2addr v1, v11

    xor-int/2addr v1, v13

    int-to-short v1, v1

    aput-short v1, p2, v4

    aget-short v1, p1, v3

    xor-int/2addr v1, v5

    int-to-short v1, v1

    aput-short v1, p1, v3

    invoke-direct {v0, v1, v3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v1

    aget-short v3, p1, v12

    xor-int/2addr v3, v7

    int-to-short v3, v3

    aput-short v3, p1, v12

    const/4 v8, 0x6

    invoke-direct {v0, v3, v8}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v3

    aget-short v8, p1, v15

    xor-int/2addr v8, v9

    int-to-short v8, v8

    aput-short v8, p1, v15

    invoke-direct {v0, v8, v4}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v8

    aget-short v11, p1, v23

    xor-int/2addr v11, v10

    int-to-short v11, v11

    aput-short v11, p1, v23

    invoke-direct {v0, v11, v14}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v11

    const/16 v13, 0x14

    aget-short v25, p1, v13

    xor-int v4, v25, v2

    int-to-short v4, v4

    aput-short v4, p1, v13

    invoke-direct {v0, v4, v6}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v4

    not-int v13, v3

    and-int/2addr v13, v8

    xor-int/2addr v13, v1

    int-to-short v13, v13

    const/16 v24, 0xa

    aput-short v13, p2, v24

    not-int v13, v8

    and-int/2addr v13, v11

    xor-int/2addr v13, v3

    int-to-short v13, v13

    const/16 v18, 0xb

    aput-short v13, p2, v18

    not-int v13, v11

    and-int/2addr v13, v4

    xor-int/2addr v8, v13

    int-to-short v8, v8

    const/16 v13, 0xc

    aput-short v8, p2, v13

    not-int v8, v4

    and-int/2addr v8, v1

    xor-int/2addr v8, v11

    int-to-short v8, v8

    aput-short v8, p2, v15

    not-int v1, v1

    and-int/2addr v1, v3

    xor-int/2addr v1, v4

    int-to-short v1, v1

    const/16 v3, 0xe

    aput-short v1, p2, v3

    const/4 v1, 0x4

    aget-short v3, p1, v1

    xor-int/2addr v3, v10

    int-to-short v3, v3

    aput-short v3, p1, v1

    const/16 v4, 0xb

    invoke-direct {v0, v3, v4}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v3

    const/4 v8, 0x5

    aget-short v11, p1, v8

    xor-int/2addr v11, v2

    int-to-short v11, v11

    aput-short v11, p1, v8

    invoke-direct {v0, v11, v1}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v1

    aget-short v8, p1, v4

    xor-int/2addr v8, v5

    int-to-short v8, v8

    aput-short v8, p1, v4

    const/16 v4, 0xa

    invoke-direct {v0, v8, v4}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v4

    const/16 v8, 0x11

    aget-short v11, p1, v8

    xor-int/2addr v11, v7

    int-to-short v11, v11

    aput-short v11, p1, v8

    const/16 v8, 0xf

    invoke-direct {v0, v11, v8}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v11

    const/16 v13, 0x17

    aget-short v15, p1, v13

    xor-int/2addr v15, v9

    int-to-short v15, v15

    aput-short v15, p1, v13

    invoke-direct {v0, v15, v14}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v13

    not-int v15, v1

    and-int/2addr v15, v4

    xor-int/2addr v15, v3

    int-to-short v15, v15

    aput-short v15, p2, v8

    not-int v15, v4

    and-int/2addr v15, v11

    xor-int/2addr v15, v1

    int-to-short v15, v15

    const/16 v17, 0x10

    aput-short v15, p2, v17

    not-int v15, v11

    and-int/2addr v15, v13

    xor-int/2addr v4, v15

    int-to-short v4, v4

    const/16 v15, 0x11

    aput-short v4, p2, v15

    not-int v4, v13

    and-int/2addr v4, v3

    xor-int/2addr v4, v11

    int-to-short v4, v4

    aput-short v4, p2, v16

    not-int v3, v3

    and-int/2addr v1, v3

    xor-int/2addr v1, v13

    int-to-short v1, v1

    aput-short v1, p2, v23

    aget-short v1, p1, v6

    xor-int/2addr v1, v7

    int-to-short v1, v1

    aput-short v1, p1, v6

    const/16 v3, 0xe

    invoke-direct {v0, v1, v3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v1

    aget-short v4, p1, v14

    xor-int/2addr v4, v9

    int-to-short v4, v4

    aput-short v4, p1, v14

    invoke-direct {v0, v4, v12}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v4

    aget-short v7, p1, v3

    xor-int/2addr v7, v10

    int-to-short v7, v7

    aput-short v7, p1, v3

    invoke-direct {v0, v7, v12}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v3

    aget-short v7, p1, v8

    xor-int/2addr v2, v7

    int-to-short v2, v2

    aput-short v2, p1, v8

    const/16 v7, 0x9

    invoke-direct {v0, v2, v7}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v2

    const/16 v7, 0x15

    aget-short v8, p1, v7

    xor-int/2addr v5, v8

    int-to-short v5, v5

    aput-short v5, p1, v7

    invoke-direct {v0, v5, v6}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v0

    not-int v5, v4

    and-int/2addr v5, v3

    xor-int/2addr v5, v1

    int-to-short v5, v5

    const/16 v6, 0x14

    aput-short v5, p2, v6

    not-int v5, v3

    and-int/2addr v5, v2

    xor-int/2addr v5, v4

    int-to-short v5, v5

    const/16 v6, 0x15

    aput-short v5, p2, v6

    not-int v5, v2

    and-int/2addr v5, v0

    xor-int/2addr v3, v5

    int-to-short v3, v3

    aput-short v3, p2, v22

    not-int v3, v0

    and-int/2addr v3, v1

    xor-int/2addr v2, v3

    int-to-short v2, v2

    const/16 v3, 0x17

    aput-short v2, p2, v3

    not-int v1, v1

    and-int/2addr v1, v4

    xor-int/2addr v0, v1

    int-to-short v0, v0

    aput-short v0, p2, v19

    return-void
.end method

.method protected thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V
    .registers 35

    move-object/from16 v0, p0

    const/4 v1, 0x4

    aget-short v2, p4, v1

    const/4 v3, 0x1

    aget-short v4, p4, v3

    invoke-direct {v0, v4, v3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v4

    xor-int/2addr v2, v4

    int-to-short v2, v2

    const/4 v4, 0x0

    aget-short v5, p4, v4

    const/4 v6, 0x2

    aget-short v7, p4, v6

    invoke-direct {v0, v7, v3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v7

    xor-int/2addr v5, v7

    int-to-short v5, v5

    aget-short v7, p4, v3

    const/4 v8, 0x3

    aget-short v9, p4, v8

    invoke-direct {v0, v9, v3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v9

    xor-int/2addr v7, v9

    int-to-short v7, v7

    aget-short v9, p4, v6

    aget-short v10, p4, v1

    invoke-direct {v0, v10, v3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v10

    xor-int/2addr v9, v10

    int-to-short v9, v9

    aget-short v10, p4, v8

    aget-short v11, p4, v4

    invoke-direct {v0, v11, v3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v11

    xor-int/2addr v10, v11

    int-to-short v10, v10

    aget-short v11, p2, v4

    xor-int/2addr v11, v2

    int-to-short v11, v11

    aput-short v11, p2, v4

    const/4 v12, 0x6

    aget-short v13, p2, v12

    xor-int/2addr v13, v5

    int-to-short v13, v13

    aput-short v13, p2, v12

    const/16 v14, 0xc

    invoke-direct {v0, v13, v14}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v13

    aget-short v15, p2, v14

    xor-int/2addr v15, v7

    int-to-short v15, v15

    aput-short v15, p2, v14

    const/16 v12, 0xb

    invoke-direct {v0, v15, v12}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v15

    const/16 v17, 0x12

    aget-short v18, p2, v17

    xor-int v12, v18, v9

    int-to-short v12, v12

    aput-short v12, p2, v17

    const/4 v14, 0x5

    invoke-direct {v0, v12, v14}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v12

    const/16 v20, 0x18

    aget-short v21, p2, v20

    xor-int v14, v21, v10

    int-to-short v14, v14

    aput-short v14, p2, v20

    const/16 v1, 0xe

    invoke-direct {v0, v14, v1}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v14

    not-int v1, v13

    and-int/2addr v1, v15

    xor-int/2addr v1, v11

    iget-object v8, v0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->KeccakF400RoundConstants:[I

    aget v8, v8, p1

    xor-int/2addr v1, v8

    int-to-short v1, v1

    aput-short v1, p3, v4

    aput-short v1, p4, v4

    not-int v1, v15

    and-int/2addr v1, v12

    xor-int/2addr v1, v13

    int-to-short v1, v1

    aput-short v1, p3, v3

    aput-short v1, p4, v3

    not-int v1, v12

    and-int/2addr v1, v14

    xor-int/2addr v1, v15

    int-to-short v1, v1

    aput-short v1, p3, v6

    aput-short v1, p4, v6

    not-int v1, v14

    and-int/2addr v1, v11

    xor-int/2addr v1, v12

    int-to-short v1, v1

    const/4 v8, 0x3

    aput-short v1, p3, v8

    aput-short v1, p4, v8

    not-int v1, v11

    and-int/2addr v1, v13

    xor-int/2addr v1, v14

    int-to-short v1, v1

    const/4 v11, 0x4

    aput-short v1, p3, v11

    aput-short v1, p4, v11

    aget-short v1, p2, v8

    xor-int/2addr v1, v9

    int-to-short v1, v1

    aput-short v1, p2, v8

    const/16 v8, 0xc

    invoke-direct {v0, v1, v8}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v1

    const/16 v8, 0x9

    aget-short v12, p2, v8

    xor-int/2addr v12, v10

    int-to-short v12, v12

    aput-short v12, p2, v8

    invoke-direct {v0, v12, v11}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v12

    const/16 v11, 0xa

    aget-short v13, p2, v11

    xor-int/2addr v13, v2

    int-to-short v13, v13

    aput-short v13, p2, v11

    const/4 v14, 0x3

    invoke-direct {v0, v13, v14}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v13

    const/16 v14, 0x10

    aget-short v15, p2, v14

    xor-int/2addr v15, v5

    int-to-short v15, v15

    aput-short v15, p2, v14

    const/16 v14, 0xd

    invoke-direct {v0, v15, v14}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v15

    const/16 v24, 0x16

    aget-short v25, p2, v24

    xor-int v11, v25, v7

    int-to-short v11, v11

    aput-short v11, p2, v24

    invoke-direct {v0, v11, v14}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v11

    not-int v14, v12

    and-int/2addr v14, v13

    xor-int/2addr v14, v1

    int-to-short v14, v14

    const/16 v22, 0x5

    aput-short v14, p3, v22

    aget-short v27, p4, v4

    xor-int v14, v27, v14

    int-to-short v14, v14

    aput-short v14, p4, v4

    not-int v14, v13

    and-int/2addr v14, v15

    xor-int/2addr v14, v12

    int-to-short v14, v14

    const/16 v16, 0x6

    aput-short v14, p3, v16

    aget-short v27, p4, v3

    xor-int v14, v27, v14

    int-to-short v14, v14

    aput-short v14, p4, v3

    not-int v14, v15

    and-int/2addr v14, v11

    xor-int/2addr v13, v14

    int-to-short v13, v13

    const/4 v14, 0x7

    aput-short v13, p3, v14

    aget-short v27, p4, v6

    xor-int v13, v27, v13

    int-to-short v13, v13

    aput-short v13, p4, v6

    not-int v13, v11

    and-int/2addr v13, v1

    xor-int/2addr v13, v15

    int-to-short v13, v13

    const/16 v15, 0x8

    aput-short v13, p3, v15

    const/16 v23, 0x3

    aget-short v27, p4, v23

    xor-int v13, v27, v13

    int-to-short v13, v13

    aput-short v13, p4, v23

    not-int v1, v1

    and-int/2addr v1, v12

    xor-int/2addr v1, v11

    int-to-short v1, v1

    aput-short v1, p3, v8

    const/4 v11, 0x4

    aget-short v12, p4, v11

    xor-int/2addr v1, v12

    int-to-short v1, v1

    aput-short v1, p4, v11

    aget-short v1, p2, v3

    xor-int/2addr v1, v5

    int-to-short v1, v1

    aput-short v1, p2, v3

    invoke-direct {v0, v1, v3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v1

    aget-short v11, p2, v14

    xor-int/2addr v11, v7

    int-to-short v11, v11

    aput-short v11, p2, v14

    const/4 v12, 0x6

    invoke-direct {v0, v11, v12}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v11

    const/16 v12, 0xd

    aget-short v13, p2, v12

    xor-int/2addr v13, v9

    int-to-short v13, v13

    aput-short v13, p2, v12

    invoke-direct {v0, v13, v8}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v12

    const/16 v13, 0x13

    aget-short v16, p2, v13

    xor-int v8, v16, v10

    int-to-short v8, v8

    aput-short v8, p2, v13

    invoke-direct {v0, v8, v15}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v8

    const/16 v16, 0x14

    aget-short v28, p2, v16

    xor-int v14, v28, v2

    int-to-short v14, v14

    aput-short v14, p2, v16

    invoke-direct {v0, v14, v6}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v14

    not-int v13, v11

    and-int/2addr v13, v12

    xor-int/2addr v13, v1

    int-to-short v13, v13

    const/16 v26, 0xa

    aput-short v13, p3, v26

    aget-short v29, p4, v4

    xor-int v13, v29, v13

    int-to-short v13, v13

    aput-short v13, p4, v4

    not-int v13, v12

    and-int/2addr v13, v8

    xor-int/2addr v13, v11

    int-to-short v13, v13

    const/16 v19, 0xb

    aput-short v13, p3, v19

    aget-short v29, p4, v3

    xor-int v13, v29, v13

    int-to-short v13, v13

    aput-short v13, p4, v3

    not-int v13, v8

    and-int/2addr v13, v14

    xor-int/2addr v12, v13

    int-to-short v12, v12

    const/16 v13, 0xc

    aput-short v12, p3, v13

    aget-short v13, p4, v6

    xor-int/2addr v12, v13

    int-to-short v12, v12

    aput-short v12, p4, v6

    not-int v12, v14

    and-int/2addr v12, v1

    xor-int/2addr v8, v12

    int-to-short v8, v8

    const/16 v12, 0xd

    aput-short v8, p3, v12

    const/4 v12, 0x3

    aget-short v13, p4, v12

    xor-int/2addr v8, v13

    int-to-short v8, v8

    aput-short v8, p4, v12

    not-int v1, v1

    and-int/2addr v1, v11

    xor-int/2addr v1, v14

    int-to-short v1, v1

    const/16 v8, 0xe

    aput-short v1, p3, v8

    const/4 v8, 0x4

    aget-short v11, p4, v8

    xor-int/2addr v1, v11

    int-to-short v1, v1

    aput-short v1, p4, v8

    aget-short v1, p2, v8

    xor-int/2addr v1, v10

    int-to-short v1, v1

    aput-short v1, p2, v8

    const/16 v11, 0xb

    invoke-direct {v0, v1, v11}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v1

    const/4 v12, 0x5

    aget-short v13, p2, v12

    xor-int/2addr v13, v2

    int-to-short v13, v13

    aput-short v13, p2, v12

    invoke-direct {v0, v13, v8}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v12

    aget-short v8, p2, v11

    xor-int/2addr v8, v5

    int-to-short v8, v8

    aput-short v8, p2, v11

    const/16 v11, 0xa

    invoke-direct {v0, v8, v11}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v8

    const/16 v11, 0x11

    aget-short v13, p2, v11

    xor-int/2addr v13, v7

    int-to-short v13, v13

    aput-short v13, p2, v11

    const/16 v11, 0xf

    invoke-direct {v0, v13, v11}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v13

    const/16 v14, 0x17

    aget-short v18, p2, v14

    xor-int v6, v18, v9

    int-to-short v6, v6

    aput-short v6, p2, v14

    invoke-direct {v0, v6, v15}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v6

    not-int v14, v12

    and-int/2addr v14, v8

    xor-int/2addr v14, v1

    int-to-short v14, v14

    aput-short v14, p3, v11

    aget-short v18, p4, v4

    xor-int v14, v18, v14

    int-to-short v14, v14

    aput-short v14, p4, v4

    not-int v14, v8

    and-int/2addr v14, v13

    xor-int/2addr v14, v12

    int-to-short v14, v14

    const/16 v18, 0x10

    aput-short v14, p3, v18

    aget-short v18, p4, v3

    xor-int v14, v18, v14

    int-to-short v14, v14

    aput-short v14, p4, v3

    not-int v14, v13

    and-int/2addr v14, v6

    xor-int/2addr v8, v14

    int-to-short v8, v8

    const/16 v14, 0x11

    aput-short v8, p3, v14

    const/4 v14, 0x2

    aget-short v18, p4, v14

    xor-int v8, v18, v8

    int-to-short v8, v8

    aput-short v8, p4, v14

    not-int v8, v6

    and-int/2addr v8, v1

    xor-int/2addr v8, v13

    int-to-short v8, v8

    aput-short v8, p3, v17

    const/4 v13, 0x3

    aget-short v14, p4, v13

    xor-int/2addr v8, v14

    int-to-short v8, v8

    aput-short v8, p4, v13

    not-int v1, v1

    and-int/2addr v1, v12

    xor-int/2addr v1, v6

    int-to-short v1, v1

    const/16 v6, 0x13

    aput-short v1, p3, v6

    const/4 v6, 0x4

    aget-short v8, p4, v6

    xor-int/2addr v1, v8

    int-to-short v1, v1

    aput-short v1, p4, v6

    const/4 v1, 0x2

    aget-short v6, p2, v1

    xor-int/2addr v6, v7

    int-to-short v6, v6

    aput-short v6, p2, v1

    const/16 v1, 0xe

    invoke-direct {v0, v6, v1}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v6

    aget-short v7, p2, v15

    xor-int/2addr v7, v9

    int-to-short v7, v7

    aput-short v7, p2, v15

    const/4 v8, 0x7

    invoke-direct {v0, v7, v8}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v7

    aget-short v9, p2, v1

    xor-int/2addr v9, v10

    int-to-short v9, v9

    aput-short v9, p2, v1

    invoke-direct {v0, v9, v8}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v1

    aget-short v8, p2, v11

    xor-int/2addr v2, v8

    int-to-short v2, v2

    aput-short v2, p2, v11

    const/16 v8, 0x9

    invoke-direct {v0, v2, v8}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v2

    const/16 v8, 0x15

    aget-short v9, p2, v8

    xor-int/2addr v5, v9

    int-to-short v5, v5

    aput-short v5, p2, v8

    const/4 v8, 0x2

    invoke-direct {v0, v5, v8}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;->ROL16(SI)S

    move-result v0

    not-int v5, v7

    and-int/2addr v5, v1

    xor-int/2addr v5, v6

    int-to-short v5, v5

    aput-short v5, p3, v16

    aget-short v8, p4, v4

    xor-int/2addr v5, v8

    int-to-short v5, v5

    aput-short v5, p4, v4

    not-int v4, v1

    and-int/2addr v4, v2

    xor-int/2addr v4, v7

    int-to-short v4, v4

    const/16 v5, 0x15

    aput-short v4, p3, v5

    aget-short v5, p4, v3

    xor-int/2addr v4, v5

    int-to-short v4, v4

    aput-short v4, p4, v3

    not-int v3, v2

    and-int/2addr v3, v0

    xor-int/2addr v1, v3

    int-to-short v1, v1

    aput-short v1, p3, v24

    const/4 v3, 0x2

    aget-short v4, p4, v3

    xor-int/2addr v1, v4

    int-to-short v1, v1

    aput-short v1, p4, v3

    not-int v1, v0

    and-int/2addr v1, v6

    xor-int/2addr v1, v2

    int-to-short v1, v1

    const/16 v2, 0x17

    aput-short v1, p3, v2

    const/4 v2, 0x3

    aget-short v3, p4, v2

    xor-int/2addr v1, v3

    int-to-short v1, v1

    aput-short v1, p4, v2

    not-int v1, v6

    and-int/2addr v1, v7

    xor-int/2addr v0, v1

    int-to-short v0, v0

    aput-short v0, p3, v20

    const/4 v1, 0x4

    aget-short v2, p4, v1

    xor-int/2addr v0, v2

    int-to-short v0, v0

    aput-short v0, p4, v1

    return-void
.end method

###### Class org.bouncycastle.crypto.engines.ISAPEngine.ISAPAEAD_K_128 (org.bouncycastle.crypto.engines.ISAPEngine$ISAPAEAD_K_128)
.class Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128;
.super Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/ISAPEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ISAPAEAD_K_128"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;


# direct methods
.method public constructor <init>(Lorg/bouncycastle/crypto/engines/ISAPEngine;)V
    .registers 3

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;-><init>(Lorg/bouncycastle/crypto/engines/ISAPEngine;)V

    const/4 p1, 0x4

    new-array v0, p1, [S

    fill-array-data v0, :array_1c

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128;->ISAP_IV1_16:[S

    new-array v0, p1, [S

    fill-array-data v0, :array_24

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128;->ISAP_IV2_16:[S

    new-array p1, p1, [S

    fill-array-data p1, :array_2c

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128;->ISAP_IV3_16:[S

    return-void

    :array_1c
    .array-data 2
        -0x7fffs
        0x190s
        0xc14s
        0xc0cs
    .end array-data

    :array_24
    .array-data 2
        -0x7ffes
        0x190s
        0xc14s
        0xc0cs
    .end array-data

    :array_2c
    .array-data 2
        -0x7ffds
        0x190s
        0xc14s
        0xc0cs
    .end array-data
.end method


# virtual methods
.method protected PermuteRoundsBX([S[S[S)V
    .registers 4

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128;->rounds12X([S[S[S)V

    return-void
.end method

.method protected PermuteRoundsHX([S[S[S)V
    .registers 5

    invoke-virtual {p0, p1, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128;->prepareThetaX([S[S)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128;->thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p2, p1, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128;->thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V

    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128;->thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V

    const/4 v0, 0x3

    invoke-virtual {p0, v0, p2, p1, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128;->thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128;->rounds_4_18([S[S[S)V

    return-void
.end method

.method protected PermuteRoundsKX([S[S[S)V
    .registers 4

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128;->rounds12X([S[S[S)V

    return-void
.end method

###### Class org.bouncycastle.crypto.engines.ISAPEngine.ISAPAEAD_K_128A (org.bouncycastle.crypto.engines.ISAPEngine$ISAPAEAD_K_128A)
.class Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128A;
.super Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/ISAPEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ISAPAEAD_K_128A"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;


# direct methods
.method public constructor <init>(Lorg/bouncycastle/crypto/engines/ISAPEngine;)V
    .registers 3

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128A;->this$0:Lorg/bouncycastle/crypto/engines/ISAPEngine;

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K;-><init>(Lorg/bouncycastle/crypto/engines/ISAPEngine;)V

    const/4 p1, 0x4

    new-array v0, p1, [S

    fill-array-data v0, :array_1c

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128A;->ISAP_IV1_16:[S

    new-array v0, p1, [S

    fill-array-data v0, :array_24

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128A;->ISAP_IV2_16:[S

    new-array p1, p1, [S

    fill-array-data p1, :array_2c

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128A;->ISAP_IV3_16:[S

    return-void

    :array_1c
    .array-data 2
        -0x7fffs
        0x190s
        0x110s
        0x808s
    .end array-data

    :array_24
    .array-data 2
        -0x7ffes
        0x190s
        0x110s
        0x808s
    .end array-data

    :array_2c
    .array-data 2
        -0x7ffds
        0x190s
        0x110s
        0x808s
    .end array-data
.end method


# virtual methods
.method protected PermuteRoundsBX([S[S[S)V
    .registers 5

    invoke-virtual {p0, p1, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128A;->prepareThetaX([S[S)V

    const/16 v0, 0x13

    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128A;->thetaRhoPiChiIotaPrepareTheta(I[S[S[S)V

    const/4 p0, 0x0

    array-length p3, p2

    invoke-static {p2, p0, p1, p0, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method protected PermuteRoundsHX([S[S[S)V
    .registers 4

    invoke-virtual {p0, p1, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128A;->prepareThetaX([S[S)V

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128A;->rounds_4_18([S[S[S)V

    return-void
.end method

.method protected PermuteRoundsKX([S[S[S)V
    .registers 4

    invoke-virtual {p0, p1, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128A;->prepareThetaX([S[S)V

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAPAEAD_K_128A;->rounds_12_18([S[S[S)V

    return-void
.end method

###### Class org.bouncycastle.crypto.engines.ISAPEngine.ISAP_AEAD (org.bouncycastle.crypto.engines.ISAPEngine$ISAP_AEAD)
.class interface abstract Lorg/bouncycastle/crypto/engines/ISAPEngine$ISAP_AEAD;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/ISAPEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "ISAP_AEAD"
.end annotation


# virtual methods
.method public abstract absorbFinalAADBlock()V
.end method

.method public abstract absorbMacBlock([BI)V
.end method

.method public abstract init()V
.end method

.method public abstract processEncBlock([BI[BI)V
.end method

.method public abstract processEncFinalBlock([BI)V
.end method

.method public abstract processMACFinal([BII[B)V
.end method

.method public abstract reset()V
.end method

###### Class org.bouncycastle.crypto.engines.ISAPEngine.IsapType (org.bouncycastle.crypto.engines.ISAPEngine$IsapType)
.class public final enum Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/ISAPEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "IsapType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

.field public static final enum ISAP_A_128:Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

.field public static final enum ISAP_A_128A:Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

.field public static final enum ISAP_K_128:Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

.field public static final enum ISAP_K_128A:Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

    const-string v1, "ISAP_A_128A"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;->ISAP_A_128A:Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

    new-instance v1, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

    const-string v2, "ISAP_K_128A"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;->ISAP_K_128A:Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

    new-instance v2, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

    const-string v3, "ISAP_A_128"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;->ISAP_A_128:Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

    new-instance v3, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

    const-string v4, "ISAP_K_128"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;->ISAP_K_128:Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

    filled-new-array {v0, v1, v2, v3}, [Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

    move-result-object v0

    sput-object v0, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;->$VALUES:[Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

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

.method public static valueOf(Ljava/lang/String;)Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;
    .registers 2

    const-class v0, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

    return-object p0
.end method

.method public static values()[Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;
    .registers 1

    sget-object v0, Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;->$VALUES:[Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

    invoke-virtual {v0}, [Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/bouncycastle/crypto/engines/ISAPEngine$IsapType;

    return-object v0
.end method
