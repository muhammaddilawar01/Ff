###### Class com.lxj.xpopup.enums.ImageType (com.lxj.xpopup.enums.ImageType)
.class public final enum Lcom/lxj/xpopup/enums/ImageType;
.super Ljava/lang/Enum;
.source "ImageType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/lxj/xpopup/enums/ImageType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/lxj/xpopup/enums/ImageType;

.field public static final enum GIF:Lcom/lxj/xpopup/enums/ImageType;

.field public static final enum JPEG:Lcom/lxj/xpopup/enums/ImageType;

.field public static final enum PNG:Lcom/lxj/xpopup/enums/ImageType;

.field public static final enum PNG_A:Lcom/lxj/xpopup/enums/ImageType;

.field public static final enum RAW:Lcom/lxj/xpopup/enums/ImageType;

.field public static final enum UNKNOWN:Lcom/lxj/xpopup/enums/ImageType;

.field public static final enum WEBP:Lcom/lxj/xpopup/enums/ImageType;

.field public static final enum WEBP_A:Lcom/lxj/xpopup/enums/ImageType;


# instance fields
.field private final hasAlpha:Z


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 8
    new-instance v0, Lcom/lxj/xpopup/enums/ImageType;

    const-string v1, "GIF"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/lxj/xpopup/enums/ImageType;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/lxj/xpopup/enums/ImageType;->GIF:Lcom/lxj/xpopup/enums/ImageType;

    .line 9
    new-instance v0, Lcom/lxj/xpopup/enums/ImageType;

    const-string v1, "JPEG"

    invoke-direct {v0, v1, v3, v2}, Lcom/lxj/xpopup/enums/ImageType;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/lxj/xpopup/enums/ImageType;->JPEG:Lcom/lxj/xpopup/enums/ImageType;

    .line 10
    new-instance v0, Lcom/lxj/xpopup/enums/ImageType;

    const-string v1, "RAW"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4, v2}, Lcom/lxj/xpopup/enums/ImageType;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/lxj/xpopup/enums/ImageType;->RAW:Lcom/lxj/xpopup/enums/ImageType;

    .line 12
    new-instance v0, Lcom/lxj/xpopup/enums/ImageType;

    const-string v1, "PNG_A"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5, v3}, Lcom/lxj/xpopup/enums/ImageType;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/lxj/xpopup/enums/ImageType;->PNG_A:Lcom/lxj/xpopup/enums/ImageType;

    .line 14
    new-instance v0, Lcom/lxj/xpopup/enums/ImageType;

    const-string v1, "PNG"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6, v2}, Lcom/lxj/xpopup/enums/ImageType;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/lxj/xpopup/enums/ImageType;->PNG:Lcom/lxj/xpopup/enums/ImageType;

    .line 16
    new-instance v0, Lcom/lxj/xpopup/enums/ImageType;

    const-string v1, "WEBP_A"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7, v3}, Lcom/lxj/xpopup/enums/ImageType;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/lxj/xpopup/enums/ImageType;->WEBP_A:Lcom/lxj/xpopup/enums/ImageType;

    .line 18
    new-instance v0, Lcom/lxj/xpopup/enums/ImageType;

    const-string v1, "WEBP"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8, v2}, Lcom/lxj/xpopup/enums/ImageType;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/lxj/xpopup/enums/ImageType;->WEBP:Lcom/lxj/xpopup/enums/ImageType;

    .line 20
    new-instance v0, Lcom/lxj/xpopup/enums/ImageType;

    const-string v1, "UNKNOWN"

    const/4 v9, 0x7

    invoke-direct {v0, v1, v9, v2}, Lcom/lxj/xpopup/enums/ImageType;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/lxj/xpopup/enums/ImageType;->UNKNOWN:Lcom/lxj/xpopup/enums/ImageType;

    const/16 v1, 0x8

    new-array v1, v1, [Lcom/lxj/xpopup/enums/ImageType;

    .line 7
    sget-object v10, Lcom/lxj/xpopup/enums/ImageType;->GIF:Lcom/lxj/xpopup/enums/ImageType;

    aput-object v10, v1, v2

    sget-object v2, Lcom/lxj/xpopup/enums/ImageType;->JPEG:Lcom/lxj/xpopup/enums/ImageType;

    aput-object v2, v1, v3

    sget-object v2, Lcom/lxj/xpopup/enums/ImageType;->RAW:Lcom/lxj/xpopup/enums/ImageType;

    aput-object v2, v1, v4

    sget-object v2, Lcom/lxj/xpopup/enums/ImageType;->PNG_A:Lcom/lxj/xpopup/enums/ImageType;

    aput-object v2, v1, v5

    sget-object v2, Lcom/lxj/xpopup/enums/ImageType;->PNG:Lcom/lxj/xpopup/enums/ImageType;

    aput-object v2, v1, v6

    sget-object v2, Lcom/lxj/xpopup/enums/ImageType;->WEBP_A:Lcom/lxj/xpopup/enums/ImageType;

    aput-object v2, v1, v7

    sget-object v2, Lcom/lxj/xpopup/enums/ImageType;->WEBP:Lcom/lxj/xpopup/enums/ImageType;

    aput-object v2, v1, v8

    aput-object v0, v1, v9

    sput-object v1, Lcom/lxj/xpopup/enums/ImageType;->$VALUES:[Lcom/lxj/xpopup/enums/ImageType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)V"
        }
    .end annotation

    .line 24
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 25
    iput-boolean p3, p0, Lcom/lxj/xpopup/enums/ImageType;->hasAlpha:Z

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/lxj/xpopup/enums/ImageType;
    .registers 2

    .line 7
    const-class v0, Lcom/lxj/xpopup/enums/ImageType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/lxj/xpopup/enums/ImageType;

    return-object p0
.end method

.method public static values()[Lcom/lxj/xpopup/enums/ImageType;
    .registers 1

    .line 7
    sget-object v0, Lcom/lxj/xpopup/enums/ImageType;->$VALUES:[Lcom/lxj/xpopup/enums/ImageType;

    invoke-virtual {v0}, [Lcom/lxj/xpopup/enums/ImageType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/lxj/xpopup/enums/ImageType;

    return-object v0
.end method


# virtual methods
.method public hasAlpha()Z
    .registers 2

    .line 29
    iget-boolean v0, p0, Lcom/lxj/xpopup/enums/ImageType;->hasAlpha:Z

    return v0
.end method
