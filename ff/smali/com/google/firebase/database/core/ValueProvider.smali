###### Class com.google.firebase.database.core.ValueProvider (com.google.firebase.database.core.ValueProvider)
.class abstract Lcom/google/firebase/database/core/ValueProvider;
.super Ljava/lang/Object;
.source "ValueProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/firebase/database/core/ValueProvider$DeferredValueProvider;,
        Lcom/google/firebase/database/core/ValueProvider$ExistingValueProvider;
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract getImmediateChild(Lcom/google/firebase/database/snapshot/ChildKey;)Lcom/google/firebase/database/core/ValueProvider;
.end method

.method public abstract node()Lcom/google/firebase/database/snapshot/Node;
.end method

###### Class com.google.firebase.database.core.ValueProvider.DeferredValueProvider (com.google.firebase.database.core.ValueProvider$DeferredValueProvider)
.class public Lcom/google/firebase/database/core/ValueProvider$DeferredValueProvider;
.super Lcom/google/firebase/database/core/ValueProvider;
.source "ValueProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/firebase/database/core/ValueProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DeferredValueProvider"
.end annotation


# instance fields
.field private final path:Lcom/google/firebase/database/core/Path;

.field private final syncTree:Lcom/google/firebase/database/core/SyncTree;


# direct methods
.method constructor <init>(Lcom/google/firebase/database/core/SyncTree;Lcom/google/firebase/database/core/Path;)V
    .registers 3

    .line 63
    invoke-direct {p0}, Lcom/google/firebase/database/core/ValueProvider;-><init>()V

    .line 64
    iput-object p1, p0, Lcom/google/firebase/database/core/ValueProvider$DeferredValueProvider;->syncTree:Lcom/google/firebase/database/core/SyncTree;

    .line 65
    iput-object p2, p0, Lcom/google/firebase/database/core/ValueProvider$DeferredValueProvider;->path:Lcom/google/firebase/database/core/Path;

    return-void
.end method


# virtual methods
.method public getImmediateChild(Lcom/google/firebase/database/snapshot/ChildKey;)Lcom/google/firebase/database/core/ValueProvider;
    .registers 4

    .line 70
    iget-object v0, p0, Lcom/google/firebase/database/core/ValueProvider$DeferredValueProvider;->path:Lcom/google/firebase/database/core/Path;

    invoke-virtual {v0, p1}, Lcom/google/firebase/database/core/Path;->child(Lcom/google/firebase/database/snapshot/ChildKey;)Lcom/google/firebase/database/core/Path;

    move-result-object p1

    .line 71
    new-instance v0, Lcom/google/firebase/database/core/ValueProvider$DeferredValueProvider;

    iget-object v1, p0, Lcom/google/firebase/database/core/ValueProvider$DeferredValueProvider;->syncTree:Lcom/google/firebase/database/core/SyncTree;

    invoke-direct {v0, v1, p1}, Lcom/google/firebase/database/core/ValueProvider$DeferredValueProvider;-><init>(Lcom/google/firebase/database/core/SyncTree;Lcom/google/firebase/database/core/Path;)V

    return-object v0
.end method

.method public node()Lcom/google/firebase/database/snapshot/Node;
    .registers 4

    .line 76
    iget-object v0, p0, Lcom/google/firebase/database/core/ValueProvider$DeferredValueProvider;->syncTree:Lcom/google/firebase/database/core/SyncTree;

    iget-object v1, p0, Lcom/google/firebase/database/core/ValueProvider$DeferredValueProvider;->path:Lcom/google/firebase/database/core/Path;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v1, v2}, Lcom/google/firebase/database/core/SyncTree;->calcCompleteEventCache(Lcom/google/firebase/database/core/Path;Ljava/util/List;)Lcom/google/firebase/database/snapshot/Node;

    move-result-object v0

    return-object v0
.end method

###### Class com.google.firebase.database.core.ValueProvider.ExistingValueProvider (com.google.firebase.database.core.ValueProvider$ExistingValueProvider)
.class public Lcom/google/firebase/database/core/ValueProvider$ExistingValueProvider;
.super Lcom/google/firebase/database/core/ValueProvider;
.source "ValueProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/firebase/database/core/ValueProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ExistingValueProvider"
.end annotation


# instance fields
.field private final node:Lcom/google/firebase/database/snapshot/Node;


# direct methods
.method constructor <init>(Lcom/google/firebase/database/snapshot/Node;)V
    .registers 2

    .line 41
    invoke-direct {p0}, Lcom/google/firebase/database/core/ValueProvider;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/google/firebase/database/core/ValueProvider$ExistingValueProvider;->node:Lcom/google/firebase/database/snapshot/Node;

    return-void
.end method


# virtual methods
.method public getImmediateChild(Lcom/google/firebase/database/snapshot/ChildKey;)Lcom/google/firebase/database/core/ValueProvider;
    .registers 3

    .line 47
    iget-object v0, p0, Lcom/google/firebase/database/core/ValueProvider$ExistingValueProvider;->node:Lcom/google/firebase/database/snapshot/Node;

    invoke-interface {v0, p1}, Lcom/google/firebase/database/snapshot/Node;->getImmediateChild(Lcom/google/firebase/database/snapshot/ChildKey;)Lcom/google/firebase/database/snapshot/Node;

    move-result-object p1

    .line 48
    new-instance v0, Lcom/google/firebase/database/core/ValueProvider$ExistingValueProvider;

    invoke-direct {v0, p1}, Lcom/google/firebase/database/core/ValueProvider$ExistingValueProvider;-><init>(Lcom/google/firebase/database/snapshot/Node;)V

    return-object v0
.end method

.method public node()Lcom/google/firebase/database/snapshot/Node;
    .registers 2

    .line 53
    iget-object v0, p0, Lcom/google/firebase/database/core/ValueProvider$ExistingValueProvider;->node:Lcom/google/firebase/database/snapshot/Node;

    return-object v0
.end method
