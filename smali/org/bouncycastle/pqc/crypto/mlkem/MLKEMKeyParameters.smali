###### Class org.bouncycastle.pqc.crypto.mlkem.MLKEMKeyParameters (org.bouncycastle.pqc.crypto.mlkem.MLKEMKeyParameters)
.class public Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMKeyParameters;
.super Lorg/bouncycastle/crypto/params/AsymmetricKeyParameter;


# instance fields
.field private params:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;


# direct methods
.method public constructor <init>(ZLorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;)V
    .registers 3

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/params/AsymmetricKeyParameter;-><init>(Z)V

    iput-object p2, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMKeyParameters;->params:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;

    return-void
.end method


# virtual methods
.method public getParameters()Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMKeyParameters;->params:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMParameters;

    return-object p0
.end method
