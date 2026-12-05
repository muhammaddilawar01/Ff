###### Class org.bouncycastle.crypto.threshold.ShamirSecretSplitter (org.bouncycastle.crypto.threshold.ShamirSecretSplitter)
.class public Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/threshold/SecretSplitter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;,
        Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;
    }
.end annotation


# instance fields
.field protected l:I

.field private final poly:Lorg/bouncycastle/crypto/threshold/Polynomial;

.field protected random:Ljava/security/SecureRandom;


# direct methods
.method public constructor <init>(Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;ILjava/security/SecureRandom;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-ltz p3, :cond_15

    const v0, 0xfffe

    if-gt p3, v0, :cond_15

    invoke-static {p1, p2}, Lorg/bouncycastle/crypto/threshold/Polynomial;->newInstance(Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;)Lorg/bouncycastle/crypto/threshold/Polynomial;

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->poly:Lorg/bouncycastle/crypto/threshold/Polynomial;

    iput p3, p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->l:I

    iput-object p4, p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->random:Ljava/security/SecureRandom;

    return-void

    :cond_15
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid input: l ranges from 0 to 65534 (2^16-2) bytes."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private initP(II)[[B
    .registers 11

    const/4 v0, 0x1

    if-lt p1, v0, :cond_3e

    const/16 v1, 0xff

    if-gt p1, v1, :cond_3e

    if-lt p2, p1, :cond_36

    if-gt p2, v1, :cond_36

    const/4 v1, 0x2

    new-array v1, v1, [I

    aput p1, v1, v0

    const/4 v0, 0x0

    aput p2, v1, v0

    sget-object v2, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[B

    move v2, v0

    :goto_1c
    if-ge v2, p2, :cond_35

    move v3, v0

    :goto_1f
    if-ge v3, p1, :cond_32

    aget-object v4, v1, v2

    iget-object v5, p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->poly:Lorg/bouncycastle/crypto/threshold/Polynomial;

    add-int/lit8 v6, v2, 0x1

    int-to-byte v6, v6

    int-to-byte v7, v3

    invoke-virtual {v5, v6, v7}, Lorg/bouncycastle/crypto/threshold/Polynomial;->gfPow(IB)B

    move-result v5

    aput-byte v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1f

    :cond_32
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    :cond_35
    return-object v1

    :cond_36
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid input: n must be less than 256 and greater than or equal to n."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid input: m must be less than 256 and positive."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public resplit([BII)Lorg/bouncycastle/crypto/threshold/ShamirSplitSecret;
    .registers 9

    invoke-direct {p0, p2, p3}, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->initP(II)[[B

    move-result-object p3

    iget v0, p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->l:I

    const/4 v1, 0x2

    new-array v1, v1, [I

    const/4 v2, 0x1

    aput v0, v1, v2

    const/4 v0, 0x0

    aput p2, v1, v0

    sget-object v3, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[B

    iget v3, p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->l:I

    new-array v3, v3, [Lorg/bouncycastle/crypto/threshold/ShamirSplitSecretShare;

    invoke-static {p1}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p1

    aput-object p1, v1, v0

    :goto_21
    if-ge v2, p2, :cond_2d

    iget-object p1, p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->random:Ljava/security/SecureRandom;

    aget-object v4, v1, v2

    invoke-virtual {p1, v4}, Ljava/security/SecureRandom;->nextBytes([B)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    :cond_2d
    :goto_2d
    array-length p1, p3

    if-ge v0, p1, :cond_43

    new-instance p1, Lorg/bouncycastle/crypto/threshold/ShamirSplitSecretShare;

    iget-object p2, p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->poly:Lorg/bouncycastle/crypto/threshold/Polynomial;

    aget-object v2, p3, v0

    invoke-virtual {p2, v2, v1}, Lorg/bouncycastle/crypto/threshold/Polynomial;->gfVecMul([B[[B)[B

    move-result-object p2

    add-int/lit8 v2, v0, 0x1

    invoke-direct {p1, p2, v2}, Lorg/bouncycastle/crypto/threshold/ShamirSplitSecretShare;-><init>([BI)V

    aput-object p1, v3, v0

    move v0, v2

    goto :goto_2d

    :cond_43
    new-instance p1, Lorg/bouncycastle/crypto/threshold/ShamirSplitSecret;

    iget-object p0, p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->poly:Lorg/bouncycastle/crypto/threshold/Polynomial;

    invoke-direct {p1, p0, v3}, Lorg/bouncycastle/crypto/threshold/ShamirSplitSecret;-><init>(Lorg/bouncycastle/crypto/threshold/Polynomial;[Lorg/bouncycastle/crypto/threshold/ShamirSplitSecretShare;)V

    return-object p1
.end method

.method public bridge synthetic resplit([BII)Lorg/bouncycastle/crypto/threshold/SplitSecret;
    .registers 4

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->resplit([BII)Lorg/bouncycastle/crypto/threshold/ShamirSplitSecret;

    move-result-object p0

    return-object p0
.end method

.method public split(II)Lorg/bouncycastle/crypto/threshold/ShamirSplitSecret;
    .registers 9

    invoke-direct {p0, p1, p2}, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->initP(II)[[B

    move-result-object p2

    iget v0, p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->l:I

    const/4 v1, 0x2

    new-array v1, v1, [I

    const/4 v2, 0x1

    aput v0, v1, v2

    const/4 v0, 0x0

    aput p1, v1, v0

    sget-object v2, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[B

    iget v2, p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->l:I

    new-array v2, v2, [Lorg/bouncycastle/crypto/threshold/ShamirSplitSecretShare;

    move v3, v0

    :goto_1c
    if-ge v3, p1, :cond_28

    iget-object v4, p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->random:Ljava/security/SecureRandom;

    aget-object v5, v1, v3

    invoke-virtual {v4, v5}, Ljava/security/SecureRandom;->nextBytes([B)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    :cond_28
    :goto_28
    array-length p1, p2

    if-ge v0, p1, :cond_3e

    new-instance p1, Lorg/bouncycastle/crypto/threshold/ShamirSplitSecretShare;

    iget-object v3, p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->poly:Lorg/bouncycastle/crypto/threshold/Polynomial;

    aget-object v4, p2, v0

    invoke-virtual {v3, v4, v1}, Lorg/bouncycastle/crypto/threshold/Polynomial;->gfVecMul([B[[B)[B

    move-result-object v3

    add-int/lit8 v4, v0, 0x1

    invoke-direct {p1, v3, v4}, Lorg/bouncycastle/crypto/threshold/ShamirSplitSecretShare;-><init>([BI)V

    aput-object p1, v2, v0

    move v0, v4

    goto :goto_28

    :cond_3e
    new-instance p1, Lorg/bouncycastle/crypto/threshold/ShamirSplitSecret;

    iget-object p0, p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->poly:Lorg/bouncycastle/crypto/threshold/Polynomial;

    invoke-direct {p1, p0, v2}, Lorg/bouncycastle/crypto/threshold/ShamirSplitSecret;-><init>(Lorg/bouncycastle/crypto/threshold/Polynomial;[Lorg/bouncycastle/crypto/threshold/ShamirSplitSecretShare;)V

    return-object p1
.end method

.method public bridge synthetic split(II)Lorg/bouncycastle/crypto/threshold/SplitSecret;
    .registers 3

    invoke-virtual {p0, p1, p2}, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->split(II)Lorg/bouncycastle/crypto/threshold/ShamirSplitSecret;

    move-result-object p0

    return-object p0
.end method

.method public splitAround(Lorg/bouncycastle/crypto/threshold/SecretShare;II)Lorg/bouncycastle/crypto/threshold/ShamirSplitSecret;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p2, p3}, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->initP(II)[[B

    move-result-object p3

    iget v0, p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->l:I

    const/4 v1, 0x2

    new-array v2, v1, [I

    const/4 v3, 0x1

    aput v0, v2, v3

    const/4 v0, 0x0

    aput p2, v2, v0

    sget-object v4, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[B

    iget v4, p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->l:I

    new-array v4, v4, [Lorg/bouncycastle/crypto/threshold/ShamirSplitSecretShare;

    invoke-interface {p1}, Lorg/bouncycastle/crypto/threshold/SecretShare;->getEncoded()[B

    move-result-object p1

    new-instance v5, Lorg/bouncycastle/crypto/threshold/ShamirSplitSecretShare;

    invoke-direct {v5, p1, v3}, Lorg/bouncycastle/crypto/threshold/ShamirSplitSecretShare;-><init>([BI)V

    aput-object v5, v4, v0

    move v5, v0

    :goto_27
    if-ge v5, p2, :cond_33

    iget-object v6, p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->random:Ljava/security/SecureRandom;

    aget-object v7, v2, v5

    invoke-virtual {v6, v7}, Ljava/security/SecureRandom;->nextBytes([B)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_27

    :cond_33
    move v5, v0

    :goto_34
    iget v6, p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->l:I

    if-ge v5, v6, :cond_53

    aget-object v6, v2, v3

    aget-byte v6, v6, v5

    move v7, v1

    :goto_3d
    if-ge v7, p2, :cond_48

    aget-object v8, v2, v7

    aget-byte v8, v8, v5

    xor-int/2addr v6, v8

    int-to-byte v6, v6

    add-int/lit8 v7, v7, 0x1

    goto :goto_3d

    :cond_48
    aget-object v7, v2, v0

    aget-byte v8, p1, v5

    xor-int/2addr v6, v8

    int-to-byte v6, v6

    aput-byte v6, v7, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_34

    :cond_53
    :goto_53
    array-length p1, p3

    if-ge v3, p1, :cond_69

    new-instance p1, Lorg/bouncycastle/crypto/threshold/ShamirSplitSecretShare;

    iget-object p2, p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->poly:Lorg/bouncycastle/crypto/threshold/Polynomial;

    aget-object v0, p3, v3

    invoke-virtual {p2, v0, v2}, Lorg/bouncycastle/crypto/threshold/Polynomial;->gfVecMul([B[[B)[B

    move-result-object p2

    add-int/lit8 v0, v3, 0x1

    invoke-direct {p1, p2, v0}, Lorg/bouncycastle/crypto/threshold/ShamirSplitSecretShare;-><init>([BI)V

    aput-object p1, v4, v3

    move v3, v0

    goto :goto_53

    :cond_69
    new-instance p1, Lorg/bouncycastle/crypto/threshold/ShamirSplitSecret;

    iget-object p0, p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->poly:Lorg/bouncycastle/crypto/threshold/Polynomial;

    invoke-direct {p1, p0, v4}, Lorg/bouncycastle/crypto/threshold/ShamirSplitSecret;-><init>(Lorg/bouncycastle/crypto/threshold/Polynomial;[Lorg/bouncycastle/crypto/threshold/ShamirSplitSecretShare;)V

    return-object p1
.end method

.method public bridge synthetic splitAround(Lorg/bouncycastle/crypto/threshold/SecretShare;II)Lorg/bouncycastle/crypto/threshold/SplitSecret;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;->splitAround(Lorg/bouncycastle/crypto/threshold/SecretShare;II)Lorg/bouncycastle/crypto/threshold/ShamirSplitSecret;

    move-result-object p0

    return-object p0
.end method

###### Class org.bouncycastle.crypto.threshold.ShamirSecretSplitter.Algorithm (org.bouncycastle.crypto.threshold.ShamirSecretSplitter$Algorithm)
.class public final enum Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Algorithm"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;

.field public static final enum AES:Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;

.field public static final enum RSA:Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;

    const-string v1, "AES"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;->AES:Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;

    new-instance v1, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;

    const-string v2, "RSA"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;->RSA:Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;

    filled-new-array {v0, v1}, [Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;

    move-result-object v0

    sput-object v0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;->$VALUES:[Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;
    .registers 2

    const-class v0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;

    return-object p0
.end method

.method public static values()[Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;
    .registers 1

    sget-object v0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;->$VALUES:[Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;

    invoke-virtual {v0}, [Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Algorithm;

    return-object v0
.end method

###### Class org.bouncycastle.crypto.threshold.ShamirSecretSplitter.Mode (org.bouncycastle.crypto.threshold.ShamirSecretSplitter$Mode)
.class public final enum Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Mode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;

.field public static final enum Native:Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;

.field public static final enum Table:Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;

    const-string v1, "Native"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;->Native:Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;

    new-instance v1, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;

    const-string v2, "Table"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;->Table:Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;

    filled-new-array {v0, v1}, [Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;

    move-result-object v0

    sput-object v0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;->$VALUES:[Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;
    .registers 2

    const-class v0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;

    return-object p0
.end method

.method public static values()[Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;
    .registers 1

    sget-object v0, Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;->$VALUES:[Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;

    invoke-virtual {v0}, [Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/bouncycastle/crypto/threshold/ShamirSecretSplitter$Mode;

    return-object v0
.end method
