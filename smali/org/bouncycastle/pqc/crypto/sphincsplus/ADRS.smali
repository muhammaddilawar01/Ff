###### Class org.bouncycastle.pqc.crypto.sphincsplus.ADRS (org.bouncycastle.pqc.crypto.sphincsplus.ADRS)
.class Lorg/bouncycastle/pqc/crypto/sphincsplus/ADRS;
.super Ljava/lang/Object;


# static fields
.field static final FORS_PK:I = 0x4

.field static final FORS_PRF:I = 0x6

.field static final FORS_TREE:I = 0x3

.field static final OFFSET_CHAIN_ADDR:I = 0x18

.field static final OFFSET_HASH_ADDR:I = 0x1c

.field static final OFFSET_KP_ADDR:I = 0x14

.field static final OFFSET_LAYER:I = 0x0

.field static final OFFSET_TREE:I = 0x4

.field static final OFFSET_TREE_HGT:I = 0x18

.field static final OFFSET_TREE_INDEX:I = 0x1c

.field static final OFFSET_TYPE:I = 0x10

.field static final TREE:I = 0x2

.field static final WOTS_HASH:I = 0x0

.field static final WOTS_PK:I = 0x1

.field static final WOTS_PRF:I = 0x5


# instance fields
.field final value:[B


# direct methods
.method constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x20

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/ADRS;->value:[B

    return-void
.end method

.method constructor <init>(Lorg/bouncycastle/pqc/crypto/sphincsplus/ADRS;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x20

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/ADRS;->value:[B

    iget-object p0, p1, Lorg/bouncycastle/pqc/crypto/sphincsplus/ADRS;->value:[B

    const/4 p1, 0x0

    array-length v1, p0

    invoke-static {p0, p1, v0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method


# virtual methods
.method public changeType(I)V
    .registers 3

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/ADRS;->value:[B

    const/16 v0, 0x10

    invoke-static {p1, p0, v0}, Lorg/bouncycastle/util/Pack;->intToBigEndian(I[BI)V

    return-void
.end method

.method public getKeyPairAddress()I
    .registers 2

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/ADRS;->value:[B

    const/16 v0, 0x14

    invoke-static {p0, v0}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result p0

    return p0
.end method

.method public getLayerAddress()I
    .registers 2

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/ADRS;->value:[B

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result p0

    return p0
.end method

.method public getTreeAddress()J
    .registers 3

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/ADRS;->value:[B

    const/16 v0, 0x8

    invoke-static {p0, v0}, Lorg/bouncycastle/util/Pack;->bigEndianToLong([BI)J

    move-result-wide v0

    return-wide v0
.end method

.method public getTreeIndex()I
    .registers 2

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/ADRS;->value:[B

    const/16 v0, 0x1c

    invoke-static {p0, v0}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result p0

    return p0
.end method

.method public setChainAddress(I)V
    .registers 3

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/ADRS;->value:[B

    const/16 v0, 0x18

    invoke-static {p1, p0, v0}, Lorg/bouncycastle/util/Pack;->intToBigEndian(I[BI)V

    return-void
.end method

.method public setHashAddress(I)V
    .registers 3

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/ADRS;->value:[B

    const/16 v0, 0x1c

    invoke-static {p1, p0, v0}, Lorg/bouncycastle/util/Pack;->intToBigEndian(I[BI)V

    return-void
.end method

.method public setKeyPairAddress(I)V
    .registers 3

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/ADRS;->value:[B

    const/16 v0, 0x14

    invoke-static {p1, p0, v0}, Lorg/bouncycastle/util/Pack;->intToBigEndian(I[BI)V

    return-void
.end method

.method public setLayerAddress(I)V
    .registers 3

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/ADRS;->value:[B

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Lorg/bouncycastle/util/Pack;->intToBigEndian(I[BI)V

    return-void
.end method

.method public setTreeAddress(J)V
    .registers 4

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/ADRS;->value:[B

    const/16 v0, 0x8

    invoke-static {p1, p2, p0, v0}, Lorg/bouncycastle/util/Pack;->longToBigEndian(J[BI)V

    return-void
.end method

.method public setTreeHeight(I)V
    .registers 3

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/ADRS;->value:[B

    const/16 v0, 0x18

    invoke-static {p1, p0, v0}, Lorg/bouncycastle/util/Pack;->intToBigEndian(I[BI)V

    return-void
.end method

.method public setTreeIndex(I)V
    .registers 3

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/ADRS;->value:[B

    const/16 v0, 0x1c

    invoke-static {p1, p0, v0}, Lorg/bouncycastle/util/Pack;->intToBigEndian(I[BI)V

    return-void
.end method

.method public setTypeAndClear(I)V
    .registers 4

    iget-object v0, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/ADRS;->value:[B

    const/16 v1, 0x10

    invoke-static {p1, v0, v1}, Lorg/bouncycastle/util/Pack;->intToBigEndian(I[BI)V

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/sphincsplus/ADRS;->value:[B

    array-length p1, p0

    const/4 v0, 0x0

    const/16 v1, 0x14

    invoke-static {p0, v1, p1, v0}, Lorg/bouncycastle/util/Arrays;->fill([BIIB)V

    return-void
.end method
