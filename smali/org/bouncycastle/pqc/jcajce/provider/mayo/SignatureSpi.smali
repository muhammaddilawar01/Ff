###### Class org.bouncycastle.pqc.jcajce.provider.mayo.SignatureSpi (org.bouncycastle.pqc.jcajce.provider.mayo.SignatureSpi)
.class public Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;
.super Ljava/security/Signature;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi$Base;,
        Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi$Mayo1;,
        Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi$Mayo2;,
        Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi$Mayo3;,
        Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi$Mayo5;
    }
.end annotation


# instance fields
.field private final bOut:Ljava/io/ByteArrayOutputStream;

.field private final parameters:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

.field private random:Ljava/security/SecureRandom;

.field private final signer:Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;


# direct methods
.method protected constructor <init>(Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;)V
    .registers 3

    const-string v0, "Mayo"

    invoke-direct {p0, v0}, Ljava/security/Signature;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->bOut:Ljava/io/ByteArrayOutputStream;

    iput-object p1, p0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->signer:Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->parameters:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    return-void
.end method

.method protected constructor <init>(Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;)V
    .registers 4

    invoke-virtual {p2}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/bouncycastle/util/Strings;->toUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/security/Signature;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->parameters:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object p2, p0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->bOut:Ljava/io/ByteArrayOutputStream;

    iput-object p1, p0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->signer:Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;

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

    instance-of v0, p1, Lorg/bouncycastle/pqc/jcajce/provider/mayo/BCMayoPrivateKey;

    if-eqz v0, :cond_49

    check-cast p1, Lorg/bouncycastle/pqc/jcajce/provider/mayo/BCMayoPrivateKey;

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/jcajce/provider/mayo/BCMayoPrivateKey;->getKeyParams()Lorg/bouncycastle/pqc/crypto/mayo/MayoPrivateKeyParameters;

    move-result-object v0

    iget-object v1, p0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->parameters:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    if-eqz v1, :cond_35

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/bouncycastle/util/Strings;->toUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/jcajce/provider/mayo/BCMayoPrivateKey;->getAlgorithm()Ljava/lang/String;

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
    iget-object p1, p0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->random:Ljava/security/SecureRandom;

    const/4 v1, 0x1

    iget-object p0, p0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->signer:Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;

    if-eqz p1, :cond_45

    new-instance v2, Lorg/bouncycastle/crypto/params/ParametersWithRandom;

    invoke-direct {v2, v0, p1}, Lorg/bouncycastle/crypto/params/ParametersWithRandom;-><init>(Lorg/bouncycastle/crypto/CipherParameters;Ljava/security/SecureRandom;)V

    invoke-virtual {p0, v1, v2}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->init(ZLorg/bouncycastle/crypto/CipherParameters;)V

    goto :goto_48

    :cond_45
    invoke-virtual {p0, v1, v0}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->init(ZLorg/bouncycastle/crypto/CipherParameters;)V

    :goto_48
    return-void

    :cond_49
    new-instance p0, Ljava/security/InvalidKeyException;

    const-string p1, "unknown private key passed to Mayo"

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

    iput-object p2, p0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->random:Ljava/security/SecureRandom;

    invoke-virtual {p0, p1}, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->engineInitSign(Ljava/security/PrivateKey;)V

    return-void
.end method

.method protected engineInitVerify(Ljava/security/PublicKey;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    instance-of v0, p1, Lorg/bouncycastle/pqc/jcajce/provider/mayo/BCMayoPublicKey;

    if-nez v0, :cond_2c

    :try_start_4
    new-instance v0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/BCMayoPublicKey;

    invoke-interface {p1}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object p1

    invoke-static {p1}, Lorg/bouncycastle/asn1/x509/SubjectPublicKeyInfo;->getInstance(Ljava/lang/Object;)Lorg/bouncycastle/asn1/x509/SubjectPublicKeyInfo;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/bouncycastle/pqc/jcajce/provider/mayo/BCMayoPublicKey;-><init>(Lorg/bouncycastle/asn1/x509/SubjectPublicKeyInfo;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_11} :catch_13

    move-object p1, v0

    goto :goto_2c

    :catch_13
    move-exception p0

    new-instance p1, Ljava/security/InvalidKeyException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unknown public key passed to Mayo: "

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
    check-cast p1, Lorg/bouncycastle/pqc/jcajce/provider/mayo/BCMayoPublicKey;

    iget-object v0, p0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->parameters:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    if-eqz v0, :cond_59

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/bouncycastle/util/Strings;->toUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/jcajce/provider/mayo/BCMayoPublicKey;->getAlgorithm()Ljava/lang/String;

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
    iget-object p0, p0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->signer:Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;

    const/4 v0, 0x0

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/jcajce/provider/mayo/BCMayoPublicKey;->getKeyParams()Lorg/bouncycastle/pqc/crypto/mayo/MayoPublicKeyParameters;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->init(ZLorg/bouncycastle/crypto/CipherParameters;)V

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
    iget-object v0, p0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->bOut:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iget-object v1, p0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->bOut:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->reset()V

    iget-object p0, p0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->signer:Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->generateSignature([B)[B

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

    iget-object p0, p0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->bOut:Ljava/io/ByteArrayOutputStream;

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

    iget-object p0, p0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->bOut:Ljava/io/ByteArrayOutputStream;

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

    iget-object v0, p0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->bOut:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iget-object v1, p0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->bOut:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->reset()V

    iget-object p0, p0, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;->signer:Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;

    invoke-virtual {p0, v0, p1}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;->verifySignature([B[B)Z

    move-result p0

    return p0
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.mayo.SignatureSpi.Base (org.bouncycastle.pqc.jcajce.provider.mayo.SignatureSpi$Base)
.class public Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi$Base;
.super Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Base"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    new-instance v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;-><init>()V

    invoke-direct {p0, v0}, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.mayo.SignatureSpi.Mayo1 (org.bouncycastle.pqc.jcajce.provider.mayo.SignatureSpi$Mayo1)
.class public Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi$Mayo1;
.super Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Mayo1"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->mayo1:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.mayo.SignatureSpi.Mayo2 (org.bouncycastle.pqc.jcajce.provider.mayo.SignatureSpi$Mayo2)
.class public Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi$Mayo2;
.super Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Mayo2"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->mayo2:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.mayo.SignatureSpi.Mayo3 (org.bouncycastle.pqc.jcajce.provider.mayo.SignatureSpi$Mayo3)
.class public Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi$Mayo3;
.super Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Mayo3"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->mayo3:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;)V

    return-void
.end method

###### Class org.bouncycastle.pqc.jcajce.provider.mayo.SignatureSpi.Mayo5 (org.bouncycastle.pqc.jcajce.provider.mayo.SignatureSpi$Mayo5)
.class public Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi$Mayo5;
.super Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Mayo5"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    new-instance v0, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;-><init>()V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;->mayo5:Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;

    invoke-direct {p0, v0, v1}, Lorg/bouncycastle/pqc/jcajce/provider/mayo/SignatureSpi;-><init>(Lorg/bouncycastle/pqc/crypto/mayo/MayoSigner;Lorg/bouncycastle/pqc/crypto/mayo/MayoParameters;)V

    return-void
.end method
