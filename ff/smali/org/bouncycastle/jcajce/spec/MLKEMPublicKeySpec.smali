###### Class org.bouncycastle.jcajce.spec.MLKEMPublicKeySpec (org.bouncycastle.jcajce.spec.MLKEMPublicKeySpec)
.class public Lorg/bouncycastle/jcajce/spec/MLKEMPublicKeySpec;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/security/spec/KeySpec;


# instance fields
.field private final params:Lorg/bouncycastle/jcajce/spec/MLKEMParameterSpec;

.field private final publicData:[B


# direct methods
.method public constructor <init>(Lorg/bouncycastle/jcajce/spec/MLKEMParameterSpec;[B)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/bouncycastle/jcajce/spec/MLKEMPublicKeySpec;->params:Lorg/bouncycastle/jcajce/spec/MLKEMParameterSpec;

    invoke-static {p2}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/jcajce/spec/MLKEMPublicKeySpec;->publicData:[B

    return-void
.end method


# virtual methods
.method public getParameterSpec()Lorg/bouncycastle/jcajce/spec/MLKEMParameterSpec;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/jcajce/spec/MLKEMPublicKeySpec;->params:Lorg/bouncycastle/jcajce/spec/MLKEMParameterSpec;

    return-object p0
.end method

.method public getPublicData()[B
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/jcajce/spec/MLKEMPublicKeySpec;->publicData:[B

    invoke-static {p0}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p0

    return-object p0
.end method
