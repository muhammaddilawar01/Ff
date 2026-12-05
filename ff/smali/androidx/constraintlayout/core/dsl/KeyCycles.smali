###### Class androidx.constraintlayout.core.dsl.KeyCycles (androidx.constraintlayout.core.dsl.KeyCycles)
.class public Landroidx/constraintlayout/core/dsl/KeyCycles;
.super Landroidx/constraintlayout/core/dsl/KeyAttributes;
.source "KeyCycles.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;
    }
.end annotation


# instance fields
.field private mWaveOffset:[F

.field private mWavePeriod:[F

.field private mWavePhase:[F

.field private mWaveShape:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;


# direct methods
.method varargs constructor <init>(I[Ljava/lang/String;)V
    .registers 3

    .line 42
    invoke-direct {p0, p1, p2}, Landroidx/constraintlayout/core/dsl/KeyAttributes;-><init>(I[Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 36
    iput-object p1, p0, Landroidx/constraintlayout/core/dsl/KeyCycles;->mWaveShape:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    .line 37
    iput-object p1, p0, Landroidx/constraintlayout/core/dsl/KeyCycles;->mWavePeriod:[F

    .line 38
    iput-object p1, p0, Landroidx/constraintlayout/core/dsl/KeyCycles;->mWaveOffset:[F

    .line 39
    iput-object p1, p0, Landroidx/constraintlayout/core/dsl/KeyCycles;->mWavePhase:[F

    .line 43
    const-string p1, "KeyCycle"

    iput-object p1, p0, Landroidx/constraintlayout/core/dsl/KeyCycles;->TYPE:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected attributesToString(Ljava/lang/StringBuilder;)V
    .registers 4

    .line 80
    invoke-super {p0, p1}, Landroidx/constraintlayout/core/dsl/KeyAttributes;->attributesToString(Ljava/lang/StringBuilder;)V

    .line 82
    iget-object v0, p0, Landroidx/constraintlayout/core/dsl/KeyCycles;->mWaveShape:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    if-eqz v0, :cond_16

    .line 83
    const-string v0, "shape:\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Landroidx/constraintlayout/core/dsl/KeyCycles;->mWaveShape:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "\',\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    :cond_16
    const-string v0, "period"

    iget-object v1, p0, Landroidx/constraintlayout/core/dsl/KeyCycles;->mWavePeriod:[F

    invoke-virtual {p0, p1, v0, v1}, Landroidx/constraintlayout/core/dsl/KeyCycles;->append(Ljava/lang/StringBuilder;Ljava/lang/String;[F)V

    .line 86
    const-string v0, "offset"

    iget-object v1, p0, Landroidx/constraintlayout/core/dsl/KeyCycles;->mWaveOffset:[F

    invoke-virtual {p0, p1, v0, v1}, Landroidx/constraintlayout/core/dsl/KeyCycles;->append(Ljava/lang/StringBuilder;Ljava/lang/String;[F)V

    .line 87
    const-string v0, "phase"

    iget-object v1, p0, Landroidx/constraintlayout/core/dsl/KeyCycles;->mWavePhase:[F

    invoke-virtual {p0, p1, v0, v1}, Landroidx/constraintlayout/core/dsl/KeyCycles;->append(Ljava/lang/StringBuilder;Ljava/lang/String;[F)V

    return-void
.end method

.method public getWaveOffset()[F
    .registers 2

    .line 63
    iget-object v0, p0, Landroidx/constraintlayout/core/dsl/KeyCycles;->mWaveOffset:[F

    return-object v0
.end method

.method public getWavePeriod()[F
    .registers 2

    .line 55
    iget-object v0, p0, Landroidx/constraintlayout/core/dsl/KeyCycles;->mWavePeriod:[F

    return-object v0
.end method

.method public getWavePhase()[F
    .registers 2

    .line 71
    iget-object v0, p0, Landroidx/constraintlayout/core/dsl/KeyCycles;->mWavePhase:[F

    return-object v0
.end method

.method public getWaveShape()Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;
    .registers 2

    .line 47
    iget-object v0, p0, Landroidx/constraintlayout/core/dsl/KeyCycles;->mWaveShape:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    return-object v0
.end method

.method public varargs setWaveOffset([F)V
    .registers 2

    .line 67
    iput-object p1, p0, Landroidx/constraintlayout/core/dsl/KeyCycles;->mWaveOffset:[F

    return-void
.end method

.method public varargs setWavePeriod([F)V
    .registers 2

    .line 59
    iput-object p1, p0, Landroidx/constraintlayout/core/dsl/KeyCycles;->mWavePeriod:[F

    return-void
.end method

.method public varargs setWavePhase([F)V
    .registers 2

    .line 75
    iput-object p1, p0, Landroidx/constraintlayout/core/dsl/KeyCycles;->mWavePhase:[F

    return-void
.end method

.method public setWaveShape(Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;)V
    .registers 2

    .line 51
    iput-object p1, p0, Landroidx/constraintlayout/core/dsl/KeyCycles;->mWaveShape:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    return-void
.end method

###### Class androidx.constraintlayout.core.dsl.KeyCycles.Wave (androidx.constraintlayout.core.dsl.KeyCycles$Wave)
.class public final enum Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;
.super Ljava/lang/Enum;
.source "KeyCycles.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/constraintlayout/core/dsl/KeyCycles;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Wave"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

.field public static final enum COS:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

.field public static final enum REVERSE_SAW:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

.field public static final enum SAW:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

.field public static final enum SIN:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

.field public static final enum SQUARE:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

.field public static final enum TRIANGLE:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;


# direct methods
.method private static synthetic $values()[Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;
    .registers 3

    const/4 v0, 0x6

    .line 27
    new-array v0, v0, [Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    sget-object v1, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;->SIN:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;->SQUARE:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;->TRIANGLE:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;->SAW:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;->REVERSE_SAW:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;->COS:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 28
    new-instance v0, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    const-string v1, "SIN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;->SIN:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    .line 29
    new-instance v0, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    const-string v1, "SQUARE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;->SQUARE:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    .line 30
    new-instance v0, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    const-string v1, "TRIANGLE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;->TRIANGLE:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    .line 31
    new-instance v0, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    const-string v1, "SAW"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;->SAW:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    .line 32
    new-instance v0, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    const-string v1, "REVERSE_SAW"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;->REVERSE_SAW:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    .line 33
    new-instance v0, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    const-string v1, "COS"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;->COS:Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    .line 27
    invoke-static {}, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;->$values()[Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    move-result-object v0

    sput-object v0, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;->$VALUES:[Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 27
    const-class v0, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    return-object p0
.end method

.method public static values()[Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;
    .registers 1

    .line 27
    sget-object v0, Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;->$VALUES:[Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    invoke-virtual {v0}, [Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroidx/constraintlayout/core/dsl/KeyCycles$Wave;

    return-object v0
.end method
