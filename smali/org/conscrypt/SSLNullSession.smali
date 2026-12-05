###### Class org.conscrypt.SSLNullSession (org.conscrypt.SSLNullSession)
.class final Lorg/conscrypt/SSLNullSession;
.super Ljava/lang/Object;
.source "SSLNullSession.java"

# interfaces
.implements Lorg/conscrypt/ConscryptSession;
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/conscrypt/SSLNullSession$DefaultHolder;
    }
.end annotation


# static fields
.field static final INVALID_CIPHER:Ljava/lang/String; = "SSL_NULL_WITH_NULL_NULL"


# instance fields
.field private creationTime:J

.field private lastAccessedTime:J


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/conscrypt/SSLNullSession;->creationTime:J

    .line 55
    iput-wide v0, p0, Lorg/conscrypt/SSLNullSession;->lastAccessedTime:J

    return-void
.end method

.method synthetic constructor <init>(Lorg/conscrypt/SSLNullSession$1;)V
    .registers 2

    .line 35
    invoke-direct {p0}, Lorg/conscrypt/SSLNullSession;-><init>()V

    return-void
.end method

.method static getNullSession()Lorg/conscrypt/ConscryptSession;
    .registers 1

    .line 50
    sget-object v0, Lorg/conscrypt/SSLNullSession$DefaultHolder;->NULL_SESSION:Lorg/conscrypt/SSLNullSession;

    return-object v0
.end method


# virtual methods
.method public getApplicationBufferSize()I
    .registers 1

    const/16 p0, 0x4000

    return p0
.end method

.method public getApplicationProtocol()Ljava/lang/String;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method public getCipherSuite()Ljava/lang/String;
    .registers 1

    .line 85
    const-string p0, "SSL_NULL_WITH_NULL_NULL"

    return-object p0
.end method

.method public getCreationTime()J
    .registers 3

    .line 90
    iget-wide v0, p0, Lorg/conscrypt/SSLNullSession;->creationTime:J

    return-wide v0
.end method

.method public getId()[B
    .registers 1

    .line 95
    sget-object p0, Lorg/conscrypt/EmptyArray;->BYTE:[B

    return-object p0
.end method

.method public getLastAccessedTime()J
    .registers 3

    .line 100
    iget-wide v0, p0, Lorg/conscrypt/SSLNullSession;->lastAccessedTime:J

    return-wide v0
.end method

.method public getLocalCertificates()[Ljava/security/cert/Certificate;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method public getLocalPrincipal()Ljava/security/Principal;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method public getPacketBufferSize()I
    .registers 1

    const/16 p0, 0x4145

    return p0
.end method

.method public getPeerCertificateChain()[Ljavax/security/cert/X509Certificate;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLPeerUnverifiedException;
        }
    .end annotation

    .line 121
    new-instance p0, Ljavax/net/ssl/SSLPeerUnverifiedException;

    const-string v0, "No peer certificate"

    invoke-direct {p0, v0}, Ljavax/net/ssl/SSLPeerUnverifiedException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic getPeerCertificates()[Ljava/security/cert/Certificate;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLPeerUnverifiedException;
        }
    .end annotation

    .line 35
    invoke-virtual {p0}, Lorg/conscrypt/SSLNullSession;->getPeerCertificates()[Ljava/security/cert/X509Certificate;

    move-result-object p0

    return-object p0
.end method

.method public getPeerCertificates()[Ljava/security/cert/X509Certificate;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLPeerUnverifiedException;
        }
    .end annotation

    .line 126
    new-instance p0, Ljavax/net/ssl/SSLPeerUnverifiedException;

    const-string v0, "No peer certificate"

    invoke-direct {p0, v0}, Ljavax/net/ssl/SSLPeerUnverifiedException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getPeerHost()Ljava/lang/String;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method public getPeerPort()I
    .registers 1

    const/4 p0, -0x1

    return p0
.end method

.method public getPeerPrincipal()Ljava/security/Principal;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLPeerUnverifiedException;
        }
    .end annotation

    .line 141
    new-instance p0, Ljavax/net/ssl/SSLPeerUnverifiedException;

    const-string v0, "No peer certificate"

    invoke-direct {p0, v0}, Ljavax/net/ssl/SSLPeerUnverifiedException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getPeerSignedCertificateTimestamp()[B
    .registers 1

    .line 70
    sget-object p0, Lorg/conscrypt/EmptyArray;->BYTE:[B

    return-object p0
.end method

.method public getProtocol()Ljava/lang/String;
    .registers 1

    .line 146
    const-string p0, "NONE"

    return-object p0
.end method

.method public getRequestedServerName()Ljava/lang/String;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method public getSessionContext()Ljavax/net/ssl/SSLSessionContext;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method public getStatusResponses()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 65
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getValue(Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    .line 156
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "All calls to this method should be intercepted by ExternalSession."

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getValueNames()[Ljava/lang/String;
    .registers 2

    .line 162
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "All calls to this method should be intercepted by ExternalSession."

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public invalidate()V
    .registers 1

    return-void
.end method

.method public isValid()Z
    .registers 1

    const/4 p0, 0x0

    return p0
.end method

.method public putValue(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3

    .line 177
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "All calls to this method should be intercepted by ExternalSession."

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public removeValue(Ljava/lang/String;)V
    .registers 2

    .line 183
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "All calls to this method should be intercepted by ExternalSession."

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

###### Class org.conscrypt.SSLNullSession.AnonymousClass1 (org.conscrypt.SSLNullSession$1)
.class synthetic Lorg/conscrypt/SSLNullSession$1;
.super Ljava/lang/Object;
.source "SSLNullSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/SSLNullSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class org.conscrypt.SSLNullSession.DefaultHolder (org.conscrypt.SSLNullSession$DefaultHolder)
.class Lorg/conscrypt/SSLNullSession$DefaultHolder;
.super Ljava/lang/Object;
.source "SSLNullSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/SSLNullSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DefaultHolder"
.end annotation


# static fields
.field static final NULL_SESSION:Lorg/conscrypt/SSLNullSession;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 43
    new-instance v0, Lorg/conscrypt/SSLNullSession;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/conscrypt/SSLNullSession;-><init>(Lorg/conscrypt/SSLNullSession$1;)V

    sput-object v0, Lorg/conscrypt/SSLNullSession$DefaultHolder;->NULL_SESSION:Lorg/conscrypt/SSLNullSession;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
