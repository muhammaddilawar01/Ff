###### Class org.bouncycastle.pqc.crypto.mlkem.MLKEMGenerator (org.bouncycastle.pqc.crypto.mlkem.MLKEMGenerator)
.class public Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMGenerator;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/EncapsulatedSecretGenerator;


# instance fields
.field private final sr:Ljava/security/SecureRandom;


# direct methods
.method public constructor <init>(Ljava/security/SecureRandom;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMGenerator;->sr:Ljava/security/SecureRandom;

    return-void
.end method


# virtual methods
.method public generateEncapsulated(Lorg/bouncycastle/crypto/params/AsymmetricKeyParameter;)Lorg/bouncycastle/crypto/SecretWithEncapsulation;
    .registers 4

    check-cast p1, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMPublicKeyParameters;

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMPublicKeyParameters;->getParameters()Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;

    move-result-object v0

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;->getEngine()Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;

    move-result-object v0

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMGenerator;->sr:Ljava/security/SecureRandom;

    invoke-virtual {v0, p0}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->init(Ljava/security/SecureRandom;)V

    const/16 p0, 0x20

    new-array p0, p0, [B

    invoke-virtual {v0, p0}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->getRandomBytes([B)V

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMPublicKeyParameters;->getEncoded()[B

    move-result-object p1

    invoke-virtual {v0, p1, p0}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->kemEncrypt([B[B)[[B

    move-result-object p0

    new-instance p1, Lorg/bouncycastle/pqc/crypto/util/SecretWithEncapsulationImpl;

    const/4 v0, 0x0

    aget-object v0, p0, v0

    const/4 v1, 0x1

    aget-object p0, p0, v1

    invoke-direct {p1, v0, p0}, Lorg/bouncycastle/pqc/crypto/util/SecretWithEncapsulationImpl;-><init>([B[B)V

    return-object p1
.end method

.method public internalGenerateEncapsulated(Lorg/bouncycastle/crypto/params/AsymmetricKeyParameter;[B)Lorg/bouncycastle/crypto/SecretWithEncapsulation;
    .registers 4

    check-cast p1, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMPublicKeyParameters;

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMPublicKeyParameters;->getParameters()Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;

    move-result-object v0

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;->getEngine()Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;

    move-result-object v0

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMGenerator;->sr:Ljava/security/SecureRandom;

    invoke-virtual {v0, p0}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->init(Ljava/security/SecureRandom;)V

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMPublicKeyParameters;->getEncoded()[B

    move-result-object p0

    invoke-virtual {v0, p0, p2}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->kemEncryptInternal([B[B)[[B

    move-result-object p0

    new-instance p1, Lorg/bouncycastle/pqc/crypto/util/SecretWithEncapsulationImpl;

    const/4 p2, 0x0

    aget-object p2, p0, p2

    const/4 v0, 0x1

    aget-object p0, p0, v0

    invoke-direct {p1, p2, p0}, Lorg/bouncycastle/pqc/crypto/util/SecretWithEncapsulationImpl;-><init>([B[B)V

    return-object p1
.end method
