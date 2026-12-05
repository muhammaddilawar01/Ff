###### Class org.bouncycastle.pqc.legacy.crypto.gemss.SecretKeyHFE (org.bouncycastle.pqc.legacy.crypto.gemss.SecretKeyHFE)
.class Lorg/bouncycastle/pqc/legacy/crypto/gemss/SecretKeyHFE;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/pqc/legacy/crypto/gemss/SecretKeyHFE$complete_sparse_monic_gf2nx;
    }
.end annotation


# instance fields
.field public F_HFEv:Lorg/bouncycastle/pqc/legacy/crypto/gemss/Pointer;

.field F_struct:Lorg/bouncycastle/pqc/legacy/crypto/gemss/SecretKeyHFE$complete_sparse_monic_gf2nx;

.field public S:Lorg/bouncycastle/pqc/legacy/crypto/gemss/Pointer;

.field public T:Lorg/bouncycastle/pqc/legacy/crypto/gemss/Pointer;

.field public sk_uncomp:Lorg/bouncycastle/pqc/legacy/crypto/gemss/Pointer;


# direct methods
.method public constructor <init>(Lorg/bouncycastle/pqc/legacy/crypto/gemss/GeMSSEngine;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/SecretKeyHFE$complete_sparse_monic_gf2nx;

    invoke-direct {v0}, Lorg/bouncycastle/pqc/legacy/crypto/gemss/SecretKeyHFE$complete_sparse_monic_gf2nx;-><init>()V

    iput-object v0, p0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/SecretKeyHFE;->F_struct:Lorg/bouncycastle/pqc/legacy/crypto/gemss/SecretKeyHFE$complete_sparse_monic_gf2nx;

    iget p0, p1, Lorg/bouncycastle/pqc/legacy/crypto/gemss/GeMSSEngine;->NB_COEFS_HFEPOLY:I

    new-array p0, p0, [I

    iput-object p0, v0, Lorg/bouncycastle/pqc/legacy/crypto/gemss/SecretKeyHFE$complete_sparse_monic_gf2nx;->L:[I

    return-void
.end method

###### Class org.bouncycastle.pqc.legacy.crypto.gemss.SecretKeyHFE.complete_sparse_monic_gf2nx (org.bouncycastle.pqc.legacy.crypto.gemss.SecretKeyHFE$complete_sparse_monic_gf2nx)
.class Lorg/bouncycastle/pqc/legacy/crypto/gemss/SecretKeyHFE$complete_sparse_monic_gf2nx;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/legacy/crypto/gemss/SecretKeyHFE;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "complete_sparse_monic_gf2nx"
.end annotation


# instance fields
.field public L:[I

.field public poly:Lorg/bouncycastle/pqc/legacy/crypto/gemss/Pointer;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
