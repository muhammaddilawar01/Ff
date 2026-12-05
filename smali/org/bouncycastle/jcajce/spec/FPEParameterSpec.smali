###### Class org.bouncycastle.jcajce.spec.FPEParameterSpec (org.bouncycastle.jcajce.spec.FPEParameterSpec)
.class public Lorg/bouncycastle/jcajce/spec/FPEParameterSpec;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/security/spec/AlgorithmParameterSpec;


# instance fields
.field private final radixConverter:Lorg/bouncycastle/crypto/util/RadixConverter;

.field private final tweak:[B

.field private final useInverse:Z


# direct methods
.method public constructor <init>(I[B)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lorg/bouncycastle/jcajce/spec/FPEParameterSpec;-><init>(I[BZ)V

    return-void
.end method

.method public constructor <init>(I[BZ)V
    .registers 5

    new-instance v0, Lorg/bouncycastle/crypto/util/RadixConverter;

    invoke-direct {v0, p1}, Lorg/bouncycastle/crypto/util/RadixConverter;-><init>(I)V

    invoke-direct {p0, v0, p2, p3}, Lorg/bouncycastle/jcajce/spec/FPEParameterSpec;-><init>(Lorg/bouncycastle/crypto/util/RadixConverter;[BZ)V

    return-void
.end method

.method public constructor <init>(Lorg/bouncycastle/crypto/util/RadixConverter;[BZ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/bouncycastle/jcajce/spec/FPEParameterSpec;->radixConverter:Lorg/bouncycastle/crypto/util/RadixConverter;

    invoke-static {p2}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/jcajce/spec/FPEParameterSpec;->tweak:[B

    iput-boolean p3, p0, Lorg/bouncycastle/jcajce/spec/FPEParameterSpec;->useInverse:Z

    return-void
.end method


# virtual methods
.method public getRadix()I
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/jcajce/spec/FPEParameterSpec;->radixConverter:Lorg/bouncycastle/crypto/util/RadixConverter;

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/util/RadixConverter;->getRadix()I

    move-result p0

    return p0
.end method

.method public getRadixConverter()Lorg/bouncycastle/crypto/util/RadixConverter;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/jcajce/spec/FPEParameterSpec;->radixConverter:Lorg/bouncycastle/crypto/util/RadixConverter;

    return-object p0
.end method

.method public getTweak()[B
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/jcajce/spec/FPEParameterSpec;->tweak:[B

    invoke-static {p0}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p0

    return-object p0
.end method

.method public isUsingInverseFunction()Z
    .registers 1

    iget-boolean p0, p0, Lorg/bouncycastle/jcajce/spec/FPEParameterSpec;->useInverse:Z

    return p0
.end method
