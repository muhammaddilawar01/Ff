###### Class com.google.firebase.database.core.utilities.DefaultClock (com.google.firebase.database.core.utilities.DefaultClock)
.class public Lcom/google/firebase/database/core/utilities/DefaultClock;
.super Ljava/lang/Object;
.source "DefaultClock.java"

# interfaces
.implements Lcom/google/firebase/database/core/utilities/Clock;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public millis()J
    .registers 3

    .line 20
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method
