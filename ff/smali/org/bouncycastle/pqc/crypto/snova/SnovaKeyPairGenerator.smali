###### Class org.bouncycastle.pqc.crypto.snova.SnovaKeyPairGenerator (org.bouncycastle.pqc.crypto.snova.SnovaKeyPairGenerator)
.class public Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyPairGenerator;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/AsymmetricCipherKeyPairGenerator;


# static fields
.field static final privateSeedLength:I = 0x20

.field static final publicSeedLength:I = 0x10

.field private static final seedLength:I = 0x30


# instance fields
.field private engine:Lorg/bouncycastle/pqc/crypto/snova/SnovaEngine;

.field private initialized:Z

.field private params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

.field private random:Ljava/security/SecureRandom;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public generateKeyPair()Lorg/bouncycastle/crypto/AsymmetricCipherKeyPair;
    .registers 15

    iget-boolean v0, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyPairGenerator;->initialized:Z

    if-eqz v0, :cond_db

    const/16 v0, 0x30

    new-array v1, v0, [B

    iget-object v2, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyPairGenerator;->random:Ljava/security/SecureRandom;

    invoke-virtual {v2, v1}, Ljava/security/SecureRandom;->nextBytes([B)V

    iget-object v2, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyPairGenerator;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v2}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getPublicKeyLength()I

    move-result v2

    new-array v2, v2, [B

    iget-object v3, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyPairGenerator;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v3}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getPrivateKeyLength()I

    move-result v9

    new-array v10, v9, [B

    const/4 v11, 0x0

    const/16 v3, 0x10

    invoke-static {v1, v11, v3}, Lorg/bouncycastle/util/Arrays;->copyOfRange([BII)[B

    move-result-object v12

    invoke-static {v1, v3, v0}, Lorg/bouncycastle/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    new-instance v13, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;

    iget-object v4, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyPairGenerator;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {v13, v4}, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    array-length v4, v12

    invoke-static {v12, v11, v2, v11, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v4, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyPairGenerator;->engine:Lorg/bouncycastle/pqc/crypto/snova/SnovaEngine;

    invoke-virtual {v4, v13, v12, v3}, Lorg/bouncycastle/pqc/crypto/snova/SnovaEngine;->genMap1T12Map2(Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;[B[B)V

    iget-object v3, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyPairGenerator;->engine:Lorg/bouncycastle/pqc/crypto/snova/SnovaEngine;

    array-length v5, v12

    iget-object v6, v13, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->T12:[[[B

    iget-object v4, v13, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map1:Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;

    iget-object v7, v4, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->p21:[[[[B

    iget-object v4, v13, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map2:Lorg/bouncycastle/pqc/crypto/snova/MapGroup2;

    iget-object v8, v4, Lorg/bouncycastle/pqc/crypto/snova/MapGroup2;->f12:[[[[B

    move-object v4, v2

    invoke-virtual/range {v3 .. v8}, Lorg/bouncycastle/pqc/crypto/snova/SnovaEngine;->genP22([BI[[[B[[[[B[[[[B)V

    array-length v3, v12

    invoke-static {v12, v11, v2, v11, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyPairGenerator;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v3}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->isSkIsSeed()Z

    move-result v3

    if-eqz v3, :cond_56

    goto :goto_c7

    :cond_56
    iget-object v3, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyPairGenerator;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v3}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getO()I

    move-result v3

    iget-object v4, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyPairGenerator;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v4}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getLsq()I

    move-result v4

    iget-object v5, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyPairGenerator;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v5}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getV()I

    move-result v5

    iget-object v6, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyPairGenerator;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {v6}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getAlpha()I

    move-result v6

    mul-int/2addr v6, v3

    mul-int/2addr v6, v4

    mul-int/lit8 v6, v6, 0x4

    mul-int v7, v5, v3

    mul-int v8, v7, v4

    add-int/2addr v6, v8

    mul-int v8, v7, v5

    mul-int/2addr v7, v3

    add-int/2addr v8, v7

    mul-int/2addr v3, v3

    mul-int/2addr v3, v5

    add-int/2addr v8, v3

    mul-int/2addr v8, v4

    add-int/2addr v6, v8

    new-array v3, v6, [B

    iget-object v4, v13, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map1:Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;

    iget-object v4, v4, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->aAlpha:[[[B

    invoke-static {v4, v3, v11}, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->copy3d([[[B[BI)I

    move-result v4

    iget-object v5, v13, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map1:Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;

    iget-object v5, v5, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->bAlpha:[[[B

    invoke-static {v5, v3, v4}, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->copy3d([[[B[BI)I

    move-result v4

    iget-object v5, v13, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map1:Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;

    iget-object v5, v5, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->qAlpha1:[[[B

    invoke-static {v5, v3, v4}, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->copy3d([[[B[BI)I

    move-result v4

    iget-object v5, v13, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map1:Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;

    iget-object v5, v5, Lorg/bouncycastle/pqc/crypto/snova/MapGroup1;->qAlpha2:[[[B

    invoke-static {v5, v3, v4}, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->copy3d([[[B[BI)I

    move-result v4

    iget-object v5, v13, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->T12:[[[B

    invoke-static {v5, v3, v4}, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->copy3d([[[B[BI)I

    move-result v4

    iget-object v5, v13, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map2:Lorg/bouncycastle/pqc/crypto/snova/MapGroup2;

    iget-object v5, v5, Lorg/bouncycastle/pqc/crypto/snova/MapGroup2;->f11:[[[[B

    invoke-static {v5, v3, v4}, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->copy4d([[[[B[BI)I

    move-result v4

    iget-object v5, v13, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map2:Lorg/bouncycastle/pqc/crypto/snova/MapGroup2;

    iget-object v5, v5, Lorg/bouncycastle/pqc/crypto/snova/MapGroup2;->f12:[[[[B

    invoke-static {v5, v3, v4}, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->copy4d([[[[B[BI)I

    move-result v4

    iget-object v5, v13, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->map2:Lorg/bouncycastle/pqc/crypto/snova/MapGroup2;

    iget-object v5, v5, Lorg/bouncycastle/pqc/crypto/snova/MapGroup2;->f21:[[[[B

    invoke-static {v5, v3, v4}, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyElements;->copy4d([[[[B[BI)I

    invoke-static {v3, v6, v10}, Lorg/bouncycastle/pqc/crypto/snova/GF16Utils;->encodeMergeInHalf([BI[B)V

    sub-int/2addr v9, v0

    invoke-static {v1, v11, v10, v9, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v1, v10

    :goto_c7
    new-instance v0, Lorg/bouncycastle/crypto/AsymmetricCipherKeyPair;

    new-instance v3, Lorg/bouncycastle/pqc/crypto/snova/SnovaPublicKeyParameters;

    iget-object v4, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyPairGenerator;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {v3, v4, v2}, Lorg/bouncycastle/pqc/crypto/snova/SnovaPublicKeyParameters;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;[B)V

    new-instance v2, Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyPairGenerator;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {v2, p0, v1}, Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;[B)V

    invoke-direct {v0, v3, v2}, Lorg/bouncycastle/crypto/AsymmetricCipherKeyPair;-><init>(Lorg/bouncycastle/crypto/params/AsymmetricKeyParameter;Lorg/bouncycastle/crypto/params/AsymmetricKeyParameter;)V

    return-object v0

    :cond_db
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "SNOVA key pair generator not initialized"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public init(Lorg/bouncycastle/crypto/KeyGenerationParameters;)V
    .registers 3

    check-cast p1, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyGenerationParameters;

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyGenerationParameters;->getParameters()Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyPairGenerator;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyGenerationParameters;->getRandom()Ljava/security/SecureRandom;

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyPairGenerator;->random:Ljava/security/SecureRandom;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyPairGenerator;->initialized:Z

    new-instance p1, Lorg/bouncycastle/pqc/crypto/snova/SnovaEngine;

    iget-object v0, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyPairGenerator;->params:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p1, v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaEngine;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/snova/SnovaKeyPairGenerator;->engine:Lorg/bouncycastle/pqc/crypto/snova/SnovaEngine;

    return-void
.end method
