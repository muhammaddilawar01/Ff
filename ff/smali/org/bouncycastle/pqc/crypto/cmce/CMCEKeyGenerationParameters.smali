###### Class org.bouncycastle.pqc.crypto.cmce.CMCEKeyGenerationParameters (org.bouncycastle.pqc.crypto.cmce.CMCEKeyGenerationParameters)
.class public Lorg/bouncycastle/pqc/crypto/cmce/CMCEKeyGenerationParameters;
.super Lorg/bouncycastle/crypto/KeyGenerationParameters;


# instance fields
.field private params:Lorg/bouncycastle/pqc/crypto/cmce/CMCEParameters;


# direct methods
.method public constructor <init>(Ljava/security/SecureRandom;Lorg/bouncycastle/pqc/crypto/cmce/CMCEParameters;)V
    .registers 4

    const/16 v0, 0x100

    invoke-direct {p0, p1, v0}, Lorg/bouncycastle/crypto/KeyGenerationParameters;-><init>(Ljava/security/SecureRandom;I)V

    iput-object p2, p0, Lorg/bouncycastle/pqc/crypto/cmce/CMCEKeyGenerationParameters;->params:Lorg/bouncycastle/pqc/crypto/cmce/CMCEParameters;

    return-void
.end method


# virtual methods
.method public getParameters()Lorg/bouncycastle/pqc/crypto/cmce/CMCEParameters;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/cmce/CMCEKeyGenerationParameters;->params:Lorg/bouncycastle/pqc/crypto/cmce/CMCEParameters;

    return-object p0
.end method
