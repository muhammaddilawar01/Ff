###### Class org.bouncycastle.pqc.crypto.mlkem.MLKEMExtractor (org.bouncycastle.pqc.crypto.mlkem.MLKEMExtractor)
.class public Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMExtractor;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/EncapsulatedSecretExtractor;


# instance fields
.field private final engine:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;

.field private final privateKey:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMPrivateKeyParameters;


# direct methods
.method public constructor <init>(Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMPrivateKeyParameters;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_12

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMExtractor;->privateKey:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMPrivateKeyParameters;

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMPrivateKeyParameters;->getParameters()Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;

    move-result-object p1

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;->getEngine()Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMExtractor;->engine:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;

    return-void

    :cond_12
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "\'privateKey\' cannot be null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public extractSecret([B)[B
    .registers 3

    iget-object v0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMExtractor;->engine:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMExtractor;->privateKey:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMPrivateKeyParameters;

    invoke-virtual {p0}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMPrivateKeyParameters;->getEncoded()[B

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->kemDecrypt([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public getEncapsulationLength()I
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMExtractor;->engine:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;

    invoke-virtual {p0}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->getCryptoCipherTextBytes()I

    move-result p0

    return p0
.end method
