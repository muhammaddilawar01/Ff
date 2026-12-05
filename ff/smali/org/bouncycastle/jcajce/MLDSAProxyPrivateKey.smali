###### Class org.bouncycastle.jcajce.MLDSAProxyPrivateKey (org.bouncycastle.jcajce.MLDSAProxyPrivateKey)
.class public Lorg/bouncycastle/jcajce/MLDSAProxyPrivateKey;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/jcajce/interfaces/MLDSAPrivateKey;


# instance fields
.field private final publicKey:Lorg/bouncycastle/jcajce/interfaces/MLDSAPublicKey;


# direct methods
.method public constructor <init>(Ljava/security/PublicKey;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    instance-of v0, p1, Lorg/bouncycastle/jcajce/interfaces/MLDSAPublicKey;

    if-eqz v0, :cond_c

    check-cast p1, Lorg/bouncycastle/jcajce/interfaces/MLDSAPublicKey;

    iput-object p1, p0, Lorg/bouncycastle/jcajce/MLDSAProxyPrivateKey;->publicKey:Lorg/bouncycastle/jcajce/interfaces/MLDSAPublicKey;

    return-void

    :cond_c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "public key must be an ML-DSA public key"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getAlgorithm()Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/jcajce/MLDSAProxyPrivateKey;->publicKey:Lorg/bouncycastle/jcajce/interfaces/MLDSAPublicKey;

    invoke-interface {p0}, Lorg/bouncycastle/jcajce/interfaces/MLDSAPublicKey;->getAlgorithm()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getEncoded()[B
    .registers 1

    const/4 p0, 0x0

    new-array p0, p0, [B

    return-object p0
.end method

.method public getFormat()Ljava/lang/String;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method public getParameterSpec()Lorg/bouncycastle/jcajce/spec/MLDSAParameterSpec;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/jcajce/MLDSAProxyPrivateKey;->publicKey:Lorg/bouncycastle/jcajce/interfaces/MLDSAPublicKey;

    invoke-interface {p0}, Lorg/bouncycastle/jcajce/interfaces/MLDSAPublicKey;->getParameterSpec()Lorg/bouncycastle/jcajce/spec/MLDSAParameterSpec;

    move-result-object p0

    return-object p0
.end method

.method public getPrivateData()[B
    .registers 1

    const/4 p0, 0x0

    new-array p0, p0, [B

    return-object p0
.end method

.method public getPrivateKey(Z)Lorg/bouncycastle/jcajce/interfaces/MLDSAPrivateKey;
    .registers 2

    const/4 p0, 0x0

    return-object p0
.end method

.method public getPublicKey()Lorg/bouncycastle/jcajce/interfaces/MLDSAPublicKey;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/jcajce/MLDSAProxyPrivateKey;->publicKey:Lorg/bouncycastle/jcajce/interfaces/MLDSAPublicKey;

    return-object p0
.end method

.method public getSeed()[B
    .registers 1

    const/4 p0, 0x0

    new-array p0, p0, [B

    return-object p0
.end method
