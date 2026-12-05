###### Class org.bouncycastle.crypto.digests.AsconXof (org.bouncycastle.crypto.digests.AsconXof)
.class public Lorg/bouncycastle/crypto/digests/AsconXof;
.super Lorg/bouncycastle/crypto/digests/AsconXofBase;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;
    }
.end annotation


# instance fields
.field asconParameters:Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;


# direct methods
.method public constructor <init>(Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;)V
    .registers 4

    invoke-direct {p0}, Lorg/bouncycastle/crypto/digests/AsconXofBase;-><init>()V

    const/16 v0, 0x8

    iput v0, p0, Lorg/bouncycastle/crypto/digests/AsconXof;->BlockSize:I

    iput-object p1, p0, Lorg/bouncycastle/crypto/digests/AsconXof;->asconParameters:Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;

    sget-object v1, Lorg/bouncycastle/crypto/digests/AsconXof$1;->$SwitchMap$org$bouncycastle$crypto$digests$AsconXof$AsconParameters:[I

    invoke-virtual {p1}, Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;->ordinal()I

    move-result p1

    aget p1, v1, p1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_24

    const/4 v1, 0x2

    if-ne p1, v1, :cond_1c

    iput v0, p0, Lorg/bouncycastle/crypto/digests/AsconXof;->ASCON_PB_ROUNDS:I

    const-string p1, "Ascon-XofA"

    goto :goto_2a

    :cond_1c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid parameter settings for Ascon Hash"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_24
    const/16 p1, 0xc

    iput p1, p0, Lorg/bouncycastle/crypto/digests/AsconXof;->ASCON_PB_ROUNDS:I

    const-string p1, "Ascon-Xof"

    :goto_2a
    iput-object p1, p0, Lorg/bouncycastle/crypto/digests/AsconXof;->algorithmName:Ljava/lang/String;

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/digests/AsconXof;->reset()V

    return-void
.end method


# virtual methods
.method public bridge synthetic doFinal([BI)I
    .registers 3

    invoke-super {p0, p1, p2}, Lorg/bouncycastle/crypto/digests/AsconXofBase;->doFinal([BI)I

    move-result p0

    return p0
.end method

.method public bridge synthetic doFinal([BII)I
    .registers 4

    invoke-super {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/digests/AsconXofBase;->doFinal([BII)I

    move-result p0

    return p0
.end method

.method public bridge synthetic doOutput([BII)I
    .registers 4

    invoke-super {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/digests/AsconXofBase;->doOutput([BII)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getAlgorithmName()Ljava/lang/String;
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/digests/AsconXofBase;->getAlgorithmName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getByteLength()I
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/digests/AsconXofBase;->getByteLength()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getDigestSize()I
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/digests/AsconXofBase;->getDigestSize()I

    move-result p0

    return p0
.end method

.method protected loadBytes([BI)J
    .registers 3

    invoke-static {p1, p2}, Lorg/bouncycastle/util/Pack;->bigEndianToLong([BI)J

    move-result-wide p0

    return-wide p0
.end method

.method protected loadBytes([BII)J
    .registers 4

    invoke-static {p1, p2, p3}, Lorg/bouncycastle/util/Pack;->bigEndianToLong([BII)J

    move-result-wide p0

    return-wide p0
.end method

.method protected pad(I)J
    .registers 4

    shl-int/lit8 p0, p1, 0x3

    rsub-int/lit8 p0, p0, 0x38

    const-wide/16 v0, 0x80

    shl-long p0, v0, p0

    return-wide p0
.end method

.method public reset()V
    .registers 26

    move-object/from16 v0, p0

    invoke-super/range {p0 .. p0}, Lorg/bouncycastle/crypto/digests/AsconXofBase;->reset()V

    sget-object v1, Lorg/bouncycastle/crypto/digests/AsconXof$1;->$SwitchMap$org$bouncycastle$crypto$digests$AsconXof$AsconParameters:[I

    iget-object v2, v0, Lorg/bouncycastle/crypto/digests/AsconXof;->asconParameters:Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;

    invoke-virtual {v2}, Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_35

    const/4 v2, 0x2

    if-eq v1, v2, :cond_16

    goto :goto_53

    :cond_16
    iget-object v3, v0, Lorg/bouncycastle/crypto/digests/AsconXof;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    const-wide v10, 0x246885e1de0d225bL

    const-wide v12, -0x5734a31ccbb668c1L    # -3.555599418810494E-112

    const-wide v4, 0x44906568b77b9832L    # 1.935713262823832E22

    const-wide v6, -0x32729351acbaaaceL    # -3.873456514193764E65

    const-wide v8, -0x84aded8a9bdded7L    # -4.360391687961922E268

    invoke-virtual/range {v3 .. v13}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->set(JJJJJ)V

    goto :goto_53

    :cond_35
    iget-object v14, v0, Lorg/bouncycastle/crypto/digests/AsconXof;->p:Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;

    const-wide v21, 0x5aad0a7a8153650cL    # 6.290696206041096E128

    const-wide v23, 0x4f3e0e32539493b6L    # 5.3103393191581195E73

    const-wide v15, -0x4a81d8c47eb32beaL    # -5.0370341941429796E-51

    const-wide v17, 0x2b51042562ae2420L

    const-wide v19, 0x66a3a7768ddf2218L    # 2.6724012130814204E186

    invoke-virtual/range {v14 .. v24}, Lorg/bouncycastle/crypto/engines/AsconPermutationFriend$AsconPermutation;->set(JJJJJ)V

    :goto_53
    return-void
.end method

.method protected setBytes(J[BI)V
    .registers 5

    invoke-static {p1, p2, p3, p4}, Lorg/bouncycastle/util/Pack;->longToBigEndian(J[BI)V

    return-void
.end method

.method protected setBytes(J[BII)V
    .registers 6

    invoke-static {p1, p2, p3, p4, p5}, Lorg/bouncycastle/util/Pack;->longToBigEndian(J[BII)V

    return-void
.end method

.method public bridge synthetic update(B)V
    .registers 2

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/digests/AsconXofBase;->update(B)V

    return-void
.end method

.method public bridge synthetic update([BII)V
    .registers 4

    invoke-super {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/digests/AsconXofBase;->update([BII)V

    return-void
.end method

###### Class org.bouncycastle.crypto.digests.AsconXof.AnonymousClass1 (org.bouncycastle.crypto.digests.AsconXof$1)
.class synthetic Lorg/bouncycastle/crypto/digests/AsconXof$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/digests/AsconXof;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$org$bouncycastle$crypto$digests$AsconXof$AsconParameters:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;->values()[Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lorg/bouncycastle/crypto/digests/AsconXof$1;->$SwitchMap$org$bouncycastle$crypto$digests$AsconXof$AsconParameters:[I

    :try_start_9
    sget-object v1, Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;->AsconXof:Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lorg/bouncycastle/crypto/digests/AsconXof$1;->$SwitchMap$org$bouncycastle$crypto$digests$AsconXof$AsconParameters:[I

    sget-object v1, Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;->AsconXofA:Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    return-void
.end method

###### Class org.bouncycastle.crypto.digests.AsconXof.AsconParameters (org.bouncycastle.crypto.digests.AsconXof$AsconParameters)
.class public final enum Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/digests/AsconXof;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "AsconParameters"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;

.field public static final enum AsconXof:Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;

.field public static final enum AsconXofA:Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;

    const-string v1, "AsconXof"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;->AsconXof:Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;

    new-instance v1, Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;

    const-string v2, "AsconXofA"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;->AsconXofA:Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;

    filled-new-array {v0, v1}, [Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;

    move-result-object v0

    sput-object v0, Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;->$VALUES:[Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;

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

.method public static valueOf(Ljava/lang/String;)Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;
    .registers 2

    const-class v0, Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;

    return-object p0
.end method

.method public static values()[Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;
    .registers 1

    sget-object v0, Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;->$VALUES:[Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;

    invoke-virtual {v0}, [Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/bouncycastle/crypto/digests/AsconXof$AsconParameters;

    return-object v0
.end method
