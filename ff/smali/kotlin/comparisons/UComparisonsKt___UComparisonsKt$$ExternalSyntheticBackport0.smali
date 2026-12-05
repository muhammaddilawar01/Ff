###### Class kotlin.comparisons.UComparisonsKt___UComparisonsKt$$ExternalSyntheticBackport0 (kotlin.comparisons.UComparisonsKt___UComparisonsKt$$ExternalSyntheticBackport0)
.class public final synthetic Lkotlin/comparisons/UComparisonsKt___UComparisonsKt$$ExternalSyntheticBackport0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# annotations
.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1e
    versionHash = "a094cd79adefa6fbf3669589d7b19cca3f0130aceb9197528bed23802e4572c4"
.end annotation


# direct methods
.method public static synthetic m(II)I
    .registers 3

    .line 0
    const/high16 v0, -0x80000000

    xor-int/2addr p0, v0

    xor-int/2addr p1, v0

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method
