###### Class com.lxj.xpopup.enums.PopupPosition (com.lxj.xpopup.enums.PopupPosition)
.class public final enum Lcom/lxj/xpopup/enums/PopupPosition;
.super Ljava/lang/Enum;
.source "PopupPosition.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/lxj/xpopup/enums/PopupPosition;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/lxj/xpopup/enums/PopupPosition;

.field public static final enum Bottom:Lcom/lxj/xpopup/enums/PopupPosition;

.field public static final enum Left:Lcom/lxj/xpopup/enums/PopupPosition;

.field public static final enum Right:Lcom/lxj/xpopup/enums/PopupPosition;

.field public static final enum Top:Lcom/lxj/xpopup/enums/PopupPosition;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 8
    new-instance v0, Lcom/lxj/xpopup/enums/PopupPosition;

    const-string v1, "Left"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/enums/PopupPosition;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/lxj/xpopup/enums/PopupPosition;->Left:Lcom/lxj/xpopup/enums/PopupPosition;

    new-instance v0, Lcom/lxj/xpopup/enums/PopupPosition;

    const-string v1, "Right"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/lxj/xpopup/enums/PopupPosition;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/lxj/xpopup/enums/PopupPosition;->Right:Lcom/lxj/xpopup/enums/PopupPosition;

    new-instance v0, Lcom/lxj/xpopup/enums/PopupPosition;

    const-string v1, "Top"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/lxj/xpopup/enums/PopupPosition;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/lxj/xpopup/enums/PopupPosition;->Top:Lcom/lxj/xpopup/enums/PopupPosition;

    new-instance v0, Lcom/lxj/xpopup/enums/PopupPosition;

    const-string v1, "Bottom"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/lxj/xpopup/enums/PopupPosition;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/lxj/xpopup/enums/PopupPosition;->Bottom:Lcom/lxj/xpopup/enums/PopupPosition;

    const/4 v1, 0x4

    new-array v1, v1, [Lcom/lxj/xpopup/enums/PopupPosition;

    .line 7
    sget-object v6, Lcom/lxj/xpopup/enums/PopupPosition;->Left:Lcom/lxj/xpopup/enums/PopupPosition;

    aput-object v6, v1, v2

    sget-object v2, Lcom/lxj/xpopup/enums/PopupPosition;->Right:Lcom/lxj/xpopup/enums/PopupPosition;

    aput-object v2, v1, v3

    sget-object v2, Lcom/lxj/xpopup/enums/PopupPosition;->Top:Lcom/lxj/xpopup/enums/PopupPosition;

    aput-object v2, v1, v4

    aput-object v0, v1, v5

    sput-object v1, Lcom/lxj/xpopup/enums/PopupPosition;->$VALUES:[Lcom/lxj/xpopup/enums/PopupPosition;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 7
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/lxj/xpopup/enums/PopupPosition;
    .registers 2

    .line 7
    const-class v0, Lcom/lxj/xpopup/enums/PopupPosition;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/lxj/xpopup/enums/PopupPosition;

    return-object p0
.end method

.method public static values()[Lcom/lxj/xpopup/enums/PopupPosition;
    .registers 1

    .line 7
    sget-object v0, Lcom/lxj/xpopup/enums/PopupPosition;->$VALUES:[Lcom/lxj/xpopup/enums/PopupPosition;

    invoke-virtual {v0}, [Lcom/lxj/xpopup/enums/PopupPosition;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/lxj/xpopup/enums/PopupPosition;

    return-object v0
.end method
