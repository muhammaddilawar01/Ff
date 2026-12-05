###### Class org.bouncycastle.pqc.crypto.mayo.MayoKeyParameters (org.bouncycastle.pqc.crypto.mayo.MayoKeyParameters)
.class public Lorg/bouncycastle/pqc/crypto/mayo/MayoKeyParameters;
.super Lorg/bouncycastle/crypto/params/AsymmetricKeyParameter;


# instance fields
.field private final params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;


# direct methods
.method public constructor <init>(ZLorg/bouncycastle/pqc/crypto/mayo/MayoParameters;)V
    .registers 3

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/params/AsymmetricKeyParameter;-><init>(Z)V

    iput-object p2, p0, Lorg/bouncycastle/pqc/crypto/mayo/MayoKeyParameters;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    return-void
.end method


# virtual methods
.method public getParameters()Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/mayo/MayoKeyParameters;->params:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    return-object p0
.end method
