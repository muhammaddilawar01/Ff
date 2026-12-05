###### Class org.bouncycastle.pqc.crypto.sphincsplus.HarakaS512Digest (org.bouncycastle.pqc.crypto.sphincsplus.HarakaS512Digest)
.class Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaS512Digest;
.super Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaSBase;

# interfaces
.implements Lorg/bouncycastle/crypto/Digest;


# direct methods
.method public constructor <init>(Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaSXof;)V
    .registers 2

    invoke-direct {p0}, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaSBase;-><init>()V

    iget-object p1, p1, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaSXof;->haraka512_rc:[[J

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaS512Digest;->haraka512_rc:[[J

    return-void
.end method


# virtual methods
.method public doFinal([BI)I
    .registers 12

    const/16 v0, 0x40

    new-array v8, v0, [B

    invoke-virtual {p0, v8}, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaS512Digest;->haraka512Perm([B)V

    iget-object v3, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaS512Digest;->buffer:[B

    const/16 v4, 0x8

    const/16 v7, 0x8

    const/16 v2, 0x8

    move-object v1, v8

    move-object v5, p1

    move v6, p2

    invoke-static/range {v1 .. v7}, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaS512Digest;->xor([BI[BI[BII)V

    iget-object v3, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaS512Digest;->buffer:[B

    add-int/lit8 v6, p2, 0x8

    const/16 v7, 0x10

    const/16 v2, 0x18

    const/16 v4, 0x18

    invoke-static/range {v1 .. v7}, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaS512Digest;->xor([BI[BI[BII)V

    iget-object v3, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaS512Digest;->buffer:[B

    add-int/lit8 v6, p2, 0x18

    const/16 v7, 0x8

    const/16 v2, 0x30

    const/16 v4, 0x30

    invoke-static/range {v1 .. v7}, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaS512Digest;->xor([BI[BI[BII)V

    invoke-virtual {p0}, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaS512Digest;->reset()V

    return v0
.end method

.method public getAlgorithmName()Ljava/lang/String;
    .registers 1

    const-string p0, "HarakaS-512"

    return-object p0
.end method

.method public getDigestSize()I
    .registers 1

    const/16 p0, 0x20

    return p0
.end method

.method public reset()V
    .registers 1

    invoke-super {p0}, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaSBase;->reset()V

    return-void
.end method

.method public update(B)V
    .registers 5

    iget v0, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaS512Digest;->off:I

    const/16 v1, 0x3f

    if-gt v0, v1, :cond_11

    iget-object v0, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaS512Digest;->buffer:[B

    iget v1, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaS512Digest;->off:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaS512Digest;->off:I

    aput-byte p1, v0, v1

    return-void

    :cond_11
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "total input cannot be more than 64 bytes"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public update([BII)V
    .registers 6

    iget v0, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaS512Digest;->off:I

    rsub-int/lit8 v1, p3, 0x40

    if-gt v0, v1, :cond_13

    iget-object v0, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaS512Digest;->buffer:[B

    iget v1, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaS512Digest;->off:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaS512Digest;->off:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/HarakaS512Digest;->off:I

    return-void

    :cond_13
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "total input cannot be more than 64 bytes"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
