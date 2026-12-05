###### Class com.jato.adb.Identity (com.jato.adb.Identity)
.class final Lcom/jato/adb/Identity;
.super Ljava/lang/Object;
.source "Identity.java"


# instance fields
.field final certificate:Ljava/security/cert/X509Certificate;

.field private final encodedKey:[B


# direct methods
.method private constructor <init>([BLjava/security/cert/X509Certificate;)V
    .registers 3

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/jato/adb/Identity;->encodedKey:[B

    .line 22
    iput-object p2, p0, Lcom/jato/adb/Identity;->certificate:Ljava/security/cert/X509Certificate;

    return-void
.end method

.method static generate()Lcom/jato/adb/Identity;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 70
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    .line 71
    const-string v1, "RSA"

    invoke-static {v1}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    move-result-object v1

    const/16 v2, 0x800

    .line 72
    invoke-virtual {v1, v2, v0}, Ljava/security/KeyPairGenerator;->initialize(ILjava/security/SecureRandom;)V

    .line 73
    invoke-virtual {v1}, Ljava/security/KeyPairGenerator;->generateKeyPair()Ljava/security/KeyPair;

    move-result-object v1

    .line 74
    new-instance v2, Lorg/bouncycastle/x509/X509V3CertificateGenerator;

    invoke-direct {v2}, Lorg/bouncycastle/x509/X509V3CertificateGenerator;-><init>()V

    .line 75
    new-instance v3, Ljavax/security/auth/x500/X500Principal;

    const-string v4, "CN=Jato ADB"

    invoke-direct {v3, v4}, Ljavax/security/auth/x500/X500Principal;-><init>(Ljava/lang/String;)V

    .line 76
    new-instance v4, Ljava/math/BigInteger;

    const/16 v5, 0x80

    invoke-direct {v4, v5, v0}, Ljava/math/BigInteger;-><init>(ILjava/util/Random;)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/math/BigInteger;->setBit(I)Ljava/math/BigInteger;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/bouncycastle/x509/X509V3CertificateGenerator;->setSerialNumber(Ljava/math/BigInteger;)V

    .line 77
    invoke-virtual {v2, v3}, Lorg/bouncycastle/x509/X509V3CertificateGenerator;->setIssuerDN(Ljavax/security/auth/x500/X500Principal;)V

    .line 78
    invoke-virtual {v2, v3}, Lorg/bouncycastle/x509/X509V3CertificateGenerator;->setSubjectDN(Ljavax/security/auth/x500/X500Principal;)V

    .line 79
    new-instance v3, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/32 v6, 0x5265c00

    sub-long/2addr v4, v6

    invoke-direct {v3, v4, v5}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Lorg/bouncycastle/x509/X509V3CertificateGenerator;->setNotBefore(Ljava/util/Date;)V

    .line 80
    new-instance v3, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide v6, 0x92d9d77000L

    add-long/2addr v4, v6

    invoke-direct {v3, v4, v5}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Lorg/bouncycastle/x509/X509V3CertificateGenerator;->setNotAfter(Ljava/util/Date;)V

    .line 81
    invoke-virtual {v1}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/bouncycastle/x509/X509V3CertificateGenerator;->setPublicKey(Ljava/security/PublicKey;)V

    .line 82
    const-string v3, "SHA256withRSA"

    invoke-virtual {v2, v3}, Lorg/bouncycastle/x509/X509V3CertificateGenerator;->setSignatureAlgorithm(Ljava/lang/String;)V

    .line 83
    invoke-virtual {v1}, Ljava/security/KeyPair;->getPrivate()Ljava/security/PrivateKey;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Lorg/bouncycastle/x509/X509V3CertificateGenerator;->generate(Ljava/security/PrivateKey;Ljava/security/SecureRandom;)Ljava/security/cert/X509Certificate;

    move-result-object v0

    .line 84
    invoke-virtual {v1}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/security/cert/X509Certificate;->verify(Ljava/security/PublicKey;)V

    .line 85
    new-instance v2, Lcom/jato/adb/Identity;

    invoke-virtual {v1}, Ljava/security/KeyPair;->getPrivate()Ljava/security/PrivateKey;

    move-result-object v1

    invoke-interface {v1}, Ljava/security/PrivateKey;->getEncoded()[B

    move-result-object v1

    invoke-direct {v2, v1, v0}, Lcom/jato/adb/Identity;-><init>([BLjava/security/cert/X509Certificate;)V

    return-object v2
.end method

.method static declared-synchronized load(Landroid/content/Context;)Lcom/jato/adb/Identity;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lcom/jato/adb/Identity;

    monitor-enter v0

    .line 26
    :try_start_3
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getNoBackupFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v2, "jato-adb-identity-v1.bin"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 27
    new-instance p0, Landroid/util/AtomicFile;

    invoke-direct {p0, v1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 29
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    const v3, 0x4a414431    # 3166476.2f

    const/4 v4, 0x0

    if-nez v2, :cond_6c

    new-instance v2, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ".bak"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_3f

    goto :goto_6c

    .line 51
    :cond_3f
    invoke-static {}, Lcom/jato/adb/Identity;->generate()Lcom/jato/adb/Identity;

    move-result-object v1
    :try_end_43
    .catchall {:try_start_3 .. :try_end_43} :catchall_100

    .line 54
    :try_start_43
    invoke-virtual {p0}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v4

    .line 55
    new-instance v2, Ljava/io/DataOutputStream;

    invoke-direct {v2, v4}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 56
    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 57
    iget-object v3, v1, Lcom/jato/adb/Identity;->encodedKey:[B

    invoke-static {v2, v3}, Lcom/jato/adb/Identity;->writeBytes(Ljava/io/DataOutputStream;[B)V

    .line 58
    iget-object v3, v1, Lcom/jato/adb/Identity;->certificate:Ljava/security/cert/X509Certificate;

    invoke-virtual {v3}, Ljava/security/cert/X509Certificate;->getEncoded()[B

    move-result-object v3

    invoke-static {v2, v3}, Lcom/jato/adb/Identity;->writeBytes(Ljava/io/DataOutputStream;[B)V

    .line 59
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->flush()V

    .line 60
    invoke-virtual {p0, v4}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_63} :catch_65
    .catchall {:try_start_43 .. :try_end_63} :catchall_100

    .line 61
    monitor-exit v0

    return-object v1

    :catch_65
    move-exception v1

    if-eqz v4, :cond_6b

    .line 63
    :try_start_68
    invoke-virtual {p0, v4}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    .line 64
    :cond_6b
    throw v1
    :try_end_6c
    .catchall {:try_start_68 .. :try_end_6c} :catchall_100

    .line 30
    :cond_6c
    :goto_6c
    :try_start_6c
    new-instance v1, Ljava/io/DataInputStream;

    invoke-virtual {p0}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_75
    .catchall {:try_start_6c .. :try_end_75} :catchall_ed

    .line 31
    :try_start_75
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result p0

    if-ne p0, v3, :cond_df

    .line 32
    invoke-static {v1}, Lcom/jato/adb/Identity;->readBytes(Ljava/io/DataInputStream;)[B

    move-result-object p0

    .line 33
    invoke-static {v1}, Lcom/jato/adb/Identity;->readBytes(Ljava/io/DataInputStream;)[B

    move-result-object v2

    .line 34
    const-string v3, "X.509"

    invoke-static {v3}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v3

    .line 35
    new-instance v5, Ljava/io/ByteArrayInputStream;

    invoke-direct {v5, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v3, v5}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v2

    .line 34
    check-cast v2, Ljava/security/cert/X509Certificate;

    .line 36
    invoke-virtual {v2}, Ljava/security/cert/X509Certificate;->checkValidity()V

    .line 37
    invoke-virtual {v2}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/security/cert/X509Certificate;->verify(Ljava/security/PublicKey;)V

    .line 38
    new-instance v3, Lcom/jato/adb/Identity;

    invoke-direct {v3, p0, v2}, Lcom/jato/adb/Identity;-><init>([BLjava/security/cert/X509Certificate;)V

    .line 39
    const-string p0, "SHA256withRSA"

    invoke-static {p0}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object p0

    .line 40
    invoke-virtual {v3}, Lcom/jato/adb/Identity;->privateKey()Ljava/security/PrivateKey;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/security/Signature;->initSign(Ljava/security/PrivateKey;)V

    const/4 v5, 0x3

    .line 41
    new-array v6, v5, [B

    fill-array-data v6, :array_104

    invoke-virtual {p0, v6}, Ljava/security/Signature;->update([B)V

    .line 42
    invoke-virtual {p0}, Ljava/security/Signature;->sign()[B

    move-result-object v6

    .line 43
    invoke-virtual {v2}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    .line 44
    new-array v2, v5, [B

    fill-array-data v2, :array_10a

    invoke-virtual {p0, v2}, Ljava/security/Signature;->update([B)V

    .line 45
    invoke-virtual {p0, v6}, Ljava/security/Signature;->verify([B)Z

    move-result p0
    :try_end_d0
    .catchall {:try_start_75 .. :try_end_d0} :catchall_e7

    if-eqz p0, :cond_d7

    .line 47
    :try_start_d2
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V
    :try_end_d5
    .catchall {:try_start_d2 .. :try_end_d5} :catchall_ed

    .line 46
    monitor-exit v0

    return-object v3

    .line 45
    :cond_d7
    :try_start_d7
    new-instance p0, Ljava/io/IOException;

    const-string v2, "Chave e certificado diferentes"

    invoke-direct {p0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 31
    :cond_df
    new-instance p0, Ljava/io/IOException;

    const-string v2, "Formato inv\u00e1lido"

    invoke-direct {p0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_e7
    .catchall {:try_start_d7 .. :try_end_e7} :catchall_e7

    :catchall_e7
    move-exception p0

    move-object v4, p0

    .line 47
    :try_start_e9
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V

    throw v4
    :try_end_ed
    .catchall {:try_start_e9 .. :try_end_ed} :catchall_ed

    :catchall_ed
    move-exception p0

    if-eqz v4, :cond_f6

    if-eq v4, p0, :cond_f5

    :try_start_f2
    invoke-virtual {v4, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_f5
    move-object p0, v4

    :cond_f6
    throw p0
    :try_end_f7
    .catch Ljava/lang/Exception; {:try_start_f2 .. :try_end_f7} :catch_f7
    .catchall {:try_start_f2 .. :try_end_f7} :catchall_100

    :catch_f7
    move-exception p0

    .line 48
    :try_start_f8
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Identidade local inv\u00e1lida. Limpe os dados deste app e pareie novamente."

    invoke-direct {v1, v2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catchall_100
    move-exception p0

    monitor-exit v0
    :try_end_102
    .catchall {:try_start_f8 .. :try_end_102} :catchall_100

    throw p0

    nop

    :array_104
    .array-data 1
        0x1t
        0x2t
        0x3t
    .end array-data

    :array_10a
    .array-data 1
        0x1t
        0x2t
        0x3t
    .end array-data
.end method

.method private static readBytes(Ljava/io/DataInputStream;)[B
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_11

    const/high16 v1, 0x10000

    if-gt v0, v1, :cond_11

    .line 96
    new-array v0, v0, [B

    .line 97
    invoke-virtual {p0, v0}, Ljava/io/DataInputStream;->readFully([B)V

    return-object v0

    .line 95
    :cond_11
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Tamanho de chave inv\u00e1lido"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static writeBytes(Ljava/io/DataOutputStream;[B)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    array-length v0, p1

    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 103
    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->write([B)V

    return-void
.end method


# virtual methods
.method privateKey()Ljava/security/PrivateKey;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 90
    const-string v0, "RSA"

    invoke-static {v0}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v0

    new-instance v1, Ljava/security/spec/PKCS8EncodedKeySpec;

    iget-object p0, p0, Lcom/jato/adb/Identity;->encodedKey:[B

    invoke-direct {v1, p0}, Ljava/security/spec/PKCS8EncodedKeySpec;-><init>([B)V

    invoke-virtual {v0, v1}, Ljava/security/KeyFactory;->generatePrivate(Ljava/security/spec/KeySpec;)Ljava/security/PrivateKey;

    move-result-object p0

    return-object p0
.end method
