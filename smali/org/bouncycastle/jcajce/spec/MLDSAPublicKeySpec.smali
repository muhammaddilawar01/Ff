###### Class org.bouncycastle.jcajce.spec.MLDSAPublicKeySpec (org.bouncycastle.jcajce.spec.MLDSAPublicKeySpec)
.class public Lorg/bouncycastle/jcajce/spec/MLDSAPublicKeySpec;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/security/spec/KeySpec;


# instance fields
.field private final params:Lorg/bouncycastle/jcajce/spec/MLDSAParameterSpec;

.field private final publicData:[B


# direct methods
.method public constructor <init>(Lorg/bouncycastle/jcajce/spec/MLDSAParameterSpec;[B)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/bouncycastle/jcajce/spec/MLDSAPublicKeySpec;->params:Lorg/bouncycastle/jcajce/spec/MLDSAParameterSpec;

    invoke-static {p2}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/jcajce/spec/MLDSAPublicKeySpec;->publicData:[B

    return-void
.end method


# virtual methods
.method public getParameterSpec()Lorg/bouncycastle/jcajce/spec/MLDSAParameterSpec;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/jcajce/spec/MLDSAPublicKeySpec;->params:Lorg/bouncycastle/jcajce/spec/MLDSAParameterSpec;

    return-object p0
.end method

.method public getPublicData()[B
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/jcajce/spec/MLDSAPublicKeySpec;->publicData:[B

    invoke-static {p0}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p0

    return-object p0
.end method
