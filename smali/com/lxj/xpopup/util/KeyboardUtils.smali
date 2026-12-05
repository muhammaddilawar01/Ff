###### Class com.lxj.xpopup.util.KeyboardUtils (com.lxj.xpopup.util.KeyboardUtils)
.class public final Lcom/lxj/xpopup/util/KeyboardUtils;
.super Ljava/lang/Object;
.source "KeyboardUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lxj/xpopup/util/KeyboardUtils$OnSoftInputChangedListener;
    }
.end annotation


# static fields
.field private static listenerMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/view/View;",
            "Lcom/lxj/xpopup/util/KeyboardUtils$OnSoftInputChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private static onGlobalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field private static sDecorViewDelta:I

.field public static sDecorViewInvisibleHeightPre:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/lxj/xpopup/util/KeyboardUtils;->listenerMap:Ljava/util/HashMap;

    const/4 v0, 0x0

    .line 30
    sput v0, Lcom/lxj/xpopup/util/KeyboardUtils;->sDecorViewDelta:I

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "u can\'t instantiate me..."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static synthetic access$000(Landroid/view/Window;)I
    .registers 1

    .line 21
    invoke-static {p0}, Lcom/lxj/xpopup/util/KeyboardUtils;->getDecorViewInvisibleHeight(Landroid/view/Window;)I

    move-result p0

    return p0
.end method

.method static synthetic access$100()Ljava/util/HashMap;
    .registers 1

    .line 21
    sget-object v0, Lcom/lxj/xpopup/util/KeyboardUtils;->listenerMap:Ljava/util/HashMap;

    return-object v0
.end method

.method private static getDecorViewInvisibleHeight(Landroid/view/Window;)I
    .registers 3

    .line 33
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_9

    .line 34
    sget p0, Lcom/lxj/xpopup/util/KeyboardUtils;->sDecorViewInvisibleHeightPre:I

    return p0

    .line 35
    :cond_9
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 36
    invoke-virtual {v0, v1}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 37
    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 38
    invoke-static {p0}, Lcom/lxj/xpopup/util/XPopupUtils;->isNavBarVisible(Landroid/view/Window;)Z

    move-result p0

    if-eqz p0, :cond_27

    invoke-static {}, Lcom/lxj/xpopup/util/XPopupUtils;->getNavBarHeight()I

    move-result p0

    sub-int/2addr v0, p0

    .line 40
    :cond_27
    invoke-static {}, Lcom/lxj/xpopup/util/XPopupUtils;->getNavBarHeight()I

    move-result p0

    invoke-static {}, Lcom/lxj/xpopup/util/XPopupUtils;->getStatusBarHeight()I

    move-result v1

    add-int/2addr p0, v1

    if-gt v0, p0, :cond_36

    .line 41
    sput v0, Lcom/lxj/xpopup/util/KeyboardUtils;->sDecorViewDelta:I

    const/4 p0, 0x0

    return p0

    .line 44
    :cond_36
    sget p0, Lcom/lxj/xpopup/util/KeyboardUtils;->sDecorViewDelta:I

    sub-int/2addr v0, p0

    return v0
.end method

.method public static hideSoftInput(Landroid/view/View;)V
    .registers 3

    .line 93
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 94
    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void
.end method

.method public static registerSoftInputChangedListener(Landroid/view/Window;Lcom/lxj/xpopup/core/BasePopupView;Lcom/lxj/xpopup/util/KeyboardUtils$OnSoftInputChangedListener;)V
    .registers 5

    .line 54
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/16 v1, 0x200

    and-int/2addr v0, v1

    if-eqz v0, :cond_e

    .line 56
    invoke-virtual {p0, v1}, Landroid/view/Window;->clearFlags(I)V

    :cond_e
    const v0, 0x1020002

    .line 58
    invoke-virtual {p0, v0}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 59
    invoke-static {p0}, Lcom/lxj/xpopup/util/KeyboardUtils;->getDecorViewInvisibleHeight(Landroid/view/Window;)I

    move-result v1

    sput v1, Lcom/lxj/xpopup/util/KeyboardUtils;->sDecorViewInvisibleHeightPre:I

    .line 60
    sget-object v1, Lcom/lxj/xpopup/util/KeyboardUtils;->listenerMap:Ljava/util/HashMap;

    invoke-virtual {v1, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    new-instance p1, Lcom/lxj/xpopup/util/KeyboardUtils$1;

    invoke-direct {p1, p0}, Lcom/lxj/xpopup/util/KeyboardUtils$1;-><init>(Landroid/view/Window;)V

    .line 74
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p0

    .line 75
    invoke-virtual {p0, p1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method public static removeLayoutChangeListener(Landroid/view/View;Lcom/lxj/xpopup/core/BasePopupView;)V
    .registers 3

    const/4 v0, 0x0

    .line 79
    sput-object v0, Lcom/lxj/xpopup/util/KeyboardUtils;->onGlobalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    if-nez p0, :cond_6

    return-void

    :cond_6
    const v0, 0x1020002

    .line 81
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_10

    return-void

    .line 83
    :cond_10
    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p0

    sget-object v0, Lcom/lxj/xpopup/util/KeyboardUtils;->onGlobalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {p0, v0}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 84
    sget-object p0, Lcom/lxj/xpopup/util/KeyboardUtils;->listenerMap:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static showSoftInput(Landroid/view/View;)V
    .registers 3

    .line 88
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    const/4 v1, 0x2

    .line 89
    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void
.end method

###### Class com.lxj.xpopup.util.KeyboardUtils.AnonymousClass1 (com.lxj.xpopup.util.KeyboardUtils$1)
.class Lcom/lxj/xpopup/util/KeyboardUtils$1;
.super Ljava/lang/Object;
.source "KeyboardUtils.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/util/KeyboardUtils;->registerSoftInputChangedListener(Landroid/view/Window;Lcom/lxj/xpopup/core/BasePopupView;Lcom/lxj/xpopup/util/KeyboardUtils$OnSoftInputChangedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$window:Landroid/view/Window;


# direct methods
.method constructor <init>(Landroid/view/Window;)V
    .registers 2

    .line 61
    iput-object p1, p0, Lcom/lxj/xpopup/util/KeyboardUtils$1;->val$window:Landroid/view/Window;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .registers 4

    .line 64
    iget-object v0, p0, Lcom/lxj/xpopup/util/KeyboardUtils$1;->val$window:Landroid/view/Window;

    invoke-static {v0}, Lcom/lxj/xpopup/util/KeyboardUtils;->access$000(Landroid/view/Window;)I

    move-result v0

    .line 65
    sget v1, Lcom/lxj/xpopup/util/KeyboardUtils;->sDecorViewInvisibleHeightPre:I

    if-eq v1, v0, :cond_28

    .line 67
    invoke-static {}, Lcom/lxj/xpopup/util/KeyboardUtils;->access$100()Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_16
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/lxj/xpopup/util/KeyboardUtils$OnSoftInputChangedListener;

    .line 68
    invoke-interface {v2, v0}, Lcom/lxj/xpopup/util/KeyboardUtils$OnSoftInputChangedListener;->onSoftInputChanged(I)V

    goto :goto_16

    .line 70
    :cond_26
    sput v0, Lcom/lxj/xpopup/util/KeyboardUtils;->sDecorViewInvisibleHeightPre:I

    :cond_28
    return-void
.end method

###### Class com.lxj.xpopup.util.KeyboardUtils.OnSoftInputChangedListener (com.lxj.xpopup.util.KeyboardUtils$OnSoftInputChangedListener)
.class public interface abstract Lcom/lxj/xpopup/util/KeyboardUtils$OnSoftInputChangedListener;
.super Ljava/lang/Object;
.source "KeyboardUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/util/KeyboardUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnSoftInputChangedListener"
.end annotation


# virtual methods
.method public abstract onSoftInputChanged(I)V
.end method
