###### Class androidx.core.os.OutcomeReceiverCompat (androidx.core.os.OutcomeReceiverCompat)
.class public interface abstract Landroidx/core/os/OutcomeReceiverCompat;
.super Ljava/lang/Object;
.source "OutcomeReceiverCompat.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<R:",
        "Ljava/lang/Object;",
        "E:",
        "Ljava/lang/Throwable;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract onError(Ljava/lang/Throwable;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation
.end method

.method public abstract onResult(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TR;)V"
        }
    .end annotation
.end method

###### Class androidx.core.os.OutcomeReceiverCompat.CC (androidx.core.os.OutcomeReceiverCompat$-CC)
.class public final synthetic Landroidx/core/os/OutcomeReceiverCompat$-CC;
.super Ljava/lang/Object;
.source "OutcomeReceiverCompat.java"


# annotations
.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0xa
    versionHash = "a094cd79adefa6fbf3669589d7b19cca3f0130aceb9197528bed23802e4572c4"
.end annotation


# direct methods
.method public static $default$onError(Landroidx/core/os/OutcomeReceiverCompat;Ljava/lang/Throwable;)V
    .registers 2
    .param p0, "_this"    # Landroidx/core/os/OutcomeReceiverCompat;

    .line 0
    return-void
.end method
