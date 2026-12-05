###### Class org.bouncycastle.crypto.threshold.PolynomialNative (org.bouncycastle.crypto.threshold.PolynomialNative)
.class Lorg/bouncycastle/crypto/threshold/PolynomialNative;
.super Lorg/bouncycastle/crypto/threshold/Polynomial;


# instance fields
.field private final IRREDUCIBLE:I


# direct methods
.method public constructor <init>(Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;)V
    .registers 3

    invoke-direct {p0}, Lorg/bouncycastle/crypto/threshold/Polynomial;-><init>()V

    sget-object v0, Lorg/bouncycastle/crypto/threshold/PolynomialNative$1;->$SwitchMap$org$bouncycastle$crypto$threshold$ShamirSecretSplitter$Algorithm:[I

    invoke-virtual {p1}, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1c

    const/4 v0, 0x2

    if-ne p1, v0, :cond_14

    const/16 p1, 0x11d

    goto :goto_1e

    :cond_14
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "The algorithm is not correct"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1c
    const/16 p1, 0x11b

    :goto_1e
    iput p1, p0, Lorg/bouncycastle/crypto/threshold/PolynomialNative;->IRREDUCIBLE:I

    return-void
.end method


# virtual methods
.method protected gfDiv(II)B
    .registers 4

    int-to-byte p2, p2

    const/4 v0, -0x2

    invoke-virtual {p0, p2, v0}, Lorg/bouncycastle/crypto/threshold/PolynomialNative;->gfPow(IB)B

    move-result p2

    and-int/lit16 p2, p2, 0xff

    invoke-virtual {p0, p1, p2}, Lorg/bouncycastle/crypto/threshold/PolynomialNative;->gfMul(II)B

    move-result p0

    return p0
.end method

.method protected gfMul(II)B
    .registers 5

    const/4 v0, 0x0

    :goto_1
    if-lez p2, :cond_14

    and-int/lit8 v1, p2, 0x1

    if-eqz v1, :cond_8

    xor-int/2addr v0, p1

    :cond_8
    shl-int/lit8 p1, p1, 0x1

    and-int/lit16 v1, p1, 0x100

    if-eqz v1, :cond_11

    iget v1, p0, Lorg/bouncycastle/crypto/threshold/PolynomialNative;->IRREDUCIBLE:I

    xor-int/2addr p1, v1

    :cond_11
    shr-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_14
    :goto_14
    const/16 p1, 0x100

    if-lt v0, p1, :cond_22

    and-int/lit16 p1, v0, 0x100

    if-eqz p1, :cond_1f

    iget p1, p0, Lorg/bouncycastle/crypto/threshold/PolynomialNative;->IRREDUCIBLE:I

    xor-int/2addr v0, p1

    :cond_1f
    shl-int/lit8 v0, v0, 0x1

    goto :goto_14

    :cond_22
    and-int/lit16 p0, v0, 0xff

    int-to-byte p0, p0

    return p0
.end method

###### Class org.bouncycastle.crypto.threshold.PolynomialNative.AnonymousClass1 (org.bouncycastle.crypto.threshold.PolynomialNative$1)
.class synthetic Lorg/bouncycastle/crypto/threshold/PolynomialNative$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/threshold/PolynomialNative;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$org$bouncycastle$crypto$threshold$ShamirSecretSplitter$Algorithm:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;->values()[Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lorg/bouncycastle/crypto/threshold/PolynomialNative$1;->$SwitchMap$org$bouncycastle$crypto$threshold$ShamirSecretSplitter$Algorithm:[I

    :try_start_9
    sget-object v1, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;->AES:Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lorg/bouncycastle/crypto/threshold/PolynomialNative$1;->$SwitchMap$org$bouncycastle$crypto$threshold$ShamirSecretSplitter$Algorithm:[I

    sget-object v1, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;->RSA:Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    return-void
.end method
