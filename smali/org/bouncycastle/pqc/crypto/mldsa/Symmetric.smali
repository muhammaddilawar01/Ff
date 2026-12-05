###### Class org.bouncycastle.pqc.crypto.mldsa.Symmetric (org.bouncycastle.pqc.crypto.mldsa.Symmetric)
.class abstract Lorg/bouncycastle/pqc/crypto/mldsa/Symmetric;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/pqc/crypto/mldsa/Symmetric$ShakeSymmetric;
    }
.end annotation


# instance fields
.field final stream128BlockBytes:I

.field final stream256BlockBytes:I


# direct methods
.method constructor <init>(II)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/bouncycastle/pqc/crypto/mldsa/Symmetric;->stream128BlockBytes:I

    iput p2, p0, Lorg/bouncycastle/pqc/crypto/mldsa/Symmetric;->stream256BlockBytes:I

    return-void
.end method


# virtual methods
.method abstract stream128init([BS)V
.end method

.method abstract stream128squeezeBlocks([BII)V
.end method

.method abstract stream256init([BS)V
.end method

.method abstract stream256squeezeBlocks([BII)V
.end method

###### Class org.bouncycastle.pqc.crypto.mldsa.Symmetric.ShakeSymmetric (org.bouncycastle.pqc.crypto.mldsa.Symmetric$ShakeSymmetric)
.class Lorg/bouncycastle/pqc/crypto/mldsa/Symmetric$ShakeSymmetric;
.super Lorg/bouncycastle/pqc/crypto/mldsa/Symmetric;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/crypto/mldsa/Symmetric;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ShakeSymmetric"
.end annotation


# instance fields
.field private final digest128:Lorg/bouncycastle/crypto/digests/SHAKEDigest;

.field private final digest256:Lorg/bouncycastle/crypto/digests/SHAKEDigest;


# direct methods
.method constructor <init>()V
    .registers 3

    const/16 v0, 0xa8

    const/16 v1, 0x88

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/crypto/mldsa/Symmetric;-><init>(II)V

    new-instance v0, Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;-><init>(I)V

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/mldsa/Symmetric$ShakeSymmetric;->digest128:Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    new-instance v0, Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;-><init>(I)V

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/mldsa/Symmetric$ShakeSymmetric;->digest256:Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    return-void
.end method

.method private streamInit(Lorg/bouncycastle/crypto/digests/SHAKEDigest;[BS)V
    .registers 7

    invoke-virtual {p1}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->reset()V

    int-to-byte p0, p3

    shr-int/lit8 p3, p3, 0x8

    int-to-byte p3, p3

    const/4 v0, 0x2

    new-array v1, v0, [B

    const/4 v2, 0x0

    aput-byte p0, v1, v2

    const/4 p0, 0x1

    aput-byte p3, v1, p0

    array-length p0, p2

    invoke-virtual {p1, p2, v2, p0}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->update([BII)V

    invoke-virtual {p1, v1, v2, v0}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->update([BII)V

    return-void
.end method


# virtual methods
.method stream128init([BS)V
    .registers 4

    iget-object v0, p0, Lorg/bouncycastle/pqc/crypto/mldsa/Symmetric$ShakeSymmetric;->digest128:Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    invoke-direct {p0, v0, p1, p2}, Lorg/bouncycastle/pqc/crypto/mldsa/Symmetric$ShakeSymmetric;->streamInit(Lorg/bouncycastle/crypto/digests/SHAKEDigest;[BS)V

    return-void
.end method

.method stream128squeezeBlocks([BII)V
    .registers 4

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/mldsa/Symmetric$ShakeSymmetric;->digest128:Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->doOutput([BII)I

    return-void
.end method

.method stream256init([BS)V
    .registers 4

    iget-object v0, p0, Lorg/bouncycastle/pqc/crypto/mldsa/Symmetric$ShakeSymmetric;->digest256:Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    invoke-direct {p0, v0, p1, p2}, Lorg/bouncycastle/pqc/crypto/mldsa/Symmetric$ShakeSymmetric;->streamInit(Lorg/bouncycastle/crypto/digests/SHAKEDigest;[BS)V

    return-void
.end method

.method stream256squeezeBlocks([BII)V
    .registers 4

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/mldsa/Symmetric$ShakeSymmetric;->digest256:Lorg/bouncycastle/crypto/digests/SHAKEDigest;

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->doOutput([BII)I

    return-void
.end method
