###### Class com.jatodoshackers.returnsffh4v151.RequestNetworkController (com.jatodoshackers.returnsffh4v151.RequestNetworkController)
.class public Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;
.super Ljava/lang/Object;
.source "RequestNetworkController.java"


# static fields
.field public static final DELETE:Ljava/lang/String; = "DELETE"

.field public static final GET:Ljava/lang/String; = "GET"

.field public static final POST:Ljava/lang/String; = "POST"

.field public static final PUT:Ljava/lang/String; = "PUT"

.field private static final READ_TIMEOUT:I = 0x61a8

.field public static final REQUEST_BODY:I = 0x1

.field public static final REQUEST_PARAM:I = 0x0

.field private static final SOCKET_TIMEOUT:I = 0x3a98

.field private static mInstance:Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;


# instance fields
.field protected client:Lokhttp3/OkHttpClient;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getClient()Lokhttp3/OkHttpClient;
    .registers 6

    .prologue
    .line 54
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;->client:Lokhttp3/OkHttpClient;

    if-nez v0, :cond_52

    .line 55
    new-instance v1, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v1}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    .line 58
    const/4 v0, 0x1

    :try_start_a
    new-array v0, v0, [Ljavax/net/ssl/TrustManager;

    const/4 v2, 0x0

    .line 59
    new-instance v3, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$1;

    invoke-direct {v3, p0}, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;)V

    aput-object v3, v0, v2

    .line 77
    const-string v2, "TLS"

    invoke-static {v2}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v2

    .line 78
    const/4 v3, 0x0

    new-instance v4, Ljava/security/SecureRandom;

    invoke-direct {v4}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v2, v3, v0, v4}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 79
    invoke-virtual {v2}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v2

    .line 80
    const/4 v3, 0x0

    aget-object v0, v0, v3

    check-cast v0, Ljavax/net/ssl/X509TrustManager;

    invoke-virtual {v1, v2, v0}, Lokhttp3/OkHttpClient$Builder;->sslSocketFactory(Ljavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/X509TrustManager;)Lokhttp3/OkHttpClient$Builder;

    .line 81
    const-wide/16 v2, 0x3a98

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v2, v3, v0}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    .line 82
    const-wide/16 v2, 0x61a8

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v2, v3, v0}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    .line 83
    const-wide/16 v2, 0x61a8

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v2, v3, v0}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    .line 84
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$2;

    invoke-direct {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;)V

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient$Builder;->hostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)Lokhttp3/OkHttpClient$Builder;
    :try_end_4c
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_4c} :catch_55

    .line 93
    :goto_4c
    invoke-virtual {v1}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;->client:Lokhttp3/OkHttpClient;

    .line 96
    :cond_52
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;->client:Lokhttp3/OkHttpClient;

    return-object v0

    :catch_55
    move-exception v0

    goto :goto_4c
.end method

.method public static declared-synchronized getInstance()Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;
    .registers 2

    .prologue
    .line 47
    const-class v1, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;->mInstance:Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;

    if-nez v0, :cond_e

    .line 48
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;

    invoke-direct {v0}, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;-><init>()V

    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;->mInstance:Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;

    .line 50
    :cond_e
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;->mInstance:Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_12

    monitor-exit v1

    return-object v0

    .line 47
    :catchall_12
    move-exception v0

    monitor-exit v1

    throw v0
.end method


# virtual methods
.method public execute(Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;)V
    .registers 12

    .prologue
    .line 100
    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    .line 101
    new-instance v3, Lokhttp3/Headers$Builder;

    invoke-direct {v3}, Lokhttp3/Headers$Builder;-><init>()V

    .line 103
    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->getHeaders()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    if-lez v0, :cond_26

    .line 104
    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->getHeaders()Ljava/util/HashMap;

    move-result-object v0

    .line 106
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_20
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_80

    .line 112
    :cond_26
    :try_start_26
    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->getRequestType()I

    move-result v0

    if-nez v0, :cond_11d

    .line 113
    const-string v0, "GET"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_31} :catch_ae

    move-result v0

    if-eqz v0, :cond_cf

    .line 117
    :try_start_34
    invoke-static {p3}, Lokhttp3/HttpUrl;->parse(Ljava/lang/String;)Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/HttpUrl;->newBuilder()Lokhttp3/HttpUrl$Builder;
    :try_end_3b
    .catch Ljava/lang/NullPointerException; {:try_start_34 .. :try_end_3b} :catch_98
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_3b} :catch_ae

    move-result-object v4

    .line 122
    :try_start_3c
    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->getParams()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    if-lez v0, :cond_58

    .line 123
    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->getParams()Ljava/util/HashMap;

    move-result-object v0

    .line 125
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_52
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b7

    .line 130
    :cond_58
    invoke-virtual {v4}, Lokhttp3/HttpUrl$Builder;->build()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v2, v0}, Lokhttp3/Request$Builder;->url(Lokhttp3/HttpUrl;)Lokhttp3/Request$Builder;

    move-result-object v0

    invoke-virtual {v3}, Lokhttp3/Headers$Builder;->build()Lokhttp3/Headers;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->headers(Lokhttp3/Headers;)Lokhttp3/Request$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    .line 155
    :goto_6b
    invoke-virtual {v2}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 157
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v1

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;

    invoke-direct {v1, p0, p1, p5, p4}, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;-><init>(Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V
    :try_end_7f
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_7f} :catch_ae

    .line 187
    :goto_7f
    return-void

    .line 106
    :cond_80
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 107
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v1, v0}, Lokhttp3/Headers$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Headers$Builder;

    goto :goto_20

    .line 119
    :catch_98
    move-exception v0

    :try_start_99
    new-instance v0, Ljava/lang/NullPointerException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unexpected url: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_ae
    .catch Ljava/lang/Exception; {:try_start_99 .. :try_end_ae} :catch_ae

    .line 184
    :catch_ae
    move-exception v0

    .line 185
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p5, p4, v0}, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;->onErrorResponse(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7f

    .line 125
    :cond_b7
    :try_start_b7
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 126
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v1, v0}, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    goto :goto_52

    .line 132
    :cond_cf
    new-instance v4, Lokhttp3/FormBody$Builder;

    invoke-direct {v4}, Lokhttp3/FormBody$Builder;-><init>()V

    .line 133
    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->getParams()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    if-lez v0, :cond_f0

    .line 134
    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->getParams()Ljava/util/HashMap;

    move-result-object v0

    .line 136
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_ea
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_105

    .line 141
    :cond_f0
    invoke-virtual {v4}, Lokhttp3/FormBody$Builder;->build()Lokhttp3/FormBody;

    move-result-object v0

    .line 143
    invoke-virtual {v2, p3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    invoke-virtual {v3}, Lokhttp3/Headers$Builder;->build()Lokhttp3/Headers;

    move-result-object v3

    invoke-virtual {v1, v3}, Lokhttp3/Request$Builder;->headers(Lokhttp3/Headers;)Lokhttp3/Request$Builder;

    move-result-object v1

    invoke-virtual {v1, p2, v0}, Lokhttp3/Request$Builder;->method(Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    goto/16 :goto_6b

    .line 136
    :cond_105
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 137
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v1, v0}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    goto :goto_ea

    .line 146
    :cond_11d
    const-string v0, "application/json"

    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {p1}, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->getParams()Ljava/util/HashMap;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/RequestBody;

    move-result-object v0

    .line 148
    const-string v1, "GET"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14d

    .line 149
    invoke-virtual {v2, p3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    invoke-virtual {v3}, Lokhttp3/Headers$Builder;->build()Lokhttp3/Headers;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->headers(Lokhttp3/Headers;)Lokhttp3/Request$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    goto/16 :goto_6b

    .line 151
    :cond_14d
    invoke-virtual {v2, p3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    invoke-virtual {v3}, Lokhttp3/Headers$Builder;->build()Lokhttp3/Headers;

    move-result-object v3

    invoke-virtual {v1, v3}, Lokhttp3/Request$Builder;->headers(Lokhttp3/Headers;)Lokhttp3/Request$Builder;

    move-result-object v1

    invoke-virtual {v1, p2, v0}, Lokhttp3/Request$Builder;->method(Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;
    :try_end_15c
    .catch Ljava/lang/Exception; {:try_start_b7 .. :try_end_15c} :catch_ae

    goto/16 :goto_6b
.end method

###### Class com.jatodoshackers.returnsffh4v151.RequestNetworkController.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.RequestNetworkController$1)
.class Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$1;
.super Ljava/lang/Object;
.source "RequestNetworkController.java"

# interfaces
.implements Ljavax/net/ssl/X509TrustManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;->getClient()Lokhttp3/OkHttpClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;)V
    .registers 2

    .prologue
    .line 59
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public checkClientTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .prologue
    .line 63
    return-void
.end method

.method public checkServerTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .prologue
    .line 68
    return-void
.end method

.method public getAcceptedIssuers()[Ljava/security/cert/X509Certificate;
    .registers 2

    .prologue
    .line 72
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/security/cert/X509Certificate;

    return-object v0
.end method

###### Class com.jatodoshackers.returnsffh4v151.RequestNetworkController.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.RequestNetworkController$2)
.class Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$2;
.super Ljava/lang/Object;
.source "RequestNetworkController.java"

# interfaces
.implements Ljavax/net/ssl/HostnameVerifier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;->getClient()Lokhttp3/OkHttpClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;)V
    .registers 2

    .prologue
    .line 84
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
    .registers 4

    .prologue
    .line 87
    const/4 v0, 0x1

    return v0
.end method

###### Class com.jatodoshackers.returnsffh4v151.RequestNetworkController.AnonymousClass3 (com.jatodoshackers.returnsffh4v151.RequestNetworkController$3)
.class Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;
.super Ljava/lang/Object;
.source "RequestNetworkController.java"

# interfaces
.implements Lokhttp3/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;->execute(Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;

.field private final synthetic val$requestListener:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;

.field private final synthetic val$requestNetwork:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;

.field private final synthetic val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 157
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;->val$requestNetwork:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;->val$requestListener:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;->val$tag:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .registers 7

    .prologue
    .line 160
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;->val$requestNetwork:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$1;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;->val$requestListener:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;->val$tag:Ljava/lang/String;

    invoke-direct {v1, p0, v2, v3, p2}, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;Ljava/lang/String;Ljava/io/IOException;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 166
    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 170
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 171
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;->val$requestNetwork:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->getActivity()Landroid/app/Activity;

    move-result-object v6

    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$2;

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;->val$requestListener:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;->val$tag:Ljava/lang/String;

    move-object v1, p0

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;Lokhttp3/Response;Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 182
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.RequestNetworkController.AnonymousClass3.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.RequestNetworkController$3$1)
.class Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$1;
.super Ljava/lang/Object;
.source "RequestNetworkController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;->onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;

.field private final synthetic val$e:Ljava/io/IOException;

.field private final synthetic val$requestListener:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;

.field private final synthetic val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;Ljava/lang/String;Ljava/io/IOException;)V
    .registers 5

    .prologue
    .line 160
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$1;->this$1:Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$1;->val$requestListener:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$1;->val$tag:Ljava/lang/String;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$1;->val$e:Ljava/io/IOException;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 163
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$1;->val$requestListener:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$1;->val$tag:Ljava/lang/String;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$1;->val$e:Ljava/io/IOException;

    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;->onErrorResponse(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.RequestNetworkController.AnonymousClass3.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.RequestNetworkController$3$2)
.class Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$2;
.super Ljava/lang/Object;
.source "RequestNetworkController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;->onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;

.field private final synthetic val$requestListener:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;

.field private final synthetic val$response:Lokhttp3/Response;

.field private final synthetic val$responseBody:Ljava/lang/String;

.field private final synthetic val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;Lokhttp3/Response;Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 171
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$2;->this$1:Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$2;->val$response:Lokhttp3/Response;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$2;->val$requestListener:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;

    iput-object p4, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$2;->val$tag:Ljava/lang/String;

    iput-object p5, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$2;->val$responseBody:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 174
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$2;->val$response:Lokhttp3/Response;

    invoke-virtual {v0}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object v2

    .line 175
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 176
    invoke-virtual {v2}, Lokhttp3/Headers;->names()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_13
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_23

    .line 179
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$2;->val$requestListener:Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$2;->val$tag:Ljava/lang/String;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController$3$2;->val$responseBody:Ljava/lang/String;

    invoke-interface {v0, v1, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;->onResponse(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V

    .line 180
    return-void

    .line 176
    :cond_23
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 177
    invoke-virtual {v2, v0}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_37

    invoke-virtual {v2, v0}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_33
    invoke-virtual {v3, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_13

    :cond_37
    const-string v1, "null"

    goto :goto_33
.end method
