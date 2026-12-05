###### Class com.google.firebase.database.core.view.filter.NodeFilter (com.google.firebase.database.core.view.filter.NodeFilter)
.class public interface abstract Lcom/google/firebase/database/core/view/filter/NodeFilter;
.super Ljava/lang/Object;
.source "NodeFilter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/firebase/database/core/view/filter/NodeFilter$CompleteChildSource;
    }
.end annotation


# virtual methods
.method public abstract filtersNodes()Z
.end method

.method public abstract getIndex()Lcom/google/firebase/database/snapshot/Index;
.end method

.method public abstract getIndexedFilter()Lcom/google/firebase/database/core/view/filter/NodeFilter;
.end method

.method public abstract updateChild(Lcom/google/firebase/database/snapshot/IndexedNode;Lcom/google/firebase/database/snapshot/ChildKey;Lcom/google/firebase/database/snapshot/Node;Lcom/google/firebase/database/core/Path;Lcom/google/firebase/database/core/view/filter/NodeFilter$CompleteChildSource;Lcom/google/firebase/database/core/view/filter/ChildChangeAccumulator;)Lcom/google/firebase/database/snapshot/IndexedNode;
.end method

.method public abstract updateFullNode(Lcom/google/firebase/database/snapshot/IndexedNode;Lcom/google/firebase/database/snapshot/IndexedNode;Lcom/google/firebase/database/core/view/filter/ChildChangeAccumulator;)Lcom/google/firebase/database/snapshot/IndexedNode;
.end method

.method public abstract updatePriority(Lcom/google/firebase/database/snapshot/IndexedNode;Lcom/google/firebase/database/snapshot/Node;)Lcom/google/firebase/database/snapshot/IndexedNode;
.end method

###### Class com.google.firebase.database.core.view.filter.NodeFilter.CompleteChildSource (com.google.firebase.database.core.view.filter.NodeFilter$CompleteChildSource)
.class public interface abstract Lcom/google/firebase/database/core/view/filter/NodeFilter$CompleteChildSource;
.super Ljava/lang/Object;
.source "NodeFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/firebase/database/core/view/filter/NodeFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "CompleteChildSource"
.end annotation


# virtual methods
.method public abstract getChildAfterChild(Lcom/google/firebase/database/snapshot/Index;Lcom/google/firebase/database/snapshot/NamedNode;Z)Lcom/google/firebase/database/snapshot/NamedNode;
.end method

.method public abstract getCompleteChild(Lcom/google/firebase/database/snapshot/ChildKey;)Lcom/google/firebase/database/snapshot/Node;
.end method
