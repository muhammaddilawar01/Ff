###### Class com.jatodoshackers.returnsffh4v151.RequestNetwork (com.jatodoshackers.returnsffh4v151.RequestNetwork)
.class public Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;
.super Ljava/lang/Object;
.source "RequestNetwork.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;
    }
.end annotation


# instance fields
.field private activity:Landroid/app/Activity;

.field private headers:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private params:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private requestType:I


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->params:Ljava/util/HashMap;

    .line 9
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->headers:Ljava/util/HashMap;

    .line 13
    const/4 v0, 0x0

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->requestType:I

    .line 16
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->activity:Landroid/app/Activity;

    .line 17
    return-void
.end method


# virtual methods
.method public getActivity()Landroid/app/Activity;
    .registers 2

    .prologue
    .line 37
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->activity:Landroid/app/Activity;

    return-object v0
.end method

.method public getHeaders()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .prologue
    .line 33
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->headers:Ljava/util/HashMap;

    return-object v0
.end method

.method public getParams()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .prologue
    .line 29
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->params:Ljava/util/HashMap;

    return-object v0
.end method

.method public getRequestType()I
    .registers 2

    .prologue
    .line 41
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->requestType:I

    return v0
.end method

.method public setHeaders(Ljava/util/HashMap;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 20
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->headers:Ljava/util/HashMap;

    .line 21
    return-void
.end method

.method public setParams(Ljava/util/HashMap;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;I)V"
        }
    .end annotation

    .prologue
    .line 24
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->params:Ljava/util/HashMap;

    .line 25
    iput p2, p0, Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;->requestType:I

    .line 26
    return-void
.end method

.method public startRequestNetwork(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;)V
    .registers 11

    .prologue
    .line 45
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;->getInstance()Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;

    move-result-object v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/jatodoshackers/returnsffh4v151/RequestNetworkController;->execute(Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;)V

    .line 46
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.RequestNetwork.RequestListener (com.jatodoshackers.returnsffh4v151.RequestNetwork$RequestListener)
.class public interface abstract Lcom/jatodoshackers/returnsffh4v151/RequestNetwork$RequestListener;
.super Ljava/lang/Object;
.source "RequestNetwork.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/RequestNetwork;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "RequestListener"
.end annotation


# virtual methods
.method public abstract onErrorResponse(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract onResponse(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation
.end method
