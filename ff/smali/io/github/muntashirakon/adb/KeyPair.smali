###### Class io.github.muntashirakon.adb.KeyPair (io.github.muntashirakon.adb.KeyPair)
.class final Lio/github/muntashirakon/adb/KeyPair;
.super Ljava/lang/Object;
.source "KeyPair.java"


# instance fields
.field private final mCertificate:Ljava/security/cert/Certificate;

.field private final mPrivateKey:Ljava/security/PrivateKey;


# direct methods
.method public constructor <init>(Ljava/security/PrivateKey;Ljava/security/cert/Certificate;)V
    .registers 3

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lio/github/muntashirakon/adb/KeyPair;->mPrivateKey:Ljava/security/PrivateKey;

    .line 17
    iput-object p2, p0, Lio/github/muntashirakon/adb/KeyPair;->mCertificate:Ljava/security/cert/Certificate;

    return-void
.end method


# virtual methods
.method public destroy()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/security/auth/DestroyFailedException;
        }
    .end annotation

    .line 34
    :try_start_0
    iget-object p0, p0, Lio/github/muntashirakon/adb/KeyPair;->mPrivateKey:Ljava/security/PrivateKey;

    invoke-interface {p0}, Ljava/security/PrivateKey;->destroy()V
    :try_end_5
    .catch Ljava/lang/NoSuchMethodError; {:try_start_0 .. :try_end_5} :catch_5

    :catch_5
    return-void
.end method

.method public getCertificate()Ljava/security/cert/Certificate;
    .registers 1

    .line 29
    iget-object p0, p0, Lio/github/muntashirakon/adb/KeyPair;->mCertificate:Ljava/security/cert/Certificate;

    return-object p0
.end method

.method public getPrivateKey()Ljava/security/PrivateKey;
    .registers 1

    .line 21
    iget-object p0, p0, Lio/github/muntashirakon/adb/KeyPair;->mPrivateKey:Ljava/security/PrivateKey;

    return-object p0
.end method

.method public getPublicKey()Ljava/security/PublicKey;
    .registers 1

    .line 25
    iget-object p0, p0, Lio/github/muntashirakon/adb/KeyPair;->mCertificate:Ljava/security/cert/Certificate;

    invoke-virtual {p0}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object p0

    return-object p0
.end method
