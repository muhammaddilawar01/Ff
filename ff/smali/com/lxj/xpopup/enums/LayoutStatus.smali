###### Class com.lxj.xpopup.enums.LayoutStatus (com.lxj.xpopup.enums.LayoutStatus)
.class public final enum Lcom/lxj/xpopup/enums/LayoutStatus;
.super Ljava/lang/Enum;
.source "LayoutStatus.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/lxj/xpopup/enums/LayoutStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/lxj/xpopup/enums/LayoutStatus;

.field public static final enum Close:Lcom/lxj/xpopup/enums/LayoutStatus;

.field public static final enum Closing:Lcom/lxj/xpopup/enums/LayoutStatus;

.field public static final enum Open:Lcom/lxj/xpopup/enums/LayoutStatus;

.field public static final enum Opening:Lcom/lxj/xpopup/enums/LayoutStatus;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 8
    new-instance v0, Lcom/lxj/xpopup/enums/LayoutStatus;

    const-string v1, "Open"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/enums/LayoutStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/lxj/xpopup/enums/LayoutStatus;->Open:Lcom/lxj/xpopup/enums/LayoutStatus;

    new-instance v0, Lcom/lxj/xpopup/enums/LayoutStatus;

    const-string v1, "Close"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/lxj/xpopup/enums/LayoutStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/lxj/xpopup/enums/LayoutStatus;->Close:Lcom/lxj/xpopup/enums/LayoutStatus;

    new-instance v0, Lcom/lxj/xpopup/enums/LayoutStatus;

    const-string v1, "Opening"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/lxj/xpopup/enums/LayoutStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/lxj/xpopup/enums/LayoutStatus;->Opening:Lcom/lxj/xpopup/enums/LayoutStatus;

    new-instance v0, Lcom/lxj/xpopup/enums/LayoutStatus;

    const-string v1, "Closing"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/lxj/xpopup/enums/LayoutStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/lxj/xpopup/enums/LayoutStatus;->Closing:Lcom/lxj/xpopup/enums/LayoutStatus;

    const/4 v1, 0x4

    new-array v1, v1, [Lcom/lxj/xpopup/enums/LayoutStatus;

    .line 7
    sget-object v6, Lcom/lxj/xpopup/enums/LayoutStatus;->Open:Lcom/lxj/xpopup/enums/LayoutStatus;

    aput-object v6, v1, v2

    sget-object v2, Lcom/lxj/xpopup/enums/LayoutStatus;->Close:Lcom/lxj/xpopup/enums/LayoutStatus;

    aput-object v2, v1, v3

    sget-object v2, Lcom/lxj/xpopup/enums/LayoutStatus;->Opening:Lcom/lxj/xpopup/enums/LayoutStatus;

    aput-object v2, v1, v4

    aput-object v0, v1, v5

    sput-object v1, Lcom/lxj/xpopup/enums/LayoutStatus;->$VALUES:[Lcom/lxj/xpopup/enums/LayoutStatus;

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

.method public static valueOf(Ljava/lang/String;)Lcom/lxj/xpopup/enums/LayoutStatus;
    .registers 2

    .line 7
    const-class v0, Lcom/lxj/xpopup/enums/LayoutStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/lxj/xpopup/enums/LayoutStatus;

    return-object p0
.end method

.method public static values()[Lcom/lxj/xpopup/enums/LayoutStatus;
    .registers 1

    .line 7
    sget-object v0, Lcom/lxj/xpopup/enums/LayoutStatus;->$VALUES:[Lcom/lxj/xpopup/enums/LayoutStatus;

    invoke-virtual {v0}, [Lcom/lxj/xpopup/enums/LayoutStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/lxj/xpopup/enums/LayoutStatus;

    return-object v0
.end method
