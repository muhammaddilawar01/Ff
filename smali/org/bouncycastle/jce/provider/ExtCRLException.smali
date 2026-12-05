###### Class org.bouncycastle.jce.provider.ExtCRLException (org.bouncycastle.jce.provider.ExtCRLException)
.class Lorg/bouncycastle/jce/provider/ExtCRLException;
.super Ljava/security/cert/CRLException;


# instance fields
.field cause:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    invoke-direct {p0, p1}, Ljava/security/cert/CRLException;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lorg/bouncycastle/jce/provider/ExtCRLException;->cause:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public getCause()Ljava/lang/Throwable;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/jce/provider/ExtCRLException;->cause:Ljava/lang/Throwable;

    return-object p0
.end method
