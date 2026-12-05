###### Class kotlin.comparisons.UComparisonsKt___UComparisonsKt$$ExternalSyntheticBackport1 (kotlin.comparisons.UComparisonsKt___UComparisonsKt$$ExternalSyntheticBackport1)
.class public final synthetic Lkotlin/comparisons/UComparisonsKt___UComparisonsKt$$ExternalSyntheticBackport1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# annotations
.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1e
    versionHash = "a094cd79adefa6fbf3669589d7b19cca3f0130aceb9197528bed23802e4572c4"
.end annotation


# direct methods
.method public static synthetic m(JJ)I
    .registers 6

    .line 0
    const-wide/high16 v0, -0x8000000000000000L

    xor-long/2addr p0, v0

    xor-long/2addr p2, v0

    invoke-static {p0, p1, p2, p3}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method
