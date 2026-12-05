###### Class org.bouncycastle.pqc.crypto.slhdsa.PK (org.bouncycastle.pqc.crypto.slhdsa.PK)
.class Lorg/bouncycastle/pqc/crypto/slhdsa/PK;
.super Ljava/lang/Object;


# instance fields
.field final root:[B

.field final seed:[B


# direct methods
.method constructor <init>([B[B)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/PK;->seed:[B

    iput-object p2, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/PK;->root:[B

    return-void
.end method
