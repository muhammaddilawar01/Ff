###### Class org.bouncycastle.pqc.legacy.math.linearalgebra.Vector (org.bouncycastle.pqc.legacy.math.linearalgebra.Vector)
.class public abstract Lorg/bouncycastle/pqc/legacy/math/linearalgebra/Vector;
.super Ljava/lang/Object;


# instance fields
.field protected length:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract add(Lorg/bouncycastle/pqc/legacy/math/linearalgebra/Vector;)Lorg/bouncycastle/pqc/legacy/math/linearalgebra/Vector;
.end method

.method public abstract equals(Ljava/lang/Object;)Z
.end method

.method public abstract getEncoded()[B
.end method

.method public final getLength()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/pqc/legacy/math/linearalgebra/Vector;->length:I

    return p0
.end method

.method public abstract hashCode()I
.end method

.method public abstract isZero()Z
.end method

.method public abstract multiply(Lorg/bouncycastle/pqc/legacy/math/linearalgebra/Permutation;)Lorg/bouncycastle/pqc/legacy/math/linearalgebra/Vector;
.end method

.method public abstract toString()Ljava/lang/String;
.end method
