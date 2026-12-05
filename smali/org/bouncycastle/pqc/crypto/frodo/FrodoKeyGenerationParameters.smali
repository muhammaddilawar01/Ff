###### Class org.bouncycastle.pqc.crypto.frodo.FrodoKeyGenerationParameters (org.bouncycastle.pqc.crypto.frodo.FrodoKeyGenerationParameters)
.class public Lorg/bouncycastle/pqc/crypto/frodo/FrodoKeyGenerationParameters;
.super Lorg/bouncycastle/crypto/KeyGenerationParameters;


# instance fields
.field private params:Lorg/bouncycastle/pqc/crypto/frodo/FrodoParameters;


# direct methods
.method public constructor <init>(Ljava/security/SecureRandom;Lorg/bouncycastle/pqc/crypto/frodo/FrodoParameters;)V
    .registers 4

    const/16 v0, 0x100

    invoke-direct {p0, p1, v0}, Lorg/bouncycastle/crypto/KeyGenerationParameters;-><init>(Ljava/security/SecureRandom;I)V

    iput-object p2, p0, Lorg/bouncycastle/pqc/crypto/frodo/FrodoKeyGenerationParameters;->params:Lorg/bouncycastle/pqc/crypto/frodo/FrodoParameters;

    return-void
.end method


# virtual methods
.method public getParameters()Lorg/bouncycastle/pqc/crypto/frodo/FrodoParameters;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/frodo/FrodoKeyGenerationParameters;->params:Lorg/bouncycastle/pqc/crypto/frodo/FrodoParameters;

    return-object p0
.end method
