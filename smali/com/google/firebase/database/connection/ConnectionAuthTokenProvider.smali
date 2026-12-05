###### Class com.google.firebase.database.connection.ConnectionAuthTokenProvider (com.google.firebase.database.connection.ConnectionAuthTokenProvider)
.class public interface abstract Lcom/google/firebase/database/connection/ConnectionAuthTokenProvider;
.super Ljava/lang/Object;
.source "ConnectionAuthTokenProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/firebase/database/connection/ConnectionAuthTokenProvider$GetTokenCallback;
    }
.end annotation


# virtual methods
.method public abstract getToken(ZLcom/google/firebase/database/connection/ConnectionAuthTokenProvider$GetTokenCallback;)V
.end method

###### Class com.google.firebase.database.connection.ConnectionAuthTokenProvider.GetTokenCallback (com.google.firebase.database.connection.ConnectionAuthTokenProvider$GetTokenCallback)
.class public interface abstract Lcom/google/firebase/database/connection/ConnectionAuthTokenProvider$GetTokenCallback;
.super Ljava/lang/Object;
.source "ConnectionAuthTokenProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/firebase/database/connection/ConnectionAuthTokenProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "GetTokenCallback"
.end annotation


# virtual methods
.method public abstract onError(Ljava/lang/String;)V
.end method

.method public abstract onSuccess(Ljava/lang/String;)V
.end method
