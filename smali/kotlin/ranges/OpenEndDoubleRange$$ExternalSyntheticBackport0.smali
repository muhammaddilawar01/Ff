###### Class kotlin.ranges.OpenEndDoubleRange$$ExternalSyntheticBackport0 (kotlin.ranges.OpenEndDoubleRange$$ExternalSyntheticBackport0)
.class public final synthetic Lkotlin/ranges/OpenEndDoubleRange$$ExternalSyntheticBackport0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# annotations
.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x1e
    versionHash = "a094cd79adefa6fbf3669589d7b19cca3f0130aceb9197528bed23802e4572c4"
.end annotation


# direct methods
.method public static synthetic m(D)I
    .registers 4

    .line 0
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide p0

    const/16 v0, 0x20

    ushr-long v0, p0, v0

    xor-long/2addr p0, v0

    long-to-int p1, p0

    return p1
.end method
