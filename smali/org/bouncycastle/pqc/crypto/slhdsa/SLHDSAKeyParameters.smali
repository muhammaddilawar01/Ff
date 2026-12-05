###### Class org.bouncycastle.pqc.crypto.slhdsa.SLHDSAKeyParameters (org.bouncycastle.pqc.crypto.slhdsa.SLHDSAKeyParameters)
.class public Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAKeyParameters;
.super Lorg/bouncycastle/crypto/params/AsymmetricKeyParameter;


# instance fields
.field private final parameters:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;


# direct methods
.method protected constructor <init>(ZLorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;)V
    .registers 3

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/params/AsymmetricKeyParameter;-><init>(Z)V

    iput-object p2, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAKeyParameters;->parameters:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    return-void
.end method


# virtual methods
.method public getParameters()Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAKeyParameters;->parameters:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    return-object p0
.end method
