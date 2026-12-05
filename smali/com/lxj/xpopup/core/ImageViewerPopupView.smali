###### Class com.lxj.xpopup.core.ImageViewerPopupView (com.lxj.xpopup.core.ImageViewerPopupView)
.class public Lcom/lxj/xpopup/core/ImageViewerPopupView;
.super Lcom/lxj/xpopup/core/BasePopupView;
.source "ImageViewerPopupView.java"

# interfaces
.implements Lcom/lxj/xpopup/interfaces/OnDragChangeListener;
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;
    }
.end annotation


# instance fields
.field protected argbEvaluator:Landroid/animation/ArgbEvaluator;

.field protected bgColor:I

.field protected container:Landroid/widget/FrameLayout;

.field protected customView:Landroid/view/View;

.field protected imageLoader:Lcom/lxj/xpopup/interfaces/XPopupImageLoader;

.field protected isInfinite:Z

.field protected isShowIndicator:Z

.field protected isShowPlaceholder:Z

.field protected isShowSaveBtn:Z

.field onPageChangeListener:Landroidx/viewpager/widget/ViewPager$SimpleOnPageChangeListener;

.field protected pager:Lcom/lxj/xpopup/widget/HackyViewPager;

.field protected photoViewContainer:Lcom/lxj/xpopup/widget/PhotoViewContainer;

.field protected placeholderColor:I

.field protected placeholderRadius:I

.field protected placeholderStrokeColor:I

.field protected placeholderView:Lcom/lxj/xpopup/widget/BlankView;

.field protected position:I

.field protected rect:Landroid/graphics/Rect;

.field protected snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

.field protected srcView:Landroid/widget/ImageView;

.field protected srcViewUpdateListener:Lcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;

.field protected tv_pager_indicator:Landroid/widget/TextView;

.field protected tv_save:Landroid/widget/TextView;

.field protected urls:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 80
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/BasePopupView;-><init>(Landroid/content/Context;)V

    .line 61
    new-instance p1, Landroid/animation/ArgbEvaluator;

    invoke-direct {p1}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->argbEvaluator:Landroid/animation/ArgbEvaluator;

    .line 62
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    const/4 p1, 0x0

    .line 66
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->rect:Landroid/graphics/Rect;

    const/4 p1, 0x1

    .line 69
    iput-boolean p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isShowPlaceholder:Z

    const-string v0, "#f1f1f1"

    .line 70
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderColor:I

    const/4 v0, -0x1

    .line 71
    iput v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderStrokeColor:I

    .line 72
    iput v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderRadius:I

    .line 73
    iput-boolean p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isShowSaveBtn:Z

    .line 74
    iput-boolean p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isShowIndicator:Z

    const/4 p1, 0x0

    .line 75
    iput-boolean p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isInfinite:Z

    const/16 v0, 0x20

    const/16 v1, 0x24

    const/16 v2, 0x2e

    .line 77
    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    iput v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->bgColor:I

    .line 119
    new-instance v0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;

    invoke-direct {v0, p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;-><init>(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V

    iput-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->onPageChangeListener:Landroidx/viewpager/widget/ViewPager$SimpleOnPageChangeListener;

    .line 81
    sget v0, Lcom/lxj/xpopup/R$id;->container:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->container:Landroid/widget/FrameLayout;

    .line 82
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->getImplLayoutId()I

    move-result v0

    if-lez v0, :cond_73

    .line 83
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->getImplLayoutId()I

    move-result v1

    iget-object v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->container:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1, v2, p1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->customView:Landroid/view/View;

    const/4 v0, 0x4

    .line 84
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 85
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->customView:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 86
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->container:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->customView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    :cond_73
    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V
    .registers 1

    .line 55
    invoke-direct {p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->showPagerIndicator()V

    return-void
.end method

.method static synthetic access$101(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V
    .registers 1

    .line 55
    invoke-super {p0}, Lcom/lxj/xpopup/core/BasePopupView;->doAfterShow()V

    return-void
.end method

.method static synthetic access$201(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V
    .registers 1

    .line 55
    invoke-super {p0}, Lcom/lxj/xpopup/core/BasePopupView;->doAfterShow()V

    return-void
.end method

.method static synthetic access$300(Lcom/lxj/xpopup/core/ImageViewerPopupView;)I
    .registers 1

    .line 55
    invoke-direct {p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->getDuration()I

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lcom/lxj/xpopup/core/ImageViewerPopupView;I)V
    .registers 2

    .line 55
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->animateShadowBg(I)V

    return-void
.end method

.method private addOrUpdateSnapshot()V
    .registers 5

    .line 159
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->srcView:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 160
    :cond_5
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    if-nez v0, :cond_49

    .line 161
    new-instance v0, Lcom/lxj/xpopup/photoview/PhotoView;

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/lxj/xpopup/photoview/PhotoView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    .line 162
    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->photoViewContainer:Lcom/lxj/xpopup/widget/PhotoViewContainer;

    invoke-virtual {v1, v0}, Lcom/lxj/xpopup/widget/PhotoViewContainer;->addView(Landroid/view/View;)V

    .line 163
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->srcView:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 164
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->rect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setTranslationX(F)V

    .line 165
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->rect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setTranslationY(F)V

    .line 166
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->rect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget-object v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->rect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/lxj/xpopup/util/XPopupUtils;->setWidthHeight(Landroid/view/View;II)V

    .line 168
    :cond_49
    invoke-direct {p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setupPlaceholder()V

    .line 170
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->imageLoader:Lcom/lxj/xpopup/interfaces/XPopupImageLoader;

    if-eqz v0, :cond_5d

    iget v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->position:I

    iget-object v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    iget-object v3, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    invoke-interface {v0, v1, v2, v3}, Lcom/lxj/xpopup/interfaces/XPopupImageLoader;->loadImage(ILjava/lang/Object;Landroid/widget/ImageView;)V

    :cond_5d
    return-void
.end method

.method private animateShadowBg(I)V
    .registers 6

    .line 225
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->photoViewContainer:Lcom/lxj/xpopup/widget/PhotoViewContainer;

    invoke-virtual {v0}, Lcom/lxj/xpopup/widget/PhotoViewContainer;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v0

    const/4 v1, 0x2

    new-array v1, v1, [F

    .line 226
    fill-array-data v1, :array_34

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    .line 227
    new-instance v2, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;

    invoke-direct {v2, p0, v0, p1}, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;-><init>(Lcom/lxj/xpopup/core/ImageViewerPopupView;II)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 234
    invoke-direct {p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->getDuration()I

    move-result p1

    int-to-long v2, p1

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    .line 235
    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 236
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :array_34
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private getDuration()I
    .registers 2

    .line 240
    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getAnimationDuration()I

    move-result v0

    add-int/lit8 v0, v0, 0x3c

    return v0
.end method

.method private setupPlaceholder()V
    .registers 4

    .line 132
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderView:Lcom/lxj/xpopup/widget/BlankView;

    iget-boolean v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isShowPlaceholder:Z

    if-eqz v1, :cond_8

    const/4 v1, 0x0

    goto :goto_9

    :cond_8
    const/4 v1, 0x4

    :goto_9
    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/BlankView;->setVisibility(I)V

    .line 133
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isShowPlaceholder:Z

    if-eqz v0, :cond_53

    .line 134
    iget v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderColor:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_19

    .line 135
    iget-object v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderView:Lcom/lxj/xpopup/widget/BlankView;

    iput v0, v2, Lcom/lxj/xpopup/widget/BlankView;->color:I

    .line 137
    :cond_19
    iget v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderRadius:I

    if-eq v0, v1, :cond_21

    .line 138
    iget-object v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderView:Lcom/lxj/xpopup/widget/BlankView;

    iput v0, v2, Lcom/lxj/xpopup/widget/BlankView;->radius:I

    .line 140
    :cond_21
    iget v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderStrokeColor:I

    if-eq v0, v1, :cond_29

    .line 141
    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderView:Lcom/lxj/xpopup/widget/BlankView;

    iput v0, v1, Lcom/lxj/xpopup/widget/BlankView;->strokeColor:I

    .line 143
    :cond_29
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderView:Lcom/lxj/xpopup/widget/BlankView;

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->rect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget-object v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->rect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/lxj/xpopup/util/XPopupUtils;->setWidthHeight(Landroid/view/View;II)V

    .line 144
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderView:Lcom/lxj/xpopup/widget/BlankView;

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->rect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/BlankView;->setTranslationX(F)V

    .line 145
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderView:Lcom/lxj/xpopup/widget/BlankView;

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->rect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/BlankView;->setTranslationY(F)V

    .line 146
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderView:Lcom/lxj/xpopup/widget/BlankView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/widget/BlankView;->invalidate()V

    :cond_53
    return-void
.end method

.method private showPagerIndicator()V
    .registers 5

    .line 151
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_39

    .line 152
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isInfinite:Z

    if-eqz v0, :cond_17

    iget v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->position:I

    iget-object v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    rem-int/2addr v0, v2

    goto :goto_19

    :cond_17
    iget v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->position:I

    .line 153
    :goto_19
    iget-object v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->tv_pager_indicator:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    add-int/2addr v0, v1

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 155
    :cond_39
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isShowSaveBtn:Z

    if-eqz v0, :cond_43

    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->tv_save:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_43
    return-void
.end method


# virtual methods
.method public destroy()V
    .registers 3

    .line 448
    invoke-super {p0}, Lcom/lxj/xpopup/core/BasePopupView;->destroy()V

    .line 449
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->pager:Lcom/lxj/xpopup/widget/HackyViewPager;

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->onPageChangeListener:Landroidx/viewpager/widget/ViewPager$SimpleOnPageChangeListener;

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/HackyViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    const/4 v0, 0x0

    .line 450
    iput-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->imageLoader:Lcom/lxj/xpopup/interfaces/XPopupImageLoader;

    return-void
.end method

.method public dismiss()V
    .registers 3

    .line 311
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    sget-object v1, Lcom/lxj/xpopup/enums/PopupStatus;->Show:Lcom/lxj/xpopup/enums/PopupStatus;

    if-eq v0, v1, :cond_7

    return-void

    .line 312
    :cond_7
    sget-object v0, Lcom/lxj/xpopup/enums/PopupStatus;->Dismissing:Lcom/lxj/xpopup/enums/PopupStatus;

    iput-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;

    .line 313
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->doDismissAnimation()V

    return-void
.end method

.method protected doAfterShow()V
    .registers 1

    return-void
.end method

.method public doDismissAnimation()V
    .registers 4

    .line 245
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->srcView:Landroid/widget/ImageView;

    const/4 v1, 0x0

    const/4 v2, 0x4

    if-nez v0, :cond_19

    .line 246
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->photoViewContainer:Lcom/lxj/xpopup/widget/PhotoViewContainer;

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/PhotoViewContainer;->setBackgroundColor(I)V

    .line 247
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->doAfterDismiss()V

    .line 248
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->pager:Lcom/lxj/xpopup/widget/HackyViewPager;

    invoke-virtual {v0, v2}, Lcom/lxj/xpopup/widget/HackyViewPager;->setVisibility(I)V

    .line 249
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderView:Lcom/lxj/xpopup/widget/BlankView;

    invoke-virtual {v0, v2}, Lcom/lxj/xpopup/widget/BlankView;->setVisibility(I)V

    return-void

    .line 252
    :cond_19
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->tv_pager_indicator:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 253
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->tv_save:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 254
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->pager:Lcom/lxj/xpopup/widget/HackyViewPager;

    invoke-virtual {v0, v2}, Lcom/lxj/xpopup/widget/HackyViewPager;->setVisibility(I)V

    .line 255
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->photoViewContainer:Lcom/lxj/xpopup/widget/PhotoViewContainer;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/lxj/xpopup/widget/PhotoViewContainer;->isReleasing:Z

    .line 256
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setVisibility(I)V

    .line 257
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    new-instance v1, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;-><init>(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public doShowAnimation()V
    .registers 4

    .line 180
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->srcView:Landroid/widget/ImageView;

    const/4 v1, 0x0

    if-nez v0, :cond_1c

    .line 181
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->photoViewContainer:Lcom/lxj/xpopup/widget/PhotoViewContainer;

    iget v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->bgColor:I

    invoke-virtual {v0, v2}, Lcom/lxj/xpopup/widget/PhotoViewContainer;->setBackgroundColor(I)V

    .line 182
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->pager:Lcom/lxj/xpopup/widget/HackyViewPager;

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/HackyViewPager;->setVisibility(I)V

    .line 183
    invoke-direct {p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->showPagerIndicator()V

    .line 184
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->photoViewContainer:Lcom/lxj/xpopup/widget/PhotoViewContainer;

    iput-boolean v1, v0, Lcom/lxj/xpopup/widget/PhotoViewContainer;->isReleasing:Z

    .line 185
    invoke-static {p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->access$101(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V

    return-void

    .line 188
    :cond_1c
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->photoViewContainer:Lcom/lxj/xpopup/widget/PhotoViewContainer;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/lxj/xpopup/widget/PhotoViewContainer;->isReleasing:Z

    .line 189
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->customView:Landroid/view/View;

    if-eqz v0, :cond_28

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 190
    :cond_28
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setVisibility(I)V

    .line 191
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    new-instance v1, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;-><init>(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public getAnimationDuration()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method protected getPopupLayoutId()I
    .registers 2

    .line 92
    sget v0, Lcom/lxj/xpopup/R$layout;->_xpopup_image_viewer_popup_view:I

    return v0
.end method

.method protected initPopupContent()V
    .registers 3

    .line 97
    invoke-super {p0}, Lcom/lxj/xpopup/core/BasePopupView;->initPopupContent()V

    .line 98
    sget v0, Lcom/lxj/xpopup/R$id;->tv_pager_indicator:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->tv_pager_indicator:Landroid/widget/TextView;

    .line 99
    sget v0, Lcom/lxj/xpopup/R$id;->tv_save:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->tv_save:Landroid/widget/TextView;

    .line 100
    sget v0, Lcom/lxj/xpopup/R$id;->placeholderView:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/lxj/xpopup/widget/BlankView;

    iput-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderView:Lcom/lxj/xpopup/widget/BlankView;

    .line 101
    sget v0, Lcom/lxj/xpopup/R$id;->photoViewContainer:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/lxj/xpopup/widget/PhotoViewContainer;

    iput-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->photoViewContainer:Lcom/lxj/xpopup/widget/PhotoViewContainer;

    .line 102
    invoke-virtual {v0, p0}, Lcom/lxj/xpopup/widget/PhotoViewContainer;->setOnDragChangeListener(Lcom/lxj/xpopup/interfaces/OnDragChangeListener;)V

    .line 103
    sget v0, Lcom/lxj/xpopup/R$id;->pager:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/lxj/xpopup/widget/HackyViewPager;

    iput-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->pager:Lcom/lxj/xpopup/widget/HackyViewPager;

    .line 104
    new-instance v1, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;-><init>(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/HackyViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 106
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->pager:Lcom/lxj/xpopup/widget/HackyViewPager;

    iget v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->position:I

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/HackyViewPager;->setCurrentItem(I)V

    .line 107
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->pager:Lcom/lxj/xpopup/widget/HackyViewPager;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/HackyViewPager;->setVisibility(I)V

    .line 108
    invoke-direct {p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->addOrUpdateSnapshot()V

    .line 109
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isInfinite:Z

    if-eqz v0, :cond_61

    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->pager:Lcom/lxj/xpopup/widget/HackyViewPager;

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/HackyViewPager;->setOffscreenPageLimit(I)V

    .line 110
    :cond_61
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->pager:Lcom/lxj/xpopup/widget/HackyViewPager;

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->onPageChangeListener:Landroidx/viewpager/widget/ViewPager$SimpleOnPageChangeListener;

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/HackyViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 111
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isShowIndicator:Z

    const/16 v1, 0x8

    if-nez v0, :cond_73

    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->tv_pager_indicator:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 112
    :cond_73
    iget-boolean v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isShowSaveBtn:Z

    if-nez v0, :cond_7d

    .line 113
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->tv_save:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_82

    .line 115
    :cond_7d
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->tv_save:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_82
    return-void
.end method

.method public isInfinite(Z)Lcom/lxj/xpopup/core/ImageViewerPopupView;
    .registers 2

    .line 365
    iput-boolean p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isInfinite:Z

    return-object p0
.end method

.method public isShowIndicator(Z)Lcom/lxj/xpopup/core/ImageViewerPopupView;
    .registers 2

    .line 349
    iput-boolean p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isShowIndicator:Z

    return-object p0
.end method

.method public isShowPlaceholder(Z)Lcom/lxj/xpopup/core/ImageViewerPopupView;
    .registers 2

    .line 338
    iput-boolean p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isShowPlaceholder:Z

    return-object p0
.end method

.method public isShowSaveButton(Z)Lcom/lxj/xpopup/core/ImageViewerPopupView;
    .registers 2

    .line 360
    iput-boolean p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isShowSaveBtn:Z

    return-object p0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 443
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->tv_save:Landroid/widget/TextView;

    if-ne p1, v0, :cond_7

    invoke-virtual {p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->save()V

    :cond_7
    return-void
.end method

.method protected onDismiss()V
    .registers 2

    .line 436
    invoke-super {p0}, Lcom/lxj/xpopup/core/BasePopupView;->onDismiss()V

    const/4 v0, 0x0

    .line 437
    iput-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->srcView:Landroid/widget/ImageView;

    .line 438
    iput-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->srcViewUpdateListener:Lcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;

    return-void
.end method

.method public onDragChange(IFF)V
    .registers 6

    .line 428
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->tv_pager_indicator:Landroid/widget/TextView;

    const/high16 p2, 0x3f800000    # 1.0f

    sub-float/2addr p2, p3

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 429
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->customView:Landroid/view/View;

    if-eqz p1, :cond_f

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    .line 430
    :cond_f
    iget-boolean p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isShowSaveBtn:Z

    if-eqz p1, :cond_18

    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->tv_save:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 431
    :cond_18
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->photoViewContainer:Lcom/lxj/xpopup/widget/PhotoViewContainer;

    iget-object p2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->argbEvaluator:Landroid/animation/ArgbEvaluator;

    const v0, 0x3f4ccccd    # 0.8f

    mul-float p3, p3, v0

    iget v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->bgColor:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p2, p3, v0, v1}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/lxj/xpopup/widget/PhotoViewContainer;->setBackgroundColor(I)V

    return-void
.end method

.method public onRelease()V
    .registers 1

    .line 423
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->dismiss()V

    return-void
.end method

.method protected save()V
    .registers 5

    .line 458
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "android.permission-group.STORAGE"

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Lcom/lxj/xpopup/util/XPermission;->create(Landroid/content/Context;[Ljava/lang/String;)Lcom/lxj/xpopup/util/XPermission;

    move-result-object v0

    new-instance v1, Lcom/lxj/xpopup/core/ImageViewerPopupView$5;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView$5;-><init>(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V

    .line 459
    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/util/XPermission;->callback(Lcom/lxj/xpopup/util/XPermission$SimpleCallback;)Lcom/lxj/xpopup/util/XPermission;

    move-result-object v0

    .line 468
    invoke-virtual {v0}, Lcom/lxj/xpopup/util/XPermission;->request()V

    return-void
.end method

.method public setImageUrls(Ljava/util/List;)Lcom/lxj/xpopup/core/ImageViewerPopupView;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/lxj/xpopup/core/ImageViewerPopupView;"
        }
    .end annotation

    .line 317
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    return-object p0
.end method

.method public setPlaceholderColor(I)Lcom/lxj/xpopup/core/ImageViewerPopupView;
    .registers 2

    .line 370
    iput p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderColor:I

    return-object p0
.end method

.method public setPlaceholderRadius(I)Lcom/lxj/xpopup/core/ImageViewerPopupView;
    .registers 2

    .line 375
    iput p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderRadius:I

    return-object p0
.end method

.method public setPlaceholderStrokeColor(I)Lcom/lxj/xpopup/core/ImageViewerPopupView;
    .registers 2

    .line 380
    iput p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderStrokeColor:I

    return-object p0
.end method

.method public setSingleSrcView(Landroid/widget/ImageView;Ljava/lang/Object;)Lcom/lxj/xpopup/core/ImageViewerPopupView;
    .registers 4

    .line 391
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    if-nez v0, :cond_b

    .line 392
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    .line 394
    :cond_b
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 395
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p2, 0x0

    .line 396
    invoke-virtual {p0, p1, p2}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setSrcView(Landroid/widget/ImageView;I)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    return-object p0
.end method

.method public setSrcView(Landroid/widget/ImageView;I)Lcom/lxj/xpopup/core/ImageViewerPopupView;
    .registers 9

    .line 401
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->srcView:Landroid/widget/ImageView;

    .line 402
    iput p2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->position:I

    if-eqz p1, :cond_58

    const/4 p2, 0x2

    new-array p2, p2, [I

    .line 405
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->getLocationInWindow([I)V

    .line 406
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpopup/util/XPopupUtils;->isLayoutRtl(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_3f

    .line 407
    invoke-virtual {p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpopup/util/XPopupUtils;->getWindowWidth(Landroid/content/Context;)I

    move-result v0

    aget v1, p2, v1

    sub-int/2addr v0, v1

    invoke-virtual {p1}, Landroid/widget/ImageView;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    neg-int v0, v0

    .line 408
    new-instance v1, Landroid/graphics/Rect;

    aget v3, p2, v2

    invoke-virtual {p1}, Landroid/widget/ImageView;->getWidth()I

    move-result v4

    add-int/2addr v4, v0

    aget p2, p2, v2

    invoke-virtual {p1}, Landroid/widget/ImageView;->getHeight()I

    move-result p1

    add-int/2addr p2, p1

    invoke-direct {v1, v0, v3, v4, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->rect:Landroid/graphics/Rect;

    goto :goto_58

    .line 410
    :cond_3f
    new-instance v0, Landroid/graphics/Rect;

    aget v3, p2, v1

    aget v4, p2, v2

    aget v1, p2, v1

    invoke-virtual {p1}, Landroid/widget/ImageView;->getWidth()I

    move-result v5

    add-int/2addr v1, v5

    aget p2, p2, v2

    invoke-virtual {p1}, Landroid/widget/ImageView;->getHeight()I

    move-result p1

    add-int/2addr p2, p1

    invoke-direct {v0, v3, v4, v1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->rect:Landroid/graphics/Rect;

    :cond_58
    :goto_58
    return-object p0
.end method

.method public setSrcViewUpdateListener(Lcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;)Lcom/lxj/xpopup/core/ImageViewerPopupView;
    .registers 2

    .line 322
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->srcViewUpdateListener:Lcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;

    return-object p0
.end method

.method public setXPopupImageLoader(Lcom/lxj/xpopup/interfaces/XPopupImageLoader;)Lcom/lxj/xpopup/core/ImageViewerPopupView;
    .registers 2

    .line 327
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->imageLoader:Lcom/lxj/xpopup/interfaces/XPopupImageLoader;

    return-object p0
.end method

.method public updateSrcView(Landroid/widget/ImageView;)V
    .registers 3

    .line 417
    iget v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->position:I

    invoke-virtual {p0, p1, v0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->setSrcView(Landroid/widget/ImageView;I)Lcom/lxj/xpopup/core/ImageViewerPopupView;

    .line 418
    invoke-direct {p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->addOrUpdateSnapshot()V

    return-void
.end method

###### Class com.lxj.xpopup.core.ImageViewerPopupView.AnonymousClass1 (com.lxj.xpopup.core.ImageViewerPopupView$1)
.class Lcom/lxj/xpopup/core/ImageViewerPopupView$1;
.super Landroidx/viewpager/widget/ViewPager$SimpleOnPageChangeListener;
.source "ImageViewerPopupView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/core/ImageViewerPopupView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V
    .registers 2

    .line 119
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-direct {p0}, Landroidx/viewpager/widget/ViewPager$SimpleOnPageChangeListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageSelected(I)V
    .registers 4

    .line 122
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iput p1, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->position:I

    .line 123
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-static {v0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->access$000(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V

    .line 125
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->srcViewUpdateListener:Lcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;

    if-eqz v0, :cond_18

    .line 126
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->srcViewUpdateListener:Lcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-interface {v0, v1, p1}, Lcom/lxj/xpopup/interfaces/OnSrcViewUpdateListener;->onSrcViewUpdate(Lcom/lxj/xpopup/core/ImageViewerPopupView;I)V

    :cond_18
    return-void
.end method

###### Class com.lxj.xpopup.core.ImageViewerPopupView.AnonymousClass2 (com.lxj.xpopup.core.ImageViewerPopupView$2)
.class Lcom/lxj/xpopup/core/ImageViewerPopupView$2;
.super Ljava/lang/Object;
.source "ImageViewerPopupView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/ImageViewerPopupView;->doShowAnimation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V
    .registers 2

    .line 191
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 194
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/photoview/PhotoView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    new-instance v1, Landroidx/transition/TransitionSet;

    invoke-direct {v1}, Landroidx/transition/TransitionSet;-><init>()V

    iget-object v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    .line 195
    invoke-static {v2}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->access$300(Lcom/lxj/xpopup/core/ImageViewerPopupView;)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Landroidx/transition/TransitionSet;->setDuration(J)Landroidx/transition/TransitionSet;

    move-result-object v1

    new-instance v2, Landroidx/transition/ChangeBounds;

    invoke-direct {v2}, Landroidx/transition/ChangeBounds;-><init>()V

    .line 196
    invoke-virtual {v1, v2}, Landroidx/transition/TransitionSet;->addTransition(Landroidx/transition/Transition;)Landroidx/transition/TransitionSet;

    move-result-object v1

    new-instance v2, Landroidx/transition/ChangeTransform;

    invoke-direct {v2}, Landroidx/transition/ChangeTransform;-><init>()V

    .line 197
    invoke-virtual {v1, v2}, Landroidx/transition/TransitionSet;->addTransition(Landroidx/transition/Transition;)Landroidx/transition/TransitionSet;

    move-result-object v1

    new-instance v2, Landroidx/transition/ChangeImageTransform;

    invoke-direct {v2}, Landroidx/transition/ChangeImageTransform;-><init>()V

    .line 198
    invoke-virtual {v1, v2}, Landroidx/transition/TransitionSet;->addTransition(Landroidx/transition/Transition;)Landroidx/transition/TransitionSet;

    move-result-object v1

    new-instance v2, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;

    invoke-direct {v2}, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V

    .line 199
    invoke-virtual {v1, v2}, Landroidx/transition/TransitionSet;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroidx/transition/TransitionSet;

    move-result-object v1

    new-instance v2, Lcom/lxj/xpopup/core/ImageViewerPopupView$2$1;

    invoke-direct {v2, p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView$2$1;-><init>(Lcom/lxj/xpopup/core/ImageViewerPopupView$2;)V

    .line 200
    invoke-virtual {v1, v2}, Landroidx/transition/TransitionSet;->addListener(Landroidx/transition/Transition$TransitionListener;)Landroidx/transition/TransitionSet;

    move-result-object v1

    .line 194
    invoke-static {v0, v1}, Landroidx/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroidx/transition/Transition;)V

    .line 210
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setTranslationY(F)V

    .line 211
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setTranslationX(F)V

    .line 212
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 213
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->photoViewContainer:Lcom/lxj/xpopup/widget/PhotoViewContainer;

    invoke-virtual {v1}, Lcom/lxj/xpopup/widget/PhotoViewContainer;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v2, v2, Lcom/lxj/xpopup/core/ImageViewerPopupView;->photoViewContainer:Lcom/lxj/xpopup/widget/PhotoViewContainer;

    invoke-virtual {v2}, Lcom/lxj/xpopup/widget/PhotoViewContainer;->getHeight()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/lxj/xpopup/util/XPopupUtils;->setWidthHeight(Landroid/view/View;II)V

    .line 216
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget v1, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->bgColor:I

    invoke-static {v0, v1}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->access$400(Lcom/lxj/xpopup/core/ImageViewerPopupView;I)V

    .line 217
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->customView:Landroid/view/View;

    if-eqz v0, :cond_a2

    .line 218
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->customView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-static {v1}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->access$300(Lcom/lxj/xpopup/core/ImageViewerPopupView;)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_a2
    return-void
.end method

###### Class com.lxj.xpopup.core.ImageViewerPopupView.AnonymousClass2.AnonymousClass1 (com.lxj.xpopup.core.ImageViewerPopupView$2$1)
.class Lcom/lxj/xpopup/core/ImageViewerPopupView$2$1;
.super Landroidx/transition/TransitionListenerAdapter;
.source "ImageViewerPopupView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$2;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/ImageViewerPopupView$2;)V
    .registers 2

    .line 200
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$2;

    invoke-direct {p0}, Landroidx/transition/TransitionListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onTransitionEnd(Landroidx/transition/Transition;)V
    .registers 4
    .param p1    # Landroidx/transition/Transition;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 203
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$2;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->pager:Lcom/lxj/xpopup/widget/HackyViewPager;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/lxj/xpopup/widget/HackyViewPager;->setVisibility(I)V

    .line 204
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$2;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setVisibility(I)V

    .line 205
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$2;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-static {p1}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->access$000(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V

    .line 206
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$2;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->photoViewContainer:Lcom/lxj/xpopup/widget/PhotoViewContainer;

    iput-boolean v0, p1, Lcom/lxj/xpopup/widget/PhotoViewContainer;->isReleasing:Z

    .line 207
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$2;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-static {p1}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->access$201(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V

    return-void
.end method

###### Class com.lxj.xpopup.core.ImageViewerPopupView.AnonymousClass3 (com.lxj.xpopup.core.ImageViewerPopupView$3)
.class Lcom/lxj/xpopup/core/ImageViewerPopupView$3;
.super Ljava/lang/Object;
.source "ImageViewerPopupView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/ImageViewerPopupView;->animateShadowBg(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

.field final synthetic val$endColor:I

.field final synthetic val$start:I


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/ImageViewerPopupView;II)V
    .registers 4

    .line 227
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iput p2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->val$start:I

    iput p3, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->val$endColor:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 6

    .line 230
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->photoViewContainer:Lcom/lxj/xpopup/widget/PhotoViewContainer;

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->argbEvaluator:Landroid/animation/ArgbEvaluator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    iget v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->val$start:I

    .line 231
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->val$endColor:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 230
    invoke-virtual {v1, p1, v2, v3}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/widget/PhotoViewContainer;->setBackgroundColor(I)V

    return-void
.end method

###### Class com.lxj.xpopup.core.ImageViewerPopupView.AnonymousClass4 (com.lxj.xpopup.core.ImageViewerPopupView$4)
.class Lcom/lxj/xpopup/core/ImageViewerPopupView$4;
.super Ljava/lang/Object;
.source "ImageViewerPopupView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/ImageViewerPopupView;->doDismissAnimation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V
    .registers 2

    .line 257
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 260
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/photoview/PhotoView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    new-instance v1, Landroidx/transition/TransitionSet;

    invoke-direct {v1}, Landroidx/transition/TransitionSet;-><init>()V

    iget-object v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    .line 261
    invoke-static {v2}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->access$300(Lcom/lxj/xpopup/core/ImageViewerPopupView;)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Landroidx/transition/TransitionSet;->setDuration(J)Landroidx/transition/TransitionSet;

    move-result-object v1

    new-instance v2, Landroidx/transition/ChangeBounds;

    invoke-direct {v2}, Landroidx/transition/ChangeBounds;-><init>()V

    .line 262
    invoke-virtual {v1, v2}, Landroidx/transition/TransitionSet;->addTransition(Landroidx/transition/Transition;)Landroidx/transition/TransitionSet;

    move-result-object v1

    new-instance v2, Landroidx/transition/ChangeTransform;

    invoke-direct {v2}, Landroidx/transition/ChangeTransform;-><init>()V

    .line 263
    invoke-virtual {v1, v2}, Landroidx/transition/TransitionSet;->addTransition(Landroidx/transition/Transition;)Landroidx/transition/TransitionSet;

    move-result-object v1

    new-instance v2, Landroidx/transition/ChangeImageTransform;

    invoke-direct {v2}, Landroidx/transition/ChangeImageTransform;-><init>()V

    .line 264
    invoke-virtual {v1, v2}, Landroidx/transition/TransitionSet;->addTransition(Landroidx/transition/Transition;)Landroidx/transition/TransitionSet;

    move-result-object v1

    new-instance v2, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;

    invoke-direct {v2}, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V

    .line 265
    invoke-virtual {v1, v2}, Landroidx/transition/TransitionSet;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroidx/transition/TransitionSet;

    move-result-object v1

    new-instance v2, Lcom/lxj/xpopup/core/ImageViewerPopupView$4$1;

    invoke-direct {v2, p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView$4$1;-><init>(Lcom/lxj/xpopup/core/ImageViewerPopupView$4;)V

    .line 266
    invoke-virtual {v1, v2}, Landroidx/transition/TransitionSet;->addListener(Landroidx/transition/Transition$TransitionListener;)Landroidx/transition/TransitionSet;

    move-result-object v1

    .line 260
    invoke-static {v0, v1}, Landroidx/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroidx/transition/Transition;)V

    .line 280
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setScaleX(F)V

    .line 281
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setScaleY(F)V

    .line 282
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->rect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setTranslationY(F)V

    .line 283
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->rect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setTranslationX(F)V

    .line 284
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->srcView:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 285
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->rect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget-object v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v2, v2, Lcom/lxj/xpopup/core/ImageViewerPopupView;->rect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/lxj/xpopup/util/XPopupUtils;->setWidthHeight(Landroid/view/View;II)V

    .line 288
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->access$400(Lcom/lxj/xpopup/core/ImageViewerPopupView;I)V

    .line 289
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->customView:Landroid/view/View;

    if-eqz v0, :cond_cc

    .line 290
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->customView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-static {v1}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->access$300(Lcom/lxj/xpopup/core/ImageViewerPopupView;)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/lxj/xpopup/core/ImageViewerPopupView$4$2;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView$4$2;-><init>(Lcom/lxj/xpopup/core/ImageViewerPopupView$4;)V

    .line 291
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 298
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_cc
    return-void
.end method

###### Class com.lxj.xpopup.core.ImageViewerPopupView.AnonymousClass4.AnonymousClass1 (com.lxj.xpopup.core.ImageViewerPopupView$4$1)
.class Lcom/lxj/xpopup/core/ImageViewerPopupView$4$1;
.super Landroidx/transition/TransitionListenerAdapter;
.source "ImageViewerPopupView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$4;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/ImageViewerPopupView$4;)V
    .registers 2

    .line 266
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$4;

    invoke-direct {p0}, Landroidx/transition/TransitionListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onTransitionEnd(Landroidx/transition/Transition;)V
    .registers 4
    .param p1    # Landroidx/transition/Transition;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 269
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$4;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-virtual {p1}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->doAfterDismiss()V

    .line 270
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$4;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->pager:Lcom/lxj/xpopup/widget/HackyViewPager;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/lxj/xpopup/widget/HackyViewPager;->setVisibility(I)V

    .line 271
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$4;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setVisibility(I)V

    .line 272
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$4;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->pager:Lcom/lxj/xpopup/widget/HackyViewPager;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v1}, Lcom/lxj/xpopup/widget/HackyViewPager;->setScaleX(F)V

    .line 273
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$4;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->pager:Lcom/lxj/xpopup/widget/HackyViewPager;

    invoke-virtual {p1, v1}, Lcom/lxj/xpopup/widget/HackyViewPager;->setScaleY(F)V

    .line 274
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$4;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    invoke-virtual {p1, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setScaleX(F)V

    .line 275
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$4;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    invoke-virtual {p1, v1}, Lcom/lxj/xpopup/photoview/PhotoView;->setScaleY(F)V

    .line 276
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$4;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderView:Lcom/lxj/xpopup/widget/BlankView;

    invoke-virtual {p1, v0}, Lcom/lxj/xpopup/widget/BlankView;->setVisibility(I)V

    return-void
.end method

###### Class com.lxj.xpopup.core.ImageViewerPopupView.AnonymousClass4.AnonymousClass2 (com.lxj.xpopup.core.ImageViewerPopupView$4$2)
.class Lcom/lxj/xpopup/core/ImageViewerPopupView$4$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ImageViewerPopupView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$4;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/ImageViewerPopupView$4;)V
    .registers 2

    .line 291
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4$2;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$4;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    .line 294
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 295
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4$2;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$4;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->customView:Landroid/view/View;

    if-eqz p1, :cond_15

    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$4$2;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$4;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$4;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->customView:Landroid/view/View;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_15
    return-void
.end method

###### Class com.lxj.xpopup.core.ImageViewerPopupView.AnonymousClass5 (com.lxj.xpopup.core.ImageViewerPopupView$5)
.class Lcom/lxj/xpopup/core/ImageViewerPopupView$5;
.super Ljava/lang/Object;
.source "ImageViewerPopupView.java"

# interfaces
.implements Lcom/lxj/xpopup/util/XPermission$SimpleCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/ImageViewerPopupView;->save()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V
    .registers 2

    .line 459
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$5;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDenied()V
    .registers 4

    .line 466
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$5;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "\u6ca1\u6709\u4fdd\u5b58\u6743\u9650\uff0c\u4fdd\u5b58\u529f\u80fd\u65e0\u6cd5\u4f7f\u7528\uff01"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public onGranted()V
    .registers 6

    .line 462
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$5;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$5;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->imageLoader:Lcom/lxj/xpopup/interfaces/XPopupImageLoader;

    iget-object v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$5;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v2, v2, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    iget-object v3, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$5;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-boolean v3, v3, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isInfinite:Z

    if-eqz v3, :cond_22

    iget-object v3, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$5;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget v3, v3, Lcom/lxj/xpopup/core/ImageViewerPopupView;->position:I

    iget-object v4, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$5;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v4, v4, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    rem-int/2addr v3, v4

    goto :goto_26

    :cond_22
    iget-object v3, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$5;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget v3, v3, Lcom/lxj/xpopup/core/ImageViewerPopupView;->position:I

    :goto_26
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/lxj/xpopup/util/XPopupUtils;->saveBmpToAlbum(Landroid/content/Context;Lcom/lxj/xpopup/interfaces/XPopupImageLoader;Ljava/lang/Object;)V

    return-void
.end method

###### Class com.lxj.xpopup.core.ImageViewerPopupView.PhotoViewAdapter (com.lxj.xpopup.core.ImageViewerPopupView$PhotoViewAdapter)
.class public Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;
.super Landroidx/viewpager/widget/PagerAdapter;
.source "ImageViewerPopupView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/core/ImageViewerPopupView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "PhotoViewAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;


# direct methods
.method public constructor <init>(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V
    .registers 2

    .line 471
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-direct {p0}, Landroidx/viewpager/widget/PagerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .registers 4
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 512
    check-cast p3, Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public getCount()I
    .registers 2

    .line 474
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-boolean v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isInfinite:Z

    if-eqz v0, :cond_a

    const v0, 0x3fffffff    # 1.9999999f

    goto :goto_12

    :cond_a
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_12
    return v0
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .registers 7
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/NonNull;
    .end annotation

    .line 485
    new-instance v0, Lcom/lxj/xpopup/photoview/PhotoView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/lxj/xpopup/photoview/PhotoView;-><init>(Landroid/content/Context;)V

    .line 487
    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->imageLoader:Lcom/lxj/xpopup/interfaces/XPopupImageLoader;

    if-eqz v1, :cond_30

    .line 488
    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v1, v1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->imageLoader:Lcom/lxj/xpopup/interfaces/XPopupImageLoader;

    iget-object v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v2, v2, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    iget-object v3, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-boolean v3, v3, Lcom/lxj/xpopup/core/ImageViewerPopupView;->isInfinite:Z

    if-eqz v3, :cond_28

    iget-object v3, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v3, v3, Lcom/lxj/xpopup/core/ImageViewerPopupView;->urls:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    rem-int v3, p2, v3

    goto :goto_29

    :cond_28
    move v3, p2

    :goto_29
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, p2, v2, v0}, Lcom/lxj/xpopup/interfaces/XPopupImageLoader;->loadImage(ILjava/lang/Object;Landroid/widget/ImageView;)V

    .line 490
    :cond_30
    new-instance p2, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter$1;

    invoke-direct {p2, p0, v0}, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter$1;-><init>(Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;Lcom/lxj/xpopup/photoview/PhotoView;)V

    invoke-virtual {v0, p2}, Lcom/lxj/xpopup/photoview/PhotoView;->setOnMatrixChangeListener(Lcom/lxj/xpopup/photoview/OnMatrixChangedListener;)V

    .line 500
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 501
    new-instance p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter$2;

    invoke-direct {p1, p0}, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter$2;-><init>(Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;)V

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .registers 3
    .param p1    # Landroid/view/View;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    if-ne p2, p1, :cond_4

    const/4 p1, 0x1

    goto :goto_5

    :cond_4
    const/4 p1, 0x0

    :goto_5
    return p1
.end method

###### Class com.lxj.xpopup.core.ImageViewerPopupView.PhotoViewAdapter.AnonymousClass1 (com.lxj.xpopup.core.ImageViewerPopupView$PhotoViewAdapter$1)
.class Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter$1;
.super Ljava/lang/Object;
.source "ImageViewerPopupView.java"

# interfaces
.implements Lcom/lxj/xpopup/photoview/OnMatrixChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;

.field final synthetic val$photoView:Lcom/lxj/xpopup/photoview/PhotoView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;Lcom/lxj/xpopup/photoview/PhotoView;)V
    .registers 3

    .line 490
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;

    iput-object p2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter$1;->val$photoView:Lcom/lxj/xpopup/photoview/PhotoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMatrixChanged(Landroid/graphics/RectF;)V
    .registers 3

    .line 493
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    if-eqz p1, :cond_1b

    .line 494
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    .line 495
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter$1;->val$photoView:Lcom/lxj/xpopup/photoview/PhotoView;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoView;->getSuppMatrix(Landroid/graphics/Matrix;)V

    .line 496
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

    invoke-virtual {v0, p1}, Lcom/lxj/xpopup/photoview/PhotoView;->setSuppMatrix(Landroid/graphics/Matrix;)Z

    :cond_1b
    return-void
.end method

###### Class com.lxj.xpopup.core.ImageViewerPopupView.PhotoViewAdapter.AnonymousClass2 (com.lxj.xpopup.core.ImageViewerPopupView$PhotoViewAdapter$2)
.class Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter$2;
.super Ljava/lang/Object;
.source "ImageViewerPopupView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;)V
    .registers 2

    .line 501
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter$2;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 504
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter$2;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;

    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$PhotoViewAdapter;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

    invoke-virtual {p1}, Lcom/lxj/xpopup/core/ImageViewerPopupView;->dismiss()V

    return-void
.end method
