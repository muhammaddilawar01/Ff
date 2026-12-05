###### Class org.bouncycastle.pqc.crypto.mlkem.MLKEMEngine (org.bouncycastle.pqc.crypto.mlkem.MLKEMEngine)
.class Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;
.super Ljava/lang/Object;


# static fields
.field private static final KyberEta2:I = 0x2

.field private static final KyberIndCpaMsgBytes:I = 0x20

.field public static final KyberN:I = 0x100

.field public static final KyberPolyBytes:I = 0x180

.field public static final KyberQ:I = 0xd01

.field public static final KyberQinv:I = 0xf301

.field private static final KyberSharedSecretBytes:I = 0x20

.field public static final KyberSymBytes:I = 0x20


# instance fields
.field private final CryptoBytes:I

.field private final CryptoCipherTextBytes:I

.field private final CryptoPublicKeyBytes:I

.field private final CryptoSecretKeyBytes:I

.field private final KyberCipherTextBytes:I

.field private final KyberEta1:I

.field private final KyberIndCpaBytes:I

.field private final KyberIndCpaPublicKeyBytes:I

.field private final KyberIndCpaSecretKeyBytes:I

.field private final KyberK:I

.field private final KyberPolyCompressedBytes:I

.field private final KyberPolyVecBytes:I

.field private final KyberPolyVecCompressedBytes:I

.field private final KyberPublicKeyBytes:I

.field private final KyberSecretKeyBytes:I

.field private indCpa:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMIndCpa;

.field private random:Ljava/security/SecureRandom;

.field private final sessionKeyLength:I

.field private final symmetric:Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;


# direct methods
.method public constructor <init>(I)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberK:I

    const/16 v0, 0x80

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/16 v3, 0x20

    if-eq p1, v2, :cond_37

    if-eq p1, v1, :cond_34

    const/4 v0, 0x4

    if-ne p1, v0, :cond_1b

    iput v2, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberEta1:I

    const/16 v0, 0xa0

    iput v0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberPolyCompressedBytes:I

    mul-int/lit16 v0, p1, 0x160

    goto :goto_3d

    :cond_1b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "K: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is not supported for Crystals Kyber"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_34
    iput v2, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberEta1:I

    goto :goto_39

    :cond_37
    iput v1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberEta1:I

    :goto_39
    iput v0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberPolyCompressedBytes:I

    mul-int/lit16 v0, p1, 0x140

    :goto_3d
    iput v0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberPolyVecCompressedBytes:I

    iput v3, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->sessionKeyLength:I

    mul-int/lit16 p1, p1, 0x180

    iput p1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberPolyVecBytes:I

    add-int/lit8 v0, p1, 0x20

    iput v0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberIndCpaPublicKeyBytes:I

    iput p1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberIndCpaSecretKeyBytes:I

    iget v1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberPolyVecCompressedBytes:I

    iget v2, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberPolyCompressedBytes:I

    add-int/2addr v1, v2

    iput v1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberIndCpaBytes:I

    iput v0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberPublicKeyBytes:I

    add-int/2addr p1, v0

    add-int/lit8 p1, p1, 0x40

    iput p1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberSecretKeyBytes:I

    iput v1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberCipherTextBytes:I

    iput v3, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->CryptoBytes:I

    iput p1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->CryptoSecretKeyBytes:I

    iput v0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->CryptoPublicKeyBytes:I

    iput v1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->CryptoCipherTextBytes:I

    new-instance p1, Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric$ShakeSymmetric;

    invoke-direct {p1}, Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric$ShakeSymmetric;-><init>()V

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->symmetric:Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;

    new-instance p1, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMIndCpa;

    invoke-direct {p1, p0}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMIndCpa;-><init>(Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;)V

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->indCpa:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMIndCpa;

    return-void
.end method

.method private cmov([B[BIZ)V
    .registers 5

    const/4 p0, 0x0

    if-eqz p4, :cond_7

    invoke-static {p2, p0, p1, p0, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_a

    :cond_7
    invoke-static {p1, p0, p1, p0, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_a
    return-void
.end method

.method public static getKyberEta2()I
    .registers 1

    const/4 v0, 0x2

    return v0
.end method

.method public static getKyberIndCpaMsgBytes()I
    .registers 1

    const/16 v0, 0x20

    return v0
.end method


# virtual methods
.method public generateKemKeyPair()[[B
    .registers 4

    const/16 v0, 0x20

    new-array v1, v0, [B

    new-array v0, v0, [B

    iget-object v2, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->random:Ljava/security/SecureRandom;

    invoke-virtual {v2, v1}, Ljava/security/SecureRandom;->nextBytes([B)V

    iget-object v2, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->random:Ljava/security/SecureRandom;

    invoke-virtual {v2, v0}, Ljava/security/SecureRandom;->nextBytes([B)V

    invoke-virtual {p0, v1, v0}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->generateKemKeyPairInternal([B[B)[[B

    move-result-object p0

    return-object p0
.end method

.method public generateKemKeyPairInternal([B[B)[[B
    .registers 11

    iget-object v0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->indCpa:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMIndCpa;

    invoke-virtual {v0, p1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMIndCpa;->generateKeyPair([B)[[B

    move-result-object v0

    iget v1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberIndCpaSecretKeyBytes:I

    new-array v4, v1, [B

    const/4 v2, 0x1

    aget-object v2, v0, v2

    const/4 v3, 0x0

    invoke-static {v2, v3, v4, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v1, 0x20

    new-array v5, v1, [B

    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->symmetric:Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;

    aget-object v2, v0, v3

    invoke-virtual {v1, v5, v2, v3}, Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;->hash_h([B[BI)V

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberIndCpaPublicKeyBytes:I

    new-array v1, p0, [B

    aget-object v0, v0, v3

    invoke-static {v0, v3, v1, v3, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v0, p0, -0x20

    invoke-static {v1, v3, v0}, Lorg/bouncycastle/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    invoke-static {v1, v0, p0}, Lorg/bouncycastle/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    invoke-static {p1, p2}, Lorg/bouncycastle/util/Arrays;->concatenate([B[B)[B

    move-result-object v7

    move-object v6, p2

    filled-new-array/range {v2 .. v7}, [[B

    move-result-object p0

    return-object p0
.end method

.method public getCryptoBytes()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->CryptoBytes:I

    return p0
.end method

.method public getCryptoCipherTextBytes()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->CryptoCipherTextBytes:I

    return p0
.end method

.method public getCryptoPublicKeyBytes()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->CryptoPublicKeyBytes:I

    return p0
.end method

.method public getCryptoSecretKeyBytes()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->CryptoSecretKeyBytes:I

    return p0
.end method

.method public getKyberCipherTextBytes()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberCipherTextBytes:I

    return p0
.end method

.method public getKyberEta1()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberEta1:I

    return p0
.end method

.method public getKyberIndCpaBytes()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberIndCpaBytes:I

    return p0
.end method

.method public getKyberIndCpaPublicKeyBytes()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberIndCpaPublicKeyBytes:I

    return p0
.end method

.method public getKyberIndCpaSecretKeyBytes()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberIndCpaSecretKeyBytes:I

    return p0
.end method

.method public getKyberK()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberK:I

    return p0
.end method

.method public getKyberPolyCompressedBytes()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberPolyCompressedBytes:I

    return p0
.end method

.method public getKyberPolyVecBytes()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberPolyVecBytes:I

    return p0
.end method

.method public getKyberPolyVecCompressedBytes()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberPolyVecCompressedBytes:I

    return p0
.end method

.method public getKyberPublicKeyBytes()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberPublicKeyBytes:I

    return p0
.end method

.method public getKyberSecretKeyBytes()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberSecretKeyBytes:I

    return p0
.end method

.method public getRandomBytes([B)V
    .registers 2

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->random:Ljava/security/SecureRandom;

    invoke-virtual {p0, p1}, Ljava/security/SecureRandom;->nextBytes([B)V

    return-void
.end method

.method public getSymmetric()Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->symmetric:Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;

    return-object p0
.end method

.method public init(Ljava/security/SecureRandom;)V
    .registers 2

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->random:Ljava/security/SecureRandom;

    return-void
.end method

.method public kemDecrypt([B[B)[B
    .registers 3

    invoke-virtual {p0, p1, p2}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->kemDecryptInternal([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public kemDecryptInternal([B[B)[B
    .registers 11

    const/16 v0, 0x40

    new-array v1, v0, [B

    new-array v2, v0, [B

    iget v3, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberIndCpaSecretKeyBytes:I

    array-length v4, p1

    invoke-static {p1, v3, v4}, Lorg/bouncycastle/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    iget-object v4, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->indCpa:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMIndCpa;

    invoke-virtual {v4, p1, p2}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMIndCpa;->decrypt([B[B)[B

    move-result-object v4

    const/4 v5, 0x0

    const/16 v6, 0x20

    invoke-static {v4, v5, v1, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v4, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberSecretKeyBytes:I

    sub-int/2addr v4, v0

    invoke-static {p1, v4, v1, v6, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v4, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->symmetric:Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;

    invoke-virtual {v4, v2, v1}, Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;->hash_g([B[B)V

    iget v4, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberCipherTextBytes:I

    add-int/2addr v4, v6

    new-array v4, v4, [B

    iget v7, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberSecretKeyBytes:I

    sub-int/2addr v7, v6

    invoke-static {p1, v7, v4, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberCipherTextBytes:I

    invoke-static {p2, v5, v4, v6, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->symmetric:Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;

    invoke-virtual {p1, v4, v4}, Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;->kdf([B[B)V

    iget-object p1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->indCpa:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMIndCpa;

    invoke-static {v1, v5, v6}, Lorg/bouncycastle/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    invoke-static {v2, v6, v0}, Lorg/bouncycastle/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    invoke-virtual {p1, v3, v1, v0}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMIndCpa;->encrypt([B[B[B)[B

    move-result-object p1

    invoke-static {p2, p1}, Lorg/bouncycastle/util/Arrays;->constantTimeAreEqual([B[B)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-direct {p0, v2, v4, v6, p1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->cmov([B[BIZ)V

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->sessionKeyLength:I

    invoke-static {v2, v5, p0}, Lorg/bouncycastle/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    return-object p0
.end method

.method public kemEncrypt([B[B)[[B
    .registers 6

    array-length v0, p1

    iget v1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->KyberIndCpaPublicKeyBytes:I

    if-ne v0, v1, :cond_29

    new-instance v0, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;

    invoke-direct {v0, p0}, Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;-><init>(Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;)V

    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->indCpa:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMIndCpa;

    invoke-virtual {v1, v0, p1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMIndCpa;->unpackPublicKey(Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;[B)[B

    move-result-object v1

    iget-object v2, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->indCpa:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMIndCpa;

    invoke-virtual {v2, v0, v1}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMIndCpa;->packPublicKey(Lorg/bouncycastle/pqc/crypto/mlkem/PolyVec;[B)[B

    move-result-object v0

    invoke-static {v0, p1}, Lorg/bouncycastle/util/Arrays;->areEqual([B[B)Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-virtual {p0, p1, p2}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->kemEncryptInternal([B[B)[[B

    move-result-object p0

    return-object p0

    :cond_21
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Input validation: Modulus check failed for ml-kem encapsulation"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_29
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Input validation Error: Type check failed for ml-kem encapsulation"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public kemEncryptInternal([B[B)[[B
    .registers 8

    const/16 v0, 0x40

    new-array v1, v0, [B

    new-array v2, v0, [B

    const/4 v3, 0x0

    const/16 v4, 0x20

    invoke-static {p2, v3, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p2, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->symmetric:Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;

    invoke-virtual {p2, v1, p1, v4}, Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;->hash_h([B[BI)V

    iget-object p2, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->symmetric:Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;

    invoke-virtual {p2, v2, v1}, Lorg/bouncycastle/pqc/crypto/mlkem/Symmetric;->hash_g([B[B)V

    iget-object p2, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->indCpa:Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMIndCpa;

    invoke-static {v1, v3, v4}, Lorg/bouncycastle/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    invoke-static {v2, v4, v0}, Lorg/bouncycastle/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    invoke-virtual {p2, p1, v1, v0}, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMIndCpa;->encrypt([B[B[B)[B

    move-result-object p1

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/mlkem/MLKEMEngine;->sessionKeyLength:I

    new-array p2, p0, [B

    invoke-static {v2, v3, p2, v3, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    filled-new-array {p2, p1}, [[B

    move-result-object p0

    return-object p0
.end method
