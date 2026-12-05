###### Class org.bouncycastle.crypto.paddings.TBCPadding (org.bouncycastle.crypto.paddings.TBCPadding)
.class public Lorg/bouncycastle/crypto/paddings/TBCPadding;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/paddings/BlockCipherPadding;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addPadding([BI)I
    .registers 6

    array-length p0, p1

    sub-int/2addr p0, p2

    const/16 v0, 0xff

    const/4 v1, 0x0

    if-lez p2, :cond_10

    add-int/lit8 v2, p2, -0x1

    aget-byte v2, p1, v2

    and-int/lit8 v2, v2, 0x1

    if-nez v2, :cond_1a

    goto :goto_1b

    :cond_10
    array-length v2, p1

    add-int/lit8 v2, v2, -0x1

    aget-byte v2, p1, v2

    and-int/lit8 v2, v2, 0x1

    if-nez v2, :cond_1a

    goto :goto_1b

    :cond_1a
    move v0, v1

    :goto_1b
    int-to-byte v0, v0

    :goto_1c
    array-length v1, p1

    if-ge p2, v1, :cond_24

    aput-byte v0, p1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_1c

    :cond_24
    return p0
.end method

.method public getPaddingName()Ljava/lang/String;
    .registers 1

    const-string p0, "TBC"

    return-object p0
.end method

.method public init(Ljava/security/SecureRandom;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    return-void
.end method

.method public padCount([B)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/bouncycastle/crypto/InvalidCipherTextException;
        }
    .end annotation

    array-length p0, p1

    const/4 v0, -0x1

    add-int/2addr p0, v0

    aget-byte v1, p1, p0

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x1

    move v4, v0

    move v3, v2

    :goto_a
    add-int/2addr p0, v0

    if-ltz p0, :cond_18

    aget-byte v5, p1, p0

    and-int/lit16 v5, v5, 0xff

    xor-int/2addr v5, v1

    sub-int/2addr v5, v2

    shr-int/lit8 v5, v5, 0x1f

    and-int/2addr v4, v5

    sub-int/2addr v3, v4

    goto :goto_a

    :cond_18
    return v3
.end method
