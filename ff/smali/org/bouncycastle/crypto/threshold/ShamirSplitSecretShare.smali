###### Class org.bouncycastle.crypto.threshold.ShamirSplitSecretShare (org.bouncycastle.crypto.threshold.ShamirSplitSecretShare)
.class public Lorg/bouncycastle/crypto/threshold/ShamirSplitSecretShare;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/threshold/SecretShare;


# instance fields
.field final r:I

.field private final secretShare:[B


# direct methods
.method public constructor <init>([B)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/crypto/threshold/ShamirSplitSecretShare;->secretShare:[B

    const/4 p1, 0x1

    iput p1, p0, Lorg/bouncycastle/crypto/threshold/ShamirSplitSecretShare;->r:I

    return-void
.end method

.method public constructor <init>([BI)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/crypto/threshold/ShamirSplitSecretShare;->secretShare:[B

    iput p2, p0, Lorg/bouncycastle/crypto/threshold/ShamirSplitSecretShare;->r:I

    return-void
.end method


# virtual methods
.method public getEncoded()[B
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p0, p0, Lorg/bouncycastle/crypto/threshold/ShamirSplitSecretShare;->secretShare:[B

    invoke-static {p0}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p0

    return-object p0
.end method
