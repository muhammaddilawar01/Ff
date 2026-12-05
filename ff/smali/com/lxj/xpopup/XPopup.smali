###### Class com.lxj.xpopup.XPopup (com.lxj.xpopup.XPopup)
.class public Lcom/lxj/xpopup/XPopup;
.super Ljava/lang/Object;
.source "XPopup.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lxj/xpopup/XPopup$Builder;
    }
.end annotation


# static fields
.field private static animationDuration:I

.field public static longClickPoint:Landroid/graphics/PointF;

.field private static primaryColor:I

.field private static shadowBgColor:I

.field public static statusBarShadowColor:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "#121212"

    .line 45
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/lxj/xpopup/XPopup;->primaryColor:I

    const/16 v0, 0x15e

    .line 46
    sput v0, Lcom/lxj/xpopup/XPopup;->animationDuration:I

    const-string v0, "#55000000"

    .line 47
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/lxj/xpopup/XPopup;->statusBarShadowColor:I

    const-string v0, "#7F000000"

    .line 48
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/lxj/xpopup/XPopup;->shadowBgColor:I

    const/4 v0, 0x0

    .line 79
    sput-object v0, Lcom/lxj/xpopup/XPopup;->longClickPoint:Landroid/graphics/PointF;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fixLongClick(Landroid/view/View;)V
    .registers 2

    .line 81
    new-instance v0, Lcom/lxj/xpopup/XPopup$1;

    invoke-direct {v0}, Lcom/lxj/xpopup/XPopup$1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const-string v0, "xpopup"

    .line 99
    invoke-virtual {p0, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-void
.end method

.method public static getAnimationDuration()I
    .registers 1

    .line 103
    sget v0, Lcom/lxj/xpopup/XPopup;->animationDuration:I

    return v0
.end method

.method public static getPrimaryColor()I
    .registers 1

    .line 66
    sget v0, Lcom/lxj/xpopup/XPopup;->primaryColor:I

    return v0
.end method

.method public static getShadowBgColor()I
    .registers 1

    .line 53
    sget v0, Lcom/lxj/xpopup/XPopup;->shadowBgColor:I

    return v0
.end method

.method public static requestOverlayPermission(Landroid/content/Context;Lcom/lxj/xpopup/util/XPermission$SimpleCallback;)V
    .registers 4
    .annotation build Landroidx/annotation/RequiresApi;
        api = 0x17
    .end annotation

    .line 827
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_11

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 828
    invoke-static {p0, v0}, Lcom/lxj/xpopup/util/XPermission;->create(Landroid/content/Context;[Ljava/lang/String;)Lcom/lxj/xpopup/util/XPermission;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/lxj/xpopup/util/XPermission;->requestDrawOverlays(Lcom/lxj/xpopup/util/XPermission$SimpleCallback;)V

    goto :goto_14

    .line 830
    :cond_11
    invoke-interface {p1}, Lcom/lxj/xpopup/util/XPermission$SimpleCallback;->onGranted()V

    :goto_14
    return-void
.end method

.method public static setAnimationDuration(I)V
    .registers 1

    if-ltz p0, :cond_4

    .line 71
    sput p0, Lcom/lxj/xpopup/XPopup;->animationDuration:I

    :cond_4
    return-void
.end method

.method public static setPrimaryColor(I)V
    .registers 1

    .line 62
    sput p0, Lcom/lxj/xpopup/XPopup;->primaryColor:I

    return-void
.end method

.method public static setShadowBgColor(I)V
    .registers 1

    .line 50
    sput p0, Lcom/lxj/xpopup/XPopup;->shadowBgColor:I

    return-void
.end method

###### Class com.lxj.xpopup.XPopup.AnonymousClass1 (com.lxj.xpopup.XPopup$1)
.class Lcom/lxj/xpopup/XPopup$1;
.super Ljava/lang/Object;
.source "XPopup.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/XPopup;->fixLongClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 6

    .line 84
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_15

    .line 85
    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    sput-object v0, Lcom/lxj/xpopup/XPopup;->longClickPoint:Landroid/graphics/PointF;

    .line 87
    :cond_15
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "xpopup"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_30

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_30

    .line 89
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 91
    :cond_30
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    const/4 v0, 0x0

    if-ne p2, v1, :cond_42

    .line 93
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    invoke-interface {p2, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    const/4 p2, 0x0

    .line 94
    invoke-virtual {p1, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    :cond_42
    return v0
.end method

###### Class com.lxj.xpopup.XPopup.Builder (com.lxj.xpopup.XPopup$Builder)
.class public Lcom/lxj/xpopup/XPopup$Builder;
.super Ljava/lang/Object;
.source "XPopup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/XPopup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private final popupInfo:Lcom/lxj/xpopup/core/PopupInfo;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    new-instance v0, Lcom/lxj/xpopup/core/PopupInfo;

    invoke-direct {v0}, Lcom/lxj/xpopup/core/PopupInfo;-><init>()V

    iput-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    .line 111
    iput-object p1, p0, Lcom/lxj/xpopup/XPopup$Builder;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/XPopup$Builder;)Lcom/lxj/xpopup/core/PopupInfo;
    .registers 1

    .line 106
    iget-object p0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object p0
.end method


# virtual methods
.method public asAttachList([Ljava/lang/String;[ILcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/AttachListPopupView;
    .registers 10

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 707
    invoke-virtual/range {v0 .. v5}, Lcom/lxj/xpopup/XPopup$Builder;->asAttachList([Ljava/lang/String;[ILcom/lxj/xpopup/interfaces/OnSelectListener;II)Lcom/lxj/xpopup/impl/AttachListPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asAttachList([Ljava/lang/String;[ILcom/lxj/xpopup/interfaces/OnSelectListener;II)Lcom/lxj/xpopup/impl/AttachListPopupView;
    .registers 8

    .line 698
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->AttachView:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    .line 699
    new-instance v0, Lcom/lxj/xpopup/impl/AttachListPopupView;

    iget-object v1, p0, Lcom/lxj/xpopup/XPopup$Builder;->context:Landroid/content/Context;

    invoke-direct {v0, v1, p4, p5}, Lcom/lxj/xpopup/impl/AttachListPopupView;-><init>(Landroid/content/Context;II)V

    .line 700
    invoke-virtual {v0, p1, p2}, Lcom/lxj/xpopup/impl/AttachListPopupView;->setStringData([Ljava/lang/String;[I)Lcom/lxj/xpopup/impl/AttachListPopupView;

    move-result-object p1

    .line 701
    invoke-virtual {p1, p3}, Lcom/lxj/xpopup/impl/AttachListPopupView;->setOnSelectListener(Lcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/AttachListPopupView;

    move-result-object p1

    .line 702
    iget-object p2, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p2, p1, Lcom/lxj/xpopup/impl/AttachListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object p1
.end method

.method public asBottomList(Ljava/lang/CharSequence;[Ljava/lang/String;Lcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;
    .registers 11

    const/4 v3, 0x0

    const/4 v4, -0x1

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v6, p3

    .line 670
    invoke-virtual/range {v0 .. v6}, Lcom/lxj/xpopup/XPopup$Builder;->asBottomList(Ljava/lang/CharSequence;[Ljava/lang/String;[IIZLcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asBottomList(Ljava/lang/CharSequence;[Ljava/lang/String;[IILcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;
    .registers 13

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v6, p5

    .line 678
    invoke-virtual/range {v0 .. v6}, Lcom/lxj/xpopup/XPopup$Builder;->asBottomList(Ljava/lang/CharSequence;[Ljava/lang/String;[IIZLcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asBottomList(Ljava/lang/CharSequence;[Ljava/lang/String;[IIZLcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;
    .registers 16

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    .line 666
    invoke-virtual/range {v0 .. v8}, Lcom/lxj/xpopup/XPopup$Builder;->asBottomList(Ljava/lang/CharSequence;[Ljava/lang/String;[IIZLcom/lxj/xpopup/interfaces/OnSelectListener;II)Lcom/lxj/xpopup/impl/BottomListPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asBottomList(Ljava/lang/CharSequence;[Ljava/lang/String;[IIZLcom/lxj/xpopup/interfaces/OnSelectListener;II)Lcom/lxj/xpopup/impl/BottomListPopupView;
    .registers 10

    .line 656
    sget-object p5, Lcom/lxj/xpopup/enums/PopupType;->Bottom:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, p5}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    .line 657
    new-instance p5, Lcom/lxj/xpopup/impl/BottomListPopupView;

    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->context:Landroid/content/Context;

    invoke-direct {p5, v0, p7, p8}, Lcom/lxj/xpopup/impl/BottomListPopupView;-><init>(Landroid/content/Context;II)V

    .line 658
    invoke-virtual {p5, p1, p2, p3}, Lcom/lxj/xpopup/impl/BottomListPopupView;->setStringData(Ljava/lang/CharSequence;[Ljava/lang/String;[I)Lcom/lxj/xpopup/impl/BottomListPopupView;

    move-result-object p1

    .line 659
    invoke-virtual {p1, p4}, Lcom/lxj/xpopup/impl/BottomListPopupView;->setCheckedPosition(I)Lcom/lxj/xpopup/impl/BottomListPopupView;

    move-result-object p1

    .line 660
    invoke-virtual {p1, p6}, Lcom/lxj/xpopup/impl/BottomListPopupView;->setOnSelectListener(Lcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;

    move-result-object p1

    .line 661
    iget-object p2, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p2, p1, Lcom/lxj/xpopup/impl/BottomListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object p1
.end method

.method public asBottomList(Ljava/lang/CharSequence;[Ljava/lang/String;[ILcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;
    .registers 12

    const/4 v4, -0x1

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v6, p4

    .line 674
    invoke-virtual/range {v0 .. v6}, Lcom/lxj/xpopup/XPopup$Builder;->asBottomList(Ljava/lang/CharSequence;[Ljava/lang/String;[IIZLcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asBottomList(Ljava/lang/CharSequence;[Ljava/lang/String;[IZLcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;
    .registers 13

    const/4 v4, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v5, p4

    move-object v6, p5

    .line 682
    invoke-virtual/range {v0 .. v6}, Lcom/lxj/xpopup/XPopup$Builder;->asBottomList(Ljava/lang/CharSequence;[Ljava/lang/String;[IIZLcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asCenterList(Ljava/lang/CharSequence;[Ljava/lang/String;Lcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/CenterListPopupView;
    .registers 10

    const/4 v3, 0x0

    const/4 v4, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    .line 612
    invoke-virtual/range {v0 .. v5}, Lcom/lxj/xpopup/XPopup$Builder;->asCenterList(Ljava/lang/CharSequence;[Ljava/lang/String;[IILcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/CenterListPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asCenterList(Ljava/lang/CharSequence;[Ljava/lang/String;[IILcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/CenterListPopupView;
    .registers 14

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    .line 608
    invoke-virtual/range {v0 .. v7}, Lcom/lxj/xpopup/XPopup$Builder;->asCenterList(Ljava/lang/CharSequence;[Ljava/lang/String;[IILcom/lxj/xpopup/interfaces/OnSelectListener;II)Lcom/lxj/xpopup/impl/CenterListPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asCenterList(Ljava/lang/CharSequence;[Ljava/lang/String;[IILcom/lxj/xpopup/interfaces/OnSelectListener;II)Lcom/lxj/xpopup/impl/CenterListPopupView;
    .registers 10

    .line 598
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->Center:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    .line 599
    new-instance v0, Lcom/lxj/xpopup/impl/CenterListPopupView;

    iget-object v1, p0, Lcom/lxj/xpopup/XPopup$Builder;->context:Landroid/content/Context;

    invoke-direct {v0, v1, p6, p7}, Lcom/lxj/xpopup/impl/CenterListPopupView;-><init>(Landroid/content/Context;II)V

    .line 600
    invoke-virtual {v0, p1, p2, p3}, Lcom/lxj/xpopup/impl/CenterListPopupView;->setStringData(Ljava/lang/CharSequence;[Ljava/lang/String;[I)Lcom/lxj/xpopup/impl/CenterListPopupView;

    move-result-object p1

    .line 601
    invoke-virtual {p1, p4}, Lcom/lxj/xpopup/impl/CenterListPopupView;->setCheckedPosition(I)Lcom/lxj/xpopup/impl/CenterListPopupView;

    move-result-object p1

    .line 602
    invoke-virtual {p1, p5}, Lcom/lxj/xpopup/impl/CenterListPopupView;->setOnSelectListener(Lcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/CenterListPopupView;

    move-result-object p1

    .line 603
    iget-object p2, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p2, p1, Lcom/lxj/xpopup/impl/CenterListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object p1
.end method

.method public asCenterList(Ljava/lang/CharSequence;[Ljava/lang/String;[ILcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/CenterListPopupView;
    .registers 11

    const/4 v4, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    .line 616
    invoke-virtual/range {v0 .. v5}, Lcom/lxj/xpopup/XPopup$Builder;->asCenterList(Ljava/lang/CharSequence;[Ljava/lang/String;[IILcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/CenterListPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnConfirmListener;)Lcom/lxj/xpopup/impl/ConfirmPopupView;
    .registers 13

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    .line 548
    invoke-virtual/range {v0 .. v8}, Lcom/lxj/xpopup/XPopup$Builder;->asConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;ZI)Lcom/lxj/xpopup/impl/ConfirmPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;)Lcom/lxj/xpopup/impl/ConfirmPopupView;
    .registers 14

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    move-object v6, p4

    .line 544
    invoke-virtual/range {v0 .. v8}, Lcom/lxj/xpopup/XPopup$Builder;->asConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;ZI)Lcom/lxj/xpopup/impl/ConfirmPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;Z)Lcom/lxj/xpopup/impl/ConfirmPopupView;
    .registers 17

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    move/from16 v7, p7

    .line 540
    invoke-virtual/range {v0 .. v8}, Lcom/lxj/xpopup/XPopup$Builder;->asConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;ZI)Lcom/lxj/xpopup/impl/ConfirmPopupView;

    move-result-object v0

    return-object v0
.end method

.method public asConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;ZI)Lcom/lxj/xpopup/impl/ConfirmPopupView;
    .registers 11

    .line 528
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->Center:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    .line 529
    new-instance v0, Lcom/lxj/xpopup/impl/ConfirmPopupView;

    iget-object v1, p0, Lcom/lxj/xpopup/XPopup$Builder;->context:Landroid/content/Context;

    invoke-direct {v0, v1, p8}, Lcom/lxj/xpopup/impl/ConfirmPopupView;-><init>(Landroid/content/Context;I)V

    const/4 p8, 0x0

    .line 530
    invoke-virtual {v0, p1, p2, p8}, Lcom/lxj/xpopup/impl/ConfirmPopupView;->setTitleContent(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lcom/lxj/xpopup/impl/ConfirmPopupView;

    .line 531
    invoke-virtual {v0, p3}, Lcom/lxj/xpopup/impl/ConfirmPopupView;->setCancelText(Ljava/lang/CharSequence;)Lcom/lxj/xpopup/impl/ConfirmPopupView;

    .line 532
    invoke-virtual {v0, p4}, Lcom/lxj/xpopup/impl/ConfirmPopupView;->setConfirmText(Ljava/lang/CharSequence;)Lcom/lxj/xpopup/impl/ConfirmPopupView;

    .line 533
    invoke-virtual {v0, p5, p6}, Lcom/lxj/xpopup/impl/ConfirmPopupView;->setListener(Lcom/lxj/xpopup/interfaces/OnConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;)Lcom/lxj/xpopup/impl/ConfirmPopupView;

    .line 534
    iput-boolean p7, v0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->isHideCancel:Z

    .line 535
    iget-object p1, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object v0
.end method

.method public asCustom(Lcom/lxj/xpopup/core/BasePopupView;)Lcom/lxj/xpopup/core/BasePopupView;
    .registers 3

    .line 802
    instance-of v0, p1, Lcom/lxj/xpopup/core/CenterPopupView;

    if-eqz v0, :cond_a

    .line 803
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->Center:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    goto :goto_31

    .line 804
    :cond_a
    instance-of v0, p1, Lcom/lxj/xpopup/core/BottomPopupView;

    if-eqz v0, :cond_14

    .line 805
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->Bottom:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    goto :goto_31

    .line 806
    :cond_14
    instance-of v0, p1, Lcom/lxj/xpopup/core/AttachPopupView;

    if-eqz v0, :cond_1e

    .line 807
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->AttachView:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    goto :goto_31

    .line 808
    :cond_1e
    instance-of v0, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;

    if-eqz v0, :cond_28

    .line 809
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->ImageViewer:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    goto :goto_31

    .line 810
    :cond_28
    instance-of v0, p1, Lcom/lxj/xpopup/core/PositionPopupView;

    if-eqz v0, :cond_31

    .line 811
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->Position:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    .line 813
    :cond_31
    :goto_31
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object v0, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object p1
.end method

.method public asImageViewer(Landroid/widget/ImageView;ILjava/util/List;Lcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;Lcom/lxj/xpopup/interfaces/XPopupImageLoader;)Lcom/lxj/xpopup/core/ImageViewerPopupView;
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/ImageView;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;",
            "Lcom/lxj/xpopup/interfaces/XPopupImageLoader;",
            ")",
            "Lcom/lxj/xpopup/core/ImageViewerPopupView;"
        }
    .end annotation

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, -0x1

    const/4 v7, -0x1

    const/4 v8, -0x1

    const/4 v9, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    .line 763
    invoke-virtual/range {v0 .. v11}, Lcom/lxj/xpopup/XPopup$Builder;->asImageViewer(Landroid/widget/ImageView;ILjava/util/List;ZZIIIZLcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;Lcom/lxj/xpopup/interfaces/XPopupImageLoader;)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object v0

    return-object v0
.end method

.method public asImageViewer(Landroid/widget/ImageView;ILjava/util/List;ZZIIIZLcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;Lcom/lxj/xpopup/interfaces/XPopupImageLoader;)Lcom/lxj/xpopup/core/ImageViewerPopupView;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/ImageView;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;ZZIIIZ",
            "Lcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;",
            "Lcom/lxj/xpopup/interfaces/XPopupImageLoader;",
            ")",
            "Lcom/lxj/xpopup/core/ImageViewerPopupView;"
        }
    .end annotation

    .line 785
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->ImageViewer:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    .line 786
    new-instance v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v1, p0, Lcom/lxj/xpopup/XPopup$Builder;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/lxj/xpopup/core/ImageViewerPopupView;-><init>(Landroid/content/Context;)V

    .line 787
    invoke-virtual {v0, p1, p2}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setSrcView(Landroid/widget/ImageView;I)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 788
    invoke-virtual {p1, p3}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setImageUrls(Ljava/util/List;)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 789
    invoke-virtual {p1, p4}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isInfinite(Z)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 790
    invoke-virtual {p1, p5}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isShowPlaceholder(Z)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 791
    invoke-virtual {p1, p6}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setPlaceholderColor(I)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 792
    invoke-virtual {p1, p7}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setPlaceholderStrokeColor(I)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 793
    invoke-virtual {p1, p8}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setPlaceholderRadius(I)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 794
    invoke-virtual {p1, p9}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isShowSaveButton(Z)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 795
    invoke-virtual {p1, p10}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setSrcViewUpdateListener(Lcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 796
    invoke-virtual {p1, p11}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setXPopupImageLoader(Lcom/lxj/xpopup/interfaces/XPopupImageLoader;)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 797
    iget-object p2, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p2, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object p1
.end method

.method public asImageViewer(Landroid/widget/ImageView;Ljava/lang/Object;Lcom/lxj/xpopup/interfaces/XPopupImageLoader;)Lcom/lxj/xpopup/core/ImageViewerPopupView;
    .registers 6

    .line 717
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->ImageViewer:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    .line 718
    new-instance v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v1, p0, Lcom/lxj/xpopup/XPopup$Builder;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/lxj/xpopup/core/ImageViewerPopupView;-><init>(Landroid/content/Context;)V

    .line 719
    invoke-virtual {v0, p1, p2}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setSingleSrcView(Landroid/widget/ImageView;Ljava/lang/Object;)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 720
    invoke-virtual {p1, p3}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setXPopupImageLoader(Lcom/lxj/xpopup/interfaces/XPopupImageLoader;)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 721
    iget-object p2, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p2, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object p1
.end method

.method public asImageViewer(Landroid/widget/ImageView;Ljava/lang/Object;ZIIIZLcom/lxj/xpopup/interfaces/XPopupImageLoader;)Lcom/lxj/xpopup/core/ImageViewerPopupView;
    .registers 11

    .line 739
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->ImageViewer:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    .line 740
    new-instance v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v1, p0, Lcom/lxj/xpopup/XPopup$Builder;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/lxj/xpopup/core/ImageViewerPopupView;-><init>(Landroid/content/Context;)V

    .line 741
    invoke-virtual {v0, p1, p2}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setSingleSrcView(Landroid/widget/ImageView;Ljava/lang/Object;)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 742
    invoke-virtual {p1, p3}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isInfinite(Z)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 743
    invoke-virtual {p1, p4}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setPlaceholderColor(I)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 744
    invoke-virtual {p1, p5}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setPlaceholderStrokeColor(I)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 745
    invoke-virtual {p1, p6}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setPlaceholderRadius(I)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 746
    invoke-virtual {p1, p7}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isShowSaveButton(Z)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 747
    invoke-virtual {p1, p8}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setXPopupImageLoader(Lcom/lxj/xpopup/interfaces/XPopupImageLoader;)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    move-result-object p1

    .line 748
    iget-object p2, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p2, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object p1
.end method

.method public asInputConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;)Lcom/lxj/xpopup/impl/InputConfirmPopupView;
    .registers 12

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    .line 582
    invoke-virtual/range {v0 .. v7}, Lcom/lxj/xpopup/XPopup$Builder;->asInputConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;I)Lcom/lxj/xpopup/impl/InputConfirmPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asInputConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;)Lcom/lxj/xpopup/impl/InputConfirmPopupView;
    .registers 13

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    .line 578
    invoke-virtual/range {v0 .. v7}, Lcom/lxj/xpopup/XPopup$Builder;->asInputConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;I)Lcom/lxj/xpopup/impl/InputConfirmPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asInputConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;)Lcom/lxj/xpopup/impl/InputConfirmPopupView;
    .registers 14

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 574
    invoke-virtual/range {v0 .. v7}, Lcom/lxj/xpopup/XPopup$Builder;->asInputConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;I)Lcom/lxj/xpopup/impl/InputConfirmPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asInputConfirm(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;I)Lcom/lxj/xpopup/impl/InputConfirmPopupView;
    .registers 10

    .line 564
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->Center:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    .line 565
    new-instance v0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;

    iget-object v1, p0, Lcom/lxj/xpopup/XPopup$Builder;->context:Landroid/content/Context;

    invoke-direct {v0, v1, p7}, Lcom/lxj/xpopup/impl/InputConfirmPopupView;-><init>(Landroid/content/Context;I)V

    .line 566
    invoke-virtual {v0, p1, p2, p4}, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->setTitleContent(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lcom/lxj/xpopup/impl/ConfirmPopupView;

    .line 567
    iput-object p3, v0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->inputContent:Ljava/lang/CharSequence;

    .line 568
    invoke-virtual {v0, p5, p6}, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->setListener(Lcom/lxj/xpopup/interfaces/OnInputConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;)V

    .line 569
    iget-object p1, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/impl/InputConfirmPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object v0
.end method

.method public asLoading()Lcom/lxj/xpopup/impl/LoadingPopupView;
    .registers 2

    const/4 v0, 0x0

    .line 639
    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->asLoading(Ljava/lang/CharSequence;)Lcom/lxj/xpopup/impl/LoadingPopupView;

    move-result-object v0

    return-object v0
.end method

.method public asLoading(Ljava/lang/CharSequence;)Lcom/lxj/xpopup/impl/LoadingPopupView;
    .registers 3

    const/4 v0, 0x0

    .line 635
    invoke-virtual {p0, p1, v0}, Lcom/lxj/xpopup/XPopup$Builder;->asLoading(Ljava/lang/CharSequence;I)Lcom/lxj/xpopup/impl/LoadingPopupView;

    move-result-object p1

    return-object p1
.end method

.method public asLoading(Ljava/lang/CharSequence;I)Lcom/lxj/xpopup/impl/LoadingPopupView;
    .registers 5

    .line 627
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->Center:Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/XPopup$Builder;->popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;

    .line 628
    new-instance v0, Lcom/lxj/xpopup/impl/LoadingPopupView;

    iget-object v1, p0, Lcom/lxj/xpopup/XPopup$Builder;->context:Landroid/content/Context;

    invoke-direct {v0, v1, p2}, Lcom/lxj/xpopup/impl/LoadingPopupView;-><init>(Landroid/content/Context;I)V

    .line 629
    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/impl/LoadingPopupView;->setTitle(Ljava/lang/CharSequence;)Lcom/lxj/xpopup/impl/LoadingPopupView;

    move-result-object p1

    .line 630
    iget-object p2, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p2, p1, Lcom/lxj/xpopup/impl/LoadingPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    return-object p1
.end method

.method public atView(Landroid/view/View;)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 181
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->atView:Landroid/view/View;

    return-object p0
.end method

.method public autoDismiss(Ljava/lang/Boolean;)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 148
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoDismiss:Ljava/lang/Boolean;

    return-object p0
.end method

.method public autoFocusEditText(Z)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 414
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-boolean p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoFocusEditText:Z

    return-object p0
.end method

.method public autoOpenSoftInput(Ljava/lang/Boolean;)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 279
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoOpenSoftInput:Ljava/lang/Boolean;

    return-object p0
.end method

.method public borderRadius(F)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 482
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->borderRadius:F

    return-object p0
.end method

.method public customAnimator(Lcom/lxj/xpopup/animator/PopupAnimator;)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 223
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->customAnimator:Lcom/lxj/xpopup/animator/PopupAnimator;

    return-object p0
.end method

.method public dismissOnBackPressed(Ljava/lang/Boolean;)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 126
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->isDismissOnBackPressed:Ljava/lang/Boolean;

    return-object p0
.end method

.method public dismissOnTouchOutside(Ljava/lang/Boolean;)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 137
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->isDismissOnTouchOutside:Ljava/lang/Boolean;

    return-object p0
.end method

.method public enableDrag(Z)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 381
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->enableDrag:Ljava/lang/Boolean;

    return-object p0
.end method

.method public enableShowWhenAppBackground(Z)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 448
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-boolean p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->enableShowWhenAppBackground:Z

    return-object p0
.end method

.method public hasBlurBg(Z)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 170
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasBlurBg:Ljava/lang/Boolean;

    return-object p0
.end method

.method public hasNavigationBar(Z)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 337
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasNavigationBar:Ljava/lang/Boolean;

    return-object p0
.end method

.method public hasShadowBg(Ljava/lang/Boolean;)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 159
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasShadowBg:Ljava/lang/Boolean;

    return-object p0
.end method

.method public hasStatusBar(Z)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 325
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasStatusBar:Ljava/lang/Boolean;

    return-object p0
.end method

.method public hasStatusBarShadow(Z)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 313
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasStatusBarShadow:Ljava/lang/Boolean;

    return-object p0
.end method

.method public isCenterHorizontal(Z)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 392
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-boolean p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->isCenterHorizontal:Z

    return-object p0
.end method

.method public isClickThrough(Z)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 437
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-boolean p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->isClickThrough:Z

    return-object p0
.end method

.method public isDarkTheme(Z)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 425
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-boolean p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->isDarkTheme:Z

    return-object p0
.end method

.method public isDestroyOnDismiss(Z)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 471
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-boolean p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->isDestroyOnDismiss:Z

    return-object p0
.end method

.method public isRequestFocus(Z)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 403
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-boolean p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->isRequestFocus:Z

    return-object p0
.end method

.method public isThreeDrag(Z)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 459
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-boolean p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->isThreeDrag:Z

    return-object p0
.end method

.method public maxHeight(I)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 267
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->maxHeight:I

    return-object p0
.end method

.method public maxWidth(I)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 256
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->maxWidth:I

    return-object p0
.end method

.method public moveUpToKeyboard(Ljava/lang/Boolean;)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 290
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->isMoveUpToKeyboard:Ljava/lang/Boolean;

    return-object p0
.end method

.method public navigationBarColor(I)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 348
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->navigationBarColor:I

    return-object p0
.end method

.method public offsetX(I)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 359
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetX:I

    return-object p0
.end method

.method public offsetY(I)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 370
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->offsetY:I

    return-object p0
.end method

.method public popupAnimation(Lcom/lxj/xpopup/enums/PopupAnimation;)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 212
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;

    return-object p0
.end method

.method public popupHeight(I)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 234
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupHeight:I

    return-object p0
.end method

.method public popupPosition(Lcom/lxj/xpopup/enums/PopupPosition;)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 302
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupPosition:Lcom/lxj/xpopup/enums/PopupPosition;

    return-object p0
.end method

.method public popupType(Lcom/lxj/xpopup/enums/PopupType;)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 115
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupType:Lcom/lxj/xpopup/enums/PopupType;

    return-object p0
.end method

.method public popupWidth(I)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 245
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->popupWidth:I

    return-object p0
.end method

.method public positionByWindowCenter(Z)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 497
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-boolean p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->positionByWindowCenter:Z

    return-object p0
.end method

.method public setPopupCallback(Lcom/lxj/xpopup/interfaces/XPopupCallback;)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 508
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->xPopupCallback:Lcom/lxj/xpopup/interfaces/XPopupCallback;

    return-object p0
.end method

.method public watchView(Landroid/view/View;)Lcom/lxj/xpopup/XPopup$Builder;
    .registers 3

    .line 192
    iget-object v0, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iput-object p1, v0, Lcom/lxj/xpopup/core/PopupInfo;->watchView:Landroid/view/View;

    .line 193
    iget-object p1, p0, Lcom/lxj/xpopup/XPopup$Builder;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->watchView:Landroid/view/View;

    new-instance v0, Lcom/lxj/xpopup/XPopup$Builder$1;

    invoke-direct {v0, p0}, Lcom/lxj/xpopup/XPopup$Builder$1;-><init>(Lcom/lxj/xpopup/XPopup$Builder;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object p0
.end method

###### Class com.lxj.xpopup.XPopup.Builder.AnonymousClass1 (com.lxj.xpopup.XPopup$Builder$1)
.class Lcom/lxj/xpopup/XPopup$Builder$1;
.super Ljava/lang/Object;
.source "XPopup.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/XPopup$Builder;->watchView(Landroid/view/View;)Lcom/lxj/xpopup/XPopup$Builder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/XPopup$Builder;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/XPopup$Builder;)V
    .registers 2

    .line 193
    iput-object p1, p0, Lcom/lxj/xpopup/XPopup$Builder$1;->this$0:Lcom/lxj/xpopup/XPopup$Builder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5

    .line 196
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_1b

    .line 197
    iget-object p1, p0, Lcom/lxj/xpopup/XPopup$Builder$1;->this$0:Lcom/lxj/xpopup/XPopup$Builder;

    invoke-static {p1}, Lcom/lxj/xpopup/XPopup$Builder;->access$000(Lcom/lxj/xpopup/XPopup$Builder;)Lcom/lxj/xpopup/core/PopupInfo;

    move-result-object p1

    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    invoke-direct {v0, v1, p2}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;

    :cond_1b
    const/4 p1, 0x0

    return p1
.end method
