###### Class org.bouncycastle.jcajce.spec.MLKEMPrivateKeySpec (org.bouncycastle.jcajce.spec.MLKEMPrivateKeySpec)
.class public Lorg/bouncycastle/jcajce/spec/MLKEMPrivateKeySpec;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/security/spec/KeySpec;


# instance fields
.field private final data:[B

.field private final isSeed:Z

.field private final params:Lorg/bouncycastle/jcajce/spec/MLKEMParameterSpec;

.field private final publicData:[B


# direct methods
.method public constructor <init>(Lorg/bouncycastle/jcajce/spec/MLKEMParameterSpec;[B)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    array-length v0, p2

    const/16 v1, 0x40

    if-ne v0, v1, :cond_17

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/bouncycastle/jcajce/spec/MLKEMPrivateKeySpec;->isSeed:Z

    iput-object p1, p0, Lorg/bouncycastle/jcajce/spec/MLKEMPrivateKeySpec;->params:Lorg/bouncycastle/jcajce/spec/MLKEMParameterSpec;

    invoke-static {p2}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/jcajce/spec/MLKEMPrivateKeySpec;->data:[B

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/bouncycastle/jcajce/spec/MLKEMPrivateKeySpec;->publicData:[B

    return-void

    :cond_17
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "incorrect length for seed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public constructor <init>(Lorg/bouncycastle/jcajce/spec/MLKEMParameterSpec;[B[B)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/bouncycastle/jcajce/spec/MLKEMPrivateKeySpec;->isSeed:Z

    iput-object p1, p0, Lorg/bouncycastle/jcajce/spec/MLKEMPrivateKeySpec;->params:Lorg/bouncycastle/jcajce/spec/MLKEMParameterSpec;

    invoke-static {p2}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/jcajce/spec/MLKEMPrivateKeySpec;->data:[B

    invoke-static {p3}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/jcajce/spec/MLKEMPrivateKeySpec;->publicData:[B

    return-void
.end method


# virtual methods
.method public getParameterSpec()Lorg/bouncycastle/jcajce/spec/MLKEMParameterSpec;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/jcajce/spec/MLKEMPrivateKeySpec;->params:Lorg/bouncycastle/jcajce/spec/MLKEMParameterSpec;

    return-object p0
.end method

.method public getPrivateData()[B
    .registers 2

    invoke-virtual {p0}, Lorg/bouncycastle/jcajce/spec/MLKEMPrivateKeySpec;->isSeed()Z

    move-result v0

    if-nez v0, :cond_d

    iget-object p0, p0, Lorg/bouncycastle/jcajce/spec/MLKEMPrivateKeySpec;->data:[B

    invoke-static {p0}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p0

    return-object p0

    :cond_d
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "KeySpec represents seed"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getPublicData()[B
    .registers 2

    invoke-virtual {p0}, Lorg/bouncycastle/jcajce/spec/MLKEMPrivateKeySpec;->isSeed()Z

    move-result v0

    if-nez v0, :cond_d

    iget-object p0, p0, Lorg/bouncycastle/jcajce/spec/MLKEMPrivateKeySpec;->publicData:[B

    invoke-static {p0}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p0

    return-object p0

    :cond_d
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "KeySpec represents long form"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getSeed()[B
    .registers 2

    invoke-virtual {p0}, Lorg/bouncycastle/jcajce/spec/MLKEMPrivateKeySpec;->isSeed()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object p0, p0, Lorg/bouncycastle/jcajce/spec/MLKEMPrivateKeySpec;->data:[B

    invoke-static {p0}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p0

    return-object p0

    :cond_d
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "KeySpec represents long form"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public isSeed()Z
    .registers 1

    iget-boolean p0, p0, Lorg/bouncycastle/jcajce/spec/MLKEMPrivateKeySpec;->isSeed:Z

    return p0
.end method
