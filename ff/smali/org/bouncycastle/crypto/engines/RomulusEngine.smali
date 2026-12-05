###### Class org.bouncycastle.crypto.engines.RomulusEngine (org.bouncycastle.crypto.engines.RomulusEngine)
.class public Lorg/bouncycastle/crypto/engines/RomulusEngine;
.super Lorg/bouncycastle/crypto/engines/AEADBaseEngine;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/crypto/engines/RomulusEngine$Instance;,
        Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;,
        Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;,
        Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;,
        Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;
    }
.end annotation


# static fields
.field private static final AD_BLK_LEN_HALF:I = 0x10

.field private static final RC:[B

.field private static final TWEAKEY_P:[B

.field private static final sbox_8:[B


# instance fields
.field private final CNT:[B

.field private instance:Lorg/bouncycastle/crypto/engines/RomulusEngine$Instance;

.field private k:[B

.field private npub:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x100

    new-array v0, v0, [B

    fill-array-data v0, :array_1c

    sput-object v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->sbox_8:[B

    const/16 v0, 0x10

    new-array v0, v0, [B

    fill-array-data v0, :array_a0

    sput-object v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->TWEAKEY_P:[B

    const/16 v0, 0x28

    new-array v0, v0, [B

    fill-array-data v0, :array_ac

    sput-object v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->RC:[B

    return-void

    :array_1c
    .array-data 1
        0x65t
        0x4ct
        0x6at
        0x42t
        0x4bt
        0x63t
        0x43t
        0x6bt
        0x55t
        0x75t
        0x5at
        0x7at
        0x53t
        0x73t
        0x5bt
        0x7bt
        0x35t
        -0x74t
        0x3at
        -0x7ft
        -0x77t
        0x33t
        -0x80t
        0x3bt
        -0x6bt
        0x25t
        -0x68t
        0x2at
        -0x70t
        0x23t
        -0x67t
        0x2bt
        -0x1bt
        -0x34t
        -0x18t
        -0x3ft
        -0x37t
        -0x20t
        -0x40t
        -0x17t
        -0x2bt
        -0xbt
        -0x28t
        -0x8t
        -0x30t
        -0x10t
        -0x27t
        -0x7t
        -0x5bt
        0x1ct
        -0x58t
        0x12t
        0x1bt
        -0x60t
        0x13t
        -0x57t
        0x5t
        -0x4bt
        0xat
        -0x48t
        0x3t
        -0x50t
        0xbt
        -0x47t
        0x32t
        -0x78t
        0x3ct
        -0x7bt
        -0x73t
        0x34t
        -0x7ct
        0x3dt
        -0x6ft
        0x22t
        -0x64t
        0x2ct
        -0x6ct
        0x24t
        -0x63t
        0x2dt
        0x62t
        0x4at
        0x6ct
        0x45t
        0x4dt
        0x64t
        0x44t
        0x6dt
        0x52t
        0x72t
        0x5ct
        0x7ct
        0x54t
        0x74t
        0x5dt
        0x7dt
        -0x5ft
        0x1at
        -0x54t
        0x15t
        0x1dt
        -0x5ct
        0x14t
        -0x53t
        0x2t
        -0x4ft
        0xct
        -0x44t
        0x4t
        -0x4ct
        0xdt
        -0x43t
        -0x1ft
        -0x38t
        -0x14t
        -0x3bt
        -0x33t
        -0x1ct
        -0x3ct
        -0x13t
        -0x2ft
        -0xft
        -0x24t
        -0x4t
        -0x2ct
        -0xct
        -0x23t
        -0x3t
        0x36t
        -0x72t
        0x38t
        -0x7et
        -0x75t
        0x30t
        -0x7dt
        0x39t
        -0x6at
        0x26t
        -0x66t
        0x28t
        -0x6dt
        0x20t
        -0x65t
        0x29t
        0x66t
        0x4et
        0x68t
        0x41t
        0x49t
        0x60t
        0x40t
        0x69t
        0x56t
        0x76t
        0x58t
        0x78t
        0x50t
        0x70t
        0x59t
        0x79t
        -0x5at
        0x1et
        -0x56t
        0x11t
        0x19t
        -0x5dt
        0x10t
        -0x55t
        0x6t
        -0x4at
        0x8t
        -0x46t
        0x0t
        -0x4dt
        0x9t
        -0x45t
        -0x1at
        -0x32t
        -0x16t
        -0x3et
        -0x35t
        -0x1dt
        -0x3dt
        -0x15t
        -0x2at
        -0xat
        -0x26t
        -0x6t
        -0x2dt
        -0xdt
        -0x25t
        -0x5t
        0x31t
        -0x76t
        0x3et
        -0x7at
        -0x71t
        0x37t
        -0x79t
        0x3ft
        -0x6et
        0x21t
        -0x62t
        0x2et
        -0x69t
        0x27t
        -0x61t
        0x2ft
        0x61t
        0x48t
        0x6et
        0x46t
        0x4ft
        0x67t
        0x47t
        0x6ft
        0x51t
        0x71t
        0x5et
        0x7et
        0x57t
        0x77t
        0x5ft
        0x7ft
        -0x5et
        0x18t
        -0x52t
        0x16t
        0x1ft
        -0x59t
        0x17t
        -0x51t
        0x1t
        -0x4et
        0xet
        -0x42t
        0x7t
        -0x49t
        0xft
        -0x41t
        -0x1et
        -0x36t
        -0x12t
        -0x3at
        -0x31t
        -0x19t
        -0x39t
        -0x11t
        -0x2et
        -0xet
        -0x22t
        -0x2t
        -0x29t
        -0x9t
        -0x21t
        -0x1t
    .end array-data

    :array_a0
    .array-data 1
        0x9t
        0xft
        0x8t
        0xdt
        0xat
        0xet
        0xct
        0xbt
        0x0t
        0x1t
        0x2t
        0x3t
        0x4t
        0x5t
        0x6t
        0x7t
    .end array-data

    :array_ac
    .array-data 1
        0x1t
        0x3t
        0x7t
        0xft
        0x1ft
        0x3et
        0x3dt
        0x3bt
        0x37t
        0x2ft
        0x1et
        0x3ct
        0x39t
        0x33t
        0x27t
        0xet
        0x1dt
        0x3at
        0x35t
        0x2bt
        0x16t
        0x2ct
        0x18t
        0x30t
        0x21t
        0x2t
        0x5t
        0xbt
        0x17t
        0x2et
        0x1ct
        0x38t
        0x31t
        0x23t
        0x6t
        0xdt
        0x1bt
        0x36t
        0x2dt
        0x1at
    .end array-data
.end method

.method public constructor <init>(Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;)V
    .registers 5

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;-><init>()V

    const/16 v0, 0x10

    iput v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->AADBufferSize:I

    iput v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->BlockSize:I

    iput v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->MAC_SIZE:I

    iput v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->IV_SIZE:I

    iput v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->KEY_SIZE:I

    const/4 v0, 0x7

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->CNT:[B

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;->access$000(Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;)I

    move-result v0

    if-eqz v0, :cond_3a

    const/4 v1, 0x1

    if-eq v0, v1, :cond_30

    const/4 v1, 0x2

    if-eq v0, v1, :cond_21

    goto :goto_45

    :cond_21
    const-string v0, "Romulus-T"

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->algorithmName:Ljava/lang/String;

    const/16 v0, 0x20

    iput v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->AADBufferSize:I

    new-instance v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;-><init>(Lorg/bouncycastle/crypto/engines/RomulusEngine;Lorg/bouncycastle/crypto/engines/RomulusEngine$1;)V

    goto :goto_43

    :cond_30
    const-string v0, "Romulus-N"

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->algorithmName:Ljava/lang/String;

    new-instance v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;

    invoke-direct {v0, p0}, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;-><init>(Lorg/bouncycastle/crypto/engines/RomulusEngine;)V

    goto :goto_43

    :cond_3a
    const-string v0, "Romulus-M"

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->algorithmName:Ljava/lang/String;

    new-instance v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;

    invoke-direct {v0, p0}, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;-><init>(Lorg/bouncycastle/crypto/engines/RomulusEngine;)V

    :goto_43
    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->instance:Lorg/bouncycastle/crypto/engines/RomulusEngine$Instance;

    :goto_45
    sget-object v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;->RomulusN:Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;

    if-ne p1, v0, :cond_4c

    sget-object v0, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$ProcessingBufferType;->Buffered:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$ProcessingBufferType;

    goto :goto_4e

    :cond_4c
    sget-object v0, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$ProcessingBufferType;->Immediate:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$ProcessingBufferType;

    :goto_4e
    sget-object v1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperatorType;->Counter:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperatorType;

    sget-object v2, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;->RomulusM:Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;

    if-ne p1, v2, :cond_57

    sget-object p1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperatorType;->Stream:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperatorType;

    goto :goto_59

    :cond_57
    sget-object p1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperatorType;->Counter:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperatorType;

    :goto_59
    invoke-virtual {p0, v0, v1, p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->setInnerMembers(Lorg/bouncycastle/crypto/engines/AEADBaseEngine$ProcessingBufferType;Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperatorType;Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperatorType;)V

    return-void
.end method

.method static synthetic access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->k:[B

    return-object p0
.end method

.method static synthetic access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->npub:[B

    return-object p0
.end method

.method static synthetic access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->CNT:[B

    return-object p0
.end method

.method static synthetic access$500(Lorg/bouncycastle/crypto/engines/RomulusEngine;[B)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->reset_lfsr_gf56([B)V

    return-void
.end method

.method public static hirose_128_128_256(Lorg/bouncycastle/crypto/digests/RomulusDigest$Friend;[B[B[BI)V
    .registers 5

    if-eqz p0, :cond_6

    invoke-static {p1, p2, p3, p4}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->hirose_128_128_256([B[B[BI)V

    return-void

    :cond_6
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "This method is only for use by RomulusDigest"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static hirose_128_128_256([B[B[BI)V
    .registers 9

    const/16 v0, 0x30

    new-array v0, v0, [B

    const/16 v1, 0x10

    new-array v2, v1, [B

    const/4 v3, 0x0

    invoke-static {p1, v3, v0, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {p0, v3, p1, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {p0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aget-byte v4, p1, v3

    xor-int/lit8 v4, v4, 0x1

    int-to-byte v4, v4

    aput-byte v4, p1, v3

    const/16 v4, 0x20

    invoke-static {p2, p3, v0, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {p0, v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->skinny_128_384_plus_enc([B[B)V

    invoke-static {p1, v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->skinny_128_384_plus_enc([B[B)V

    move p2, v3

    :goto_25
    if-ge p2, v1, :cond_3a

    aget-byte p3, p0, p2

    aget-byte v0, v2, p2

    xor-int/2addr p3, v0

    int-to-byte p3, p3

    aput-byte p3, p0, p2

    aget-byte p3, p1, p2

    aget-byte v0, v2, p2

    xor-int/2addr p3, v0

    int-to-byte p3, p3

    aput-byte p3, p1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_25

    :cond_3a
    aget-byte p0, p1, v3

    xor-int/lit8 p0, p0, 0x1

    int-to-byte p0, p0

    aput-byte p0, p1, v3

    return-void
.end method

.method private reset_lfsr_gf56([B)V
    .registers 4

    const/4 p0, 0x0

    const/4 v0, 0x1

    aput-byte v0, p1, p0

    const/4 v1, 0x7

    invoke-static {p1, v0, v1, p0}, Lorg/bouncycastle/util/Arrays;->fill([BIIB)V

    return-void
.end method

.method private static skinny_128_384_plus_enc([B[B)V
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x2

    new-array v3, v2, [I

    const/4 v4, 0x1

    const/4 v5, 0x4

    aput v5, v3, v4

    const/4 v6, 0x0

    aput v5, v3, v6

    sget-object v7, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v7, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[B

    const/4 v7, 0x3

    new-array v8, v7, [I

    aput v5, v8, v2

    aput v5, v8, v4

    aput v7, v8, v6

    sget-object v9, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v9, v8}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [[[B

    new-array v9, v7, [I

    aput v5, v9, v2

    aput v5, v9, v4

    aput v7, v9, v6

    sget-object v10, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v10, v9}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [[[B

    move v10, v6

    :goto_38
    if-ge v10, v5, :cond_5d

    shl-int/lit8 v11, v10, 0x2

    aget-object v12, v3, v10

    invoke-static {v0, v11, v12, v6, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aget-object v12, v8, v6

    aget-object v12, v12, v10

    invoke-static {v1, v11, v12, v6, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v12, v11, 0x10

    aget-object v13, v8, v4

    aget-object v13, v13, v10

    invoke-static {v1, v12, v13, v6, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v11, v11, 0x20

    aget-object v12, v8, v2

    aget-object v12, v12, v10

    invoke-static {v1, v11, v12, v6, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_38

    :cond_5d
    move v1, v6

    :goto_5e
    const/16 v10, 0x28

    if-ge v1, v10, :cond_1e5

    move v10, v6

    :goto_63
    if-ge v10, v5, :cond_7a

    move v11, v6

    :goto_66
    if-ge v11, v5, :cond_77

    aget-object v12, v3, v10

    sget-object v13, Lorg/bouncycastle/crypto/engines/RomulusEngine;->sbox_8:[B

    aget-byte v14, v12, v11

    and-int/lit16 v14, v14, 0xff

    aget-byte v13, v13, v14

    aput-byte v13, v12, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_66

    :cond_77
    add-int/lit8 v10, v10, 0x1

    goto :goto_63

    :cond_7a
    aget-object v10, v3, v6

    aget-byte v11, v10, v6

    sget-object v12, Lorg/bouncycastle/crypto/engines/RomulusEngine;->RC:[B

    aget-byte v13, v12, v1

    and-int/lit8 v13, v13, 0xf

    xor-int/2addr v11, v13

    int-to-byte v11, v11

    aput-byte v11, v10, v6

    aget-object v10, v3, v4

    aget-byte v11, v10, v6

    aget-byte v12, v12, v1

    ushr-int/2addr v12, v5

    and-int/2addr v12, v7

    xor-int/2addr v11, v12

    int-to-byte v11, v11

    aput-byte v11, v10, v6

    aget-object v10, v3, v2

    aget-byte v11, v10, v6

    xor-int/2addr v11, v2

    int-to-byte v11, v11

    aput-byte v11, v10, v6

    move v10, v6

    :goto_9d
    if-gt v10, v4, :cond_c4

    move v11, v6

    :goto_a0
    if-ge v11, v5, :cond_c1

    aget-object v12, v3, v10

    aget-byte v13, v12, v11

    aget-object v14, v8, v6

    aget-object v14, v14, v10

    aget-byte v14, v14, v11

    aget-object v15, v8, v4

    aget-object v15, v15, v10

    aget-byte v15, v15, v11

    xor-int/2addr v14, v15

    aget-object v15, v8, v2

    aget-object v15, v15, v10

    aget-byte v15, v15, v11

    xor-int/2addr v14, v15

    xor-int/2addr v13, v14

    int-to-byte v13, v13

    aput-byte v13, v12, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_a0

    :cond_c1
    add-int/lit8 v10, v10, 0x1

    goto :goto_9d

    :cond_c4
    move v10, v6

    :goto_c5
    if-ge v10, v5, :cond_fe

    move v11, v6

    :goto_c8
    if-ge v11, v5, :cond_fb

    sget-object v12, Lorg/bouncycastle/crypto/engines/RomulusEngine;->TWEAKEY_P:[B

    shl-int/lit8 v13, v10, 0x2

    add-int/2addr v13, v11

    aget-byte v12, v12, v13

    ushr-int/lit8 v13, v12, 0x2

    and-int/2addr v12, v7

    aget-object v14, v9, v6

    aget-object v14, v14, v10

    aget-object v15, v8, v6

    aget-object v15, v15, v13

    aget-byte v15, v15, v12

    aput-byte v15, v14, v11

    aget-object v14, v9, v4

    aget-object v14, v14, v10

    aget-object v15, v8, v4

    aget-object v15, v15, v13

    aget-byte v15, v15, v12

    aput-byte v15, v14, v11

    aget-object v14, v9, v2

    aget-object v14, v14, v10

    aget-object v15, v8, v2

    aget-object v13, v15, v13

    aget-byte v12, v13, v12

    aput-byte v12, v14, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_c8

    :cond_fb
    add-int/lit8 v10, v10, 0x1

    goto :goto_c5

    :cond_fe
    move v10, v6

    :goto_ff
    if-gt v10, v4, :cond_149

    move v11, v6

    :goto_102
    if-ge v11, v5, :cond_146

    aget-object v12, v8, v6

    aget-object v12, v12, v10

    aget-object v13, v9, v6

    aget-object v13, v13, v10

    aget-byte v13, v13, v11

    aput-byte v13, v12, v11

    aget-object v12, v9, v4

    aget-object v12, v12, v10

    aget-byte v12, v12, v11

    aget-object v13, v8, v4

    aget-object v13, v13, v10

    shl-int/lit8 v14, v12, 0x1

    and-int/lit16 v14, v14, 0xfe

    ushr-int/lit8 v15, v12, 0x7

    and-int/2addr v15, v4

    xor-int/2addr v14, v15

    ushr-int/lit8 v12, v12, 0x5

    and-int/2addr v12, v4

    xor-int/2addr v12, v14

    int-to-byte v12, v12

    aput-byte v12, v13, v11

    aget-object v12, v9, v2

    aget-object v12, v12, v10

    aget-byte v12, v12, v11

    aget-object v13, v8, v2

    aget-object v13, v13, v10

    ushr-int/lit8 v14, v12, 0x1

    and-int/lit8 v14, v14, 0x7f

    shl-int/lit8 v15, v12, 0x7

    and-int/lit16 v15, v15, 0x80

    xor-int/2addr v14, v15

    shl-int/2addr v12, v4

    and-int/lit16 v12, v12, 0x80

    xor-int/2addr v12, v14

    int-to-byte v12, v12

    aput-byte v12, v13, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_102

    :cond_146
    add-int/lit8 v10, v10, 0x1

    goto :goto_ff

    :cond_149
    :goto_149
    if-ge v10, v5, :cond_178

    move v11, v6

    :goto_14c
    if-ge v11, v5, :cond_175

    aget-object v12, v8, v6

    aget-object v12, v12, v10

    aget-object v13, v9, v6

    aget-object v13, v13, v10

    aget-byte v13, v13, v11

    aput-byte v13, v12, v11

    aget-object v12, v8, v4

    aget-object v12, v12, v10

    aget-object v13, v9, v4

    aget-object v13, v13, v10

    aget-byte v13, v13, v11

    aput-byte v13, v12, v11

    aget-object v12, v8, v2

    aget-object v12, v12, v10

    aget-object v13, v9, v2

    aget-object v13, v13, v10

    aget-byte v13, v13, v11

    aput-byte v13, v12, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_14c

    :cond_175
    add-int/lit8 v10, v10, 0x1

    goto :goto_149

    :cond_178
    aget-object v10, v3, v4

    aget-byte v11, v10, v7

    aget-byte v12, v10, v2

    aput-byte v12, v10, v7

    aget-byte v12, v10, v4

    aput-byte v12, v10, v2

    aget-byte v12, v10, v6

    aput-byte v12, v10, v4

    aput-byte v11, v10, v6

    aget-object v10, v3, v2

    aget-byte v11, v10, v6

    aget-byte v12, v10, v2

    aput-byte v12, v10, v6

    aput-byte v11, v10, v2

    aget-byte v11, v10, v4

    aget-byte v12, v10, v7

    aput-byte v12, v10, v4

    aput-byte v11, v10, v7

    aget-object v10, v3, v7

    aget-byte v11, v10, v6

    aget-byte v12, v10, v4

    aput-byte v12, v10, v6

    aget-byte v12, v10, v2

    aput-byte v12, v10, v4

    aget-byte v12, v10, v7

    aput-byte v12, v10, v2

    aput-byte v11, v10, v7

    move v10, v6

    :goto_1af
    if-ge v10, v5, :cond_1e1

    aget-object v11, v3, v4

    aget-byte v12, v11, v10

    aget-object v13, v3, v2

    aget-byte v14, v13, v10

    xor-int/2addr v12, v14

    int-to-byte v12, v12

    aput-byte v12, v11, v10

    aget-byte v12, v13, v10

    aget-object v14, v3, v6

    aget-byte v15, v14, v10

    xor-int/2addr v12, v15

    int-to-byte v12, v12

    aput-byte v12, v13, v10

    aget-object v15, v3, v7

    aget-byte v16, v15, v10

    xor-int v12, v16, v12

    int-to-byte v12, v12

    aput-byte v12, v15, v10

    aget-byte v16, v13, v10

    aput-byte v16, v15, v10

    aget-byte v15, v11, v10

    aput-byte v15, v13, v10

    aget-byte v13, v14, v10

    aput-byte v13, v11, v10

    aput-byte v12, v14, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_1af

    :cond_1e1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_5e

    :cond_1e5
    :goto_1e5
    const/16 v1, 0x10

    if-ge v6, v1, :cond_1f9

    ushr-int/lit8 v1, v6, 0x2

    aget-object v1, v3, v1

    and-int/lit8 v2, v6, 0x3

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, v0, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_1e5

    :cond_1f9
    return-void
.end method


# virtual methods
.method block_cipher([B[B[BI[BB)V
    .registers 9

    const/16 p0, 0x30

    new-array p0, p0, [B

    const/4 v0, 0x0

    const/4 v1, 0x7

    invoke-static {p5, v0, p0, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aput-byte p6, p0, v1

    const/16 p5, 0x10

    invoke-static {p3, p4, p0, p5, p5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 p3, 0x20

    invoke-static {p2, v0, p0, p3, p5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {p1, p0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->skinny_128_384_plus_enc([B[B)V

    return-void
.end method

.method public bridge synthetic doFinal([BI)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Lorg/bouncycastle/crypto/InvalidCipherTextException;
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->doFinal([BI)I

    move-result p0

    return p0
.end method

.method protected finishAAD(Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;Z)V
    .registers 3

    invoke-virtual {p0, p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->finishAAD1(Lorg/bouncycastle/crypto/engines/AEADBaseEngine$State;)V

    return-void
.end method

.method g8A([B[BI)V
    .registers 9

    array-length p0, p2

    sub-int/2addr p0, p3

    const/16 v0, 0x10

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    :goto_9
    if-ge v0, p0, :cond_21

    add-int v1, v0, p3

    aget-byte v2, p1, v0

    and-int/lit16 v3, v2, 0xff

    ushr-int/lit8 v3, v3, 0x1

    and-int/lit16 v4, v2, 0x80

    xor-int/2addr v3, v4

    and-int/lit8 v2, v2, 0x1

    shl-int/lit8 v2, v2, 0x7

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, p2, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_21
    return-void
.end method

.method public bridge synthetic getAlgorithmName()Ljava/lang/String;
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->getAlgorithmName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getIVBytesSize()I
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->getIVBytesSize()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getKeyBytesSize()I
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->getKeyBytesSize()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getMac()[B
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->getMac()[B

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getOutputSize(I)I
    .registers 2

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->getOutputSize(I)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getUpdateOutputSize(I)I
    .registers 2

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->getUpdateOutputSize(I)I

    move-result p0

    return p0
.end method

.method public bridge synthetic init(ZLorg/bouncycastle/crypto/CipherParameters;)V
    .registers 3

    invoke-super {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->init(ZLorg/bouncycastle/crypto/CipherParameters;)V

    return-void
.end method

.method protected init([B[B)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iput-object p2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->npub:[B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->k:[B

    return-void
.end method

.method lfsr_gf56([B)V
    .registers 8

    const/4 p0, 0x6

    aget-byte v0, p1, p0

    and-int/lit16 v1, v0, 0xff

    ushr-int/lit8 v1, v1, 0x7

    int-to-byte v1, v1

    and-int/lit16 v0, v0, 0xff

    const/4 v2, 0x1

    shl-int/2addr v0, v2

    const/4 v3, 0x5

    aget-byte v4, p1, v3

    and-int/lit16 v5, v4, 0xff

    ushr-int/lit8 v5, v5, 0x7

    or-int/2addr v0, v5

    int-to-byte v0, v0

    aput-byte v0, p1, p0

    and-int/lit16 p0, v4, 0xff

    shl-int/2addr p0, v2

    const/4 v0, 0x4

    aget-byte v4, p1, v0

    and-int/lit16 v5, v4, 0xff

    ushr-int/lit8 v5, v5, 0x7

    or-int/2addr p0, v5

    int-to-byte p0, p0

    aput-byte p0, p1, v3

    and-int/lit16 p0, v4, 0xff

    shl-int/2addr p0, v2

    const/4 v3, 0x3

    aget-byte v4, p1, v3

    and-int/lit16 v5, v4, 0xff

    ushr-int/lit8 v5, v5, 0x7

    or-int/2addr p0, v5

    int-to-byte p0, p0

    aput-byte p0, p1, v0

    and-int/lit16 p0, v4, 0xff

    shl-int/2addr p0, v2

    const/4 v0, 0x2

    aget-byte v4, p1, v0

    and-int/lit16 v5, v4, 0xff

    ushr-int/lit8 v5, v5, 0x7

    or-int/2addr p0, v5

    int-to-byte p0, p0

    aput-byte p0, p1, v3

    and-int/lit16 p0, v4, 0xff

    shl-int/2addr p0, v2

    aget-byte v3, p1, v2

    and-int/lit16 v4, v3, 0xff

    ushr-int/lit8 v4, v4, 0x7

    or-int/2addr p0, v4

    int-to-byte p0, p0

    aput-byte p0, p1, v0

    and-int/lit16 p0, v3, 0xff

    shl-int/2addr p0, v2

    const/4 v0, 0x0

    aget-byte v3, p1, v0

    and-int/lit16 v4, v3, 0xff

    ushr-int/lit8 v4, v4, 0x7

    or-int/2addr p0, v4

    int-to-byte p0, p0

    aput-byte p0, p1, v2

    and-int/lit16 p0, v3, 0xff

    shl-int/2addr p0, v2

    if-ne v1, v2, :cond_67

    xor-int/lit16 p0, p0, 0x95

    int-to-byte p0, p0

    aput-byte p0, p1, v0

    goto :goto_6a

    :cond_67
    int-to-byte p0, p0

    aput-byte p0, p1, v0

    :goto_6a
    return-void
.end method

.method pad([BI[BII)V
    .registers 6

    add-int/lit8 p4, p4, -0x1

    and-int/lit8 p0, p5, 0xf

    int-to-byte p0, p0

    aput-byte p0, p3, p4

    const/4 p0, 0x0

    invoke-static {p1, p2, p3, p0, p5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public bridge synthetic processAADByte(B)V
    .registers 2

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->processAADByte(B)V

    return-void
.end method

.method public bridge synthetic processAADBytes([BII)V
    .registers 4

    invoke-super {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->processAADBytes([BII)V

    return-void
.end method

.method protected processBufferAAD([BI)V
    .registers 3

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->instance:Lorg/bouncycastle/crypto/engines/RomulusEngine$Instance;

    invoke-interface {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/RomulusEngine$Instance;->processBufferAAD([BI)V

    return-void
.end method

.method protected processBufferDecrypt([BI[BI)V
    .registers 5

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->instance:Lorg/bouncycastle/crypto/engines/RomulusEngine$Instance;

    invoke-interface {p0, p1, p2, p3, p4}, Lorg/bouncycastle/crypto/engines/RomulusEngine$Instance;->processBufferDecrypt([BI[BI)V

    return-void
.end method

.method protected processBufferEncrypt([BI[BI)V
    .registers 5

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->instance:Lorg/bouncycastle/crypto/engines/RomulusEngine$Instance;

    invoke-interface {p0, p1, p2, p3, p4}, Lorg/bouncycastle/crypto/engines/RomulusEngine$Instance;->processBufferEncrypt([BI[BI)V

    return-void
.end method

.method public bridge synthetic processByte(B[BI)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/bouncycastle/crypto/DataLengthException;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->processByte(B[BI)I

    move-result p0

    return p0
.end method

.method public bridge synthetic processBytes([BII[BI)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/bouncycastle/crypto/DataLengthException;
        }
    .end annotation

    invoke-super/range {p0 .. p5}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->processBytes([BII[BI)I

    move-result p0

    return p0
.end method

.method protected processFinalAAD()V
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->instance:Lorg/bouncycastle/crypto/engines/RomulusEngine$Instance;

    invoke-interface {p0}, Lorg/bouncycastle/crypto/engines/RomulusEngine$Instance;->processFinalAAD()V

    return-void
.end method

.method protected processFinalBlock([BI)V
    .registers 3

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->instance:Lorg/bouncycastle/crypto/engines/RomulusEngine$Instance;

    invoke-interface {p0, p1, p2}, Lorg/bouncycastle/crypto/engines/RomulusEngine$Instance;->processFinalBlock([BI)V

    return-void
.end method

.method public bridge synthetic reset()V
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->reset()V

    return-void
.end method

.method protected reset(Z)V
    .registers 2

    invoke-super {p0, p1}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine;->reset(Z)V

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->instance:Lorg/bouncycastle/crypto/engines/RomulusEngine$Instance;

    invoke-interface {p0}, Lorg/bouncycastle/crypto/engines/RomulusEngine$Instance;->reset()V

    return-void
.end method

.method rho([BI[BI[BI)V
    .registers 15

    const/16 v0, 0x10

    new-array v7, v0, [B

    const/16 v5, 0x10

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, v7

    move v6, p6

    invoke-virtual/range {v1 .. v6}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->pad([BI[BII)V

    invoke-virtual {p0, p5, p3, p4}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->g8A([B[BI)V

    iget-boolean p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->forEncryption:Z

    const/4 p1, 0x0

    if-eqz p0, :cond_33

    move p0, p1

    :goto_17
    if-ge p0, v0, :cond_55

    aget-byte p2, p5, p0

    aget-byte v1, v7, p0

    xor-int/2addr p2, v1

    int-to-byte p2, p2

    aput-byte p2, p5, p0

    add-int p2, p0, p4

    if-ge p0, p6, :cond_2e

    aget-byte v1, p3, p2

    aget-byte v2, v7, p0

    xor-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, p3, p2

    goto :goto_30

    :cond_2e
    aput-byte p1, p3, p2

    :goto_30
    add-int/lit8 p0, p0, 0x1

    goto :goto_17

    :cond_33
    :goto_33
    if-ge p1, v0, :cond_55

    aget-byte p0, p5, p1

    aget-byte p2, v7, p1

    xor-int/2addr p0, p2

    int-to-byte p0, p0

    aput-byte p0, p5, p1

    if-ge p1, p6, :cond_52

    add-int p2, p1, p4

    array-length v1, p3

    if-ge p2, v1, :cond_52

    aget-byte v1, p3, p2

    xor-int/2addr p0, v1

    int-to-byte p0, p0

    aput-byte p0, p5, p1

    aget-byte p0, p3, p2

    aget-byte v1, v7, p1

    xor-int/2addr p0, v1

    int-to-byte p0, p0

    aput-byte p0, p3, p2

    :cond_52
    add-int/lit8 p1, p1, 0x1

    goto :goto_33

    :cond_55
    return-void
.end method

###### Class org.bouncycastle.crypto.engines.RomulusEngine.AnonymousClass1 (org.bouncycastle.crypto.engines.RomulusEngine$1)
.class synthetic Lorg/bouncycastle/crypto/engines/RomulusEngine$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/RomulusEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class org.bouncycastle.crypto.engines.RomulusEngine.Instance (org.bouncycastle.crypto.engines.RomulusEngine$Instance)
.class interface abstract Lorg/bouncycastle/crypto/engines/RomulusEngine$Instance;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/RomulusEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "Instance"
.end annotation


# virtual methods
.method public abstract processBufferAAD([BI)V
.end method

.method public abstract processBufferDecrypt([BI[BI)V
.end method

.method public abstract processBufferEncrypt([BI[BI)V
.end method

.method public abstract processFinalAAD()V
.end method

.method public abstract processFinalBlock([BI)V
.end method

.method public abstract reset()V
.end method

###### Class org.bouncycastle.crypto.engines.RomulusEngine.RomulusM (org.bouncycastle.crypto.engines.RomulusEngine$RomulusM)
.class Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/engines/RomulusEngine$Instance;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/RomulusEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RomulusM"
.end annotation


# instance fields
.field private final mac_CNT:[B

.field private final mac_s:[B

.field private offset:I

.field private final s:[B

.field final synthetic this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

.field private twist:Z


# direct methods
.method public constructor <init>(Lorg/bouncycastle/crypto/engines/RomulusEngine;)V
    .registers 3

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x10

    new-array v0, p1, [B

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_s:[B

    const/4 v0, 0x7

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_CNT:[B

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->s:[B

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->twist:Z

    return-void
.end method


# virtual methods
.method ad_encryption([BI[B[BI[B)I
    .registers 23

    move-object/from16 v0, p0

    move/from16 v1, p5

    move-object/from16 v8, p6

    const/16 v2, 0x10

    new-array v4, v2, [B

    new-array v2, v2, [B

    const/16 v3, 0x10

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v5

    sub-int/2addr v1, v5

    iget-object v9, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    move-object/from16 v10, p1

    move/from16 v11, p2

    move-object v12, v2

    move v13, v3

    move v14, v5

    invoke-virtual/range {v9 .. v14}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->pad([BI[BII)V

    move-object/from16 v6, p3

    invoke-static {v3, v2, v6}, Lorg/bouncycastle/util/Bytes;->xorTo(I[B[B)V

    add-int v2, p2, v5

    iput v2, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->offset:I

    iget-object v5, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-virtual {v5, v8}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    if-eqz v1, :cond_57

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v5

    sub-int v15, v1, v5

    iget-object v9, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    move-object/from16 v10, p1

    move v11, v2

    move-object v12, v4

    move v13, v3

    move v14, v5

    invoke-virtual/range {v9 .. v14}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->pad([BI[BII)V

    add-int/2addr v2, v5

    iput v2, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->offset:I

    iget-object v1, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    const/4 v5, 0x0

    const/16 v7, 0x2c

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v6, p6

    invoke-virtual/range {v1 .. v7}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    iget-object v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-virtual {v0, v8}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    move v1, v15

    :cond_57
    return v1
.end method

.method public processBufferAAD([BI)V
    .registers 12

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->twist:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->MAC_SIZE:I

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_s:[B

    invoke-static {v0, p1, p2, v1}, Lorg/bouncycastle/util/Bytes;->xorTo(I[BI[B)V

    goto :goto_1f

    :cond_e
    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_s:[B

    invoke-static {v2}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v4

    iget-object v7, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_CNT:[B

    const/16 v8, 0x28

    move-object v5, p1

    move v6, p2

    invoke-virtual/range {v2 .. v8}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    :goto_1f
    iget-boolean p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->twist:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->twist:Z

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_CNT:[B

    invoke-virtual {p1, p0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    return-void
.end method

.method public processBufferDecrypt([BI[BI)V
    .registers 5

    return-void
.end method

.method public processBufferEncrypt([BI[BI)V
    .registers 5

    return-void
.end method

.method public processFinalAAD()V
    .registers 12

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->aadOperator:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperator;

    invoke-interface {v0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperator;->getLen()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_13

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_CNT:[B

    invoke-virtual {v0, v2}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    goto :goto_6a

    :cond_13
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    if-eqz v0, :cond_6a

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v2, v2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v3, v3, Lorg/bouncycastle/crypto/engines/RomulusEngine;->BlockSize:I

    add-int/lit8 v3, v3, -0x1

    invoke-static {v0, v2, v3, v1}, Lorg/bouncycastle/util/Arrays;->fill([BIIB)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v2, v2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->BlockSize:I

    add-int/lit8 v2, v2, -0x1

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v3, v3, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    and-int/lit8 v3, v3, 0xf

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->twist:Z

    if-eqz v0, :cond_4f

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->BlockSize:I

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v2, v2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_s:[B

    invoke-static {v0, v2, v3}, Lorg/bouncycastle/util/Bytes;->xorTo(I[B[B)V

    goto :goto_63

    :cond_4f
    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v5, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_s:[B

    invoke-static {v4}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v6

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v7, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    iget-object v9, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_CNT:[B

    const/16 v10, 0x28

    const/4 v8, 0x0

    invoke-virtual/range {v4 .. v10}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    :goto_63
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_CNT:[B

    invoke-virtual {v0, v2}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    :cond_6a
    :goto_6a
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iput v1, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->dataOperator:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperator;

    invoke-interface {v0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperator;->getLen()I

    move-result v0

    iput v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_bufPos:I

    return-void
.end method

.method public processFinalBlock([BI)V
    .registers 28

    move-object/from16 v7, p0

    iget-object v0, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->aadOperator:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperator;

    invoke-interface {v0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperator;->getLen()I

    move-result v0

    iget-object v1, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->dataOperator:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperator;

    invoke-interface {v1}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperator;->getLen()I

    move-result v1

    iget-object v2, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-boolean v2, v2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->forEncryption:Z

    const/4 v8, 0x0

    if-eqz v2, :cond_1b

    move v2, v8

    goto :goto_1f

    :cond_1b
    iget-object v2, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v2, v2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->MAC_SIZE:I

    :goto_1f
    sub-int v9, v1, v2

    iget-object v1, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->dataOperator:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperator;

    check-cast v1, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$StreamDataOperator;

    invoke-virtual {v1}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$StreamDataOperator;->getBytes()[B

    move-result-object v6

    and-int/lit8 v1, v0, 0x1f

    const/16 v5, 0x10

    if-nez v1, :cond_36

    if-eqz v0, :cond_36

    const/16 v0, 0x38

    goto :goto_3a

    :cond_36
    if-ge v1, v5, :cond_3c

    const/16 v0, 0x32

    :goto_3a
    int-to-byte v0, v0

    goto :goto_43

    :cond_3c
    if-eq v1, v5, :cond_41

    const/16 v0, 0x3a

    goto :goto_3a

    :cond_41
    const/16 v0, 0x30

    :goto_43
    and-int/lit8 v1, v9, 0x1f

    if-nez v1, :cond_4c

    if-eqz v9, :cond_4c

    xor-int/lit8 v0, v0, 0x4

    goto :goto_50

    :cond_4c
    if-ge v1, v5, :cond_52

    xor-int/lit8 v0, v0, 0x1

    :goto_50
    int-to-byte v0, v0

    goto :goto_57

    :cond_52
    if-eq v1, v5, :cond_57

    xor-int/lit8 v0, v0, 0x5

    goto :goto_50

    :cond_57
    :goto_57
    move/from16 v17, v0

    iget-object v0, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-boolean v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->forEncryption:Z

    const/4 v12, 0x0

    if-eqz v0, :cond_ee

    and-int/lit8 v0, v17, 0x8

    if-nez v0, :cond_9a

    new-array v0, v5, [B

    invoke-static {v9, v5}, Ljava/lang/Math;->min(II)I

    move-result v1

    sub-int v2, v9, v1

    iget-object v10, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    const/16 v14, 0x10

    move-object v11, v6

    move-object v13, v0

    move v15, v1

    invoke-virtual/range {v10 .. v15}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->pad([BI[BII)V

    iget-object v3, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v4, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_s:[B

    invoke-static {v3}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v20

    iget-object v10, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_CNT:[B

    const/16 v24, 0x2c

    const/16 v22, 0x0

    move-object/from16 v18, v3

    move-object/from16 v19, v4

    move-object/from16 v21, v0

    move-object/from16 v23, v10

    invoke-virtual/range {v18 .. v24}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    iget-object v0, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v3, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_CNT:[B

    invoke-virtual {v0, v3}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    move/from16 v18, v2

    move v2, v1

    goto :goto_a6

    :cond_9a
    if-nez v9, :cond_a3

    iget-object v0, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v1, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_CNT:[B

    invoke-virtual {v0, v1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    :cond_a3
    move/from16 v18, v9

    move v2, v12

    :goto_a6
    if-lez v18, :cond_c5

    iput v2, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->offset:I

    iget-object v3, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_s:[B

    iget-object v0, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v4

    iget-object v10, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_CNT:[B

    move-object/from16 v0, p0

    move-object v1, v6

    move v15, v5

    move/from16 v5, v18

    move-object v14, v6

    move-object v6, v10

    invoke-virtual/range {v0 .. v6}, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->ad_encryption([BI[B[BI[B)I

    move-result v18

    iget v2, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->offset:I

    move-object v6, v14

    move v5, v15

    goto :goto_a6

    :cond_c5
    move v15, v5

    move-object v14, v6

    iget-object v10, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v11, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_s:[B

    invoke-static {v10}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v12

    iget-object v0, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v13

    const/4 v0, 0x0

    iget-object v1, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_CNT:[B

    move v14, v0

    move v0, v15

    move-object v15, v1

    move/from16 v16, v17

    invoke-virtual/range {v10 .. v16}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    iget-object v1, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v3, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_s:[B

    iget-object v4, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->mac:[B

    invoke-virtual {v1, v3, v4, v8}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->g8A([B[BI)V

    sub-int v12, v2, v9

    move/from16 v1, v18

    goto :goto_fb

    :cond_ee
    move v0, v5

    iget-object v1, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->mac:[B

    iget-object v2, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v2, v2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->MAC_SIZE:I

    invoke-static {v6, v9, v1, v8, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move v1, v9

    :goto_fb
    iget-object v2, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v2}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v3

    invoke-static {v2, v3}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$500(Lorg/bouncycastle/crypto/engines/RomulusEngine;[B)V

    iget-object v2, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v2, v2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->mac:[B

    iget-object v3, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->s:[B

    invoke-static {v2, v8, v3, v8, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    if-lez v9, :cond_179

    iget-object v2, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v3, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->s:[B

    invoke-static {v2}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v20

    iget-object v4, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v4}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v21

    iget-object v4, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v4}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v23

    const/16 v24, 0x24

    const/16 v22, 0x0

    move-object/from16 v18, v2

    move-object/from16 v19, v3

    invoke-virtual/range {v18 .. v24}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    move/from16 v3, p2

    move v2, v12

    :goto_131
    if-le v9, v0, :cond_16b

    add-int/lit8 v9, v9, -0x10

    iget-object v10, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v15, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->s:[B

    const/16 v16, 0x10

    move-object v11, v6

    move v12, v2

    move-object/from16 v13, p1

    move v14, v3

    invoke-virtual/range {v10 .. v16}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->rho([BI[BI[BI)V

    add-int/lit8 v3, v3, 0x10

    add-int/lit8 v2, v2, 0x10

    iget-object v4, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v4}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    iget-object v10, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v11, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->s:[B

    invoke-static {v10}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v12

    iget-object v4, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v4}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v13

    iget-object v4, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v4}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v15

    const/16 v16, 0x24

    const/4 v14, 0x0

    invoke-virtual/range {v10 .. v16}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    goto :goto_131

    :cond_16b
    iget-object v10, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v15, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->s:[B

    move-object v11, v6

    move v12, v2

    move-object/from16 v13, p1

    move v14, v3

    move/from16 v16, v9

    invoke-virtual/range {v10 .. v16}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->rho([BI[BI[BI)V

    :cond_179
    iget-object v2, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-boolean v2, v2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->forEncryption:Z

    if-nez v2, :cond_218

    and-int/lit8 v2, v17, 0x8

    if-nez v2, :cond_1b2

    new-array v2, v0, [B

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    sub-int/2addr v1, v0

    iget-object v10, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    const/16 v14, 0x10

    move-object/from16 v11, p1

    move/from16 v12, p2

    move-object v13, v2

    move v15, v0

    invoke-virtual/range {v10 .. v15}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->pad([BI[BII)V

    iget-object v10, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v11, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_s:[B

    invoke-static {v10}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v12

    iget-object v15, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_CNT:[B

    const/16 v16, 0x2c

    const/4 v14, 0x0

    invoke-virtual/range {v10 .. v16}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    iget-object v2, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v3, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_CNT:[B

    invoke-virtual {v2, v3}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    add-int v0, p2, v0

    move v2, v0

    goto :goto_1bd

    :cond_1b2
    if-nez v9, :cond_1bb

    iget-object v0, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v2, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_CNT:[B

    invoke-virtual {v0, v2}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    :cond_1bb
    move/from16 v2, p2

    :goto_1bd
    move v5, v1

    :goto_1be
    if-lez v5, :cond_1da

    iput v2, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->offset:I

    iget-object v3, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_s:[B

    iget-object v0, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v4

    iget-object v9, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_CNT:[B

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v15, v6

    move-object v6, v9

    invoke-virtual/range {v0 .. v6}, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->ad_encryption([BI[B[BI[B)I

    move-result v5

    iget v2, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->offset:I

    move-object v6, v15

    goto :goto_1be

    :cond_1da
    move-object v15, v6

    iget-object v10, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v11, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_s:[B

    invoke-static {v10}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v12

    iget-object v0, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v13

    const/4 v14, 0x0

    iget-object v0, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_CNT:[B

    move-object v1, v15

    move-object v15, v0

    move/from16 v16, v17

    invoke-virtual/range {v10 .. v16}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    iget-object v0, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v2, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_s:[B

    iget-object v3, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->mac:[B

    invoke-virtual {v0, v2, v3, v8}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->g8A([B[BI)V

    iget-object v0, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->dataOperator:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperator;

    invoke-interface {v0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperator;->getLen()I

    move-result v0

    iget-object v2, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v2, v2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->MAC_SIZE:I

    sub-int/2addr v0, v2

    iget-object v2, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v2, v2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_buf:[B

    iget-object v3, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v3, v3, Lorg/bouncycastle/crypto/engines/RomulusEngine;->MAC_SIZE:I

    invoke-static {v1, v0, v2, v8, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, v7, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iput v8, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_bufPos:I

    :cond_218
    return-void
.end method

.method public reset()V
    .registers 3

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->s:[B

    invoke-static {v0}, Lorg/bouncycastle/util/Arrays;->clear([B)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_s:[B

    invoke-static {v0}, Lorg/bouncycastle/util/Arrays;->clear([B)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->mac_CNT:[B

    invoke-static {v0, v1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$500(Lorg/bouncycastle/crypto/engines/RomulusEngine;[B)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v1

    invoke-static {v0, v1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$500(Lorg/bouncycastle/crypto/engines/RomulusEngine;[B)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusM;->twist:Z

    return-void
.end method

###### Class org.bouncycastle.crypto.engines.RomulusEngine.RomulusN (org.bouncycastle.crypto.engines.RomulusEngine$RomulusN)
.class Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/engines/RomulusEngine$Instance;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/RomulusEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RomulusN"
.end annotation


# instance fields
.field private final s:[B

.field final synthetic this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

.field twist:Z


# direct methods
.method public constructor <init>(Lorg/bouncycastle/crypto/engines/RomulusEngine;)V
    .registers 2

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x10

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->s:[B

    return-void
.end method


# virtual methods
.method public processBufferAAD([BI)V
    .registers 12

    iget-boolean v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->twist:Z

    if-eqz v0, :cond_c

    const/16 v0, 0x10

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->s:[B

    invoke-static {v0, p1, p2, v1}, Lorg/bouncycastle/util/Bytes;->xorTo(I[BI[B)V

    goto :goto_21

    :cond_c
    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->s:[B

    invoke-static {v2}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v4

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v7

    const/16 v8, 0x8

    move-object v5, p1

    move v6, p2

    invoke-virtual/range {v2 .. v8}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    :goto_21
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    iget-boolean p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->twist:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->twist:Z

    return-void
.end method

.method public processBufferDecrypt([BI[BI)V
    .registers 12

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->s:[B

    invoke-virtual {v0, v1, p3, p4}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->g8A([B[BI)V

    const/4 v0, 0x0

    :goto_8
    const/16 v1, 0x10

    if-ge v0, v1, :cond_23

    add-int v1, v0, p4

    aget-byte v2, p3, v1

    add-int v3, v0, p2

    aget-byte v3, p1, v3

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, p3, v1

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->s:[B

    aget-byte v3, v1, v0

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_23
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->s:[B

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v2

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v3

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {p0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v5

    const/4 v6, 0x4

    const/4 v4, 0x0

    invoke-virtual/range {v0 .. v6}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    return-void
.end method

.method public processBufferEncrypt([BI[BI)V
    .registers 12

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->s:[B

    invoke-virtual {v0, v1, p3, p4}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->g8A([B[BI)V

    const/4 v0, 0x0

    :goto_8
    const/16 v1, 0x10

    if-ge v0, v1, :cond_25

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->s:[B

    aget-byte v2, v1, v0

    add-int v3, v0, p2

    aget-byte v4, p1, v3

    xor-int/2addr v2, v4

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    add-int v1, v0, p4

    aget-byte v2, p3, v1

    aget-byte v3, p1, v3

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, p3, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_25
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->s:[B

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v2

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v3

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {p0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v5

    const/4 v6, 0x4

    const/4 v4, 0x0

    invoke-virtual/range {v0 .. v6}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    return-void
.end method

.method public processFinalAAD()V
    .registers 16

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    if-eqz v0, :cond_46

    const/16 v0, 0x10

    new-array v7, v0, [B

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v6

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v2, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    const/4 v3, 0x0

    const/16 v5, 0x10

    move-object v4, v7

    invoke-virtual/range {v1 .. v6}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->pad([BI[BII)V

    iget-boolean v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->twist:Z

    if-eqz v1, :cond_27

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->s:[B

    invoke-static {v0, v7, v1}, Lorg/bouncycastle/util/Bytes;->xorTo(I[B[B)V

    goto :goto_3d

    :cond_27
    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->s:[B

    invoke-static {v1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v3

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v6

    const/16 v0, 0x8

    const/4 v5, 0x0

    move-object v4, v7

    move v7, v0

    invoke-virtual/range {v1 .. v7}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    :goto_3d
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    :cond_46
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->aadOperator:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperator;

    invoke-interface {v0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperator;->getLen()I

    move-result v0

    if-nez v0, :cond_74

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->s:[B

    invoke-static {v2}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v4

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v5

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v7

    const/16 v8, 0x1a

    const/4 v6, 0x0

    invoke-virtual/range {v2 .. v8}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    goto :goto_b1

    :cond_74
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    and-int/lit8 v0, v0, 0xf

    if-eqz v0, :cond_97

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->s:[B

    invoke-static {v1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v3

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v4

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v6

    const/16 v7, 0x1a

    const/4 v5, 0x0

    invoke-virtual/range {v1 .. v7}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    goto :goto_b1

    :cond_97
    iget-object v8, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v9, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->s:[B

    invoke-static {v8}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v10

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v11

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v13

    const/16 v14, 0x18

    const/4 v12, 0x0

    invoke-virtual/range {v8 .. v14}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    :goto_b1
    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {p0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v0

    invoke-static {p0, v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$500(Lorg/bouncycastle/crypto/engines/RomulusEngine;[B)V

    return-void
.end method

.method public processFinalBlock([BI)V
    .registers 13

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->dataOperator:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperator;

    invoke-interface {v0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperator;->getLen()I

    move-result v0

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-boolean v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->forEncryption:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_11

    move v1, v2

    goto :goto_15

    :cond_11
    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->MAC_SIZE:I

    :goto_15
    sub-int/2addr v0, v1

    if-nez v0, :cond_3c

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->s:[B

    invoke-static {v3}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v5

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v6

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v8

    const/16 v9, 0x15

    const/4 v7, 0x0

    invoke-virtual/range {v3 .. v9}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    goto :goto_85

    :cond_3c
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_bufPos:I

    if-eqz v0, :cond_85

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_bufPos:I

    const/16 v1, 0x10

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v9

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v4, v3, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_buf:[B

    const/4 v5, 0x0

    iget-object v8, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->s:[B

    move-object v6, p1

    move v7, p2

    invoke-virtual/range {v3 .. v9}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->rho([BI[BI[BI)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->s:[B

    invoke-static {v3}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v5

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v6

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v8

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget p1, p1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_bufPos:I

    if-ne p1, v1, :cond_7e

    const/16 p1, 0x14

    goto :goto_80

    :cond_7e
    const/16 p1, 0x15

    :goto_80
    move v9, p1

    const/4 v7, 0x0

    invoke-virtual/range {v3 .. v9}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    :cond_85
    :goto_85
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->s:[B

    iget-object p2, p1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->mac:[B

    invoke-virtual {p1, p0, p2, v2}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->g8A([B[BI)V

    return-void
.end method

.method public reset()V
    .registers 3

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->s:[B

    invoke-static {v0}, Lorg/bouncycastle/util/Arrays;->clear([B)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v1

    invoke-static {v0, v1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$500(Lorg/bouncycastle/crypto/engines/RomulusEngine;[B)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusN;->twist:Z

    return-void
.end method

###### Class org.bouncycastle.crypto.engines.RomulusEngine.RomulusParameters (org.bouncycastle.crypto.engines.RomulusEngine$RomulusParameters)
.class public Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/RomulusEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RomulusParameters"
.end annotation


# static fields
.field public static final ROMULUS_M:I = 0x0

.field public static final ROMULUS_N:I = 0x1

.field public static final ROMULUS_T:I = 0x2

.field public static final RomulusM:Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;

.field public static final RomulusN:Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;

.field public static final RomulusT:Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;


# instance fields
.field private final ord:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;-><init>(I)V

    sput-object v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;->RomulusM:Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;

    new-instance v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;-><init>(I)V

    sput-object v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;->RomulusN:Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;

    new-instance v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;-><init>(I)V

    sput-object v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;->RomulusT:Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;

    return-void
.end method

.method constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;->ord:I

    return-void
.end method

.method static synthetic access$000(Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;)I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusParameters;->ord:I

    return p0
.end method

###### Class org.bouncycastle.crypto.engines.RomulusEngine.RomulusT (org.bouncycastle.crypto.engines.RomulusEngine$RomulusT)
.class Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/engines/RomulusEngine$Instance;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/engines/RomulusEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RomulusT"
.end annotation


# instance fields
.field CNT_Z:[B

.field LR:[B

.field S:[B

.field T:[B

.field Z:[B

.field private final g:[B

.field private final h:[B

.field final synthetic this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;


# direct methods
.method private constructor <init>(Lorg/bouncycastle/crypto/engines/RomulusEngine;)V
    .registers 3

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x10

    new-array v0, p1, [B

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->h:[B

    new-array v0, p1, [B

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->g:[B

    new-array v0, p1, [B

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->Z:[B

    const/4 v0, 0x7

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->CNT_Z:[B

    const/16 v0, 0x20

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->LR:[B

    new-array v0, p1, [B

    iput-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->T:[B

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->S:[B

    return-void
.end method

.method synthetic constructor <init>(Lorg/bouncycastle/crypto/engines/RomulusEngine;Lorg/bouncycastle/crypto/engines/RomulusEngine$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;-><init>(Lorg/bouncycastle/crypto/engines/RomulusEngine;)V

    return-void
.end method

.method private processAfterAbsorbCiphertext()V
    .registers 5

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->BlockSize:I

    if-ne v0, v1, :cond_1b

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->h:[B

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->g:[B

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v2, v2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->hirose_128_128_256([B[B[BI)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iput v3, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    goto :goto_21

    :cond_1b
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v1, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->BlockSize:I

    iput v1, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    :goto_21
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->CNT_Z:[B

    invoke-virtual {v0, p0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    return-void
.end method

.method private processBuffer([BI[BI)V
    .registers 23

    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v1

    iget-object v2, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->S:[B

    const/4 v3, 0x0

    const/16 v4, 0x10

    invoke-static {v1, v3, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v5, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v6, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->S:[B

    iget-object v7, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->Z:[B

    iget-object v8, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->T:[B

    invoke-static {v5}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v10

    const/16 v11, 0x40

    const/4 v9, 0x0

    invoke-virtual/range {v5 .. v11}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    const/16 v12, 0x10

    iget-object v13, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->S:[B

    move-object/from16 v14, p1

    move/from16 v15, p2

    move-object/from16 v16, p3

    move/from16 v17, p4

    invoke-static/range {v12 .. v17}, Lorg/bouncycastle/util/Bytes;->xor(I[B[BI[BI)V

    iget-object v1, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v1

    iget-object v2, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->S:[B

    invoke-static {v1, v3, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v5, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v6, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->S:[B

    iget-object v7, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->Z:[B

    iget-object v8, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->T:[B

    invoke-static {v5}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v10

    const/16 v11, 0x41

    invoke-virtual/range {v5 .. v11}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    iget-object v1, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->S:[B

    iget-object v2, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->Z:[B

    invoke-static {v1, v3, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    return-void
.end method


# virtual methods
.method public processBufferAAD([BI)V
    .registers 4

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->h:[B

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->g:[B

    invoke-static {v0, p0, p1, p2}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->hirose_128_128_256([B[B[BI)V

    return-void
.end method

.method public processBufferDecrypt([BI[BI)V
    .registers 6

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->processBuffer([BI[BI)V

    iget-object p3, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object p3, p3, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    iget-object p4, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget p4, p4, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->BlockSize:I

    invoke-static {p1, p2, p3, p4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->processAfterAbsorbCiphertext()V

    return-void
.end method

.method public processBufferEncrypt([BI[BI)V
    .registers 6

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->processBuffer([BI[BI)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object p1, p1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget p2, p2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->BlockSize:I

    invoke-static {p3, p4, p1, p2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->processAfterAbsorbCiphertext()V

    return-void
.end method

.method public processFinalAAD()V
    .registers 5

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v2, v2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->AADBufferSize:I

    add-int/lit8 v2, v2, -0x1

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lorg/bouncycastle/util/Arrays;->fill([BIIB)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    const/16 v1, 0x10

    if-lt v0, v1, :cond_3d

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->AADBufferSize:I

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v2, v2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    and-int/lit8 v2, v2, 0xf

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->h:[B

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->g:[B

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v2, v2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    invoke-static {v0, v1, v2, v3}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->hirose_128_128_256([B[B[BI)V

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iput v3, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    goto :goto_66

    :cond_3d
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    if-ltz v0, :cond_66

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->aadOperator:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperator;

    invoke-interface {v0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperator;->getLen()I

    move-result v0

    if-eqz v0, :cond_66

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->BlockSize:I

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v2, v2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    and-int/lit8 v2, v2, 0xf

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->BlockSize:I

    iput v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    :cond_66
    :goto_66
    return-void
.end method

.method public processFinalBlock([BI)V
    .registers 15

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->dataOperator:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperator;

    invoke-interface {v0}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$DataOperator;->getLen()I

    move-result v0

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-boolean v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->forEncryption:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_11

    move v1, v2

    goto :goto_15

    :cond_11
    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->MAC_SIZE:I

    :goto_15
    sub-int/2addr v0, v1

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_bufPos:I

    const/16 v3, 0x10

    if-eqz v1, :cond_db

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_bufPos:I

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v1

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->S:[B

    invoke-static {v1, v2, v4, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v5, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->S:[B

    iget-object v7, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->Z:[B

    iget-object v8, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->T:[B

    invoke-static {v5}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v10

    const/16 v11, 0x40

    const/4 v9, 0x0

    invoke-virtual/range {v5 .. v11}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_buf:[B

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->S:[B

    invoke-static {v0, v1, v4, p1, p2}, Lorg/bouncycastle/util/Bytes;->xor(I[B[B[BI)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v0

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->S:[B

    invoke-static {v0, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-boolean v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->forEncryption:Z

    if-eqz v0, :cond_67

    goto :goto_6c

    :cond_67
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object p1, p1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_buf:[B

    move p2, v2

    :goto_6c
    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v4, v4, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_bufPos:I

    invoke-static {p1, p2, v0, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object p1, p1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget p2, p2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_bufPos:I

    add-int/2addr p2, v0

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->AADBufferSize:I

    add-int/lit8 v0, v0, -0x1

    invoke-static {p1, p2, v0, v2}, Lorg/bouncycastle/util/Arrays;->fill([BIIB)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object p1, p1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget p2, p2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->BlockSize:I

    add-int/2addr p2, v0

    add-int/lit8 p2, p2, -0x1

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_bufPos:I

    and-int/lit8 v0, v0, 0xf

    int-to-byte v0, v0

    aput-byte v0, p1, p2

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget p1, p1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    if-nez p1, :cond_c6

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object p1

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object p2, p2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->BlockSize:I

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->BlockSize:I

    invoke-static {p1, v2, p2, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move p1, v2

    goto :goto_c7

    :cond_c6
    move p1, v3

    :goto_c7
    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->h:[B

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->g:[B

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    invoke-static {p2, v0, v1, v2}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->hirose_128_128_256([B[B[BI)V

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->CNT_Z:[B

    invoke-virtual {p2, v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->lfsr_gf56([B)V

    goto/16 :goto_14f

    :cond_db
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget p1, p1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    if-eqz p1, :cond_11f

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    if-lez v0, :cond_f3

    iget-object p1, p1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget p2, p2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->BlockSize:I

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->AADBufferSize:I

    invoke-static {p1, p2, v0, v2}, Lorg/bouncycastle/util/Arrays;->fill([BIIB)V

    goto :goto_112

    :cond_f3
    iget-object p1, p1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->aadOperator:Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperator;

    invoke-interface {p1}, Lorg/bouncycastle/crypto/engines/AEADBaseEngine$AADOperator;->getLen()I

    move-result p1

    if-eqz p1, :cond_112

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object p1

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object p2, p2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    invoke-static {p1, v2, p2, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iput v2, p1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aadPos:I

    move p1, v2

    goto :goto_113

    :cond_112
    :goto_112
    move p1, v3

    :goto_113
    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->h:[B

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->g:[B

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    invoke-static {p2, v0, v1, v2}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->hirose_128_128_256([B[B[BI)V

    goto :goto_14f

    :cond_11f
    if-lez v0, :cond_14e

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object p1, p1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget p2, p2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->BlockSize:I

    invoke-static {p1, v2, p2, v2}, Lorg/bouncycastle/util/Arrays;->fill([BIIB)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object p1

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object p2, p2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->BlockSize:I

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->BlockSize:I

    invoke-static {p1, v2, p2, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->h:[B

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->g:[B

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    invoke-static {p1, p2, v0, v2}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->hirose_128_128_256([B[B[BI)V

    move p1, v2

    goto :goto_14f

    :cond_14e
    move p1, v3

    :goto_14f
    const/16 p2, 0x1f

    const/4 v0, 0x7

    if-ne p1, v3, :cond_17e

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object p1

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    invoke-static {p1, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {p1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object p1

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    invoke-static {p1, v2, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object p1, p1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    const/16 v0, 0x17

    invoke-static {p1, v0, p2, v2}, Lorg/bouncycastle/util/Arrays;->fill([BIIB)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object p1, p1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    aput-byte v0, p1, p2

    goto :goto_194

    :cond_17e
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->CNT_Z:[B

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v1, v1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    invoke-static {p1, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object p1, p1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    invoke-static {p1, v0, p2, v2}, Lorg/bouncycastle/util/Arrays;->fill([BIIB)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object p1, p1, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    aput-byte v0, p1, p2

    :goto_194
    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->h:[B

    aget-byte p2, p1, v2

    xor-int/lit8 p2, p2, 0x2

    int-to-byte p2, p2

    aput-byte p2, p1, v2

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->g:[B

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v0, v0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->m_aad:[B

    invoke-static {p1, p2, v0, v2}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->hirose_128_128_256([B[B[BI)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->h:[B

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->LR:[B

    invoke-static {p1, v2, p2, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->g:[B

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->LR:[B

    invoke-static {p1, v2, p2, v3, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->CNT_Z:[B

    invoke-static {p1}, Lorg/bouncycastle/util/Arrays;->clear([B)V

    iget-object v3, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->LR:[B

    invoke-static {v3}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v5

    iget-object v6, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->LR:[B

    iget-object v8, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->CNT_Z:[B

    const/16 v9, 0x44

    const/16 v7, 0x10

    invoke-virtual/range {v3 .. v9}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    iget-object p1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->LR:[B

    iget-object p2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object p2, p2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->mac:[B

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine;->MAC_SIZE:I

    invoke-static {p1, v2, p2, v2, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public reset()V
    .registers 12

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->h:[B

    invoke-static {v0}, Lorg/bouncycastle/util/Arrays;->clear([B)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->g:[B

    invoke-static {v0}, Lorg/bouncycastle/util/Arrays;->clear([B)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->LR:[B

    invoke-static {v0}, Lorg/bouncycastle/util/Arrays;->clear([B)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->T:[B

    invoke-static {v0}, Lorg/bouncycastle/util/Arrays;->clear([B)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->S:[B

    invoke-static {v0}, Lorg/bouncycastle/util/Arrays;->clear([B)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->CNT_Z:[B

    invoke-static {v0}, Lorg/bouncycastle/util/Arrays;->clear([B)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$400(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v1

    invoke-static {v0, v1}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$500(Lorg/bouncycastle/crypto/engines/RomulusEngine;[B)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    invoke-static {v0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$300(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v0

    iget-object v1, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->Z:[B

    iget-object v2, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget v2, v2, Lorg/bouncycastle/crypto/engines/RomulusEngine;->IV_SIZE:I

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v4, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object v5, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->Z:[B

    invoke-static {v4}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$200(Lorg/bouncycastle/crypto/engines/RomulusEngine;)[B

    move-result-object v6

    iget-object v7, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->T:[B

    iget-object v9, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->CNT_Z:[B

    const/16 v10, 0x42

    const/4 v8, 0x0

    invoke-virtual/range {v4 .. v10}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->block_cipher([B[B[BI[BB)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->this$0:Lorg/bouncycastle/crypto/engines/RomulusEngine;

    iget-object p0, p0, Lorg/bouncycastle/crypto/engines/RomulusEngine$RomulusT;->CNT_Z:[B

    invoke-static {v0, p0}, Lorg/bouncycastle/crypto/engines/RomulusEngine;->access$500(Lorg/bouncycastle/crypto/engines/RomulusEngine;[B)V

    return-void
.end method
