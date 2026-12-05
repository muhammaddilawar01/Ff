###### Class org.bouncycastle.pqc.crypto.ntru.OWCPADecryptResult (org.bouncycastle.pqc.crypto.ntru.OWCPADecryptResult)
.class Lorg/bouncycastle/pqc/crypto/ntru/OWCPADecryptResult;
.super Ljava/lang/Object;


# instance fields
.field final fail:I

.field final rm:[B


# direct methods
.method public constructor <init>([BI)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/ntru/OWCPADecryptResult;->rm:[B

    iput p2, p0, Lorg/bouncycastle/pqc/crypto/ntru/OWCPADecryptResult;->fail:I

    return-void
.end method
