###### Class org.bouncycastle.util.Bytes (org.bouncycastle.util.Bytes)
.class public Lorg/bouncycastle/util/Bytes;
.super Ljava/lang/Object;


# static fields
.field public static final BYTES:I = 0x1

.field public static final SIZE:I = 0x8


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static xor(I[BI[BI[BI)V
    .registers 11

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p0, :cond_14

    add-int v1, p6, v0

    add-int v2, p2, v0

    aget-byte v2, p1, v2

    add-int v3, p4, v0

    aget-byte v3, p3, v3

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, p5, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_14
    return-void
.end method

.method public static xor(I[BI[B[BI)V
    .registers 10

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p0, :cond_14

    add-int/lit8 v1, p5, 0x1

    add-int/lit8 v2, p2, 0x1

    aget-byte p2, p1, p2

    aget-byte v3, p3, v0

    xor-int/2addr p2, v3

    int-to-byte p2, p2

    aput-byte p2, p4, p5

    add-int/lit8 v0, v0, 0x1

    move p5, v1

    move p2, v2

    goto :goto_1

    :cond_14
    return-void
.end method

.method public static xor(I[B[BI[BI)V
    .registers 10

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p0, :cond_14

    add-int/lit8 v1, p5, 0x1

    aget-byte v2, p1, v0

    add-int/lit8 v3, p3, 0x1

    aget-byte p3, p2, p3

    xor-int/2addr p3, v2

    int-to-byte p3, p3

    aput-byte p3, p4, p5

    add-int/lit8 v0, v0, 0x1

    move p5, v1

    move p3, v3

    goto :goto_1

    :cond_14
    return-void
.end method

.method public static xor(I[B[B[B)V
    .registers 7

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p0, :cond_e

    aget-byte v1, p1, v0

    aget-byte v2, p2, v0

    xor-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, p3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_e
    return-void
.end method

.method public static xor(I[B[B[BI)V
    .registers 9

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p0, :cond_11

    add-int/lit8 v1, p4, 0x1

    aget-byte v2, p1, v0

    aget-byte v3, p2, v0

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, p3, p4

    add-int/lit8 v0, v0, 0x1

    move p4, v1

    goto :goto_1

    :cond_11
    return-void
.end method

.method public static xorTo(I[BI[B)V
    .registers 7

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p0, :cond_11

    aget-byte v1, p3, v0

    add-int/lit8 v2, p2, 0x1

    aget-byte p2, p1, p2

    xor-int/2addr p2, v1

    int-to-byte p2, p2

    aput-byte p2, p3, v0

    add-int/lit8 v0, v0, 0x1

    move p2, v2

    goto :goto_1

    :cond_11
    return-void
.end method

.method public static xorTo(I[BI[BI)V
    .registers 9

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p0, :cond_12

    add-int v1, p4, v0

    aget-byte v2, p3, v1

    add-int v3, p2, v0

    aget-byte v3, p1, v3

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, p3, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_12
    return-void
.end method

.method public static xorTo(I[B[B)V
    .registers 6

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p0, :cond_e

    aget-byte v1, p2, v0

    aget-byte v2, p1, v0

    xor-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_e
    return-void
.end method
