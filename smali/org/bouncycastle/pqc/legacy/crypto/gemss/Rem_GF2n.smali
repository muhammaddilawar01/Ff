###### Class org.bouncycastle.pqc.legacy.crypto.gemss.Rem_GF2n (org.bouncycastle.pqc.legacy.crypto.gemss.Rem_GF2n)
.class abstract Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;,
        Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;,
        Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;,
        Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;,
        Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;,
        Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;,
        Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;,
        Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;
    }
.end annotation


# instance fields
.field protected ki:I

.field protected ki64:I

.field protected mask:J


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract rem_gf2n([JI[J)V
.end method

.method public abstract rem_gf2n_xor([JI[J)V
.end method

###### Class org.bouncycastle.pqc.legacy.crypto.gemss.Rem_GF2n.REM192_SPECIALIZED_TRINOMIAL_GF2X (org.bouncycastle.pqc.legacy.crypto.gemss.Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X)
.class public Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;
.super Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "REM192_SPECIALIZED_TRINOMIAL_GF2X"
.end annotation


# instance fields
.field private final k3:I

.field private final k364:I

.field private final ki_k3:I


# direct methods
.method constructor <init>(IIIIJ)V
    .registers 7

    invoke-direct {p0}, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;-><init>()V

    iput p1, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->k3:I

    iput p2, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    iput p3, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    iput p4, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->k364:I

    iput-wide p5, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->mask:J

    sub-int/2addr p2, p1

    iput p2, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->ki_k3:I

    return-void
.end method


# virtual methods
.method public rem_gf2n([JI[J)V
    .registers 19

    move-object v0, p0

    const/4 v1, 0x2

    aget-wide v2, p3, v1

    iget v4, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v2, v4

    const/4 v4, 0x3

    aget-wide v5, p3, v4

    iget v7, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v5, v7

    xor-long/2addr v2, v5

    aget-wide v4, p3, v4

    iget v6, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v4, v6

    const/4 v6, 0x4

    aget-wide v7, p3, v6

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v7, v9

    xor-long/2addr v4, v7

    aget-wide v6, p3, v6

    iget v8, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v6, v8

    const/4 v8, 0x5

    aget-wide v8, p3, v8

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v8, v10

    xor-long/2addr v6, v8

    add-int/lit8 v8, p2, 0x1

    const/4 v9, 0x1

    aget-wide v9, p3, v9

    xor-long/2addr v9, v4

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->k364:I

    ushr-long v12, v2, v11

    xor-long/2addr v9, v12

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->k3:I

    shl-long v13, v4, v12

    xor-long/2addr v9, v13

    aput-wide v9, p1, v8

    add-int/lit8 v8, p2, 0x2

    aget-wide v9, p3, v1

    xor-long/2addr v9, v6

    ushr-long/2addr v4, v11

    xor-long/2addr v4, v9

    shl-long v9, v6, v12

    xor-long/2addr v4, v9

    iget-wide v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->mask:J

    and-long/2addr v4, v9

    aput-wide v4, p1, v8

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->ki_k3:I

    ushr-long v4, v6, v1

    xor-long v1, v2, v4

    const/4 v3, 0x0

    aget-wide v3, p3, v3

    xor-long/2addr v3, v1

    iget v0, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->k3:I

    shl-long v0, v1, v0

    xor-long/2addr v0, v3

    aput-wide v0, p1, p2

    return-void
.end method

.method public rem_gf2n_xor([JI[J)V
    .registers 21

    move-object/from16 v0, p0

    const/4 v1, 0x2

    aget-wide v2, p3, v1

    iget v4, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v2, v4

    const/4 v4, 0x3

    aget-wide v5, p3, v4

    iget v7, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v5, v7

    xor-long/2addr v2, v5

    aget-wide v4, p3, v4

    iget v6, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v4, v6

    const/4 v6, 0x4

    aget-wide v7, p3, v6

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v7, v9

    xor-long/2addr v4, v7

    aget-wide v6, p3, v6

    iget v8, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v6, v8

    const/4 v8, 0x5

    aget-wide v8, p3, v8

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v8, v10

    xor-long/2addr v6, v8

    add-int/lit8 v8, p2, 0x1

    aget-wide v9, p1, v8

    const/4 v11, 0x1

    aget-wide v11, p3, v11

    xor-long/2addr v11, v4

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->k364:I

    ushr-long v14, v2, v13

    xor-long/2addr v11, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->k3:I

    shl-long v15, v4, v14

    xor-long/2addr v11, v15

    xor-long/2addr v9, v11

    aput-wide v9, p1, v8

    add-int/lit8 v8, p2, 0x2

    aget-wide v9, p1, v8

    aget-wide v11, p3, v1

    xor-long/2addr v11, v6

    ushr-long/2addr v4, v13

    xor-long/2addr v4, v11

    shl-long v11, v6, v14

    xor-long/2addr v4, v11

    iget-wide v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->mask:J

    and-long/2addr v4, v11

    xor-long/2addr v4, v9

    aput-wide v4, p1, v8

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->ki_k3:I

    ushr-long v4, v6, v1

    xor-long v1, v2, v4

    aget-wide v3, p1, p2

    const/4 v5, 0x0

    aget-wide v5, p3, v5

    xor-long/2addr v5, v1

    iget v0, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM192_SPECIALIZED_TRINOMIAL_GF2X;->k3:I

    shl-long v0, v1, v0

    xor-long/2addr v0, v5

    xor-long/2addr v0, v3

    aput-wide v0, p1, p2

    return-void
.end method

###### Class org.bouncycastle.pqc.legacy.crypto.gemss.Rem_GF2n.REM288_SPECIALIZED_TRINOMIAL_GF2X (org.bouncycastle.pqc.legacy.crypto.gemss.Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X)
.class public Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;
.super Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "REM288_SPECIALIZED_TRINOMIAL_GF2X"
.end annotation


# instance fields
.field private final k3:I

.field private final k364:I

.field private final k364ki:I

.field private final k3_ki:I


# direct methods
.method public constructor <init>(IIIIJ)V
    .registers 7

    invoke-direct {p0}, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;-><init>()V

    iput p1, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k3:I

    iput p2, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    iput p3, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    iput p4, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k364:I

    iput-wide p5, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->mask:J

    add-int/2addr p4, p2

    iput p4, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k364ki:I

    sub-int/2addr p1, p2

    iput p1, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k3_ki:I

    return-void
.end method


# virtual methods
.method public rem_gf2n([JI[J)V
    .registers 16

    const/4 v0, 0x5

    aget-wide v1, p3, v0

    iget v3, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v1, v3

    const/4 v3, 0x6

    aget-wide v4, p3, v3

    iget v6, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v4, v6

    xor-long/2addr v1, v4

    aget-wide v3, p3, v3

    iget v5, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v3, v5

    const/4 v5, 0x7

    aget-wide v6, p3, v5

    iget v8, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v6, v8

    xor-long/2addr v3, v6

    add-int/lit8 v6, p2, 0x2

    const/4 v7, 0x2

    aget-wide v7, p3, v7

    xor-long/2addr v7, v3

    iget v9, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k364:I

    ushr-long v9, v1, v9

    xor-long/2addr v7, v9

    iget v9, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k3:I

    shl-long v9, v3, v9

    xor-long/2addr v7, v9

    aput-wide v7, p1, v6

    aget-wide v5, p3, v5

    iget v7, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v5, v7

    const/16 v7, 0x8

    aget-wide v8, p3, v7

    iget v10, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v8, v10

    xor-long/2addr v5, v8

    add-int/lit8 v8, p2, 0x3

    const/4 v9, 0x3

    aget-wide v9, p3, v9

    xor-long/2addr v9, v5

    iget v11, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k364:I

    ushr-long/2addr v3, v11

    xor-long/2addr v3, v9

    iget v9, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k3:I

    shl-long v9, v5, v9

    xor-long/2addr v3, v9

    aput-wide v3, p1, v8

    aget-wide v3, p3, v7

    iget v7, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v3, v7

    const/4 v7, 0x4

    aget-wide v8, p3, v7

    iget v10, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v8, v10

    aget-wide v10, p3, v0

    iget v0, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v10, v0

    xor-long/2addr v8, v10

    iget v0, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k364ki:I

    ushr-long v10, v5, v0

    xor-long/2addr v8, v10

    iget v0, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k3_ki:I

    shl-long v10, v3, v0

    xor-long/2addr v8, v10

    add-int/lit8 v0, p2, 0x4

    aget-wide v10, p3, v7

    xor-long/2addr v10, v3

    iget v7, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k364:I

    ushr-long/2addr v5, v7

    xor-long/2addr v5, v10

    iget v7, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k3:I

    shl-long/2addr v3, v7

    xor-long/2addr v3, v5

    iget-wide v5, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->mask:J

    and-long/2addr v3, v5

    aput-wide v3, p1, v0

    const/4 v0, 0x0

    aget-wide v3, p3, v0

    xor-long/2addr v3, v8

    iget v0, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k3:I

    shl-long v5, v8, v0

    xor-long/2addr v3, v5

    aput-wide v3, p1, p2

    const/4 v3, 0x1

    add-int/2addr p2, v3

    aget-wide v3, p3, v3

    xor-long/2addr v3, v1

    shl-long v0, v1, v0

    xor-long/2addr v0, v3

    iget p0, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k364:I

    ushr-long v2, v8, p0

    xor-long/2addr v0, v2

    aput-wide v0, p1, p2

    return-void
.end method

.method public rem_gf2n_xor([JI[J)V
    .registers 20

    move-object/from16 v0, p0

    const/4 v1, 0x5

    aget-wide v2, p3, v1

    iget v4, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v2, v4

    const/4 v4, 0x6

    aget-wide v5, p3, v4

    iget v7, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v5, v7

    xor-long/2addr v2, v5

    aget-wide v4, p3, v4

    iget v6, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v4, v6

    const/4 v6, 0x7

    aget-wide v7, p3, v6

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v7, v9

    xor-long/2addr v4, v7

    add-int/lit8 v7, p2, 0x2

    aget-wide v8, p1, v7

    const/4 v10, 0x2

    aget-wide v10, p3, v10

    xor-long/2addr v10, v4

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k364:I

    ushr-long v12, v2, v12

    xor-long/2addr v10, v12

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k3:I

    shl-long v12, v4, v12

    xor-long/2addr v10, v12

    xor-long/2addr v8, v10

    aput-wide v8, p1, v7

    aget-wide v6, p3, v6

    iget v8, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v6, v8

    const/16 v8, 0x8

    aget-wide v9, p3, v8

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v9, v11

    xor-long/2addr v6, v9

    add-int/lit8 v9, p2, 0x3

    aget-wide v10, p1, v9

    const/4 v12, 0x3

    aget-wide v12, p3, v12

    xor-long/2addr v12, v6

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k364:I

    ushr-long/2addr v4, v14

    xor-long/2addr v4, v12

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k3:I

    shl-long v12, v6, v12

    xor-long/2addr v4, v12

    xor-long/2addr v4, v10

    aput-wide v4, p1, v9

    aget-wide v4, p3, v8

    iget v8, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v4, v8

    add-int/lit8 v8, p2, 0x4

    aget-wide v9, p1, v8

    const/4 v11, 0x4

    aget-wide v12, p3, v11

    xor-long/2addr v12, v4

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k364:I

    ushr-long v14, v6, v14

    xor-long/2addr v12, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k3:I

    shl-long v14, v4, v14

    xor-long/2addr v12, v14

    iget-wide v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->mask:J

    and-long/2addr v12, v14

    xor-long/2addr v9, v12

    aput-wide v9, p1, v8

    aget-wide v8, p3, v11

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v8, v10

    aget-wide v10, p3, v1

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v10, v1

    xor-long/2addr v8, v10

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k364ki:I

    ushr-long/2addr v6, v1

    xor-long/2addr v6, v8

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k3_ki:I

    shl-long/2addr v4, v1

    xor-long/2addr v4, v6

    aget-wide v6, p1, p2

    const/4 v1, 0x0

    aget-wide v8, p3, v1

    xor-long/2addr v8, v4

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k3:I

    shl-long v10, v4, v1

    xor-long/2addr v8, v10

    xor-long/2addr v6, v8

    aput-wide v6, p1, p2

    const/4 v6, 0x1

    add-int/lit8 v7, p2, 0x1

    aget-wide v8, p1, v7

    aget-wide v10, p3, v6

    xor-long/2addr v10, v2

    shl-long v1, v2, v1

    xor-long/2addr v1, v10

    iget v0, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM288_SPECIALIZED_TRINOMIAL_GF2X;->k364:I

    ushr-long v3, v4, v0

    xor-long v0, v1, v3

    xor-long/2addr v0, v8

    aput-wide v0, p1, v7

    return-void
.end method

###### Class org.bouncycastle.pqc.legacy.crypto.gemss.Rem_GF2n.REM384_SPECIALIZED358_TRINOMIAL_GF2X (org.bouncycastle.pqc.legacy.crypto.gemss.Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X)
.class public Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;
.super Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "REM384_SPECIALIZED358_TRINOMIAL_GF2X"
.end annotation


# instance fields
.field private final k3:I

.field private final k364:I

.field private final k364ki:I

.field private final k3_ki:I


# direct methods
.method public constructor <init>(IIIIJ)V
    .registers 7

    invoke-direct {p0}, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;-><init>()V

    iput p1, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k3:I

    iput p2, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki:I

    iput p3, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki64:I

    iput p4, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k364:I

    iput-wide p5, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->mask:J

    add-int/2addr p4, p2

    iput p4, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k364ki:I

    sub-int/2addr p1, p2

    iput p1, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k3_ki:I

    return-void
.end method


# virtual methods
.method public rem_gf2n([JI[J)V
    .registers 16

    const/4 v0, 0x6

    aget-wide v1, p3, v0

    iget v3, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v1, v3

    const/4 v3, 0x7

    aget-wide v4, p3, v3

    iget v6, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v4, v6

    xor-long/2addr v1, v4

    aget-wide v3, p3, v3

    iget v5, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v3, v5

    const/16 v5, 0x8

    aget-wide v6, p3, v5

    iget v8, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v6, v8

    xor-long/2addr v3, v6

    add-int/lit8 v6, p2, 0x2

    const/4 v7, 0x2

    aget-wide v7, p3, v7

    xor-long/2addr v7, v3

    iget v9, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k364:I

    ushr-long v9, v1, v9

    xor-long/2addr v7, v9

    iget v9, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k3:I

    shl-long v9, v3, v9

    xor-long/2addr v7, v9

    aput-wide v7, p1, v6

    aget-wide v5, p3, v5

    iget v7, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v5, v7

    const/16 v7, 0x9

    aget-wide v8, p3, v7

    iget v10, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v8, v10

    xor-long/2addr v5, v8

    add-int/lit8 v8, p2, 0x3

    const/4 v9, 0x3

    aget-wide v9, p3, v9

    xor-long/2addr v9, v5

    iget v11, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k364:I

    ushr-long/2addr v3, v11

    xor-long/2addr v3, v9

    iget v9, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k3:I

    shl-long v9, v5, v9

    xor-long/2addr v3, v9

    aput-wide v3, p1, v8

    aget-wide v3, p3, v7

    iget v7, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v3, v7

    const/16 v7, 0xa

    aget-wide v8, p3, v7

    iget v10, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v8, v10

    xor-long/2addr v3, v8

    add-int/lit8 v8, p2, 0x4

    const/4 v9, 0x4

    aget-wide v9, p3, v9

    xor-long/2addr v9, v3

    iget v11, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k364:I

    ushr-long/2addr v5, v11

    xor-long/2addr v5, v9

    iget v9, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k3:I

    shl-long v9, v3, v9

    xor-long/2addr v5, v9

    aput-wide v5, p1, v8

    aget-wide v5, p3, v7

    iget v7, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v5, v7

    const/16 v7, 0xb

    aget-wide v7, p3, v7

    iget v9, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v7, v9

    xor-long/2addr v5, v7

    const/4 v7, 0x5

    aget-wide v8, p3, v7

    iget v10, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v8, v10

    aget-wide v10, p3, v0

    iget v0, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v10, v0

    xor-long/2addr v8, v10

    iget v0, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k364ki:I

    ushr-long v10, v3, v0

    xor-long/2addr v8, v10

    iget v0, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k3_ki:I

    shl-long v10, v5, v0

    xor-long/2addr v8, v10

    add-int/lit8 v0, p2, 0x5

    aget-wide v10, p3, v7

    xor-long/2addr v5, v10

    iget v7, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k364:I

    ushr-long/2addr v3, v7

    xor-long/2addr v3, v5

    iget-wide v5, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->mask:J

    and-long/2addr v3, v5

    aput-wide v3, p1, v0

    const/4 v0, 0x0

    aget-wide v3, p3, v0

    xor-long/2addr v3, v8

    iget v0, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k3:I

    shl-long v5, v8, v0

    xor-long/2addr v3, v5

    aput-wide v3, p1, p2

    const/4 v3, 0x1

    add-int/2addr p2, v3

    aget-wide v3, p3, v3

    xor-long/2addr v3, v1

    iget p0, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k364:I

    ushr-long v5, v8, p0

    xor-long/2addr v3, v5

    shl-long v0, v1, v0

    xor-long/2addr v0, v3

    aput-wide v0, p1, p2

    return-void
.end method

.method public rem_gf2n_xor([JI[J)V
    .registers 20

    move-object/from16 v0, p0

    const/4 v1, 0x6

    aget-wide v2, p3, v1

    iget v4, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v2, v4

    const/4 v4, 0x7

    aget-wide v5, p3, v4

    iget v7, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v5, v7

    xor-long/2addr v2, v5

    aget-wide v4, p3, v4

    iget v6, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v4, v6

    const/16 v6, 0x8

    aget-wide v7, p3, v6

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v7, v9

    xor-long/2addr v4, v7

    add-int/lit8 v7, p2, 0x2

    aget-wide v8, p1, v7

    const/4 v10, 0x2

    aget-wide v10, p3, v10

    xor-long/2addr v10, v4

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k364:I

    ushr-long v12, v2, v12

    xor-long/2addr v10, v12

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k3:I

    shl-long v12, v4, v12

    xor-long/2addr v10, v12

    xor-long/2addr v8, v10

    aput-wide v8, p1, v7

    aget-wide v6, p3, v6

    iget v8, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v6, v8

    const/16 v8, 0x9

    aget-wide v9, p3, v8

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v9, v11

    xor-long/2addr v6, v9

    add-int/lit8 v9, p2, 0x3

    aget-wide v10, p1, v9

    const/4 v12, 0x3

    aget-wide v12, p3, v12

    xor-long/2addr v12, v6

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k364:I

    ushr-long/2addr v4, v14

    xor-long/2addr v4, v12

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k3:I

    shl-long v12, v6, v12

    xor-long/2addr v4, v12

    xor-long/2addr v4, v10

    aput-wide v4, p1, v9

    aget-wide v4, p3, v8

    iget v8, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v4, v8

    const/16 v8, 0xa

    aget-wide v9, p3, v8

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v9, v11

    xor-long/2addr v4, v9

    add-int/lit8 v9, p2, 0x4

    aget-wide v10, p1, v9

    const/4 v12, 0x4

    aget-wide v12, p3, v12

    xor-long/2addr v12, v4

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k364:I

    ushr-long/2addr v6, v14

    xor-long/2addr v6, v12

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k3:I

    shl-long v12, v4, v12

    xor-long/2addr v6, v12

    xor-long/2addr v6, v10

    aput-wide v6, p1, v9

    aget-wide v6, p3, v8

    iget v8, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v6, v8

    const/16 v8, 0xb

    aget-wide v8, p3, v8

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v8, v10

    xor-long/2addr v6, v8

    add-int/lit8 v8, p2, 0x5

    aget-wide v9, p1, v8

    const/4 v11, 0x5

    aget-wide v12, p3, v11

    xor-long/2addr v12, v6

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k364:I

    ushr-long v14, v4, v14

    xor-long/2addr v12, v14

    iget-wide v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->mask:J

    and-long/2addr v12, v14

    xor-long/2addr v9, v12

    aput-wide v9, p1, v8

    aget-wide v8, p3, v11

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v8, v10

    aget-wide v10, p3, v1

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v10, v1

    xor-long/2addr v8, v10

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k364ki:I

    ushr-long/2addr v4, v1

    xor-long/2addr v4, v8

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k3_ki:I

    shl-long/2addr v6, v1

    xor-long/2addr v4, v6

    aget-wide v6, p1, p2

    const/4 v1, 0x0

    aget-wide v8, p3, v1

    xor-long/2addr v8, v4

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k3:I

    shl-long v10, v4, v1

    xor-long/2addr v8, v10

    xor-long/2addr v6, v8

    aput-wide v6, p1, p2

    const/4 v6, 0x1

    add-int/lit8 v7, p2, 0x1

    aget-wide v8, p1, v7

    aget-wide v10, p3, v6

    xor-long/2addr v10, v2

    iget v0, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED358_TRINOMIAL_GF2X;->k364:I

    ushr-long/2addr v4, v0

    xor-long/2addr v4, v10

    shl-long v0, v2, v1

    xor-long/2addr v0, v4

    xor-long/2addr v0, v8

    aput-wide v0, p1, v7

    return-void
.end method

###### Class org.bouncycastle.pqc.legacy.crypto.gemss.Rem_GF2n.REM384_SPECIALIZED_TRINOMIAL_GF2X (org.bouncycastle.pqc.legacy.crypto.gemss.Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X)
.class public Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;
.super Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "REM384_SPECIALIZED_TRINOMIAL_GF2X"
.end annotation


# instance fields
.field private final k3:I

.field private final k364:I

.field private final k364ki:I

.field private final k3_ki:I


# direct methods
.method public constructor <init>(IIIIJ)V
    .registers 7

    invoke-direct {p0}, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;-><init>()V

    iput p1, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->k3:I

    iput p2, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    iput p3, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    iput p4, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->k364:I

    iput-wide p5, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->mask:J

    add-int/2addr p4, p2

    iput p4, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->k364ki:I

    sub-int/2addr p1, p2

    iput p1, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->k3_ki:I

    return-void
.end method


# virtual methods
.method public rem_gf2n([JI[J)V
    .registers 24

    move-object/from16 v0, p0

    const/4 v1, 0x7

    aget-wide v2, p3, v1

    iget v4, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v2, v4

    const/16 v4, 0x8

    aget-wide v5, p3, v4

    iget v7, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v5, v7

    xor-long/2addr v2, v5

    aget-wide v4, p3, v4

    iget v6, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v4, v6

    const/16 v6, 0x9

    aget-wide v7, p3, v6

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v7, v9

    xor-long/2addr v4, v7

    aget-wide v6, p3, v6

    iget v8, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v6, v8

    const/16 v8, 0xa

    aget-wide v9, p3, v8

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v9, v11

    xor-long/2addr v6, v9

    aget-wide v8, p3, v8

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v8, v10

    const/16 v10, 0xb

    aget-wide v10, p3, v10

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v10, v12

    xor-long/2addr v8, v10

    const/4 v10, 0x5

    aget-wide v11, p3, v10

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v11, v13

    const/4 v13, 0x6

    aget-wide v14, p3, v13

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v14, v10

    xor-long v10, v11, v14

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->k364ki:I

    ushr-long v14, v4, v12

    xor-long/2addr v10, v14

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->k3_ki:I

    shl-long v14, v6, v12

    xor-long/2addr v10, v14

    aget-wide v12, p3, v13

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v12, v14

    aget-wide v14, p3, v1

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v14, v1

    xor-long/2addr v12, v14

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->k364ki:I

    ushr-long v14, v6, v1

    xor-long/2addr v12, v14

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->k3_ki:I

    shl-long v14, v8, v1

    xor-long/2addr v12, v14

    const/4 v1, 0x0

    aget-wide v14, p3, v1

    xor-long/2addr v14, v10

    aput-wide v14, p1, p2

    add-int/lit8 v1, p2, 0x1

    const/4 v14, 0x1

    aget-wide v14, p3, v14

    xor-long/2addr v14, v12

    move-wide/from16 v16, v8

    iget v8, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->k3:I

    shl-long v18, v10, v8

    xor-long v14, v14, v18

    aput-wide v14, p1, v1

    add-int/lit8 v1, p2, 0x2

    const/4 v9, 0x2

    aget-wide v14, p3, v9

    xor-long/2addr v14, v2

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->k364:I

    ushr-long/2addr v10, v9

    xor-long/2addr v10, v14

    shl-long v14, v12, v8

    xor-long/2addr v10, v14

    aput-wide v10, p1, v1

    add-int/lit8 v1, p2, 0x3

    const/4 v10, 0x3

    aget-wide v10, p3, v10

    xor-long/2addr v10, v4

    ushr-long/2addr v12, v9

    xor-long/2addr v10, v12

    shl-long v12, v2, v8

    xor-long/2addr v10, v12

    aput-wide v10, p1, v1

    add-int/lit8 v1, p2, 0x4

    const/4 v10, 0x4

    aget-wide v10, p3, v10

    xor-long/2addr v6, v10

    ushr-long/2addr v2, v9

    xor-long/2addr v2, v6

    shl-long v6, v4, v8

    xor-long/2addr v2, v6

    aput-wide v2, p1, v1

    const/4 v1, 0x5

    add-int/lit8 v2, p2, 0x5

    aget-wide v6, p3, v1

    xor-long v6, v6, v16

    ushr-long v3, v4, v9

    xor-long/2addr v3, v6

    iget-wide v0, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->mask:J

    and-long/2addr v0, v3

    aput-wide v0, p1, v2

    return-void
.end method

.method public rem_gf2n_xor([JI[J)V
    .registers 26

    move-object/from16 v0, p0

    const/4 v1, 0x7

    aget-wide v2, p3, v1

    iget v4, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v2, v4

    const/16 v4, 0x8

    aget-wide v5, p3, v4

    iget v7, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v5, v7

    xor-long/2addr v2, v5

    aget-wide v4, p3, v4

    iget v6, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v4, v6

    const/16 v6, 0x9

    aget-wide v7, p3, v6

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v7, v9

    xor-long/2addr v4, v7

    aget-wide v6, p3, v6

    iget v8, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v6, v8

    const/16 v8, 0xa

    aget-wide v9, p3, v8

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v9, v11

    xor-long/2addr v6, v9

    aget-wide v8, p3, v8

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v8, v10

    const/16 v10, 0xb

    aget-wide v10, p3, v10

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v10, v12

    xor-long/2addr v8, v10

    const/4 v10, 0x5

    aget-wide v11, p3, v10

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v11, v13

    const/4 v13, 0x6

    aget-wide v14, p3, v13

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v14, v10

    xor-long v10, v11, v14

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->k364ki:I

    ushr-long v14, v4, v12

    xor-long/2addr v10, v14

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->k3_ki:I

    shl-long v14, v6, v12

    xor-long/2addr v10, v14

    aget-wide v12, p3, v13

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v12, v14

    aget-wide v14, p3, v1

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v14, v1

    xor-long/2addr v12, v14

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->k364ki:I

    ushr-long v14, v6, v1

    xor-long/2addr v12, v14

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->k3_ki:I

    shl-long v14, v8, v1

    xor-long/2addr v12, v14

    aget-wide v14, p1, p2

    const/4 v1, 0x0

    aget-wide v16, p3, v1

    xor-long v16, v16, v10

    xor-long v14, v14, v16

    aput-wide v14, p1, p2

    add-int/lit8 v1, p2, 0x1

    aget-wide v14, p1, v1

    const/16 v16, 0x1

    aget-wide v16, p3, v16

    xor-long v16, v16, v12

    move-wide/from16 v18, v8

    iget v8, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->k3:I

    shl-long v20, v10, v8

    xor-long v16, v16, v20

    xor-long v14, v14, v16

    aput-wide v14, p1, v1

    add-int/lit8 v1, p2, 0x2

    aget-wide v14, p1, v1

    const/4 v9, 0x2

    aget-wide v16, p3, v9

    xor-long v16, v16, v2

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->k364:I

    ushr-long/2addr v10, v9

    xor-long v10, v16, v10

    shl-long v16, v12, v8

    xor-long v10, v10, v16

    xor-long/2addr v10, v14

    aput-wide v10, p1, v1

    add-int/lit8 v1, p2, 0x3

    aget-wide v10, p1, v1

    const/4 v14, 0x3

    aget-wide v14, p3, v14

    xor-long/2addr v14, v4

    ushr-long/2addr v12, v9

    xor-long/2addr v12, v14

    shl-long v14, v2, v8

    xor-long/2addr v12, v14

    xor-long/2addr v10, v12

    aput-wide v10, p1, v1

    add-int/lit8 v1, p2, 0x4

    aget-wide v10, p1, v1

    const/4 v12, 0x4

    aget-wide v12, p3, v12

    xor-long/2addr v6, v12

    ushr-long/2addr v2, v9

    xor-long/2addr v2, v6

    shl-long v6, v4, v8

    xor-long/2addr v2, v6

    xor-long/2addr v2, v10

    aput-wide v2, p1, v1

    const/4 v1, 0x5

    add-int/lit8 v2, p2, 0x5

    aget-wide v6, p1, v2

    aget-wide v10, p3, v1

    xor-long v10, v10, v18

    ushr-long v3, v4, v9

    xor-long/2addr v3, v10

    iget-wide v0, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_SPECIALIZED_TRINOMIAL_GF2X;->mask:J

    and-long/2addr v0, v3

    xor-long/2addr v0, v6

    aput-wide v0, p1, v2

    return-void
.end method

###### Class org.bouncycastle.pqc.legacy.crypto.gemss.Rem_GF2n.REM384_TRINOMIAL_GF2X (org.bouncycastle.pqc.legacy.crypto.gemss.Rem_GF2n$REM384_TRINOMIAL_GF2X)
.class public Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;
.super Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "REM384_TRINOMIAL_GF2X"
.end annotation


# instance fields
.field private final k3:I

.field private final k364:I

.field private final ki_k3:I


# direct methods
.method public constructor <init>(IIIIJ)V
    .registers 7

    invoke-direct {p0}, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;-><init>()V

    iput p1, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->k3:I

    iput p2, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki:I

    iput p3, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki64:I

    iput p4, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->k364:I

    iput-wide p5, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->mask:J

    sub-int/2addr p2, p1

    iput p2, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki_k3:I

    return-void
.end method


# virtual methods
.method public rem_gf2n([JI[J)V
    .registers 22

    move-object/from16 v0, p0

    const/4 v1, 0x5

    aget-wide v2, p3, v1

    iget v4, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v2, v4

    const/4 v4, 0x6

    aget-wide v5, p3, v4

    iget v7, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v5, v7

    xor-long/2addr v2, v5

    aget-wide v4, p3, v4

    iget v6, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v4, v6

    const/4 v6, 0x7

    aget-wide v7, p3, v6

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v7, v9

    xor-long/2addr v4, v7

    aget-wide v6, p3, v6

    iget v8, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v6, v8

    const/16 v8, 0x8

    aget-wide v9, p3, v8

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v9, v11

    xor-long/2addr v6, v9

    aget-wide v8, p3, v8

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v8, v10

    const/16 v10, 0x9

    aget-wide v11, p3, v10

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v11, v13

    xor-long/2addr v8, v11

    aget-wide v10, p3, v10

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v10, v12

    const/16 v12, 0xa

    aget-wide v13, p3, v12

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v13, v15

    xor-long/2addr v10, v13

    aget-wide v12, p3, v12

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v12, v14

    const/16 v14, 0xb

    aget-wide v14, p3, v14

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v14, v1

    xor-long/2addr v12, v14

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki_k3:I

    ushr-long v14, v12, v1

    xor-long/2addr v14, v2

    const/4 v1, 0x0

    aget-wide v16, p3, v1

    xor-long v16, v16, v14

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->k3:I

    shl-long/2addr v14, v1

    xor-long v14, v16, v14

    aput-wide v14, p1, p2

    add-int/lit8 v14, p2, 0x1

    const/4 v15, 0x1

    aget-wide v16, p3, v15

    xor-long v16, v16, v4

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->k364:I

    ushr-long/2addr v2, v15

    xor-long v2, v16, v2

    shl-long v16, v4, v1

    xor-long v2, v2, v16

    aput-wide v2, p1, v14

    add-int/lit8 v2, p2, 0x2

    const/4 v3, 0x2

    aget-wide v16, p3, v3

    xor-long v16, v16, v6

    ushr-long v3, v4, v15

    xor-long v3, v16, v3

    shl-long v16, v6, v1

    xor-long v3, v3, v16

    aput-wide v3, p1, v2

    add-int/lit8 v2, p2, 0x3

    const/4 v3, 0x3

    aget-wide v3, p3, v3

    xor-long/2addr v3, v8

    ushr-long v5, v6, v15

    xor-long/2addr v3, v5

    shl-long v5, v8, v1

    xor-long/2addr v3, v5

    aput-wide v3, p1, v2

    add-int/lit8 v2, p2, 0x4

    const/4 v3, 0x4

    aget-wide v3, p3, v3

    xor-long/2addr v3, v10

    ushr-long v5, v8, v15

    xor-long/2addr v3, v5

    shl-long v5, v10, v1

    xor-long/2addr v3, v5

    aput-wide v3, p1, v2

    const/4 v2, 0x5

    add-int/lit8 v3, p2, 0x5

    aget-wide v4, p3, v2

    xor-long/2addr v4, v12

    ushr-long v6, v10, v15

    xor-long/2addr v4, v6

    shl-long v1, v12, v1

    xor-long/2addr v1, v4

    iget-wide v4, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->mask:J

    and-long v0, v1, v4

    aput-wide v0, p1, v3

    return-void
.end method

.method public rem_gf2n_xor([JI[J)V
    .registers 24

    move-object/from16 v0, p0

    const/4 v1, 0x5

    aget-wide v2, p3, v1

    iget v4, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v2, v4

    const/4 v4, 0x6

    aget-wide v5, p3, v4

    iget v7, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v5, v7

    xor-long/2addr v2, v5

    aget-wide v4, p3, v4

    iget v6, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v4, v6

    const/4 v6, 0x7

    aget-wide v7, p3, v6

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v7, v9

    xor-long/2addr v4, v7

    aget-wide v6, p3, v6

    iget v8, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v6, v8

    const/16 v8, 0x8

    aget-wide v9, p3, v8

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v9, v11

    xor-long/2addr v6, v9

    aget-wide v8, p3, v8

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v8, v10

    const/16 v10, 0x9

    aget-wide v11, p3, v10

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v11, v13

    xor-long/2addr v8, v11

    aget-wide v10, p3, v10

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v10, v12

    const/16 v12, 0xa

    aget-wide v13, p3, v12

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v13, v15

    xor-long/2addr v10, v13

    aget-wide v12, p3, v12

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v12, v14

    const/16 v14, 0xb

    aget-wide v14, p3, v14

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v14, v1

    xor-long/2addr v12, v14

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->ki_k3:I

    ushr-long v14, v12, v1

    xor-long/2addr v14, v2

    aget-wide v16, p1, p2

    const/4 v1, 0x0

    aget-wide v18, p3, v1

    xor-long v18, v18, v14

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->k3:I

    shl-long/2addr v14, v1

    xor-long v14, v18, v14

    xor-long v14, v16, v14

    aput-wide v14, p1, p2

    add-int/lit8 v14, p2, 0x1

    aget-wide v16, p1, v14

    const/4 v15, 0x1

    aget-wide v18, p3, v15

    xor-long v18, v18, v4

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->k364:I

    ushr-long/2addr v2, v15

    xor-long v2, v18, v2

    shl-long v18, v4, v1

    xor-long v2, v2, v18

    xor-long v2, v16, v2

    aput-wide v2, p1, v14

    add-int/lit8 v2, p2, 0x2

    aget-wide v16, p1, v2

    const/4 v3, 0x2

    aget-wide v18, p3, v3

    xor-long v18, v18, v6

    ushr-long v3, v4, v15

    xor-long v3, v18, v3

    shl-long v18, v6, v1

    xor-long v3, v3, v18

    xor-long v3, v16, v3

    aput-wide v3, p1, v2

    add-int/lit8 v2, p2, 0x3

    aget-wide v3, p1, v2

    const/4 v5, 0x3

    aget-wide v16, p3, v5

    xor-long v16, v16, v8

    ushr-long v5, v6, v15

    xor-long v5, v16, v5

    shl-long v16, v8, v1

    xor-long v5, v5, v16

    xor-long/2addr v3, v5

    aput-wide v3, p1, v2

    add-int/lit8 v2, p2, 0x4

    aget-wide v3, p1, v2

    const/4 v5, 0x4

    aget-wide v5, p3, v5

    xor-long/2addr v5, v10

    ushr-long v7, v8, v15

    xor-long/2addr v5, v7

    shl-long v7, v10, v1

    xor-long/2addr v5, v7

    xor-long/2addr v3, v5

    aput-wide v3, p1, v2

    const/4 v2, 0x5

    add-int/lit8 v3, p2, 0x5

    aget-wide v4, p1, v3

    aget-wide v6, p3, v2

    xor-long/2addr v6, v12

    ushr-long v8, v10, v15

    xor-long/2addr v6, v8

    shl-long v1, v12, v1

    xor-long/2addr v1, v6

    iget-wide v6, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM384_TRINOMIAL_GF2X;->mask:J

    and-long v0, v1, v6

    xor-long/2addr v0, v4

    aput-wide v0, p1, v3

    return-void
.end method

###### Class org.bouncycastle.pqc.legacy.crypto.gemss.Rem_GF2n.REM402_SPECIALIZED_TRINOMIAL_GF2X (org.bouncycastle.pqc.legacy.crypto.gemss.Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X)
.class public Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;
.super Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "REM402_SPECIALIZED_TRINOMIAL_GF2X"
.end annotation


# instance fields
.field private final k3:I

.field private final k364:I


# direct methods
.method public constructor <init>(IIIIJ)V
    .registers 7

    invoke-direct {p0}, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;-><init>()V

    iput p1, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->k3:I

    iput p2, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    iput p3, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    iput p4, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->k364:I

    iput-wide p5, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->mask:J

    return-void
.end method


# virtual methods
.method public rem_gf2n([JI[J)V
    .registers 27

    move-object/from16 v0, p0

    const/16 v1, 0x9

    aget-wide v2, p3, v1

    iget v4, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v2, v4

    const/16 v4, 0xa

    aget-wide v5, p3, v4

    iget v7, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v5, v7

    xor-long/2addr v2, v5

    aget-wide v4, p3, v4

    iget v6, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v4, v6

    const/16 v6, 0xb

    aget-wide v7, p3, v6

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v7, v9

    xor-long/2addr v4, v7

    aget-wide v6, p3, v6

    iget v8, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v6, v8

    const/16 v8, 0xc

    aget-wide v9, p3, v8

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v9, v11

    xor-long/2addr v6, v9

    aget-wide v8, p3, v8

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v8, v10

    const/16 v10, 0x27

    ushr-long v11, v2, v10

    const/16 v13, 0x19

    shl-long v14, v4, v13

    xor-long/2addr v11, v14

    const/4 v14, 0x6

    aget-wide v15, p3, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long v14, v15, v14

    xor-long/2addr v11, v14

    const/4 v14, 0x7

    aget-wide v15, p3, v14

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v15, v1

    xor-long/2addr v11, v15

    ushr-long v15, v4, v10

    shl-long v18, v6, v13

    xor-long v15, v15, v18

    aget-wide v18, p3, v14

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long v18, v18, v1

    xor-long v14, v15, v18

    const/16 v1, 0x8

    aget-wide v18, p3, v1

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long v18, v18, v1

    xor-long v14, v14, v18

    ushr-long v18, v6, v10

    shl-long v20, v8, v13

    xor-long v18, v18, v20

    const/16 v1, 0x8

    aget-wide v20, p3, v1

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long v20, v20, v1

    xor-long v18, v18, v20

    const/16 v1, 0x9

    aget-wide v20, p3, v1

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long v20, v20, v1

    xor-long v17, v18, v20

    const/4 v1, 0x0

    aget-wide v19, p3, v1

    xor-long v19, v19, v11

    aput-wide v19, p1, p2

    add-int/lit8 v1, p2, 0x1

    const/4 v10, 0x1

    aget-wide v19, p3, v10

    xor-long v19, v19, v14

    aput-wide v19, p1, v1

    add-int/lit8 v1, p2, 0x2

    const/4 v10, 0x2

    aget-wide v19, p3, v10

    xor-long v19, v19, v17

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->k3:I

    shl-long v21, v11, v10

    xor-long v19, v19, v21

    aput-wide v19, p1, v1

    add-int/lit8 v1, p2, 0x3

    const/4 v13, 0x3

    aget-wide v19, p3, v13

    xor-long v19, v19, v2

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->k364:I

    ushr-long/2addr v11, v13

    xor-long v11, v19, v11

    shl-long v19, v14, v10

    xor-long v11, v11, v19

    aput-wide v11, p1, v1

    add-int/lit8 v1, p2, 0x4

    const/4 v11, 0x4

    aget-wide v11, p3, v11

    xor-long/2addr v4, v11

    ushr-long v11, v14, v13

    xor-long/2addr v4, v11

    shl-long v11, v17, v10

    xor-long/2addr v4, v11

    aput-wide v4, p1, v1

    add-int/lit8 v1, p2, 0x5

    const/4 v4, 0x5

    aget-wide v4, p3, v4

    xor-long/2addr v4, v6

    ushr-long v6, v17, v13

    xor-long/2addr v4, v6

    shl-long v6, v2, v10

    xor-long/2addr v4, v6

    aput-wide v4, p1, v1

    const/4 v1, 0x6

    add-int/lit8 v4, p2, 0x6

    aget-wide v5, p3, v1

    xor-long/2addr v5, v8

    ushr-long v1, v2, v13

    xor-long/2addr v1, v5

    iget-wide v5, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->mask:J

    and-long v0, v1, v5

    aput-wide v0, p1, v4

    return-void
.end method

.method public rem_gf2n_xor([JI[J)V
    .registers 29

    move-object/from16 v0, p0

    const/16 v1, 0x9

    aget-wide v2, p3, v1

    iget v4, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v2, v4

    const/16 v4, 0xa

    aget-wide v5, p3, v4

    iget v7, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v5, v7

    xor-long/2addr v2, v5

    aget-wide v4, p3, v4

    iget v6, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v4, v6

    const/16 v6, 0xb

    aget-wide v7, p3, v6

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v7, v9

    xor-long/2addr v4, v7

    aget-wide v6, p3, v6

    iget v8, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v6, v8

    const/16 v8, 0xc

    aget-wide v9, p3, v8

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v9, v11

    xor-long/2addr v6, v9

    aget-wide v8, p3, v8

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long/2addr v8, v10

    const/16 v10, 0x27

    ushr-long v11, v2, v10

    const/16 v13, 0x19

    shl-long v14, v4, v13

    xor-long/2addr v11, v14

    const/4 v14, 0x6

    aget-wide v15, p3, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long v14, v15, v14

    xor-long/2addr v11, v14

    const/4 v14, 0x7

    aget-wide v15, p3, v14

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long/2addr v15, v1

    xor-long/2addr v11, v15

    ushr-long v15, v4, v10

    shl-long v18, v6, v13

    xor-long v15, v15, v18

    aget-wide v18, p3, v14

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long v18, v18, v1

    xor-long v14, v15, v18

    const/16 v1, 0x8

    aget-wide v18, p3, v1

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long v18, v18, v1

    xor-long v14, v14, v18

    ushr-long v18, v6, v10

    shl-long v20, v8, v13

    xor-long v18, v18, v20

    const/16 v1, 0x8

    aget-wide v20, p3, v1

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki:I

    ushr-long v20, v20, v1

    xor-long v18, v18, v20

    const/16 v1, 0x9

    aget-wide v20, p3, v1

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->ki64:I

    shl-long v20, v20, v1

    xor-long v17, v18, v20

    aget-wide v19, p1, p2

    const/4 v1, 0x0

    aget-wide v21, p3, v1

    xor-long v21, v21, v11

    xor-long v19, v19, v21

    aput-wide v19, p1, p2

    add-int/lit8 v1, p2, 0x1

    aget-wide v19, p1, v1

    const/4 v10, 0x1

    aget-wide v21, p3, v10

    xor-long v21, v21, v14

    xor-long v19, v19, v21

    aput-wide v19, p1, v1

    add-int/lit8 v1, p2, 0x2

    aget-wide v19, p1, v1

    const/4 v10, 0x2

    aget-wide v21, p3, v10

    xor-long v21, v21, v17

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->k3:I

    shl-long v23, v11, v10

    xor-long v21, v21, v23

    xor-long v19, v19, v21

    aput-wide v19, p1, v1

    add-int/lit8 v1, p2, 0x3

    aget-wide v19, p1, v1

    const/4 v13, 0x3

    aget-wide v21, p3, v13

    xor-long v21, v21, v2

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->k364:I

    ushr-long/2addr v11, v13

    xor-long v11, v21, v11

    shl-long v21, v14, v10

    xor-long v11, v11, v21

    xor-long v11, v19, v11

    aput-wide v11, p1, v1

    add-int/lit8 v1, p2, 0x4

    aget-wide v11, p1, v1

    const/16 v16, 0x4

    aget-wide v19, p3, v16

    xor-long v4, v19, v4

    ushr-long/2addr v14, v13

    xor-long/2addr v4, v14

    shl-long v14, v17, v10

    xor-long/2addr v4, v14

    xor-long/2addr v4, v11

    aput-wide v4, p1, v1

    add-int/lit8 v1, p2, 0x5

    aget-wide v4, p1, v1

    const/4 v11, 0x5

    aget-wide v11, p3, v11

    xor-long/2addr v6, v11

    ushr-long v11, v17, v13

    xor-long/2addr v6, v11

    shl-long v10, v2, v10

    xor-long/2addr v6, v10

    xor-long/2addr v4, v6

    aput-wide v4, p1, v1

    const/4 v1, 0x6

    add-int/lit8 v4, p2, 0x6

    aget-wide v5, p1, v4

    aget-wide v10, p3, v1

    xor-long v7, v10, v8

    ushr-long v1, v2, v13

    xor-long/2addr v1, v7

    iget-wide v7, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM402_SPECIALIZED_TRINOMIAL_GF2X;->mask:J

    and-long v0, v1, v7

    xor-long/2addr v0, v5

    aput-wide v0, p1, v4

    return-void
.end method

###### Class org.bouncycastle.pqc.legacy.crypto.gemss.Rem_GF2n.REM544_PENTANOMIAL_GF2X (org.bouncycastle.pqc.legacy.crypto.gemss.Rem_GF2n$REM544_PENTANOMIAL_GF2X)
.class public Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;
.super Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "REM544_PENTANOMIAL_GF2X"
.end annotation


# instance fields
.field private final k1:I

.field private final k164:I

.field private final k2:I

.field private final k264:I

.field private final k3:I

.field private final k364:I

.field private final ki_k1:I

.field private final ki_k2:I

.field private final ki_k3:I


# direct methods
.method public constructor <init>(IIIIIIIIJ)V
    .registers 11

    invoke-direct {p0}, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;-><init>()V

    iput p1, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k1:I

    iput p2, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k2:I

    iput p3, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k3:I

    iput p4, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki:I

    iput p5, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki64:I

    iput p6, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k164:I

    iput p7, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k264:I

    iput p8, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k364:I

    iput-wide p9, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->mask:J

    sub-int p3, p4, p3

    iput p3, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki_k3:I

    sub-int p2, p4, p2

    iput p2, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki_k2:I

    sub-int/2addr p4, p1

    iput p4, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki_k1:I

    return-void
.end method


# virtual methods
.method public rem_gf2n([JI[J)V
    .registers 22

    move-object/from16 v0, p0

    const/16 v1, 0x10

    aget-wide v2, p3, v1

    iget v4, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki:I

    ushr-long/2addr v2, v4

    const/16 v4, 0x8

    aget-wide v5, p3, v4

    iget v7, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki:I

    ushr-long/2addr v5, v7

    const/16 v7, 0x9

    aget-wide v8, p3, v7

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki64:I

    shl-long/2addr v8, v10

    xor-long/2addr v5, v8

    aget-wide v7, p3, v7

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki:I

    ushr-long/2addr v7, v9

    const/16 v9, 0xa

    aget-wide v10, p3, v9

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki64:I

    shl-long/2addr v10, v12

    xor-long/2addr v7, v10

    add-int/lit8 v10, p2, 0x1

    const/4 v11, 0x1

    aget-wide v11, p3, v11

    xor-long/2addr v11, v7

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k164:I

    ushr-long v13, v5, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k1:I

    shl-long v14, v7, v13

    xor-long/2addr v11, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k264:I

    ushr-long v14, v5, v14

    xor-long/2addr v11, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k2:I

    shl-long v15, v7, v14

    xor-long/2addr v11, v15

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k364:I

    ushr-long v15, v5, v15

    xor-long/2addr v11, v15

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k3:I

    shl-long v16, v7, v15

    xor-long v11, v11, v16

    aput-wide v11, p1, v10

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki_k3:I

    ushr-long v10, v2, v10

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki_k2:I

    ushr-long v16, v2, v12

    xor-long v10, v10, v16

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki_k1:I

    ushr-long v16, v2, v12

    xor-long v10, v10, v16

    xor-long/2addr v5, v10

    const/4 v10, 0x0

    aget-wide v10, p3, v10

    xor-long/2addr v10, v5

    shl-long v12, v5, v13

    xor-long/2addr v10, v12

    shl-long v12, v5, v14

    xor-long/2addr v10, v12

    shl-long/2addr v5, v15

    xor-long/2addr v5, v10

    aput-wide v5, p1, p2

    aget-wide v5, p3, v9

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki:I

    ushr-long/2addr v5, v9

    const/16 v9, 0xb

    aget-wide v10, p3, v9

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki64:I

    shl-long/2addr v10, v12

    xor-long/2addr v5, v10

    add-int/lit8 v10, p2, 0x2

    const/4 v11, 0x2

    aget-wide v11, p3, v11

    xor-long/2addr v11, v5

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k164:I

    ushr-long v13, v7, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k1:I

    shl-long v13, v5, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k264:I

    ushr-long v13, v7, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k2:I

    shl-long v13, v5, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k364:I

    ushr-long/2addr v7, v13

    xor-long/2addr v7, v11

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k3:I

    shl-long v11, v5, v11

    xor-long/2addr v7, v11

    aput-wide v7, p1, v10

    aget-wide v7, p3, v9

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki:I

    ushr-long/2addr v7, v9

    const/16 v9, 0xc

    aget-wide v10, p3, v9

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki64:I

    shl-long/2addr v10, v12

    xor-long/2addr v7, v10

    add-int/lit8 v10, p2, 0x3

    const/4 v11, 0x3

    aget-wide v11, p3, v11

    xor-long/2addr v11, v7

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k164:I

    ushr-long v13, v5, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k1:I

    shl-long v13, v7, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k264:I

    ushr-long v13, v5, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k2:I

    shl-long v13, v7, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k364:I

    ushr-long/2addr v5, v13

    xor-long/2addr v5, v11

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k3:I

    shl-long v11, v7, v11

    xor-long/2addr v5, v11

    aput-wide v5, p1, v10

    aget-wide v5, p3, v9

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki:I

    ushr-long/2addr v5, v9

    const/16 v9, 0xd

    aget-wide v10, p3, v9

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki64:I

    shl-long/2addr v10, v12

    xor-long/2addr v5, v10

    add-int/lit8 v10, p2, 0x4

    const/4 v11, 0x4

    aget-wide v11, p3, v11

    xor-long/2addr v11, v5

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k164:I

    ushr-long v13, v7, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k1:I

    shl-long v13, v5, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k264:I

    ushr-long v13, v7, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k2:I

    shl-long v13, v5, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k364:I

    ushr-long/2addr v7, v13

    xor-long/2addr v7, v11

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k3:I

    shl-long v11, v5, v11

    xor-long/2addr v7, v11

    aput-wide v7, p1, v10

    aget-wide v7, p3, v9

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki:I

    ushr-long/2addr v7, v9

    const/16 v9, 0xe

    aget-wide v10, p3, v9

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki64:I

    shl-long/2addr v10, v12

    xor-long/2addr v7, v10

    add-int/lit8 v10, p2, 0x5

    const/4 v11, 0x5

    aget-wide v11, p3, v11

    xor-long/2addr v11, v7

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k164:I

    ushr-long v13, v5, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k1:I

    shl-long v13, v7, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k264:I

    ushr-long v13, v5, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k2:I

    shl-long v13, v7, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k364:I

    ushr-long/2addr v5, v13

    xor-long/2addr v5, v11

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k3:I

    shl-long v11, v7, v11

    xor-long/2addr v5, v11

    aput-wide v5, p1, v10

    aget-wide v5, p3, v9

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki:I

    ushr-long/2addr v5, v9

    const/16 v9, 0xf

    aget-wide v10, p3, v9

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki64:I

    shl-long/2addr v10, v12

    xor-long/2addr v5, v10

    add-int/lit8 v10, p2, 0x6

    const/4 v11, 0x6

    aget-wide v11, p3, v11

    xor-long/2addr v11, v5

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k164:I

    ushr-long v13, v7, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k1:I

    shl-long v13, v5, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k264:I

    ushr-long v13, v7, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k2:I

    shl-long v13, v5, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k364:I

    ushr-long/2addr v7, v13

    xor-long/2addr v7, v11

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k3:I

    shl-long v11, v5, v11

    xor-long/2addr v7, v11

    aput-wide v7, p1, v10

    aget-wide v7, p3, v9

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki:I

    ushr-long/2addr v7, v9

    aget-wide v9, p3, v1

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki64:I

    shl-long/2addr v9, v1

    xor-long/2addr v7, v9

    add-int/lit8 v1, p2, 0x7

    const/4 v9, 0x7

    aget-wide v9, p3, v9

    xor-long/2addr v9, v7

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k164:I

    ushr-long v12, v5, v11

    xor-long/2addr v9, v12

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k1:I

    shl-long v13, v7, v12

    xor-long/2addr v9, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k264:I

    ushr-long v14, v5, v13

    xor-long/2addr v9, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k2:I

    shl-long v15, v7, v14

    xor-long/2addr v9, v15

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k364:I

    ushr-long/2addr v5, v15

    xor-long/2addr v5, v9

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k3:I

    shl-long v16, v7, v9

    xor-long v5, v5, v16

    aput-wide v5, p1, v1

    add-int/lit8 v1, p2, 0x8

    aget-wide v4, p3, v4

    xor-long/2addr v4, v2

    ushr-long v10, v7, v11

    xor-long/2addr v4, v10

    shl-long v10, v2, v12

    xor-long/2addr v4, v10

    ushr-long v10, v7, v13

    xor-long/2addr v4, v10

    shl-long v10, v2, v14

    xor-long/2addr v4, v10

    ushr-long v6, v7, v15

    xor-long/2addr v4, v6

    shl-long/2addr v2, v9

    xor-long/2addr v2, v4

    iget-wide v4, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->mask:J

    and-long/2addr v2, v4

    aput-wide v2, p1, v1

    return-void
.end method

.method public rem_gf2n_xor([JI[J)V
    .registers 24

    move-object/from16 v0, p0

    const/16 v1, 0x10

    aget-wide v2, p3, v1

    iget v4, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki:I

    ushr-long/2addr v2, v4

    const/16 v4, 0x8

    aget-wide v5, p3, v4

    iget v7, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki:I

    ushr-long/2addr v5, v7

    const/16 v7, 0x9

    aget-wide v8, p3, v7

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki64:I

    shl-long/2addr v8, v10

    xor-long/2addr v5, v8

    aget-wide v7, p3, v7

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki:I

    ushr-long/2addr v7, v9

    const/16 v9, 0xa

    aget-wide v10, p3, v9

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki64:I

    shl-long/2addr v10, v12

    xor-long/2addr v7, v10

    add-int/lit8 v10, p2, 0x1

    aget-wide v11, p1, v10

    const/4 v13, 0x1

    aget-wide v13, p3, v13

    xor-long/2addr v13, v7

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k164:I

    ushr-long v15, v5, v15

    xor-long/2addr v13, v15

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k1:I

    shl-long v16, v7, v15

    xor-long v13, v13, v16

    iget v4, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k264:I

    ushr-long v17, v5, v4

    xor-long v13, v13, v17

    iget v4, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k2:I

    shl-long v17, v7, v4

    xor-long v13, v13, v17

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k364:I

    ushr-long v18, v5, v1

    xor-long v13, v13, v18

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k3:I

    shl-long v18, v7, v1

    xor-long v13, v13, v18

    xor-long/2addr v11, v13

    aput-wide v11, p1, v10

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki_k3:I

    ushr-long v10, v2, v10

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki_k2:I

    ushr-long v12, v2, v12

    xor-long/2addr v10, v12

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki_k1:I

    ushr-long v12, v2, v12

    xor-long/2addr v10, v12

    xor-long/2addr v5, v10

    aget-wide v10, p1, p2

    const/4 v12, 0x0

    aget-wide v12, p3, v12

    xor-long/2addr v12, v5

    shl-long v14, v5, v15

    xor-long/2addr v12, v14

    shl-long v14, v5, v4

    xor-long/2addr v12, v14

    shl-long v4, v5, v1

    xor-long/2addr v4, v12

    xor-long/2addr v4, v10

    aput-wide v4, p1, p2

    aget-wide v4, p3, v9

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki:I

    ushr-long/2addr v4, v1

    const/16 v1, 0xb

    aget-wide v9, p3, v1

    iget v6, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki64:I

    shl-long/2addr v9, v6

    xor-long/2addr v4, v9

    add-int/lit8 v6, p2, 0x2

    aget-wide v9, p1, v6

    const/4 v11, 0x2

    aget-wide v11, p3, v11

    xor-long/2addr v11, v4

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k164:I

    ushr-long v13, v7, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k1:I

    shl-long v13, v4, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k264:I

    ushr-long v13, v7, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k2:I

    shl-long v13, v4, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k364:I

    ushr-long/2addr v7, v13

    xor-long/2addr v7, v11

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k3:I

    shl-long v11, v4, v11

    xor-long/2addr v7, v11

    xor-long/2addr v7, v9

    aput-wide v7, p1, v6

    aget-wide v6, p3, v1

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki:I

    ushr-long/2addr v6, v1

    const/16 v1, 0xc

    aget-wide v8, p3, v1

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki64:I

    shl-long/2addr v8, v10

    xor-long/2addr v6, v8

    add-int/lit8 v8, p2, 0x3

    aget-wide v9, p1, v8

    const/4 v11, 0x3

    aget-wide v11, p3, v11

    xor-long/2addr v11, v6

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k164:I

    ushr-long v13, v4, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k1:I

    shl-long v13, v6, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k264:I

    ushr-long v13, v4, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k2:I

    shl-long v13, v6, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k364:I

    ushr-long/2addr v4, v13

    xor-long/2addr v4, v11

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k3:I

    shl-long v11, v6, v11

    xor-long/2addr v4, v11

    xor-long/2addr v4, v9

    aput-wide v4, p1, v8

    aget-wide v4, p3, v1

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki:I

    ushr-long/2addr v4, v1

    const/16 v1, 0xd

    aget-wide v8, p3, v1

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki64:I

    shl-long/2addr v8, v10

    xor-long/2addr v4, v8

    add-int/lit8 v8, p2, 0x4

    aget-wide v9, p1, v8

    const/4 v11, 0x4

    aget-wide v11, p3, v11

    xor-long/2addr v11, v4

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k164:I

    ushr-long v13, v6, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k1:I

    shl-long v13, v4, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k264:I

    ushr-long v13, v6, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k2:I

    shl-long v13, v4, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k364:I

    ushr-long/2addr v6, v13

    xor-long/2addr v6, v11

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k3:I

    shl-long v11, v4, v11

    xor-long/2addr v6, v11

    xor-long/2addr v6, v9

    aput-wide v6, p1, v8

    aget-wide v6, p3, v1

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki:I

    ushr-long/2addr v6, v1

    const/16 v1, 0xe

    aget-wide v8, p3, v1

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki64:I

    shl-long/2addr v8, v10

    xor-long/2addr v6, v8

    add-int/lit8 v8, p2, 0x5

    aget-wide v9, p1, v8

    const/4 v11, 0x5

    aget-wide v11, p3, v11

    xor-long/2addr v11, v6

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k164:I

    ushr-long v13, v4, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k1:I

    shl-long v13, v6, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k264:I

    ushr-long v13, v4, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k2:I

    shl-long v13, v6, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k364:I

    ushr-long/2addr v4, v13

    xor-long/2addr v4, v11

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k3:I

    shl-long v11, v6, v11

    xor-long/2addr v4, v11

    xor-long/2addr v4, v9

    aput-wide v4, p1, v8

    aget-wide v4, p3, v1

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki:I

    ushr-long/2addr v4, v1

    const/16 v1, 0xf

    aget-wide v8, p3, v1

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki64:I

    shl-long/2addr v8, v10

    xor-long/2addr v4, v8

    add-int/lit8 v8, p2, 0x6

    aget-wide v9, p1, v8

    const/4 v11, 0x6

    aget-wide v11, p3, v11

    xor-long/2addr v11, v4

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k164:I

    ushr-long v13, v6, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k1:I

    shl-long v13, v4, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k264:I

    ushr-long v13, v6, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k2:I

    shl-long v13, v4, v13

    xor-long/2addr v11, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k364:I

    ushr-long/2addr v6, v13

    xor-long/2addr v6, v11

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k3:I

    shl-long v11, v4, v11

    xor-long/2addr v6, v11

    xor-long/2addr v6, v9

    aput-wide v6, p1, v8

    aget-wide v6, p3, v1

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki:I

    ushr-long/2addr v6, v1

    const/16 v1, 0x10

    aget-wide v8, p3, v1

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->ki64:I

    shl-long/2addr v8, v1

    xor-long/2addr v6, v8

    add-int/lit8 v1, p2, 0x7

    aget-wide v8, p1, v1

    const/4 v10, 0x7

    aget-wide v10, p3, v10

    xor-long/2addr v10, v6

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k164:I

    ushr-long v13, v4, v12

    xor-long/2addr v10, v13

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k1:I

    shl-long v14, v6, v13

    xor-long/2addr v10, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k264:I

    ushr-long v17, v4, v14

    xor-long v10, v10, v17

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k2:I

    shl-long v17, v6, v15

    xor-long v10, v10, v17

    move/from16 v17, v15

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k364:I

    ushr-long/2addr v4, v15

    xor-long/2addr v4, v10

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->k3:I

    shl-long v18, v6, v10

    xor-long v4, v4, v18

    xor-long/2addr v4, v8

    aput-wide v4, p1, v1

    const/16 v1, 0x8

    add-int/lit8 v4, p2, 0x8

    aget-wide v8, p1, v4

    aget-wide v18, p3, v1

    xor-long v18, v18, v2

    ushr-long v11, v6, v12

    xor-long v11, v18, v11

    shl-long v18, v2, v13

    xor-long v11, v11, v18

    ushr-long v13, v6, v14

    xor-long/2addr v11, v13

    shl-long v13, v2, v17

    xor-long/2addr v11, v13

    ushr-long v5, v6, v15

    xor-long/2addr v5, v11

    shl-long v1, v2, v10

    xor-long/2addr v1, v5

    iget-wide v5, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_GF2X;->mask:J

    and-long v0, v1, v5

    xor-long/2addr v0, v8

    aput-wide v0, p1, v4

    return-void
.end method

###### Class org.bouncycastle.pqc.legacy.crypto.gemss.Rem_GF2n.REM544_PENTANOMIAL_K3_IS_128_GF2X (org.bouncycastle.pqc.legacy.crypto.gemss.Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X)
.class public Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;
.super Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "REM544_PENTANOMIAL_K3_IS_128_GF2X"
.end annotation


# instance fields
.field private final k1:I

.field private final k164:I

.field private final k2:I

.field private final k264:I


# direct methods
.method public constructor <init>(IIIIIIJ)V
    .registers 9

    invoke-direct {p0}, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n;-><init>()V

    iput p1, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k1:I

    iput p2, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k2:I

    iput p3, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki:I

    iput p4, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki64:I

    iput p5, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k164:I

    iput p6, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k264:I

    iput-wide p7, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->mask:J

    return-void
.end method


# virtual methods
.method public rem_gf2n([JI[J)V
    .registers 23

    move-object/from16 v0, p0

    const/16 v1, 0xa

    aget-wide v2, p3, v1

    iget v4, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki:I

    ushr-long/2addr v2, v4

    const/16 v4, 0xb

    aget-wide v5, p3, v4

    iget v7, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki64:I

    shl-long/2addr v5, v7

    xor-long/2addr v2, v5

    aget-wide v4, p3, v4

    iget v6, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki:I

    ushr-long/2addr v4, v6

    const/16 v6, 0xc

    aget-wide v7, p3, v6

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki64:I

    shl-long/2addr v7, v9

    xor-long/2addr v4, v7

    aget-wide v6, p3, v6

    iget v8, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki:I

    ushr-long/2addr v6, v8

    const/16 v8, 0xd

    aget-wide v9, p3, v8

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki64:I

    shl-long/2addr v9, v11

    xor-long/2addr v6, v9

    add-int/lit8 v9, p2, 0x4

    const/4 v10, 0x4

    aget-wide v10, p3, v10

    xor-long/2addr v10, v6

    xor-long/2addr v10, v2

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k164:I

    ushr-long v12, v4, v12

    xor-long/2addr v10, v12

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k1:I

    shl-long v12, v6, v12

    xor-long/2addr v10, v12

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k264:I

    ushr-long v12, v4, v12

    xor-long/2addr v10, v12

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k2:I

    shl-long v12, v6, v12

    xor-long/2addr v10, v12

    aput-wide v10, p1, v9

    aget-wide v8, p3, v8

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki:I

    ushr-long/2addr v8, v10

    const/16 v10, 0xe

    aget-wide v11, p3, v10

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki64:I

    shl-long/2addr v11, v13

    xor-long/2addr v8, v11

    add-int/lit8 v11, p2, 0x5

    const/4 v12, 0x5

    aget-wide v12, p3, v12

    xor-long/2addr v12, v8

    xor-long/2addr v12, v4

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k164:I

    ushr-long v14, v6, v14

    xor-long/2addr v12, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k1:I

    shl-long v14, v8, v14

    xor-long/2addr v12, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k264:I

    ushr-long v14, v6, v14

    xor-long/2addr v12, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k2:I

    shl-long v14, v8, v14

    xor-long/2addr v12, v14

    aput-wide v12, p1, v11

    aget-wide v10, p3, v10

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki:I

    ushr-long/2addr v10, v12

    const/16 v12, 0xf

    aget-wide v13, p3, v12

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki64:I

    shl-long/2addr v13, v15

    xor-long/2addr v10, v13

    add-int/lit8 v13, p2, 0x6

    const/4 v14, 0x6

    aget-wide v14, p3, v14

    xor-long/2addr v14, v10

    xor-long/2addr v6, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k164:I

    ushr-long v14, v8, v14

    xor-long/2addr v6, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k1:I

    shl-long v14, v10, v14

    xor-long/2addr v6, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k264:I

    ushr-long v14, v8, v14

    xor-long/2addr v6, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k2:I

    shl-long v14, v10, v14

    xor-long/2addr v6, v14

    aput-wide v6, p1, v13

    aget-wide v6, p3, v12

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki:I

    ushr-long/2addr v6, v12

    const/16 v12, 0x10

    aget-wide v13, p3, v12

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki64:I

    shl-long/2addr v13, v15

    xor-long/2addr v6, v13

    add-int/lit8 v13, p2, 0x7

    const/4 v14, 0x7

    aget-wide v14, p3, v14

    xor-long/2addr v14, v6

    xor-long/2addr v8, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k164:I

    ushr-long v14, v10, v14

    xor-long/2addr v8, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k1:I

    shl-long v14, v6, v14

    xor-long/2addr v8, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k264:I

    ushr-long v14, v10, v14

    xor-long/2addr v8, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k2:I

    shl-long v14, v6, v14

    xor-long/2addr v8, v14

    aput-wide v8, p1, v13

    aget-wide v8, p3, v12

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki:I

    ushr-long/2addr v8, v13

    add-int/lit8 v13, p2, 0x8

    const/16 v14, 0x8

    aget-wide v15, p3, v14

    xor-long/2addr v15, v8

    xor-long/2addr v15, v10

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k164:I

    ushr-long v17, v6, v1

    xor-long v15, v15, v17

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k1:I

    shl-long v17, v8, v1

    xor-long v15, v15, v17

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k264:I

    ushr-long v17, v6, v1

    xor-long v15, v15, v17

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k2:I

    shl-long v17, v8, v1

    xor-long v15, v15, v17

    move-wide/from16 v17, v4

    iget-wide v4, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->mask:J

    and-long/2addr v4, v15

    aput-wide v4, p1, v13

    aget-wide v4, p3, v14

    xor-long/2addr v4, v10

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki:I

    ushr-long/2addr v4, v1

    const/16 v1, 0x9

    aget-wide v10, p3, v1

    xor-long/2addr v10, v6

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki64:I

    shl-long/2addr v10, v13

    xor-long/2addr v4, v10

    aget-wide v10, p3, v12

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k264:I

    ushr-long/2addr v10, v12

    xor-long/2addr v4, v10

    aget-wide v10, p3, v1

    xor-long/2addr v6, v10

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki:I

    ushr-long/2addr v6, v1

    const/16 v1, 0xa

    aget-wide v10, p3, v1

    xor-long/2addr v8, v10

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki64:I

    shl-long/2addr v8, v1

    xor-long/2addr v6, v8

    const/4 v1, 0x0

    aget-wide v8, p3, v1

    xor-long/2addr v8, v4

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k1:I

    shl-long v10, v4, v1

    xor-long/2addr v8, v10

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k2:I

    shl-long v11, v4, v10

    xor-long/2addr v8, v11

    aput-wide v8, p1, p2

    add-int/lit8 v8, p2, 0x1

    const/4 v9, 0x1

    aget-wide v11, p3, v9

    xor-long/2addr v11, v6

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k164:I

    ushr-long v13, v4, v9

    xor-long/2addr v11, v13

    shl-long v13, v6, v1

    xor-long/2addr v11, v13

    iget v0, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k264:I

    ushr-long v13, v4, v0

    xor-long/2addr v11, v13

    shl-long v13, v6, v10

    xor-long/2addr v11, v13

    aput-wide v11, p1, v8

    add-int/lit8 v8, p2, 0x2

    const/4 v11, 0x2

    aget-wide v11, p3, v11

    xor-long/2addr v11, v2

    xor-long/2addr v4, v11

    ushr-long v11, v6, v9

    xor-long/2addr v4, v11

    shl-long v11, v2, v1

    xor-long/2addr v4, v11

    ushr-long v11, v6, v0

    xor-long/2addr v4, v11

    shl-long v11, v2, v10

    xor-long/2addr v4, v11

    aput-wide v4, p1, v8

    const/4 v4, 0x3

    add-int/lit8 v5, p2, 0x3

    aget-wide v11, p3, v4

    xor-long v11, v11, v17

    xor-long/2addr v6, v11

    ushr-long v8, v2, v9

    xor-long/2addr v6, v8

    shl-long v8, v17, v1

    xor-long/2addr v6, v8

    ushr-long v0, v2, v0

    xor-long/2addr v0, v6

    shl-long v2, v17, v10

    xor-long/2addr v0, v2

    aput-wide v0, p1, v5

    return-void
.end method

.method public rem_gf2n_xor([JI[J)V
    .registers 25

    move-object/from16 v0, p0

    const/16 v1, 0xa

    aget-wide v2, p3, v1

    iget v4, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki:I

    ushr-long/2addr v2, v4

    const/16 v4, 0xb

    aget-wide v5, p3, v4

    iget v7, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki64:I

    shl-long/2addr v5, v7

    xor-long/2addr v2, v5

    aget-wide v4, p3, v4

    iget v6, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki:I

    ushr-long/2addr v4, v6

    const/16 v6, 0xc

    aget-wide v7, p3, v6

    iget v9, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki64:I

    shl-long/2addr v7, v9

    xor-long/2addr v4, v7

    aget-wide v6, p3, v6

    iget v8, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki:I

    ushr-long/2addr v6, v8

    const/16 v8, 0xd

    aget-wide v9, p3, v8

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki64:I

    shl-long/2addr v9, v11

    xor-long/2addr v6, v9

    add-int/lit8 v9, p2, 0x4

    aget-wide v10, p1, v9

    const/4 v12, 0x4

    aget-wide v12, p3, v12

    xor-long/2addr v12, v6

    xor-long/2addr v12, v2

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k164:I

    ushr-long v14, v4, v14

    xor-long/2addr v12, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k1:I

    shl-long v14, v6, v14

    xor-long/2addr v12, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k264:I

    ushr-long v14, v4, v14

    xor-long/2addr v12, v14

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k2:I

    shl-long v14, v6, v14

    xor-long/2addr v12, v14

    xor-long/2addr v10, v12

    aput-wide v10, p1, v9

    aget-wide v8, p3, v8

    iget v10, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki:I

    ushr-long/2addr v8, v10

    const/16 v10, 0xe

    aget-wide v11, p3, v10

    iget v13, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki64:I

    shl-long/2addr v11, v13

    xor-long/2addr v8, v11

    add-int/lit8 v11, p2, 0x5

    aget-wide v12, p1, v11

    const/4 v14, 0x5

    aget-wide v14, p3, v14

    xor-long/2addr v14, v8

    xor-long/2addr v14, v4

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k164:I

    ushr-long v17, v6, v1

    xor-long v14, v14, v17

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k1:I

    shl-long v17, v8, v1

    xor-long v14, v14, v17

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k264:I

    ushr-long v17, v6, v1

    xor-long v14, v14, v17

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k2:I

    shl-long v17, v8, v1

    xor-long v14, v14, v17

    xor-long/2addr v12, v14

    aput-wide v12, p1, v11

    aget-wide v10, p3, v10

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki:I

    ushr-long/2addr v10, v1

    const/16 v1, 0xf

    aget-wide v12, p3, v1

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki64:I

    shl-long/2addr v12, v14

    xor-long/2addr v10, v12

    add-int/lit8 v12, p2, 0x6

    aget-wide v13, p1, v12

    const/4 v15, 0x6

    aget-wide v17, p3, v15

    xor-long v17, v17, v10

    xor-long v6, v17, v6

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k164:I

    ushr-long v17, v8, v15

    xor-long v6, v6, v17

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k1:I

    shl-long v17, v10, v15

    xor-long v6, v6, v17

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k264:I

    ushr-long v17, v8, v15

    xor-long v6, v6, v17

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k2:I

    shl-long v17, v10, v15

    xor-long v6, v6, v17

    xor-long/2addr v6, v13

    aput-wide v6, p1, v12

    aget-wide v6, p3, v1

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki:I

    ushr-long/2addr v6, v1

    const/16 v1, 0x10

    aget-wide v12, p3, v1

    iget v14, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki64:I

    shl-long/2addr v12, v14

    xor-long/2addr v6, v12

    add-int/lit8 v12, p2, 0x7

    aget-wide v13, p1, v12

    const/4 v15, 0x7

    aget-wide v17, p3, v15

    xor-long v17, v17, v6

    xor-long v8, v17, v8

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k164:I

    ushr-long v17, v10, v15

    xor-long v8, v8, v17

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k1:I

    shl-long v17, v6, v15

    xor-long v8, v8, v17

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k264:I

    ushr-long v17, v10, v15

    xor-long v8, v8, v17

    iget v15, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k2:I

    shl-long v17, v6, v15

    xor-long v8, v8, v17

    xor-long/2addr v8, v13

    aput-wide v8, p1, v12

    aget-wide v8, p3, v1

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki:I

    ushr-long/2addr v8, v12

    add-int/lit8 v12, p2, 0x8

    aget-wide v13, p1, v12

    const/16 v15, 0x8

    aget-wide v17, p3, v15

    xor-long v17, v17, v8

    xor-long v17, v17, v10

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k164:I

    ushr-long v19, v6, v1

    xor-long v17, v17, v19

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k1:I

    shl-long v19, v8, v1

    xor-long v17, v17, v19

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k264:I

    ushr-long v19, v6, v1

    xor-long v17, v17, v19

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k2:I

    shl-long v19, v8, v1

    xor-long v17, v17, v19

    move-wide/from16 v19, v4

    iget-wide v4, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->mask:J

    and-long v4, v17, v4

    xor-long/2addr v4, v13

    aput-wide v4, p1, v12

    aget-wide v4, p3, v15

    xor-long/2addr v4, v10

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki:I

    ushr-long/2addr v4, v1

    const/16 v1, 0x9

    aget-wide v10, p3, v1

    xor-long/2addr v10, v6

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki64:I

    shl-long/2addr v10, v12

    xor-long/2addr v4, v10

    const/16 v10, 0x10

    aget-wide v10, p3, v10

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k264:I

    ushr-long/2addr v10, v12

    xor-long/2addr v4, v10

    aget-wide v10, p3, v1

    xor-long/2addr v6, v10

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki:I

    ushr-long/2addr v6, v1

    const/16 v1, 0xa

    aget-wide v10, p3, v1

    xor-long/2addr v8, v10

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->ki64:I

    shl-long/2addr v8, v1

    xor-long/2addr v6, v8

    aget-wide v8, p1, p2

    const/4 v1, 0x0

    aget-wide v10, p3, v1

    xor-long/2addr v10, v4

    iget v1, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k1:I

    shl-long v12, v4, v1

    xor-long/2addr v10, v12

    iget v12, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k2:I

    shl-long v13, v4, v12

    xor-long/2addr v10, v13

    xor-long/2addr v8, v10

    aput-wide v8, p1, p2

    add-int/lit8 v8, p2, 0x1

    aget-wide v9, p1, v8

    const/4 v11, 0x1

    aget-wide v13, p3, v11

    xor-long/2addr v13, v6

    iget v11, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k164:I

    ushr-long v15, v4, v11

    xor-long/2addr v13, v15

    shl-long v15, v6, v1

    xor-long/2addr v13, v15

    iget v0, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/Rem_GF2n$REM544_PENTANOMIAL_K3_IS_128_GF2X;->k264:I

    ushr-long v15, v4, v0

    xor-long/2addr v13, v15

    shl-long v15, v6, v12

    xor-long/2addr v13, v15

    xor-long/2addr v9, v13

    aput-wide v9, p1, v8

    add-int/lit8 v8, p2, 0x2

    aget-wide v9, p1, v8

    const/4 v13, 0x2

    aget-wide v13, p3, v13

    xor-long/2addr v13, v2

    xor-long/2addr v4, v13

    ushr-long v13, v6, v11

    xor-long/2addr v4, v13

    shl-long v13, v2, v1

    xor-long/2addr v4, v13

    ushr-long v13, v6, v0

    xor-long/2addr v4, v13

    shl-long v13, v2, v12

    xor-long/2addr v4, v13

    xor-long/2addr v4, v9

    aput-wide v4, p1, v8

    const/4 v4, 0x3

    add-int/lit8 v5, p2, 0x3

    aget-wide v8, p1, v5

    aget-wide v13, p3, v4

    xor-long v13, v13, v19

    xor-long/2addr v6, v13

    ushr-long v10, v2, v11

    xor-long/2addr v6, v10

    shl-long v10, v19, v1

    xor-long/2addr v6, v10

    ushr-long v0, v2, v0

    xor-long/2addr v0, v6

    shl-long v2, v19, v12

    xor-long/2addr v0, v2

    xor-long/2addr v0, v8

    aput-wide v0, p1, v5

    return-void
.end method
