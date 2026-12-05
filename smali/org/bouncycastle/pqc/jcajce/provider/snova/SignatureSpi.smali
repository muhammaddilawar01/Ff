###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.super Ljava/security/Signature;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$Base;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_24_5_4_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_24_5_4_SHAKE_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_24_5_4_SHAKE_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_24_5_4_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_24_5_5_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_24_5_5_SHAKE_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_24_5_5_SHAKE_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_24_5_5_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_25_8_3_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_25_8_3_SHAKE_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_25_8_3_SHAKE_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_25_8_3_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_29_6_5_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_29_6_5_SHAKE_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_29_6_5_SHAKE_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_29_6_5_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_37_17_2_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_37_17_2_SHAKE_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_37_17_2_SHAKE_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_37_17_2_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_37_8_4_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_37_8_4_SHAKE_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_37_8_4_SHAKE_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_37_8_4_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_49_11_3_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_49_11_3_SHAKE_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_49_11_3_SHAKE_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_49_11_3_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_56_25_2_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_56_25_2_SHAKE_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_56_25_2_SHAKE_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_56_25_2_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_60_10_4_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_60_10_4_SHAKE_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_60_10_4_SHAKE_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_60_10_4_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_66_15_3_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_66_15_3_SHAKE_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_66_15_3_SHAKE_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_66_15_3_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_75_33_2_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_75_33_2_SHAKE_ESK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_75_33_2_SHAKE_SSK;,
        Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_75_33_2_SSK;
    }
.end annotation


# instance fields
.field private final bOut:Ljava/io/ByteArrayOutputStream;

.field private final parameters:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

.field private random:Ljava/security/SecureRandom;

.field private final signer:Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;


# direct methods
.method protected constructor <init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;)V
    .registers 3

    const-string v0, "Snova"

    invoke-direct {p0, v0}, Ljava/security/Signature;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->bOut:Ljava/io/ByteArrayOutputStream;

    iput-object p1, p0, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->signer:Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->parameters:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    return-void
.end method

.method protected constructor <init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V
    .registers 4

    invoke-virtual {p2}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/bouncycastle/util/Strings;->toUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/security/Signature;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->parameters:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object p2, p0, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->bOut:Ljava/io/ByteArrayOutputStream;

    iput-object p1, p0, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->signer:Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    return-void
.end method


# virtual methods
.method protected engineGetParameter(Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "engineSetParameter unsupported"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected engineInitSign(Ljava/security/PrivateKey;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    instance-of v0, p1, Lorg/bouncycastle/pqc/jcajce/provider/snova/BCSnovaPrivateKey;

    if-eqz v0, :cond_49

    check-cast p1, Lorg/bouncycastle/pqc/jcajce/provider/snova/BCSnovaPrivateKey;

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/BCSnovaPrivateKey;->getKeyParams()Lorg/bouncycastle/pqc/crypto/snova/SnovaPrivateKeyParameters;

    move-result-object v0

    iget-object v1, p0, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->parameters:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    if-eqz v1, :cond_35

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/bouncycastle/util/Strings;->toUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/BCSnovaPrivateKey;->getAlgorithm()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_21

    goto :goto_35

    :cond_21
    new-instance p0, Ljava/security/InvalidKeyException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "signature configured for "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_35
    :goto_35
    iget-object p1, p0, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->random:Ljava/security/SecureRandom;

    const/4 v1, 0x1

    iget-object p0, p0, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->signer:Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    if-eqz p1, :cond_45

    new-instance v2, Lorg/bouncycastle/crypto/params/ParametersWithRandom;

    invoke-direct {v2, v0, p1}, Lorg/bouncycastle/crypto/params/ParametersWithRandom;-><init>(Lorg/bouncycastle/crypto/CipherParameters;Ljava/security/SecureRandom;)V

    invoke-virtual {p0, v1, v2}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->init(ZLorg/bouncycastle/crypto/CipherParameters;)V

    goto :goto_48

    :cond_45
    invoke-virtual {p0, v1, v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->init(ZLorg/bouncycastle/crypto/CipherParameters;)V

    :goto_48
    return-void

    :cond_49
    new-instance p0, Ljava/security/InvalidKeyException;

    const-string p1, "unknown private key passed to Snova"

    invoke-direct {p0, p1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected engineInitSign(Ljava/security/PrivateKey;Ljava/security/SecureRandom;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    iput-object p2, p0, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->random:Ljava/security/SecureRandom;

    invoke-virtual {p0, p1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->engineInitSign(Ljava/security/PrivateKey;)V

    return-void
.end method

.method protected engineInitVerify(Ljava/security/PublicKey;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    instance-of v0, p1, Lorg/bouncycastle/pqc/jcajce/provider/snova/BCSnovaPublicKey;

    if-nez v0, :cond_2c

    :try_start_4
    new-instance v0, Lorg/bouncycastle/pqc/jcajce/provider/snova/BCSnovaPublicKey;

    invoke-interface {p1}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object p1

    invoke-static {p1}, Lorg/bouncycastle/asn1/x509/SubjectPublicKeyInfo;->getInstance(Ljava/lang/Object;)Lorg/bouncycastle/asn1/x509/SubjectPublicKeyInfo;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/BCSnovaPublicKey;-><init>(Lorg/bouncycastle/asn1/x509/SubjectPublicKeyInfo;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_11} :catch_13

    move-object p1, v0

    goto :goto_2c

    :catch_13
    move-exception p0

    new-instance p1, Ljava/security/InvalidKeyException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unknown public key passed to Snova: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2c
    :goto_2c
    check-cast p1, Lorg/bouncycastle/pqc/jcajce/provider/snova/BCSnovaPublicKey;

    iget-object v0, p0, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->parameters:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    if-eqz v0, :cond_59

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/bouncycastle/util/Strings;->toUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/BCSnovaPublicKey;->getAlgorithm()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    goto :goto_59

    :cond_45
    new-instance p0, Ljava/security/InvalidKeyException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "signature configured for "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_59
    :goto_59
    iget-object p0, p0, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->signer:Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    const/4 v0, 0x0

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/BCSnovaPublicKey;->getKeyParams()Lorg/bouncycastle/pqc/crypto/snova/SnovaPublicKeyParameters;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->init(ZLorg/bouncycastle/crypto/CipherParameters;)V

    return-void
.end method

.method protected engineSetParameter(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "engineSetParameter unsupported"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected engineSetParameter(Ljava/security/spec/AlgorithmParameterSpec;)V
    .registers 2

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "engineSetParameter unsupported"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected engineSign()[B
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/SignatureException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->bOut:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iget-object v1, p0, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->bOut:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->reset()V

    iget-object p0, p0, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->signer:Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->generateSignature([B)[B

    move-result-object p0
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_11} :catch_12

    return-object p0

    :catch_12
    move-exception p0

    new-instance v0, Ljava/security/SignatureException;

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected engineUpdate(B)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/SignatureException;
        }
    .end annotation

    iget-object p0, p0, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->bOut:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void
.end method

.method protected engineUpdate([BII)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/SignatureException;
        }
    .end annotation

    iget-object p0, p0, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->bOut:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p0, p1, p2, p3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    return-void
.end method

.method protected engineVerify([B)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/SignatureException;
        }
    .end annotation

    iget-object v0, p0, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->bOut:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iget-object v1, p0, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->bOut:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->reset()V

    iget-object p0, p0, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;->signer:Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-virtual {p0, v0, p1}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;->verifySignature([B[B)Z

    move-result p0

    return p0
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.Base (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$Base)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$Base;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Base"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    invoke-direct {p0, v0}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_24_5_4_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_24_5_4_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_24_5_4_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_24_5_4_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_24_5_4_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_24_5_4_SHAKE_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_24_5_4_SHAKE_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_24_5_4_SHAKE_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_24_5_4_SHAKE_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_24_5_4_SHAKE_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_24_5_4_SHAKE_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_24_5_4_SHAKE_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_24_5_4_SHAKE_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_24_5_4_SHAKE_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_24_5_4_SHAKE_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_24_5_4_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_24_5_4_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_24_5_4_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_24_5_4_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_24_5_4_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_24_5_5_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_24_5_5_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_24_5_5_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_24_5_5_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_24_5_5_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_24_5_5_SHAKE_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_24_5_5_SHAKE_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_24_5_5_SHAKE_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_24_5_5_SHAKE_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_24_5_5_SHAKE_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_24_5_5_SHAKE_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_24_5_5_SHAKE_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_24_5_5_SHAKE_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_24_5_5_SHAKE_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_24_5_5_SHAKE_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_24_5_5_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_24_5_5_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_24_5_5_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_24_5_5_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_24_5_5_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_25_8_3_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_25_8_3_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_25_8_3_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_25_8_3_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_25_8_3_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_25_8_3_SHAKE_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_25_8_3_SHAKE_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_25_8_3_SHAKE_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_25_8_3_SHAKE_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_25_8_3_SHAKE_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_25_8_3_SHAKE_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_25_8_3_SHAKE_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_25_8_3_SHAKE_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_25_8_3_SHAKE_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_25_8_3_SHAKE_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_25_8_3_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_25_8_3_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_25_8_3_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_25_8_3_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_25_8_3_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_29_6_5_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_29_6_5_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_29_6_5_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_29_6_5_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_29_6_5_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_29_6_5_SHAKE_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_29_6_5_SHAKE_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_29_6_5_SHAKE_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_29_6_5_SHAKE_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_29_6_5_SHAKE_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_29_6_5_SHAKE_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_29_6_5_SHAKE_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_29_6_5_SHAKE_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_29_6_5_SHAKE_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_29_6_5_SHAKE_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_29_6_5_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_29_6_5_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_29_6_5_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_29_6_5_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_29_6_5_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_37_17_2_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_37_17_2_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_37_17_2_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_37_17_2_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_37_17_2_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_37_17_2_SHAKE_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_37_17_2_SHAKE_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_37_17_2_SHAKE_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_37_17_2_SHAKE_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_37_17_2_SHAKE_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_37_17_2_SHAKE_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_37_17_2_SHAKE_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_37_17_2_SHAKE_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_37_17_2_SHAKE_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_37_17_2_SHAKE_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_37_17_2_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_37_17_2_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_37_17_2_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_37_17_2_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_37_17_2_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_37_8_4_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_37_8_4_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_37_8_4_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_37_8_4_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_37_8_4_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_37_8_4_SHAKE_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_37_8_4_SHAKE_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_37_8_4_SHAKE_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_37_8_4_SHAKE_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_37_8_4_SHAKE_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_37_8_4_SHAKE_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_37_8_4_SHAKE_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_37_8_4_SHAKE_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_37_8_4_SHAKE_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_37_8_4_SHAKE_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_37_8_4_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_37_8_4_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_37_8_4_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_37_8_4_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_37_8_4_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_49_11_3_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_49_11_3_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_49_11_3_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_49_11_3_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_49_11_3_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_49_11_3_SHAKE_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_49_11_3_SHAKE_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_49_11_3_SHAKE_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_49_11_3_SHAKE_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_49_11_3_SHAKE_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_49_11_3_SHAKE_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_49_11_3_SHAKE_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_49_11_3_SHAKE_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_49_11_3_SHAKE_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_49_11_3_SHAKE_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_49_11_3_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_49_11_3_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_49_11_3_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_49_11_3_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_49_11_3_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_56_25_2_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_56_25_2_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_56_25_2_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_56_25_2_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_56_25_2_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_56_25_2_SHAKE_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_56_25_2_SHAKE_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_56_25_2_SHAKE_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_56_25_2_SHAKE_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_56_25_2_SHAKE_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_56_25_2_SHAKE_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_56_25_2_SHAKE_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_56_25_2_SHAKE_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_56_25_2_SHAKE_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_56_25_2_SHAKE_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_56_25_2_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_56_25_2_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_56_25_2_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_56_25_2_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_56_25_2_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_60_10_4_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_60_10_4_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_60_10_4_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_60_10_4_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_60_10_4_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_60_10_4_SHAKE_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_60_10_4_SHAKE_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_60_10_4_SHAKE_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_60_10_4_SHAKE_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_60_10_4_SHAKE_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_60_10_4_SHAKE_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_60_10_4_SHAKE_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_60_10_4_SHAKE_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_60_10_4_SHAKE_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_60_10_4_SHAKE_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_60_10_4_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_60_10_4_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_60_10_4_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_60_10_4_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_60_10_4_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_66_15_3_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_66_15_3_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_66_15_3_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_66_15_3_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_66_15_3_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_66_15_3_SHAKE_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_66_15_3_SHAKE_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_66_15_3_SHAKE_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_66_15_3_SHAKE_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_66_15_3_SHAKE_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_66_15_3_SHAKE_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_66_15_3_SHAKE_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_66_15_3_SHAKE_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_66_15_3_SHAKE_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_66_15_3_SHAKE_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_66_15_3_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_66_15_3_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_66_15_3_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_66_15_3_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_66_15_3_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_75_33_2_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_75_33_2_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_75_33_2_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_75_33_2_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_75_33_2_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_75_33_2_SHAKE_ESK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_75_33_2_SHAKE_ESK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_75_33_2_SHAKE_ESK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_75_33_2_SHAKE_ESK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_75_33_2_SHAKE_ESK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_75_33_2_SHAKE_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_75_33_2_SHAKE_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_75_33_2_SHAKE_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_75_33_2_SHAKE_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_75_33_2_SHAKE_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi.SNOVA_75_33_2_SSK (org.bouncycastle.pqc.jcajce.provider.snova.SignatureSpi$SNOVA_75_33_2_SSK)
.class public Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi$SNOVA_75_33_2_SSK;
.super Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SNOVA_75_33_2_SSK"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;->SNOVA_75_33_2_SSK:Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/snova/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/snova/SnovaSigner;Lorg/bouncycastle/pqc/crypto/snova/SnovaParameters;)V

    return-void
.end method
