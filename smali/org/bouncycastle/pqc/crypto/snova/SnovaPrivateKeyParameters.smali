###### Class org.bouncycastle.pqc.crypto.snova.SnovaPrivateKeyParameters (org.bouncycastle.pqc.crypto.snova.SnovaPrivateKeyParameters)
.class public Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;
.super Lorg/bouncycastle/crypto/params/AsymmetricKeyParameter;


# instance fields
.field private final parameters:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

.field private final privateKey:[B


# direct methods
.method public constructor <init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;[B)V
    .registers 4

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/bouncycastle/crypto/params/AsymmetricKeyParameter;-><init>(Z)V

    invoke-static {p2}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p2

    iput-object p2, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;->privateKey:[B

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;->parameters:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    return-void
.end method


# virtual methods
.method public getEncoded()[B
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;->privateKey:[B

    invoke-static {p0}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p0

    return-object p0
.end method

.method public getParameters()Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;->parameters:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    return-object p0
.end method

.method public getPrivateKey()[B
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;->privateKey:[B

    invoke-static {p0}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p0

    return-object p0
.end method
