###### Class org.bouncycastle.pqc.crypto.mldsa.PolyVecK (org.bouncycastle.pqc.crypto.mldsa.PolyVecK)
.class Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;
.super Ljava/lang/Object;


# instance fields
.field private final vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;


# direct methods
.method constructor <init>(Lorg/bouncycastle/pqc/crypto/mldsa/MLDSAEngine;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/crypto/mldsa/MLDSAEngine;->getDilithiumK()I

    move-result v0

    new-array v1, v0, [Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    iput-object v1, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    const/4 v1, 0x0

    :goto_c
    if-ge v1, v0, :cond_1a

    iget-object v2, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    new-instance v3, Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    invoke-direct {v3, p1}, Lorg/bouncycastle/pqc/crypto/mldsa/Poly;-><init>(Lorg/bouncycastle/pqc/crypto/mldsa/MLDSAEngine;)V

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_1a
    return-void
.end method


# virtual methods
.method public addPolyVecK(Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;)V
    .registers 5

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    array-length v1, v1

    if-ge v0, v1, :cond_14

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v1

    invoke-virtual {p1, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/bouncycastle/pqc/crypto/mldsa/Poly;->addPoly(Lorg/bouncycastle/pqc/crypto/mldsa/Poly;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_14
    return-void
.end method

.method public checkNorm(I)Z
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    iget-object v2, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    array-length v2, v2

    if-ge v1, v2, :cond_16

    invoke-virtual {p0, v1}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v2

    invoke-virtual {v2, p1}, Lorg/bouncycastle/pqc/crypto/mldsa/Poly;->checkNorm(I)Z

    move-result v2

    if-eqz v2, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_16
    return v0
.end method

.method public conditionalAddQ()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    array-length v1, v1

    if-ge v0, v1, :cond_10

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v1

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/mldsa/Poly;->conditionalAddQ()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_10
    return-void
.end method

.method public decompose(Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;)V
    .registers 5

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    array-length v1, v1

    if-ge v0, v1, :cond_14

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v1

    invoke-virtual {p1, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/bouncycastle/pqc/crypto/mldsa/Poly;->decompose(Lorg/bouncycastle/pqc/crypto/mldsa/Poly;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_14
    return-void
.end method

.method getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;
    .registers 2

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    aget-object p0, p0, p1

    return-object p0
.end method

.method public invNttToMont()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    array-length v1, v1

    if-ge v0, v1, :cond_10

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v1

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/mldsa/Poly;->invNttToMont()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_10
    return-void
.end method

.method public makeHint(Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;)I
    .registers 8

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    iget-object v2, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    array-length v2, v2

    if-ge v0, v2, :cond_1b

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v2

    invoke-virtual {p1, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v3

    invoke-virtual {p2, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/bouncycastle/pqc/crypto/mldsa/Poly;->polyMakeHint(Lorg/bouncycastle/pqc/crypto/mldsa/Poly;Lorg/bouncycastle/pqc/crypto/mldsa/Poly;)I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_1b
    return v1
.end method

.method public packW1(Lorg/bouncycastle/pqc/crypto/mldsa/MLDSAEngine;[BI)V
    .registers 7

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    array-length v1, v1

    if-ge v0, v1, :cond_16

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v1

    invoke-virtual {p1}, Lorg/bouncycastle/pqc/crypto/mldsa/MLDSAEngine;->getDilithiumPolyW1PackedBytes()I

    move-result v2

    mul-int/2addr v2, v0

    add-int/2addr v2, p3

    invoke-virtual {v1, p2, v2}, Lorg/bouncycastle/pqc/crypto/mldsa/Poly;->packW1([BI)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_16
    return-void
.end method

.method public pointwisePolyMontgomery(Lorg/bouncycastle/pqc/crypto/mldsa/Poly;Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;)V
    .registers 6

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    array-length v1, v1

    if-ge v0, v1, :cond_14

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v1

    invoke-virtual {p2, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Lorg/bouncycastle/pqc/crypto/mldsa/Poly;->pointwiseMontgomery(Lorg/bouncycastle/pqc/crypto/mldsa/Poly;Lorg/bouncycastle/pqc/crypto/mldsa/Poly;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_14
    return-void
.end method

.method public polyVecNtt()V
    .registers 4

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    array-length v2, v1

    if-ge v0, v2, :cond_e

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/mldsa/Poly;->polyNtt()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_e
    return-void
.end method

.method public power2Round(Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;)V
    .registers 5

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    array-length v1, v1

    if-ge v0, v1, :cond_14

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v1

    invoke-virtual {p1, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/bouncycastle/pqc/crypto/mldsa/Poly;->power2Round(Lorg/bouncycastle/pqc/crypto/mldsa/Poly;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_14
    return-void
.end method

.method public reduce()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    array-length v1, v1

    if-ge v0, v1, :cond_10

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v1

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/mldsa/Poly;->reduce()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_10
    return-void
.end method

.method setVectorIndex(ILorg/bouncycastle/pqc/crypto/mldsa/Poly;)V
    .registers 3

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    aput-object p2, p0, p1

    return-void
.end method

.method public shiftLeft()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    array-length v1, v1

    if-ge v0, v1, :cond_10

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v1

    invoke-virtual {v1}, Lorg/bouncycastle/pqc/crypto/mldsa/Poly;->shiftLeft()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_10
    return-void
.end method

.method public subtract(Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;)V
    .registers 5

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    array-length v1, v1

    if-ge v0, v1, :cond_14

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v1

    invoke-virtual {p1, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/bouncycastle/pqc/crypto/mldsa/Poly;->subtract(Lorg/bouncycastle/pqc/crypto/mldsa/Poly;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_14
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    const-string v0, "["

    const/4 v1, 0x0

    :goto_3
    iget-object v2, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    array-length v2, v2

    if-ge v1, v2, :cond_43

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v0

    invoke-virtual {v0}, Lorg/bouncycastle/pqc/crypto/mldsa/Poly;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    if-ne v1, v2, :cond_2f

    goto :goto_40

    :cond_2f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_40
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_43
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public uniformEta([BS)V
    .registers 6

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    array-length v2, v1

    if-ge v0, v2, :cond_12

    aget-object v1, v1, v0

    add-int/lit8 v2, p2, 0x1

    int-to-short v2, v2

    invoke-virtual {v1, p1, p2}, Lorg/bouncycastle/pqc/crypto/mldsa/Poly;->uniformEta([BS)V

    add-int/lit8 v0, v0, 0x1

    move p2, v2

    goto :goto_1

    :cond_12
    return-void
.end method

.method public useHint(Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;)V
    .registers 7

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->vec:[Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    array-length v1, v1

    if-ge v0, v1, :cond_18

    invoke-virtual {p0, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v1

    invoke-virtual {p1, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v2

    invoke-virtual {p2, v0}, Lorg/bouncycastle/pqc/crypto/mldsa/PolyVecK;->getVectorIndex(I)Lorg/bouncycastle/pqc/crypto/mldsa/Poly;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/bouncycastle/pqc/crypto/mldsa/Poly;->polyUseHint(Lorg/bouncycastle/pqc/crypto/mldsa/Poly;Lorg/bouncycastle/pqc/crypto/mldsa/Poly;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_18
    return-void
.end method
