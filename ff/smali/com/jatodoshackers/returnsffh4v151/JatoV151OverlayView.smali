###### Class com.jatodoshackers.returnsffh4v151.JatoV151OverlayView (com.jatodoshackers.returnsffh4v151.JatoV151OverlayView)
.class public final Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;
.super Ljava/lang/Object;
.source "JatoV151OverlayView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;,
        Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$IntConsumer;
    }
.end annotation


# instance fields
.field private final aimShot:Landroid/widget/Switch;

.field private final aimbot:Landroid/widget/Switch;

.field private draggedParams:Landroid/view/WindowManager$LayoutParams;

.field private draggedWindow:Landroid/view/View;

.field private final expiry:Landroid/widget/TextView;

.field private final footerUser:Landroid/widget/TextView;

.field private final fov:Landroid/widget/SeekBar;

.field private fovDragging:Z

.field private final fovLabel:Landroid/widget/TextView;

.field private final handler:Landroid/os/Handler;

.field private final host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

.field private initialX:I

.field private initialY:I

.field private menuDragging:Z

.field private final root:Landroid/view/View;

.field private final showFov:Landroid/widget/Switch;

.field private startRawX:F

.field private startRawY:F

.field private final status:Landroid/widget/TextView;

.field private syncing:Z

.field private final timer:Ljava/lang/Runnable;

.field private final touchSlop:I

.field private touchedAt:J

.field private final user:Landroid/widget/TextView;

.field private final windowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;)V
    .registers 11

    .prologue
    const v2, 0x7f0801a7

    const v1, 0x7f0801a6

    const v7, 0x7f08019a

    const v5, 0x7f080199

    const/4 v6, 0x0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->handler:Landroid/os/Handler;

    .line 52
    iput-boolean v6, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->syncing:Z

    .line 53
    iput-boolean v6, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->fovDragging:Z

    .line 56
    iput-boolean v6, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->menuDragging:Z

    .line 61
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$1;

    invoke-direct {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->timer:Ljava/lang/Runnable;

    .line 67
    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    .line 68
    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->windowManager:Landroid/view/WindowManager;

    .line 69
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->touchSlop:I

    .line 70
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v3, 0x7f0b0073

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    .line 71
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    const v3, 0x7f0801b6

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->user:Landroid/widget/TextView;

    .line 72
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    const v3, 0x7f0801a5

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->footerUser:Landroid/widget/TextView;

    .line 73
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    const v3, 0x7f0801a1

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->expiry:Landroid/widget/TextView;

    .line 74
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    const v3, 0x7f0801b5

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->status:Landroid/widget/TextView;

    .line 75
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->fovLabel:Landroid/widget/TextView;

    .line 76
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->fov:Landroid/widget/SeekBar;

    .line 77
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->aimbot:Landroid/widget/Switch;

    .line 78
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    invoke-virtual {v0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->aimShot:Landroid/widget/Switch;

    .line 79
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    const v3, 0x7f0801a8

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->showFov:Landroid/widget/Switch;

    .line 80
    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    if-eqz v0, :cond_1cf

    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    array-length v0, v0

    if-lez v0, :cond_1cf

    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    aget-object v0, v0, v6

    move-object v3, v0

    .line 81
    :goto_c3
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    const v4, 0x7f080198

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 82
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    const v3, 0x7f0801ae

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    sget-object v4, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    const-string v0, "aimbot"

    invoke-direct {p0, v5, v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->bind(ILjava/lang/String;)V

    .line 84
    const-string v0, "aim_shot"

    invoke-direct {p0, v7, v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->bind(ILjava/lang/String;)V

    .line 85
    const v0, 0x7f0801a8

    const-string v3, "show_fov"

    invoke-direct {p0, v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->bind(ILjava/lang/String;)V

    .line 86
    const v0, 0x7f0801a0

    const-string v3, "esp_line"

    invoke-direct {p0, v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->bind(ILjava/lang/String;)V

    .line 87
    const v0, 0x7f08019e

    const-string v3, "esp_box"

    invoke-direct {p0, v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->bind(ILjava/lang/String;)V

    .line 88
    const v0, 0x7f08019f

    const-string v3, "esp_hp"

    invoke-direct {p0, v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->bind(ILjava/lang/String;)V

    .line 89
    const v0, 0x7f0801a2

    const-string v3, "fly"

    invoke-direct {p0, v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->bind(ILjava/lang/String;)V

    .line 90
    const v0, 0x7f0801b7

    const-string v3, "WallHack V2 (Pedras)"

    invoke-direct {p0, v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->bindUnavailable(ILjava/lang/String;)V

    .line 91
    const v0, 0x7f0801b8

    const-string v3, "WallHack V3"

    invoke-direct {p0, v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->bindUnavailable(ILjava/lang/String;)V

    .line 92
    const v0, 0x7f0801a9

    const-string v3, "GhostHack"

    invoke-direct {p0, v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->bindUnavailable(ILjava/lang/String;)V

    .line 93
    const v0, 0x7f0801b4

    const-string v3, "SpeedHack"

    invoke-direct {p0, v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->bindUnavailable(ILjava/lang/String;)V

    .line 94
    const v0, 0x7f0801af

    const-string v3, "Sem Neblina"

    invoke-direct {p0, v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->bindUnavailable(ILjava/lang/String;)V

    .line 95
    const v0, 0x7f08019b

    const-string v3, "Antitelamento"

    invoke-direct {p0, v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->bindUnavailable(ILjava/lang/String;)V

    .line 96
    const v0, 0x7f0801ad

    const-string v3, "invisible_icon"

    invoke-direct {p0, v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->bind(ILjava/lang/String;)V

    .line 97
    const-string v3, "Aim - FOV: "

    const/16 v4, 0x32

    new-instance v5, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$2;

    invoke-direct {v5, p0, p2}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;)V

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->bindSlider(IILjava/lang/String;ILcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$IntConsumer;)V

    .line 98
    const v1, 0x7f0801aa

    const v2, 0x7f0801ab

    const-string v3, "Altura: "

    new-instance v5, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$3;

    invoke-direct {v5, p0, p2}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$3;-><init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;)V

    move-object v0, p0

    move v4, v6

    invoke-direct/range {v0 .. v5}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->bindSlider(IILjava/lang/String;ILcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$IntConsumer;)V

    .line 99
    const v1, 0x7f0801b2

    const v2, 0x7f0801b3

    const-string v3, "Velocidade: "

    new-instance v5, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$4;

    invoke-direct {v5, p0, p2}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$4;-><init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;)V

    move-object v0, p0

    move v4, v6

    invoke-direct/range {v0 .. v5}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->bindSlider(IILjava/lang/String;ILcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$IntConsumer;)V

    .line 101
    const/4 v0, 0x2

    new-array v2, v0, [I

    fill-array-data v2, :array_1ee

    array-length v3, v2

    move v1, v6

    :goto_19d
    if-lt v1, v3, :cond_1d4

    .line 111
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    const v1, 0x7f0801b0

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$6;

    invoke-direct {v1, p0, p2}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$6;-><init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 114
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    const v1, 0x7f08019c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$7;

    invoke-direct {v1, p0, p2}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$7;-><init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$8;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$8;-><init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 122
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->refresh()V

    .line 123
    return-void

    .line 80
    :cond_1cf
    sget-object v0, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    move-object v3, v0

    goto/16 :goto_c3

    .line 101
    :cond_1d4
    aget v0, v2, v1

    .line 102
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    invoke-virtual {v4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 103
    invoke-virtual {v0, v6}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 104
    new-instance v4, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$5;

    invoke-direct {v4, p0, p2}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$5;-><init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;)V

    invoke-virtual {v0, v4}, Landroid/widget/SeekBar;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 101
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_19d

    nop

    :array_1ee
    .array-data 4
        0x7f0801aa
        0x7f0801b2
    .end array-data
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Landroid/view/View;
    .registers 2

    .prologue
    .line 46
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$1(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Landroid/os/Handler;
    .registers 2

    .prologue
    .line 48
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$10(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)I
    .registers 2

    .prologue
    .line 60
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->touchSlop:I

    return v0
.end method

.method static synthetic access$11(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Z
    .registers 2

    .prologue
    .line 166
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->captureCurrentPosition()Z

    move-result v0

    return v0
.end method

.method static synthetic access$12(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)I
    .registers 2

    .prologue
    .line 58
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->initialX:I

    return v0
.end method

.method static synthetic access$13(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)I
    .registers 2

    .prologue
    .line 58
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->initialY:I

    return v0
.end method

.method static synthetic access$14(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;II)V
    .registers 3

    .prologue
    .line 182
    invoke-direct {p0, p1, p2}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->movePanel(II)V

    return-void
.end method

.method static synthetic access$15(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Z
    .registers 2

    .prologue
    .line 52
    iget-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->syncing:Z

    return v0
.end method

.method static synthetic access$16(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Landroid/widget/Switch;
    .registers 2

    .prologue
    .line 50
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->aimbot:Landroid/widget/Switch;

    return-object v0
.end method

.method static synthetic access$17(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Z)V
    .registers 2

    .prologue
    .line 52
    iput-boolean p1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->syncing:Z

    return-void
.end method

.method static synthetic access$18(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;
    .registers 2

    .prologue
    .line 47
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    return-object v0
.end method

.method static synthetic access$19(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Z)V
    .registers 2

    .prologue
    .line 53
    iput-boolean p1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->fovDragging:Z

    return-void
.end method

.method static synthetic access$2(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Ljava/lang/Runnable;
    .registers 2

    .prologue
    .line 61
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->timer:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$3(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;J)V
    .registers 4

    .prologue
    .line 59
    iput-wide p1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->touchedAt:J

    return-void
.end method

.method static synthetic access$4(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;F)V
    .registers 2

    .prologue
    .line 57
    iput p1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->startRawX:F

    return-void
.end method

.method static synthetic access$5(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;F)V
    .registers 2

    .prologue
    .line 57
    iput p1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->startRawY:F

    return-void
.end method

.method static synthetic access$6(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Z)V
    .registers 2

    .prologue
    .line 56
    iput-boolean p1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->menuDragging:Z

    return-void
.end method

.method static synthetic access$7(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)F
    .registers 2

    .prologue
    .line 57
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->startRawX:F

    return v0
.end method

.method static synthetic access$8(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)F
    .registers 2

    .prologue
    .line 57
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->startRawY:F

    return v0
.end method

.method static synthetic access$9(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Z
    .registers 2

    .prologue
    .line 56
    iget-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->menuDragging:Z

    return v0
.end method

.method private bind(ILjava/lang/String;)V
    .registers 5

    .prologue
    .line 202
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    .line 203
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$10;

    invoke-direct {v1, p0, p2, v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$10;-><init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Ljava/lang/String;Landroid/widget/Switch;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 218
    return-void
.end method

.method private bindSlider(IILjava/lang/String;ILcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$IntConsumer;)V
    .registers 14

    .prologue
    .line 232
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/widget/SeekBar;

    .line 233
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 234
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    add-int/2addr v1, p4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 235
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$12;

    move-object v1, p0

    move-object v3, p3

    move v4, p4

    move v5, p1

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$12;-><init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Landroid/widget/TextView;Ljava/lang/String;IILcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$IntConsumer;)V

    invoke-virtual {v7, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 245
    return-void
.end method

.method private bindUnavailable(ILjava/lang/String;)V
    .registers 5

    .prologue
    .line 220
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    .line 221
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 222
    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$11;

    invoke-direct {v1, p0, p2}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$11;-><init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 229
    return-void
.end method

.method private captureCurrentPosition()Z
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 167
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->windowManager:Landroid/view/WindowManager;

    if-nez v0, :cond_7

    move v0, v2

    .line 180
    :goto_6
    return v0

    .line 168
    :cond_7
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    move-object v1, v0

    .line 169
    :goto_a
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_1a

    .line 170
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_24

    .line 173
    :cond_1a
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_2c

    move v0, v2

    goto :goto_6

    .line 171
    :cond_24
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    move-object v1, v0

    goto :goto_a

    .line 174
    :cond_2c
    iput-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->draggedWindow:Landroid/view/View;

    .line 175
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->draggedParams:Landroid/view/WindowManager$LayoutParams;

    .line 176
    const/4 v0, 0x2

    new-array v0, v0, [I

    invoke-virtual {v1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 177
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->draggedParams:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->initialX:I

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->draggedParams:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    iput v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->initialY:I

    .line 178
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->draggedParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x33

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 179
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->draggedParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->initialX:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->draggedParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->initialY:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 180
    const/4 v0, 0x1

    goto :goto_6
.end method

.method private installDragHandles()V
    .registers 7

    .prologue
    .line 127
    const/16 v0, 0x8

    new-array v1, v0, [I

    fill-array-data v1, :array_34

    .line 130
    new-instance v2, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$9;

    invoke-direct {v2, p0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$9;-><init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)V

    .line 155
    array-length v3, v1

    const/4 v0, 0x0

    :goto_e
    if-lt v0, v3, :cond_24

    .line 160
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 161
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    const v1, 0x7f0801a3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 162
    if-eqz v0, :cond_23

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 163
    :cond_23
    return-void

    .line 155
    :cond_24
    aget v4, v1, v0

    .line 156
    iget-object v5, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    invoke-virtual {v5, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 157
    if-eqz v4, :cond_31

    invoke-virtual {v4, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 155
    :cond_31
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .line 127
    :array_34
    .array-data 4
        0x7f08019d
        0x7f0801b6
        0x7f0801a1
        0x7f080198
        0x7f0801ae
        0x7f0801ac
        0x7f0801a5
        0x7f0801a4
    .end array-data
.end method

.method private movePanel(II)V
    .registers 9

    .prologue
    const/4 v3, 0x1

    const/4 v5, 0x0

    .line 183
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->draggedWindow:Landroid/view/View;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->draggedParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_b

    .line 193
    :cond_a
    :goto_a
    return-void

    .line 184
    :cond_b
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 185
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->windowManager:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 186
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->draggedWindow:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 187
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->draggedWindow:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 188
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->draggedParams:Landroid/view/WindowManager$LayoutParams;

    iget v4, v0, Landroid/graphics/Point;->x:I

    sub-int v1, v4, v1

    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 189
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->draggedParams:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/graphics/Point;->y:I

    sub-int/2addr v0, v2

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 190
    :try_start_54
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->windowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->draggedWindow:Landroid/view/View;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->draggedParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_5d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_54 .. :try_end_5d} :catch_5e
    .catch Ljava/lang/SecurityException; {:try_start_54 .. :try_end_5d} :catch_60

    goto :goto_a

    .line 191
    :catch_5e
    move-exception v0

    goto :goto_a

    :catch_60
    move-exception v0

    goto :goto_a
.end method

.method private syncSwitch(ILjava/lang/String;)V
    .registers 6

    .prologue
    .line 284
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    .line 285
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    invoke-interface {v1, p2}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;->switchState(Ljava/lang/String;)Z

    move-result v1

    .line 286
    invoke-virtual {v0}, Landroid/widget/Switch;->isChecked()Z

    move-result v2

    if-eq v2, v1, :cond_17

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 287
    :cond_17
    const-string v1, "aim_shot"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    .line 288
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    invoke-interface {v1, p2}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;->isControlEnabled(Ljava/lang/String;)Z

    move-result v1

    .line 289
    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setEnabled(Z)V

    .line 291
    :cond_28
    return-void
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .registers 2

    .prologue
    .line 194
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    return-object v0
.end method

.method public refresh()V
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 248
    :try_start_2
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;->currentKey()Ljava/lang/String;

    move-result-object v0

    .line 249
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_123

    :cond_14
    const-string v0, "\u2014"

    .line 250
    :goto_16
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->user:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Usu\u00e1rio: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 251
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->footerUser:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "USU\u00c1RIO: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 252
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;->remainingExpiry()Ljava/lang/String;

    move-result-object v0

    .line 253
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->expiry:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Vencimento: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v0, :cond_51

    const-string v0, "\u2014"

    :cond_51
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 254
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;->currentStatus()Ljava/lang/String;

    move-result-object v0

    .line 255
    const-string v3, "ONLINE"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_129

    .line 256
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->status:Landroid/widget/TextView;

    const-string v3, "ONLINE"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->status:Landroid/widget/TextView;

    const v3, -0xff0100

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 264
    :goto_79
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    const v3, 0x7f0801b0

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 265
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;->isGameOpen()Z

    move-result v0

    if-eqz v0, :cond_160

    const/16 v0, 0x8

    .line 264
    :goto_8c
    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 266
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->syncing:Z

    .line 267
    const v0, 0x7f080199

    const-string v3, "aimbot"

    invoke-direct {p0, v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->syncSwitch(ILjava/lang/String;)V

    .line 268
    const v0, 0x7f08019a

    const-string v3, "aim_shot"

    invoke-direct {p0, v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->syncSwitch(ILjava/lang/String;)V

    .line 269
    const v0, 0x7f0801a8

    const-string v3, "show_fov"

    invoke-direct {p0, v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->syncSwitch(ILjava/lang/String;)V

    .line 270
    const v0, 0x7f0801a0

    const-string v3, "esp_line"

    invoke-direct {p0, v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->syncSwitch(ILjava/lang/String;)V

    .line 271
    const v0, 0x7f08019e

    const-string v3, "esp_box"

    invoke-direct {p0, v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->syncSwitch(ILjava/lang/String;)V

    .line 272
    const v0, 0x7f08019f

    const-string v3, "esp_hp"

    invoke-direct {p0, v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->syncSwitch(ILjava/lang/String;)V

    .line 273
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    const v3, 0x7f0801a2

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    invoke-virtual {v0}, Landroid/widget/Switch;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_e2

    .line 274
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    const v3, 0x7f0801a2

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/Switch;->setChecked(Z)V

    .line 276
    :cond_e2
    const v0, 0x7f0801ad

    const-string v3, "invisible_icon"

    invoke-direct {p0, v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->syncSwitch(ILjava/lang/String;)V

    .line 278
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->aimShot:Landroid/widget/Switch;

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    const-string v4, "aimbot"

    invoke-interface {v0, v4}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;->switchState(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_163

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    const-string v4, "aim_shot"

    invoke-interface {v0, v4}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;->isControlEnabled(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_163

    move v0, v1

    :goto_101
    invoke-virtual {v3, v0}, Landroid/widget/Switch;->setEnabled(Z)V

    .line 279
    iget-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->fovDragging:Z

    if-nez v0, :cond_120

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->fov:Landroid/widget/SeekBar;

    const/4 v1, 0x0

    const/16 v3, 0x136

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    invoke-interface {v4}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;->fovRadius()I

    move-result v4

    add-int/lit8 v4, v4, -0x32

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V
    :try_end_120
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_120} :catch_141
    .catchall {:try_start_2 .. :try_end_120} :catchall_15c

    .line 281
    :cond_120
    iput-boolean v2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->syncing:Z

    .line 282
    :goto_122
    return-void

    .line 249
    :cond_123
    :try_start_123
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_16

    .line 257
    :cond_129
    const-string v3, "MODULE_WAITING"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14c

    .line 258
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->status:Landroid/widget/TextView;

    const-string v3, "AGUARDANDO M\u00d3DULO"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->status:Landroid/widget/TextView;

    const/high16 v3, -0x10000

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V
    :try_end_13f
    .catch Ljava/lang/Throwable; {:try_start_123 .. :try_end_13f} :catch_141
    .catchall {:try_start_123 .. :try_end_13f} :catchall_15c

    goto/16 :goto_79

    .line 280
    :catch_141
    move-exception v0

    :try_start_142
    const-string v1, "FFH4X/V151_UI"

    const-string v3, "Atualiza\u00e7\u00e3o visual"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_149
    .catchall {:try_start_142 .. :try_end_149} :catchall_15c

    .line 281
    iput-boolean v2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->syncing:Z

    goto :goto_122

    .line 260
    :cond_14c
    :try_start_14c
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->status:Landroid/widget/TextView;

    const-string v3, "AGUARDANDO JOGO"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->status:Landroid/widget/TextView;

    const/high16 v3, -0x10000

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V
    :try_end_15a
    .catch Ljava/lang/Throwable; {:try_start_14c .. :try_end_15a} :catch_141
    .catchall {:try_start_14c .. :try_end_15a} :catchall_15c

    goto/16 :goto_79

    .line 281
    :catchall_15c
    move-exception v0

    iput-boolean v2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->syncing:Z

    throw v0

    :cond_160
    move v0, v2

    .line 265
    goto/16 :goto_8c

    :cond_163
    move v0, v2

    .line 278
    goto :goto_101
.end method

.method public resizeScroll(I)V
    .registers 5

    .prologue
    .line 196
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->root:Landroid/view/View;

    const v1, 0x7f0801b1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    .line 197
    invoke-virtual {v0}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 198
    const/16 v2, 0x64

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 199
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 200
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.JatoV151OverlayView$1)
.class Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$1;
.super Ljava/lang/Object;
.source "JatoV151OverlayView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)V
    .registers 2

    .prologue
    .line 61
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 62
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->refresh()V

    .line 63
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$0(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$1(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v2, 0x28a

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 64
    :cond_1c
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.AnonymousClass10 (com.jatodoshackers.returnsffh4v151.JatoV151OverlayView$10)
.class Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$10;
.super Ljava/lang/Object;
.source "JatoV151OverlayView.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->bind(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

.field private final synthetic val$key:Ljava/lang/String;

.field private final synthetic val$sw:Landroid/widget/Switch;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Ljava/lang/String;Landroid/widget/Switch;)V
    .registers 4

    .prologue
    .line 203
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$10;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$10;->val$sw:Landroid/widget/Switch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 7

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 204
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$15(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 217
    :cond_a
    :goto_a
    return-void

    .line 205
    :cond_b
    const-string v0, "aim_shot"

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$10;->val$key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    if-eqz p2, :cond_33

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$16(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Landroid/widget/Switch;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Switch;->isChecked()Z

    move-result v0

    if-nez v0, :cond_33

    .line 206
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$17(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Z)V

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$10;->val$sw:Landroid/widget/Switch;

    invoke-virtual {v0, v2}, Landroid/widget/Switch;->setChecked(Z)V

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v0, v2}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$17(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Z)V

    goto :goto_a

    .line 209
    :cond_33
    const-string v0, "fly"

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$10;->val$key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 210
    if-eqz p2, :cond_a

    .line 211
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$17(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Z)V

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$10;->val$sw:Landroid/widget/Switch;

    invoke-virtual {v0, v2}, Landroid/widget/Switch;->setChecked(Z)V

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v0, v2}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$17(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Z)V

    .line 212
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$18(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    move-result-object v0

    const-string v1, "Fly Mod"

    invoke-interface {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;->onV152Unavailable(Ljava/lang/String;)V

    goto :goto_a

    .line 216
    :cond_5a
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$10;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$18(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$10;->val$key:Ljava/lang/String;

    invoke-interface {v0, v1, p2}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;->onSwitch(Ljava/lang/String;Z)V

    goto :goto_a
.end method

###### Class com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.AnonymousClass11 (com.jatodoshackers.returnsffh4v151.JatoV151OverlayView$11)
.class Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$11;
.super Ljava/lang/Object;
.source "JatoV151OverlayView.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->bindUnavailable(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

.field private final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 222
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$11;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$11;->val$title:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 5

    .prologue
    .line 224
    if-nez p2, :cond_3

    .line 227
    :goto_2
    return-void

    .line 225
    :cond_3
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 226
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$11;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$18(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$11;->val$title:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;->onV152Unavailable(Ljava/lang/String;)V

    goto :goto_2
.end method

###### Class com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.AnonymousClass12 (com.jatodoshackers.returnsffh4v151.JatoV151OverlayView$12)
.class Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$12;
.super Ljava/lang/Object;
.source "JatoV151OverlayView.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->bindSlider(IILjava/lang/String;ILcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$IntConsumer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

.field private final synthetic val$change:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$IntConsumer;

.field private final synthetic val$label:Ljava/lang/String;

.field private final synthetic val$offset:I

.field private final synthetic val$sid:I

.field private final synthetic val$txt:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Landroid/widget/TextView;Ljava/lang/String;IILcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$IntConsumer;)V
    .registers 7

    .prologue
    .line 235
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$12;->val$txt:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$12;->val$label:Ljava/lang/String;

    iput p4, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$12;->val$offset:I

    iput p5, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$12;->val$sid:I

    iput-object p6, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$12;->val$change:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$IntConsumer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 7

    .prologue
    .line 237
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$12;->val$txt:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$12;->val$label:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$12;->val$offset:I

    add-int/2addr v2, p2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 238
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 4

    .prologue
    .line 239
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$12;->val$sid:I

    const v1, 0x7f0801a6

    if-ne v0, v1, :cond_d

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$19(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Z)V

    :cond_d
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 6

    .prologue
    const/4 v3, 0x0

    .line 241
    iget v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$12;->val$sid:I

    const v1, 0x7f0801a6

    if-eq v0, v1, :cond_17

    invoke-virtual {p1, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$18(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    move-result-object v0

    const-string v1, "Fly Mod"

    invoke-interface {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;->onV152Unavailable(Ljava/lang/String;)V

    .line 243
    :goto_16
    return-void

    .line 242
    :cond_17
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$12;->val$change:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$IntConsumer;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    iget v2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$12;->val$offset:I

    add-int/2addr v1, v2

    invoke-interface {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$IntConsumer;->accept(I)V

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$12;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v0, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$19(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Z)V

    goto :goto_16
.end method

###### Class com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.JatoV151OverlayView$2)
.class Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$2;
.super Ljava/lang/Object;
.source "JatoV151OverlayView.java"

# interfaces
.implements Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$IntConsumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;-><init>(Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

.field private final synthetic val$host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;)V
    .registers 3

    .prologue
    .line 97
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$2;->val$host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(I)V
    .registers 3

    .prologue
    .line 97
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$2;->val$host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    invoke-interface {v0, p1}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;->onFovChanged(I)V

    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.AnonymousClass3 (com.jatodoshackers.returnsffh4v151.JatoV151OverlayView$3)
.class Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$3;
.super Ljava/lang/Object;
.source "JatoV151OverlayView.java"

# interfaces
.implements Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$IntConsumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;-><init>(Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

.field private final synthetic val$host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;)V
    .registers 3

    .prologue
    .line 98
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$3;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$3;->val$host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(I)V
    .registers 3

    .prologue
    .line 98
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$3;->val$host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    invoke-interface {v0, p1}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;->onFlyHeightChanged(I)V

    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.AnonymousClass4 (com.jatodoshackers.returnsffh4v151.JatoV151OverlayView$4)
.class Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$4;
.super Ljava/lang/Object;
.source "JatoV151OverlayView.java"

# interfaces
.implements Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$IntConsumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;-><init>(Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

.field private final synthetic val$host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;)V
    .registers 3

    .prologue
    .line 99
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$4;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$4;->val$host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(I)V
    .registers 3

    .prologue
    .line 99
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$4;->val$host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    invoke-interface {v0, p1}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;->onFlySpeedChanged(I)V

    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.AnonymousClass5 (com.jatodoshackers.returnsffh4v151.JatoV151OverlayView$5)
.class Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$5;
.super Ljava/lang/Object;
.source "JatoV151OverlayView.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;-><init>(Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

.field private final synthetic val$host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;)V
    .registers 3

    .prologue
    .line 104
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$5;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$5;->val$host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5

    .prologue
    .line 106
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$5;->val$host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    const-string v1, "Fly Mod"

    invoke-interface {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;->onV152Unavailable(Ljava/lang/String;)V

    .line 107
    :cond_d
    const/4 v0, 0x1

    return v0
.end method

###### Class com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.AnonymousClass6 (com.jatodoshackers.returnsffh4v151.JatoV151OverlayView$6)
.class Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$6;
.super Ljava/lang/Object;
.source "JatoV151OverlayView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;-><init>(Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

.field private final synthetic val$host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;)V
    .registers 3

    .prologue
    .line 111
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$6;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$6;->val$host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 112
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$6;->val$host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;->onOpenGame()V

    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.AnonymousClass7 (com.jatodoshackers.returnsffh4v151.JatoV151OverlayView$7)
.class Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$7;
.super Ljava/lang/Object;
.source "JatoV151OverlayView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;-><init>(Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

.field private final synthetic val$host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;)V
    .registers 3

    .prologue
    .line 114
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$7;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$7;->val$host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 114
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$7;->val$host:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;

    invoke-interface {v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;->onCloseRequested()V

    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.AnonymousClass8 (com.jatodoshackers.returnsffh4v151.JatoV151OverlayView$8)
.class Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$8;
.super Ljava/lang/Object;
.source "JatoV151OverlayView.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;-><init>(Landroid/content/Context;Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)V
    .registers 2

    .prologue
    .line 115
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$8;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 117
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$8;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$1(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$8;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$2(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$8;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$1(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$8;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$2(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 118
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 119
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$8;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$1(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$8;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$2(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.AnonymousClass9 (com.jatodoshackers.returnsffh4v151.JatoV151OverlayView$9)
.class Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$9;
.super Ljava/lang/Object;
.source "JatoV151OverlayView.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->installDragHandles()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)V
    .registers 2

    .prologue
    .line 130
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 11

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 132
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 133
    if-nez v2, :cond_29

    .line 134
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    invoke-static {v2, v4, v5}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$3(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;J)V

    .line 135
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    invoke-static {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$4(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;F)V

    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    invoke-static {v2, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$5(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;F)V

    .line 136
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v2, v1}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$6(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Z)V

    .line 152
    :cond_28
    :goto_28
    return v0

    .line 139
    :cond_29
    const/4 v3, 0x2

    if-ne v2, v3, :cond_88

    .line 140
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$7(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)F

    move-result v3

    sub-float/2addr v2, v3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v4}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$8(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)F

    move-result v4

    sub-float/2addr v3, v4

    .line 141
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v4}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$9(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Z

    move-result v4

    if-nez v4, :cond_6a

    .line 142
    float-to-double v4, v2

    float-to-double v6, v3

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    iget-object v6, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v6}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$10(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)I

    move-result v6

    int-to-double v6, v6

    cmpg-double v4, v4, v6

    if-ltz v4, :cond_28

    .line 143
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v4}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$11(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)Z

    move-result v4

    if-nez v4, :cond_65

    move v0, v1

    goto :goto_28

    .line 144
    :cond_65
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$6(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Z)V

    .line 146
    :cond_6a
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v4}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$12(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v4}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$13(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v1, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$14(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;II)V

    goto :goto_28

    .line 149
    :cond_88
    if-eq v2, v0, :cond_8d

    const/4 v3, 0x3

    if-ne v2, v3, :cond_28

    .line 150
    :cond_8d
    iget-object v2, p0, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$9;->this$0:Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;

    invoke-static {v2, v1}, Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;->access$6(Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;Z)V

    goto :goto_28
.end method

###### Class com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.Host (com.jatodoshackers.returnsffh4v151.JatoV151OverlayView$Host)
.class public interface abstract Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$Host;
.super Ljava/lang/Object;
.source "JatoV151OverlayView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Host"
.end annotation


# virtual methods
.method public abstract canRemoveFiles()Z
.end method

.method public abstract currentKey()Ljava/lang/String;
.end method

.method public abstract currentStatus()Ljava/lang/String;
.end method

.method public abstract fovRadius()I
.end method

.method public abstract isControlEnabled(Ljava/lang/String;)Z
.end method

.method public abstract isGameOpen()Z
.end method

.method public abstract onCloseRequested()V
.end method

.method public abstract onFlyAction()V
.end method

.method public abstract onFlyHeightChanged(I)V
.end method

.method public abstract onFlySpeedChanged(I)V
.end method

.method public abstract onFovChanged(I)V
.end method

.method public abstract onOpenGame()V
.end method

.method public abstract onRemoveRequested()V
.end method

.method public abstract onSwitch(Ljava/lang/String;Z)V
.end method

.method public abstract onV152Unavailable(Ljava/lang/String;)V
.end method

.method public abstract remainingExpiry()Ljava/lang/String;
.end method

.method public abstract switchState(Ljava/lang/String;)Z
.end method

###### Class com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.IntConsumer (com.jatodoshackers.returnsffh4v151.JatoV151OverlayView$IntConsumer)
.class interface abstract Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView$IntConsumer;
.super Ljava/lang/Object;
.source "JatoV151OverlayView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/JatoV151OverlayView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "IntConsumer"
.end annotation


# virtual methods
.method public abstract accept(I)V
.end method
