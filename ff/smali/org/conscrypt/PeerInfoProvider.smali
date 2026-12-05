###### Class org.conscrypt.PeerInfoProvider (org.conscrypt.PeerInfoProvider)
.class abstract Lorg/conscrypt/PeerInfoProvider;
.super Ljava/lang/Object;
.source "PeerInfoProvider.java"


# static fields
.field private static final NULL_PEER_INFO_PROVIDER:Lorg/conscrypt/PeerInfoProvider;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 22
    new-instance v0, Lorg/conscrypt/PeerInfoProvider$1;

    invoke-direct {v0}, Lorg/conscrypt/PeerInfoProvider$1;-><init>()V

    sput-object v0, Lorg/conscrypt/PeerInfoProvider;->NULL_PEER_INFO_PROVIDER:Lorg/conscrypt/PeerInfoProvider;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static forHostAndPort(Ljava/lang/String;I)Lorg/conscrypt/PeerInfoProvider;
    .registers 3

    .line 61
    new-instance v0, Lorg/conscrypt/PeerInfoProvider$2;

    invoke-direct {v0, p0, p1}, Lorg/conscrypt/PeerInfoProvider$2;-><init>(Ljava/lang/String;I)V

    return-object v0
.end method

.method static nullProvider()Lorg/conscrypt/PeerInfoProvider;
    .registers 1

    .line 57
    sget-object v0, Lorg/conscrypt/PeerInfoProvider;->NULL_PEER_INFO_PROVIDER:Lorg/conscrypt/PeerInfoProvider;

    return-object v0
.end method


# virtual methods
.method abstract getHostname()Ljava/lang/String;
.end method

.method abstract getHostnameOrIP()Ljava/lang/String;
.end method

.method abstract getPort()I
.end method

###### Class org.conscrypt.PeerInfoProvider.AnonymousClass1 (org.conscrypt.PeerInfoProvider$1)
.class Lorg/conscrypt/PeerInfoProvider$1;
.super Lorg/conscrypt/PeerInfoProvider;
.source "PeerInfoProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/PeerInfoProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Lorg/conscrypt/PeerInfoProvider;-><init>()V

    return-void
.end method


# virtual methods
.method getHostname()Ljava/lang/String;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method public getHostnameOrIP()Ljava/lang/String;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method public getPort()I
    .registers 1

    const/4 p0, -0x1

    return p0
.end method

###### Class org.conscrypt.PeerInfoProvider.AnonymousClass2 (org.conscrypt.PeerInfoProvider$2)
.class Lorg/conscrypt/PeerInfoProvider$2;
.super Lorg/conscrypt/PeerInfoProvider;
.source "PeerInfoProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/conscrypt/PeerInfoProvider;->forHostAndPort(Ljava/lang/String;I)Lorg/conscrypt/PeerInfoProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Ljava/lang/String;

.field final synthetic val$port:I


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 61
    iput-object p1, p0, Lorg/conscrypt/PeerInfoProvider$2;->val$host:Ljava/lang/String;

    iput p2, p0, Lorg/conscrypt/PeerInfoProvider$2;->val$port:I

    invoke-direct {p0}, Lorg/conscrypt/PeerInfoProvider;-><init>()V

    return-void
.end method


# virtual methods
.method getHostname()Ljava/lang/String;
    .registers 1

    .line 64
    iget-object p0, p0, Lorg/conscrypt/PeerInfoProvider$2;->val$host:Ljava/lang/String;

    return-object p0
.end method

.method public getHostnameOrIP()Ljava/lang/String;
    .registers 1

    .line 69
    iget-object p0, p0, Lorg/conscrypt/PeerInfoProvider$2;->val$host:Ljava/lang/String;

    return-object p0
.end method

.method public getPort()I
    .registers 1

    .line 74
    iget p0, p0, Lorg/conscrypt/PeerInfoProvider$2;->val$port:I

    return p0
.end method
