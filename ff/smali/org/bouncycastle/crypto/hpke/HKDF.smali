###### Class org.bouncycastle.crypto.hpke.HKDF (org.bouncycastle.crypto.hpke.HKDF)
.class Lorg/bouncycastle/crypto/hpke/HKDF;
.super Ljava/lang/Object;


# static fields
.field private static final VERSION_LABEL:[B


# instance fields
.field private final hashLength:I

.field private final kdf:Lorg/bouncycastle/crypto/generators/HKDFBytesGenerator;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "HPKE-v1"

    invoke-static {v0}, Lorg/bouncycastle/crypto/hpke/HKDF;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/bouncycastle/crypto/hpke/HKDF;->VERSION_LABEL:[B

    return-void
.end method

.method constructor <init>(S)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    if-eq p1, v0, :cond_20

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1a

    const/4 v0, 0x3

    if-ne p1, v0, :cond_12

    new-instance p1, Lorg/bouncycastle/crypto/digests/SHA512Digest;

    invoke-direct {p1}, Lorg/bouncycastle/crypto/digests/SHA512Digest;-><init>()V

    goto :goto_25

    :cond_12
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "invalid kdf id"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1a
    new-instance p1, Lorg/bouncycastle/crypto/digests/SHA384Digest;

    invoke-direct {p1}, Lorg/bouncycastle/crypto/digests/SHA384Digest;-><init>()V

    goto :goto_25

    :cond_20
    new-instance p1, Lorg/bouncycastle/crypto/digests/SHA256Digest;

    invoke-direct {p1}, Lorg/bouncycastle/crypto/digests/SHA256Digest;-><init>()V

    :goto_25
    new-instance v0, Lorg/bouncycastle/crypto/generators/HKDFBytesGenerator;

    invoke-direct {v0, p1}, Lorg/bouncycastle/crypto/generators/HKDFBytesGenerator;-><init>(Lorg/bouncycastle/crypto/Digest;)V

    iput-object v0, p0, Lorg/bouncycastle/crypto/hpke/HKDF;->kdf:Lorg/bouncycastle/crypto/generators/HKDFBytesGenerator;

    invoke-interface {p1}, Lorg/bouncycastle/crypto/Digest;->getDigestSize()I

    move-result p1

    iput p1, p0, Lorg/bouncycastle/crypto/hpke/HKDF;->hashLength:I

    return-void
.end method

.method private static getBytes(Ljava/lang/String;)[B
    .registers 1

    invoke-static {p0}, Lorg/bouncycastle/util/Strings;->toByteArray(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected Expand([B[BI)[B
    .registers 5

    const/high16 v0, 0x10000

    if-gt p3, v0, :cond_16

    iget-object v0, p0, Lorg/bouncycastle/crypto/hpke/HKDF;->kdf:Lorg/bouncycastle/crypto/generators/HKDFBytesGenerator;

    invoke-static {p1, p2}, Lorg/bouncycastle/crypto/params/HKDFParameters;->skipExtractParameters([B[B)Lorg/bouncycastle/crypto/params/HKDFParameters;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/bouncycastle/crypto/generators/HKDFBytesGenerator;->init(Lorg/bouncycastle/crypto/DerivationParameters;)V

    new-array p1, p3, [B

    iget-object p0, p0, Lorg/bouncycastle/crypto/hpke/HKDF;->kdf:Lorg/bouncycastle/crypto/generators/HKDFBytesGenerator;

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/generators/HKDFBytesGenerator;->generateBytes([BII)I

    return-object p1

    :cond_16
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Expand length cannot be larger than 2^16"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected Extract([B[B)[B
    .registers 3

    if-nez p1, :cond_6

    iget p1, p0, Lorg/bouncycastle/crypto/hpke/HKDF;->hashLength:I

    new-array p1, p1, [B

    :cond_6
    iget-object p0, p0, Lorg/bouncycastle/crypto/hpke/HKDF;->kdf:Lorg/bouncycastle/crypto/generators/HKDFBytesGenerator;

    invoke-virtual {p0, p1, p2}, Lorg/bouncycastle/crypto/generators/HKDFBytesGenerator;->extractPRK([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method protected LabeledExpand([B[BLjava/lang/String;[BI)[B
    .registers 8

    const/high16 v0, 0x10000

    if-gt p5, v0, :cond_29

    int-to-short v0, p5

    invoke-static {v0}, Lorg/bouncycastle/util/Pack;->shortToBigEndian(S)[B

    move-result-object v0

    sget-object v1, Lorg/bouncycastle/crypto/hpke/HKDF;->VERSION_LABEL:[B

    invoke-static {p3}, Lorg/bouncycastle/crypto/hpke/HKDF;->getBytes(Ljava/lang/String;)[B

    move-result-object p3

    invoke-static {v0, v1, p2, p3}, Lorg/bouncycastle/util/Arrays;->concatenate([B[B[B[B)[B

    move-result-object p2

    iget-object p3, p0, Lorg/bouncycastle/crypto/hpke/HKDF;->kdf:Lorg/bouncycastle/crypto/generators/HKDFBytesGenerator;

    invoke-static {p2, p4}, Lorg/bouncycastle/util/Arrays;->concatenate([B[B)[B

    move-result-object p2

    invoke-static {p1, p2}, Lorg/bouncycastle/crypto/params/HKDFParameters;->skipExtractParameters([B[B)Lorg/bouncycastle/crypto/params/HKDFParameters;

    move-result-object p1

    invoke-virtual {p3, p1}, Lorg/bouncycastle/crypto/generators/HKDFBytesGenerator;->init(Lorg/bouncycastle/crypto/DerivationParameters;)V

    new-array p1, p5, [B

    iget-object p0, p0, Lorg/bouncycastle/crypto/hpke/HKDF;->kdf:Lorg/bouncycastle/crypto/generators/HKDFBytesGenerator;

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2, p5}, Lorg/bouncycastle/crypto/generators/HKDFBytesGenerator;->generateBytes([BII)I

    return-object p1

    :cond_29
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Expand length cannot be larger than 2^16"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected LabeledExtract([B[BLjava/lang/String;[B)[B
    .registers 6

    if-nez p1, :cond_6

    iget p1, p0, Lorg/bouncycastle/crypto/hpke/HKDF;->hashLength:I

    new-array p1, p1, [B

    :cond_6
    sget-object v0, Lorg/bouncycastle/crypto/hpke/HKDF;->VERSION_LABEL:[B

    invoke-static {p3}, Lorg/bouncycastle/crypto/hpke/HKDF;->getBytes(Ljava/lang/String;)[B

    move-result-object p3

    invoke-static {v0, p2, p3, p4}, Lorg/bouncycastle/util/Arrays;->concatenate([B[B[B[B)[B

    move-result-object p2

    iget-object p0, p0, Lorg/bouncycastle/crypto/hpke/HKDF;->kdf:Lorg/bouncycastle/crypto/generators/HKDFBytesGenerator;

    invoke-virtual {p0, p1, p2}, Lorg/bouncycastle/crypto/generators/HKDFBytesGenerator;->extractPRK([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method getHashSize()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/crypto/hpke/HKDF;->hashLength:I

    return p0
.end method
