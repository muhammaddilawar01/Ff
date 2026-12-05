###### Class org.bouncycastle.jcajce.spec.KEMExtractSpec (org.bouncycastle.jcajce.spec.KEMExtractSpec)
.class public Lorg/bouncycastle/jcajce/spec/KEMExtractSpec;
.super Lorg/bouncycastle/jcajce/spec/KEMKDFSpec;

# interfaces
.implements Ljava/security/spec/AlgorithmParameterSpec;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$Builder;
    }
.end annotation


# static fields
.field private static DefKdf:Lorg/bouncycastle/asn1/x509/AlgorithmIdentifier;

.field private static final EMPTY_OTHER_INFO:[B


# instance fields
.field private final encapsulation:[B

.field private final privateKey:Ljava/security/PrivateKey;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec;->EMPTY_OTHER_INFO:[B

    new-instance v0, Lorg/bouncycastle/asn1/x509/AlgorithmIdentifier;

    sget-object v1, Lorg/bouncycastle/asn1/x9/X9ObjectIdentifiers;->id_kdf_kdf3:Lorg/bouncycastle/asn1/ASN1ObjectIdentifier;

    new-instance v2, Lorg/bouncycastle/asn1/x509/AlgorithmIdentifier;

    sget-object v3, Lorg/bouncycastle/asn1/nist/NISTObjectIdentifiers;->id_sha256:Lorg/bouncycastle/asn1/ASN1ObjectIdentifier;

    invoke-direct {v2, v3}, Lorg/bouncycastle/asn1/x509/AlgorithmIdentifier;-><init>(Lorg/bouncycastle/asn1/ASN1ObjectIdentifier;)V

    invoke-direct {v0, v1, v2}, Lorg/bouncycastle/asn1/x509/AlgorithmIdentifier;-><init>(Lorg/bouncycastle/asn1/ASN1ObjectIdentifier;Lorg/bouncycastle/asn1/ASN1Encodable;)V

    sput-object v0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec;->DefKdf:Lorg/bouncycastle/asn1/x509/AlgorithmIdentifier;

    return-void
.end method

.method public constructor <init>(Ljava/security/PrivateKey;[BLjava/lang/String;)V
    .registers 5

    const/16 v0, 0x100

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec;-><init>(Ljava/security/PrivateKey;[BLjava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Ljava/security/PrivateKey;[BLjava/lang/String;I)V
    .registers 12

    sget-object v5, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec;->DefKdf:Lorg/bouncycastle/asn1/x509/AlgorithmIdentifier;

    sget-object v6, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec;->EMPTY_OTHER_INFO:[B

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v6}, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec;-><init>(Ljava/security/PrivateKey;[BLjava/lang/String;ILorg/bouncycastle/asn1/x509/AlgorithmIdentifier;[B)V

    return-void
.end method

.method private constructor <init>(Ljava/security/PrivateKey;[BLjava/lang/String;ILorg/bouncycastle/asn1/x509/AlgorithmIdentifier;[B)V
    .registers 7

    invoke-direct {p0, p5, p6, p3, p4}, Lorg/bouncycastle/jcajce/spec/KEMKDFSpec;-><init>(Lorg/bouncycastle/asn1/x509/AlgorithmIdentifier;[BLjava/lang/String;I)V

    iput-object p1, p0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec;->privateKey:Ljava/security/PrivateKey;

    invoke-static {p2}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec;->encapsulation:[B

    return-void
.end method

.method synthetic constructor <init>(Ljava/security/PrivateKey;[BLjava/lang/String;ILorg/bouncycastle/asn1/x509/AlgorithmIdentifier;[BLorg/bouncycastle/jcajce/spec/KEMExtractSpec$1;)V
    .registers 8

    invoke-direct/range {p0 .. p6}, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec;-><init>(Ljava/security/PrivateKey;[BLjava/lang/String;ILorg/bouncycastle/asn1/x509/AlgorithmIdentifier;[B)V

    return-void
.end method

.method static synthetic access$000()[B
    .registers 1

    sget-object v0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec;->EMPTY_OTHER_INFO:[B

    return-object v0
.end method


# virtual methods
.method public getEncapsulation()[B
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec;->encapsulation:[B

    invoke-static {p0}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p0

    return-object p0
.end method

.method public getPrivateKey()Ljava/security/PrivateKey;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec;->privateKey:Ljava/security/PrivateKey;

    return-object p0
.end method

###### Class org.bouncycastle.jcajce.spec.KEMExtractSpec.AnonymousClass1 (org.bouncycastle.jcajce.spec.KEMExtractSpec$1)
.class synthetic Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/jcajce/spec/KEMExtractSpec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class org.bouncycastle.jcajce.spec.KEMExtractSpec.Builder (org.bouncycastle.jcajce.spec.KEMExtractSpec$Builder)
.class public final Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/jcajce/spec/KEMExtractSpec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final algorithmName:Ljava/lang/String;

.field private final encapsulation:[B

.field private kdfAlgorithm:Lorg/bouncycastle/asn1/x509/AlgorithmIdentifier;

.field private final keySizeInBits:I

.field private otherInfo:[B

.field private final privateKey:Ljava/security/PrivateKey;


# direct methods
.method public constructor <init>(Ljava/security/PrivateKey;[BLjava/lang/String;I)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$Builder;->privateKey:Ljava/security/PrivateKey;

    invoke-static {p2}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$Builder;->encapsulation:[B

    iput-object p3, p0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$Builder;->algorithmName:Ljava/lang/String;

    iput p4, p0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$Builder;->keySizeInBits:I

    new-instance p1, Lorg/bouncycastle/asn1/x509/AlgorithmIdentifier;

    sget-object p2, Lorg/bouncycastle/asn1/x9/X9ObjectIdentifiers;->id_kdf_kdf3:Lorg/bouncycastle/asn1/ASN1ObjectIdentifier;

    new-instance p3, Lorg/bouncycastle/asn1/x509/AlgorithmIdentifier;

    sget-object p4, Lorg/bouncycastle/asn1/nist/NISTObjectIdentifiers;->id_sha256:Lorg/bouncycastle/asn1/ASN1ObjectIdentifier;

    invoke-direct {p3, p4}, Lorg/bouncycastle/asn1/x509/AlgorithmIdentifier;-><init>(Lorg/bouncycastle/asn1/ASN1ObjectIdentifier;)V

    invoke-direct {p1, p2, p3}, Lorg/bouncycastle/asn1/x509/AlgorithmIdentifier;-><init>(Lorg/bouncycastle/asn1/ASN1ObjectIdentifier;Lorg/bouncycastle/asn1/ASN1Encodable;)V

    iput-object p1, p0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$Builder;->kdfAlgorithm:Lorg/bouncycastle/asn1/x509/AlgorithmIdentifier;

    invoke-static {}, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec;->access$000()[B

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$Builder;->otherInfo:[B

    return-void
.end method


# virtual methods
.method public build()Lorg/bouncycastle/jcajce/spec/KEMExtractSpec;
    .registers 10

    new-instance v8, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec;

    iget-object v1, p0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$Builder;->privateKey:Ljava/security/PrivateKey;

    iget-object v2, p0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$Builder;->encapsulation:[B

    iget-object v3, p0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$Builder;->algorithmName:Ljava/lang/String;

    iget v4, p0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$Builder;->keySizeInBits:I

    iget-object v5, p0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$Builder;->kdfAlgorithm:Lorg/bouncycastle/asn1/x509/AlgorithmIdentifier;

    iget-object v6, p0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$Builder;->otherInfo:[B

    const/4 v7, 0x0

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec;-><init>(Ljava/security/PrivateKey;[BLjava/lang/String;ILorg/bouncycastle/asn1/x509/AlgorithmIdentifier;[BLorg/bouncycastle/jcajce/spec/KEMExtractSpec$1;)V

    return-object v8
.end method

.method public withKdfAlgorithm(Lorg/bouncycastle/asn1/x509/AlgorithmIdentifier;)Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$Builder;
    .registers 2

    iput-object p1, p0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$Builder;->kdfAlgorithm:Lorg/bouncycastle/asn1/x509/AlgorithmIdentifier;

    return-object p0
.end method

.method public withNoKdf()Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$Builder;
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$Builder;->kdfAlgorithm:Lorg/bouncycastle/asn1/x509/AlgorithmIdentifier;

    return-object p0
.end method

.method public withOtherInfo([B)Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$Builder;
    .registers 2

    if-nez p1, :cond_7

    invoke-static {}, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec;->access$000()[B

    move-result-object p1

    goto :goto_b

    :cond_7
    invoke-static {p1}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p1

    :goto_b
    iput-object p1, p0, Lorg/bouncycastle/jcajce/spec/KEMExtractSpec$Builder;->otherInfo:[B

    return-object p0
.end method
