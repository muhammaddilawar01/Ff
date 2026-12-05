###### Class org.bouncycastle.jcajce.spec.KEMParameterSpec (org.bouncycastle.jcajce.spec.KEMParameterSpec)
.class public Lorg/bouncycastle/jcajce/spec/KEMParameterSpec;
.super Lorg/bouncycastle/jcajce/spec/KTSParameterSpec;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    const/16 v0, 0x100

    invoke-direct {p0, p1, v0}, Lorg/bouncycastle/jcajce/spec/KEMParameterSpec;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .registers 9

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    invoke-direct/range {v0 .. v5}, Lorg/bouncycastle/jcajce/spec/KTSParameterSpec;-><init>(Ljava/lang/String;ILjava/security/spec/AlgorithmParameterSpec;Lorg/bouncycastle/asn1/x509/AlgorithmIdentifier;[B)V

    return-void
.end method


# virtual methods
.method public getKeySizeInBits()I
    .registers 1

    invoke-virtual {p0}, Lorg/bouncycastle/jcajce/spec/KEMParameterSpec;->getKeySize()I

    move-result p0

    return p0
.end method
