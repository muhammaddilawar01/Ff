###### Class org.conscrypt.OpenSSLAeadCipherChaCha20 (org.conscrypt.OpenSSLAeadCipherChaCha20)
.class public Lorg/conscrypt/OpenSSLAeadCipherChaCha20;
.super Lorg/conscrypt/OpenSSLAeadCipher;
.source "OpenSSLAeadCipherChaCha20.java"


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 25
    sget-object v0, Lorg/conscrypt/OpenSSLCipher$Mode;->POLY1305:Lorg/conscrypt/OpenSSLCipher$Mode;

    invoke-direct {p0, v0}, Lorg/conscrypt/OpenSSLAeadCipher;-><init>(Lorg/conscrypt/OpenSSLCipher$Mode;)V

    return-void
.end method


# virtual methods
.method checkSupportedKeySize(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    const/16 p0, 0x20

    if-ne p1, p0, :cond_5

    return-void

    .line 31
    :cond_5
    new-instance p0, Ljava/security/InvalidKeyException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported key size: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " bytes (must be 32)"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method checkSupportedMode(Lorg/conscrypt/OpenSSLCipher$Mode;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    .line 48
    sget-object p0, Lorg/conscrypt/OpenSSLCipher$Mode;->POLY1305:Lorg/conscrypt/OpenSSLCipher$Mode;

    if-ne p1, p0, :cond_5

    return-void

    .line 49
    :cond_5
    new-instance p0, Ljava/security/NoSuchAlgorithmException;

    const-string p1, "Mode must be Poly1305"

    invoke-direct {p0, p1}, Ljava/security/NoSuchAlgorithmException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method getBaseCipherName()Ljava/lang/String;
    .registers 1

    .line 38
    const-string p0, "ChaCha20"

    return-object p0
.end method

.method getCipherBlockSize()I
    .registers 1

    const/4 p0, 0x0

    return p0
.end method

.method getEVP_AEAD(I)J
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    const/16 p0, 0x20

    if-ne p1, p0, :cond_9

    .line 56
    invoke-static {}, Lorg/conscrypt/NativeCrypto;->EVP_aead_chacha20_poly1305()J

    move-result-wide p0

    return-wide p0

    .line 58
    :cond_9
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected key length: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method getOutputSizeForFinal(I)I
    .registers 3

    .line 67
    invoke-virtual {p0}, Lorg/conscrypt/OpenSSLAeadCipherChaCha20;->isEncrypting()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 68
    iget p0, p0, Lorg/conscrypt/OpenSSLAeadCipherChaCha20;->bufCount:I

    add-int/2addr p0, p1

    add-int/lit8 p0, p0, 0x10

    return p0

    .line 70
    :cond_c
    iget p0, p0, Lorg/conscrypt/OpenSSLAeadCipherChaCha20;->bufCount:I

    add-int/2addr p0, p1

    add-int/lit8 p0, p0, -0x10

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method
