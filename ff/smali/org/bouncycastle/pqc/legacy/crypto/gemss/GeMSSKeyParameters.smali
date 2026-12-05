###### Class org.bouncycastle.pqc.legacy.crypto.gemss.GeMSSKeyParameters (org.bouncycastle.pqc.legacy.crypto.gemss.GeMSSKeyParameters)
.class public Lorg/bouncycastle/pqc/legacy/crypto/gemss/GeMSSKeyParameters;
.super Lorg/bouncycastle/crypto/params/AsymmetricKeyParameter;


# instance fields
.field final parameters:Lorg/bouncycastle/pqc/legacy/crypto/gemss/GeMSSParameters;


# direct methods
.method protected constructor <init>(ZLorg/bouncycastle/pqc/legacy/crypto/gemss/GeMSSParameters;)V
    .registers 3

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/params/AsymmetricKeyParameter;-><init>(Z)V

    iput-object p2, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/GeMSSKeyParameters;->parameters:Lorg/bouncycastle/pqc/legacy/crypto/gemss/GeMSSParameters;

    return-void
.end method


# virtual methods
.method public getParameters()Lorg/bouncycastle/pqc/legacy/crypto/gemss/GeMSSParameters;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/GeMSSKeyParameters;->parameters:Lorg/bouncycastle/pqc/legacy/crypto/gemss/GeMSSParameters;

    return-object p0
.end method
