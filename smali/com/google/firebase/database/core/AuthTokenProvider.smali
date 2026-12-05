###### Class com.google.firebase.database.core.AuthTokenProvider (com.google.firebase.database.core.AuthTokenProvider)
.class public interface abstract Lcom/google/firebase/database/core/AuthTokenProvider;
.super Ljava/lang/Object;
.source "AuthTokenProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/firebase/database/core/AuthTokenProvider$TokenChangeListener;,
        Lcom/google/firebase/database/core/AuthTokenProvider$GetTokenCompletionListener;
    }
.end annotation


# virtual methods
.method public abstract addTokenChangeListener(Ljava/util/concurrent/ExecutorService;Lcom/google/firebase/database/core/AuthTokenProvider$TokenChangeListener;)V
.end method

.method public abstract getToken(ZLcom/google/firebase/database/core/AuthTokenProvider$GetTokenCompletionListener;)V
.end method

.method public abstract removeTokenChangeListener(Lcom/google/firebase/database/core/AuthTokenProvider$TokenChangeListener;)V
.end method

###### Class com.google.firebase.database.core.AuthTokenProvider.GetTokenCompletionListener (com.google.firebase.database.core.AuthTokenProvider$GetTokenCompletionListener)
.class public interface abstract Lcom/google/firebase/database/core/AuthTokenProvider$GetTokenCompletionListener;
.super Ljava/lang/Object;
.source "AuthTokenProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/firebase/database/core/AuthTokenProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "GetTokenCompletionListener"
.end annotation


# virtual methods
.method public abstract onError(Ljava/lang/String;)V
.end method

.method public abstract onSuccess(Ljava/lang/String;)V
.end method

###### Class com.google.firebase.database.core.AuthTokenProvider.TokenChangeListener (com.google.firebase.database.core.AuthTokenProvider$TokenChangeListener)
.class public interface abstract Lcom/google/firebase/database/core/AuthTokenProvider$TokenChangeListener;
.super Ljava/lang/Object;
.source "AuthTokenProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/firebase/database/core/AuthTokenProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "TokenChangeListener"
.end annotation


# virtual methods
.method public abstract onTokenChange()V
.end method

.method public abstract onTokenChange(Ljava/lang/String;)V
.end method
