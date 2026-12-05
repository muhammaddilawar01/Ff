###### Class com.lxj.xpopup.photoview.PhotoViewAttacher (com.lxj.xpopup.photoview.PhotoViewAttacher)
.class public Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
.super Ljava/lang/Object;
.source "PhotoViewAttacher.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;,
        Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;
    }
.end annotation


# static fields
.field private static DEFAULT_MAX_SCALE:F = 4.0f

.field private static DEFAULT_MID_SCALE:F = 2.5f

.field private static DEFAULT_MIN_SCALE:F = 1.0f

.field private static DEFAULT_ZOOM_DURATION:I = 0xc8

.field private static final HORIZONTAL_EDGE_BOTH:I = 0x2

.field private static final HORIZONTAL_EDGE_LEFT:I = 0x0

.field private static final HORIZONTAL_EDGE_NONE:I = -0x1

.field private static final HORIZONTAL_EDGE_RIGHT:I = 0x1

.field private static SINGLE_TOUCH:I = 0x1

.field private static final VERTICAL_EDGE_BOTH:I = 0x2

.field private static final VERTICAL_EDGE_BOTTOM:I = 0x1

.field private static final VERTICAL_EDGE_NONE:I = -0x1

.field private static final VERTICAL_EDGE_TOP:I


# instance fields
.field public isBottomEnd:Z

.field public isHorizontal:Z

.field public isLeftEnd:Z

.field private isLongImage:Z

.field public isRightEnd:Z

.field public isTopEnd:Z

.field public isVertical:Z

.field private mAllowParentInterceptOnEdge:Z

.field private final mBaseMatrix:Landroid/graphics/Matrix;

.field private mBaseRotation:F

.field private mBlockParentIntercept:Z

.field private mCurrentFlingRunnable:Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;

.field private final mDisplayRect:Landroid/graphics/RectF;

.field private final mDrawMatrix:Landroid/graphics/Matrix;

.field private mGestureDetector:Landroid/view/GestureDetector;

.field private mHorizontalScrollEdge:I

.field private mImageView:Landroid/widget/ImageView;

.field private mInterpolator:Landroid/view/animation/Interpolator;

.field private mLongClickListener:Landroid/view/View$OnLongClickListener;

.field private mMatrixChangeListener:Lcom/lxj/xpopup/photoview/OnMatrixChangedListener;

.field private final mMatrixValues:[F

.field private mMaxScale:F

.field private mMidScale:F

.field private mMinScale:F

.field private mOnClickListener:Landroid/view/View$OnClickListener;

.field private mOnViewDragListener:Lcom/lxj/xpopup/photoview/OnViewDragListener;

.field private mOutsidePhotoTapListener:Lcom/lxj/xpopup/photoview/OnOutsidePhotoTapListener;

.field private mPhotoTapListener:Lcom/lxj/xpopup/photoview/OnPhotoTapListener;

.field private mScaleChangeListener:Lcom/lxj/xpopup/photoview/OnScaleChangedListener;

.field private mScaleDragDetector:Lcom/lxj/xpopup/photoview/CustomGestureDetector;

.field private mScaleType:Landroid/widget/ImageView$ScaleType;

.field private mSingleFlingListener:Lcom/lxj/xpopup/photoview/OnSingleFlingListener;

.field private final mSuppMatrix:Landroid/graphics/Matrix;

.field private mVerticalScrollEdge:I

.field private mViewTapListener:Lcom/lxj/xpopup/photoview/OnViewTapListener;

.field private mZoomDuration:I

.field private mZoomEnabled:Z

.field private onGestureListener:Lcom/lxj/xpopup/photoview/OnGestureListener;

.field x:F

.field y:F


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/widget/ImageView;)V
    .registers 5

    .line 171
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    iput-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mInterpolator:Landroid/view/animation/Interpolator;

    .line 59
    sget v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->DEFAULT_ZOOM_DURATION:I

    iput v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mZoomDuration:I

    .line 60
    sget v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->DEFAULT_MIN_SCALE:F

    iput v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMinScale:F

    .line 61
    sget v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->DEFAULT_MID_SCALE:F

    iput v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMidScale:F

    .line 62
    sget v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->DEFAULT_MAX_SCALE:F

    iput v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMaxScale:F

    const/4 v0, 0x1

    .line 64
    iput-boolean v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mAllowParentInterceptOnEdge:Z

    const/4 v1, 0x0

    .line 65
    iput-boolean v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBlockParentIntercept:Z

    .line 74
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    iput-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    .line 75
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    iput-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mDrawMatrix:Landroid/graphics/Matrix;

    .line 76
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    iput-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    .line 77
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mDisplayRect:Landroid/graphics/RectF;

    const/16 v2, 0x9

    new-array v2, v2, [F

    .line 78
    iput-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMatrixValues:[F

    const/4 v2, 0x2

    .line 92
    iput v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mHorizontalScrollEdge:I

    .line 93
    iput v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mVerticalScrollEdge:I

    .line 95
    iput-boolean v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isRightEnd:Z

    .line 97
    iput-boolean v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mZoomEnabled:Z

    .line 98
    iput-boolean v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isLongImage:Z

    .line 99
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    iput-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;

    .line 100
    new-instance v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;

    invoke-direct {v0, p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;-><init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)V

    iput-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->onGestureListener:Lcom/lxj/xpopup/photoview/OnGestureListener;

    .line 172
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    .line 173
    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 174
    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 175
    invoke-virtual {p1}, Landroid/widget/ImageView;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_67

    return-void

    :cond_67
    const/4 v0, 0x0

    .line 178
    iput v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseRotation:F

    .line 180
    new-instance v0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->onGestureListener:Lcom/lxj/xpopup/photoview/OnGestureListener;

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/photoview/CustomGestureDetector;-><init>(Landroid/content/Context;Lcom/lxj/xpopup/photoview/OnGestureListener;)V

    iput-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/lxj/xpopup/photoview/CustomGestureDetector;

    .line 181
    new-instance v0, Landroid/view/GestureDetector;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    new-instance v1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$2;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$2;-><init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mGestureDetector:Landroid/view/GestureDetector;

    .line 206
    new-instance p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;

    invoke-direct {p1, p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;-><init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)V

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/CustomGestureDetector;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/lxj/xpopup/photoview/CustomGestureDetector;

    return-object p0
.end method

.method static synthetic access$100(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnViewDragListener;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mOnViewDragListener:Lcom/lxj/xpopup/photoview/OnViewDragListener;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mCurrentFlingRunnable:Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;)Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;
    .registers 2

    .line 40
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mCurrentFlingRunnable:Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;Landroid/widget/ImageView;)I
    .registers 2

    .line 40
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getImageViewWidth(Landroid/widget/ImageView;)I

    move-result p0

    return p0
.end method

.method static synthetic access$1200(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;Landroid/widget/ImageView;)I
    .registers 2

    .line 40
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getImageViewHeight(Landroid/widget/ImageView;)I

    move-result p0

    return p0
.end method

.method static synthetic access$1300(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)F
    .registers 1

    .line 40
    iget p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMaxScale:F

    return p0
.end method

.method static synthetic access$1400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnScaleChangedListener;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleChangeListener:Lcom/lxj/xpopup/photoview/OnScaleChangedListener;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/view/View$OnLongClickListener;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mLongClickListener:Landroid/view/View$OnLongClickListener;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnSingleFlingListener;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSingleFlingListener:Lcom/lxj/xpopup/photoview/OnSingleFlingListener;

    return-object p0
.end method

.method static synthetic access$1700()F
    .registers 1

    .line 40
    sget v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->DEFAULT_MIN_SCALE:F

    return v0
.end method

.method static synthetic access$1800()I
    .registers 1

    .line 40
    sget v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->SINGLE_TOUCH:I

    return v0
.end method

.method static synthetic access$1900(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/view/View$OnClickListener;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mOnClickListener:Landroid/view/View$OnClickListener;

    return-object p0
.end method

.method static synthetic access$200(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/graphics/Matrix;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnViewTapListener;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mViewTapListener:Lcom/lxj/xpopup/photoview/OnViewTapListener;

    return-object p0
.end method

.method static synthetic access$2100(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnPhotoTapListener;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mPhotoTapListener:Lcom/lxj/xpopup/photoview/OnPhotoTapListener;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnOutsidePhotoTapListener;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mOutsidePhotoTapListener:Lcom/lxj/xpopup/photoview/OnOutsidePhotoTapListener;

    return-object p0
.end method

.method static synthetic access$2300(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnGestureListener;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->onGestureListener:Lcom/lxj/xpopup/photoview/OnGestureListener;

    return-object p0
.end method

.method static synthetic access$2400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I
    .registers 1

    .line 40
    iget p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mZoomDuration:I

    return p0
.end method

.method static synthetic access$2500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/view/animation/Interpolator;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mInterpolator:Landroid/view/animation/Interpolator;

    return-object p0
.end method

.method static synthetic access$300(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)V
    .registers 1

    .line 40
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->checkAndDisplayMatrix()V

    return-void
.end method

.method static synthetic access$400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I
    .registers 1

    .line 40
    iget p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mVerticalScrollEdge:I

    return p0
.end method

.method static synthetic access$500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I
    .registers 1

    .line 40
    iget p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mHorizontalScrollEdge:I

    return p0
.end method

.method static synthetic access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$700(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Z
    .registers 1

    .line 40
    iget-boolean p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mAllowParentInterceptOnEdge:Z

    return p0
.end method

.method static synthetic access$800(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Z
    .registers 1

    .line 40
    iget-boolean p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBlockParentIntercept:Z

    return p0
.end method

.method static synthetic access$900(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Z
    .registers 1

    .line 40
    iget-boolean p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isLongImage:Z

    return p0
.end method

.method private cancelFling()V
    .registers 2

    .line 754
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mCurrentFlingRunnable:Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;

    if-eqz v0, :cond_a

    .line 755
    invoke-virtual {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->cancelFling()V

    const/4 v0, 0x0

    .line 756
    iput-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mCurrentFlingRunnable:Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;

    :cond_a
    return-void
.end method

.method private checkAndDisplayMatrix()V
    .registers 2

    .line 596
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->checkMatrixBounds()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 597
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDrawMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setImageViewMatrix(Landroid/graphics/Matrix;)V

    :cond_d
    return-void
.end method

.method private checkMatrixBounds()Z
    .registers 14

    .line 686
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDrawMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDisplayRect(Landroid/graphics/Matrix;)Landroid/graphics/RectF;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 690
    :cond_c
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v3

    .line 692
    iget-object v4, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-direct {p0, v4}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getImageViewHeight(Landroid/widget/ImageView;)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    const/4 v6, -0x1

    const/4 v7, 0x3

    const/4 v8, 0x1

    const/4 v9, 0x2

    const/4 v10, 0x0

    cmpg-float v11, v2, v4

    if-gtz v11, :cond_4a

    .line 693
    iget v11, v0, Landroid/graphics/RectF;->top:F

    cmpl-float v11, v11, v10

    if-ltz v11, :cond_4a

    .line 694
    sget-object v11, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$4;->$SwitchMap$android$widget$ImageView$ScaleType:[I

    iget-object v12, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v12}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result v12

    aget v11, v11, v12

    if-eq v11, v9, :cond_44

    if-eq v11, v7, :cond_3f

    sub-float/2addr v4, v2

    div-float/2addr v4, v5

    .line 702
    iget v2, v0, Landroid/graphics/RectF;->top:F

    goto :goto_42

    :cond_3f
    sub-float/2addr v4, v2

    .line 699
    iget v2, v0, Landroid/graphics/RectF;->top:F

    :goto_42
    sub-float/2addr v4, v2

    goto :goto_47

    .line 696
    :cond_44
    iget v2, v0, Landroid/graphics/RectF;->top:F

    neg-float v4, v2

    .line 705
    :goto_47
    iput v9, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mVerticalScrollEdge:I

    goto :goto_65

    .line 706
    :cond_4a
    iget v2, v0, Landroid/graphics/RectF;->top:F

    cmpl-float v2, v2, v10

    if-ltz v2, :cond_56

    .line 707
    iput v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mVerticalScrollEdge:I

    .line 708
    iget v2, v0, Landroid/graphics/RectF;->top:F

    neg-float v4, v2

    goto :goto_65

    .line 709
    :cond_56
    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    cmpg-float v2, v2, v4

    if-gtz v2, :cond_62

    .line 710
    iput v8, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mVerticalScrollEdge:I

    .line 711
    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v4, v2

    goto :goto_65

    .line 713
    :cond_62
    iput v6, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mVerticalScrollEdge:I

    const/4 v4, 0x0

    .line 715
    :goto_65
    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-direct {p0, v2}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getImageViewWidth(Landroid/widget/ImageView;)I

    move-result v2

    int-to-float v2, v2

    cmpg-float v11, v3, v2

    if-gtz v11, :cond_96

    .line 718
    iget v11, v0, Landroid/graphics/RectF;->left:F

    cmpl-float v11, v11, v10

    if-ltz v11, :cond_96

    .line 719
    sget-object v1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$4;->$SwitchMap$android$widget$ImageView$ScaleType:[I

    iget-object v6, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result v6

    aget v1, v1, v6

    if-eq v1, v9, :cond_8f

    if-eq v1, v7, :cond_89

    sub-float/2addr v2, v3

    div-float/2addr v2, v5

    .line 727
    iget v0, v0, Landroid/graphics/RectF;->left:F

    goto :goto_8c

    :cond_89
    sub-float/2addr v2, v3

    .line 724
    iget v0, v0, Landroid/graphics/RectF;->left:F

    :goto_8c
    sub-float/2addr v2, v0

    move v10, v2

    goto :goto_93

    .line 721
    :cond_8f
    iget v0, v0, Landroid/graphics/RectF;->left:F

    neg-float v0, v0

    move v10, v0

    .line 730
    :goto_93
    iput v9, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mHorizontalScrollEdge:I

    goto :goto_b1

    .line 731
    :cond_96
    iget v3, v0, Landroid/graphics/RectF;->left:F

    cmpl-float v3, v3, v10

    if-ltz v3, :cond_a2

    .line 732
    iput v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mHorizontalScrollEdge:I

    .line 733
    iget v0, v0, Landroid/graphics/RectF;->left:F

    neg-float v10, v0

    goto :goto_b1

    .line 734
    :cond_a2
    iget v1, v0, Landroid/graphics/RectF;->right:F

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_af

    .line 735
    iget v0, v0, Landroid/graphics/RectF;->right:F

    sub-float v10, v2, v0

    .line 736
    iput v8, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mHorizontalScrollEdge:I

    goto :goto_b1

    .line 738
    :cond_af
    iput v6, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mHorizontalScrollEdge:I

    .line 741
    :goto_b1
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v10, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return v8
.end method

.method private getDisplayRect(Landroid/graphics/Matrix;)Landroid/graphics/RectF;
    .registers 6

    .line 608
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_20

    .line 610
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mDisplayRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    int-to-float v2, v2

    .line 611
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    int-to-float v0, v0

    const/4 v3, 0x0

    .line 610
    invoke-virtual {v1, v3, v3, v2, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 612
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mDisplayRect:Landroid/graphics/RectF;

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 613
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mDisplayRect:Landroid/graphics/RectF;

    return-object p1

    :cond_20
    const/4 p1, 0x0

    return-object p1
.end method

.method private getDrawMatrix()Landroid/graphics/Matrix;
    .registers 3

    .line 546
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mDrawMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 547
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mDrawMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    .line 548
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mDrawMatrix:Landroid/graphics/Matrix;

    return-object v0
.end method

.method private getImageViewHeight(Landroid/widget/ImageView;)I
    .registers 4

    .line 750
    invoke-virtual {p1}, Landroid/widget/ImageView;->getHeight()I

    move-result v0

    invoke-virtual {p1}, Landroid/widget/ImageView;->getPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p1}, Landroid/widget/ImageView;->getPaddingBottom()I

    move-result p1

    sub-int/2addr v0, p1

    return v0
.end method

.method private getImageViewWidth(Landroid/widget/ImageView;)I
    .registers 4

    .line 746
    invoke-virtual {p1}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/widget/ImageView;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p1}, Landroid/widget/ImageView;->getPaddingRight()I

    move-result p1

    sub-int/2addr v0, p1

    return v0
.end method

.method private resetMatrix()V
    .registers 2

    .line 575
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 576
    iget v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseRotation:F

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setRotationBy(F)V

    .line 577
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDrawMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setImageViewMatrix(Landroid/graphics/Matrix;)V

    .line 578
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->checkMatrixBounds()Z

    return-void
.end method

.method private setImageViewMatrix(Landroid/graphics/Matrix;)V
    .registers 3

    .line 582
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 584
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMatrixChangeListener:Lcom/lxj/xpopup/photoview/OnMatrixChangedListener;

    if-eqz v0, :cond_14

    .line 585
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDisplayRect(Landroid/graphics/Matrix;)Landroid/graphics/RectF;

    move-result-object p1

    if-eqz p1, :cond_14

    .line 587
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMatrixChangeListener:Lcom/lxj/xpopup/photoview/OnMatrixChangedListener;

    invoke-interface {v0, p1}, Lcom/lxj/xpopup/photoview/OnMatrixChangedListener;->onMatrixChanged(Landroid/graphics/RectF;)V

    :cond_14
    return-void
.end method

.method private updateBaseMatrix(Landroid/graphics/drawable/Drawable;)V
    .registers 12

    if-nez p1, :cond_3

    return-void

    .line 627
    :cond_3
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-direct {p0, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getImageViewWidth(Landroid/widget/ImageView;)I

    move-result v0

    int-to-float v0, v0

    .line 628
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-direct {p0, v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getImageViewHeight(Landroid/widget/ImageView;)I

    move-result v1

    int-to-float v1, v1

    .line 629
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    .line 630
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p1

    .line 631
    iget-object v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v3}, Landroid/graphics/Matrix;->reset()V

    int-to-float v2, v2

    div-float v3, v0, v2

    int-to-float p1, p1

    div-float v4, v1, p1

    .line 634
    iget-object v5, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;

    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    const/high16 v7, 0x40000000    # 2.0f

    if-ne v5, v6, :cond_37

    .line 635
    iget-object v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    sub-float/2addr v0, v2

    div-float/2addr v0, v7

    sub-float/2addr v1, p1

    div-float/2addr v1, v7

    invoke-virtual {v3, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto/16 :goto_e5

    .line 638
    :cond_37
    iget-object v5, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;

    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    if-ne v5, v6, :cond_55

    .line 639
    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 640
    iget-object v4, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v4, v3, v3}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 641
    iget-object v4, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    mul-float v2, v2, v3

    sub-float/2addr v0, v2

    div-float/2addr v0, v7

    mul-float p1, p1, v3

    sub-float/2addr v1, p1

    div-float/2addr v1, v7

    invoke-virtual {v4, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto/16 :goto_e5

    .line 644
    :cond_55
    iget-object v5, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;

    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    const/high16 v8, 0x3f800000    # 1.0f

    if-ne v5, v6, :cond_79

    .line 645
    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v8, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 646
    iget-object v4, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v4, v3, v3}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 647
    iget-object v4, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    mul-float v2, v2, v3

    sub-float/2addr v0, v2

    div-float/2addr v0, v7

    mul-float p1, p1, v3

    sub-float/2addr v1, p1

    div-float/2addr v1, v7

    invoke-virtual {v4, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto/16 :goto_e5

    .line 651
    :cond_79
    new-instance v4, Landroid/graphics/RectF;

    const/4 v5, 0x0

    invoke-direct {v4, v5, v5, v2, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 652
    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6, v5, v5, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 653
    iget v7, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseRotation:F

    float-to-int v7, v7

    rem-int/lit16 v7, v7, 0xb4

    if-eqz v7, :cond_90

    .line 654
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4, v5, v5, p1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 656
    :cond_90
    sget-object v7, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$4;->$SwitchMap$android$widget$ImageView$ScaleType:[I

    iget-object v9, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v9}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result v9

    aget v7, v7, v9

    const/4 v9, 0x1

    if-eq v7, v9, :cond_bf

    const/4 p1, 0x2

    if-eq v7, p1, :cond_b7

    const/4 p1, 0x3

    if-eq v7, p1, :cond_af

    const/4 p1, 0x4

    if-eq v7, p1, :cond_a7

    goto :goto_e5

    .line 676
    :cond_a7
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {p1, v4, v6, v0}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    goto :goto_e5

    .line 673
    :cond_af
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->END:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {p1, v4, v6, v0}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    goto :goto_e5

    .line 670
    :cond_b7
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->START:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {p1, v4, v6, v0}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    goto :goto_e5

    :cond_bf
    cmpl-float v7, p1, v1

    if-lez v7, :cond_de

    mul-float v7, p1, v8

    div-float/2addr v7, v2

    mul-float v1, v1, v8

    div-float/2addr v1, v0

    cmpl-float v1, v7, v1

    if-lez v1, :cond_de

    .line 663
    iput-boolean v9, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isLongImage:Z

    .line 664
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    new-instance v2, Landroid/graphics/RectF;

    mul-float p1, p1, v3

    invoke-direct {v2, v5, v5, v0, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object p1, Landroid/graphics/Matrix$ScaleToFit;->START:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v1, v4, v2, p1}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    goto :goto_e5

    .line 666
    :cond_de
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->CENTER:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {p1, v4, v6, v0}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 682
    :goto_e5
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->resetMatrix()V

    return-void
.end method


# virtual methods
.method public getDisplayMatrix(Landroid/graphics/Matrix;)V
    .registers 3

    .line 535
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDrawMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    return-void
.end method

.method public getDisplayRect()Landroid/graphics/RectF;
    .registers 2

    .line 282
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->checkMatrixBounds()Z

    .line 283
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDrawMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDisplayRect(Landroid/graphics/Matrix;)Landroid/graphics/RectF;

    move-result-object v0

    return-object v0
.end method

.method public getImageMatrix()Landroid/graphics/Matrix;
    .registers 2

    .line 552
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mDrawMatrix:Landroid/graphics/Matrix;

    return-object v0
.end method

.method public getMaximumScale()F
    .registers 2

    .line 324
    iget v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMaxScale:F

    return v0
.end method

.method public getMediumScale()F
    .registers 2

    .line 320
    iget v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMidScale:F

    return v0
.end method

.method public getMinimumScale()F
    .registers 2

    .line 316
    iget v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMinScale:F

    return v0
.end method

.method public getScale()F
    .registers 7

    .line 328
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getValue(Landroid/graphics/Matrix;I)F

    move-result v0

    float-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float v0, v0

    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    const/4 v4, 0x3

    .line 329
    invoke-virtual {p0, v1, v4}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getValue(Landroid/graphics/Matrix;I)F

    move-result v1

    float-to-double v4, v1

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float v1, v1

    add-float/2addr v0, v1

    float-to-double v0, v0

    .line 328
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method

.method public getScaleType()Landroid/widget/ImageView$ScaleType;
    .registers 2

    .line 333
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;

    return-object v0
.end method

.method public getSuppMatrix(Landroid/graphics/Matrix;)V
    .registers 3

    .line 542
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    return-void
.end method

.method public getValue(Landroid/graphics/Matrix;I)F
    .registers 4

    .line 567
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMatrixValues:[F

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->getValues([F)V

    .line 568
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMatrixValues:[F

    aget p1, p1, p2

    return p1
.end method

.method public isZoomEnabled()Z
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 278
    iget-boolean v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mZoomEnabled:Z

    return v0
.end method

.method public isZoomable()Z
    .registers 2

    .line 511
    iget-boolean v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mZoomEnabled:Z

    return v0
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 10

    if-ne p2, p6, :cond_8

    if-ne p3, p7, :cond_8

    if-ne p4, p8, :cond_8

    if-eq p5, p9, :cond_11

    .line 341
    :cond_8
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->updateBaseMatrix(Landroid/graphics/drawable/Drawable;)V

    :cond_11
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 13

    .line 350
    iget-boolean v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mZoomEnabled:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_12c

    move-object v0, p1

    check-cast v0, Landroid/widget/ImageView;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/Util;->hasDrawable(Landroid/widget/ImageView;)Z

    move-result v0

    if-eqz v0, :cond_12c

    .line 351
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_d0

    if-eq v0, v2, :cond_7b

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1f

    const/4 v3, 0x3

    if-eq v0, v3, :cond_7b

    goto/16 :goto_e8

    .line 388
    :cond_1f
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->x:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 389
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->y:F

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 390
    iget-boolean v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isLongImage:Z

    const/high16 v4, 0x40000000    # 2.0f

    if-eqz v3, :cond_51

    cmpl-float v3, v0, p1

    if-lez v3, :cond_41

    const/4 v3, 0x1

    goto :goto_42

    :cond_41
    const/4 v3, 0x0

    .line 391
    :goto_42
    iput-boolean v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isVertical:Z

    mul-float v0, v0, v4

    cmpl-float p1, p1, v0

    if-lez p1, :cond_4c

    const/4 p1, 0x1

    goto :goto_4d

    :cond_4c
    const/4 p1, 0x0

    .line 392
    :goto_4d
    iput-boolean p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isHorizontal:Z

    goto/16 :goto_e8

    .line 394
    :cond_51
    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v3

    float-to-double v5, v3

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    cmpl-double v3, v5, v7

    if-eqz v3, :cond_62

    cmpl-float v3, v0, p1

    if-lez v3, :cond_62

    const/4 v3, 0x1

    goto :goto_63

    :cond_62
    const/4 v3, 0x0

    :goto_63
    iput-boolean v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isVertical:Z

    .line 395
    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v3

    float-to-double v5, v3

    cmpl-double v3, v5, v7

    if-eqz v3, :cond_76

    mul-float v0, v0, v4

    cmpl-float p1, p1, v0

    if-lez p1, :cond_76

    const/4 p1, 0x1

    goto :goto_77

    :cond_76
    const/4 p1, 0x0

    :goto_77
    iput-boolean p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isHorizontal:Z

    goto/16 :goto_e8

    .line 368
    :cond_7b
    iput-boolean v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isTopEnd:Z

    .line 371
    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v0

    iget v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMinScale:F

    cmpg-float v0, v0, v3

    if-gez v0, :cond_a7

    .line 372
    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDisplayRect()Landroid/graphics/RectF;

    move-result-object v0

    if-eqz v0, :cond_e8

    .line 374
    new-instance v9, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;

    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v5

    iget v6, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMinScale:F

    .line 375
    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    move-object v3, v9

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;-><init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;FFFF)V

    .line 374
    invoke-virtual {p1, v9}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :goto_a5
    const/4 p1, 0x1

    goto :goto_e9

    .line 378
    :cond_a7
    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v0

    iget v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMaxScale:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_e8

    .line 379
    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDisplayRect()Landroid/graphics/RectF;

    move-result-object v0

    if-eqz v0, :cond_e8

    .line 381
    new-instance v9, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;

    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v5

    iget v6, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMaxScale:F

    .line 382
    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    move-object v3, v9

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;-><init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;FFFF)V

    .line 381
    invoke-virtual {p1, v9}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_a5

    .line 353
    :cond_d0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->x:F

    .line 354
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->y:F

    .line 355
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    .line 360
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->cancelFling()V

    if-eqz p1, :cond_e8

    .line 362
    invoke-interface {p1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_e8
    :goto_e8
    const/4 p1, 0x0

    .line 400
    :goto_e9
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/lxj/xpopup/photoview/CustomGestureDetector;

    if-eqz v0, :cond_120

    .line 401
    invoke-virtual {v0}, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->isScaling()Z

    move-result p1

    .line 402
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/lxj/xpopup/photoview/CustomGestureDetector;

    invoke-virtual {v0}, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->isDragging()Z

    move-result v0

    .line 403
    iget-object v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/lxj/xpopup/photoview/CustomGestureDetector;

    invoke-virtual {v3, p2}, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v3

    if-nez p1, :cond_109

    .line 404
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/lxj/xpopup/photoview/CustomGestureDetector;

    invoke-virtual {p1}, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->isScaling()Z

    move-result p1

    if-nez p1, :cond_109

    const/4 p1, 0x1

    goto :goto_10a

    :cond_109
    const/4 p1, 0x0

    :goto_10a
    if-nez v0, :cond_116

    .line 405
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/lxj/xpopup/photoview/CustomGestureDetector;

    invoke-virtual {v0}, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->isDragging()Z

    move-result v0

    if-nez v0, :cond_116

    const/4 v0, 0x1

    goto :goto_117

    :cond_116
    const/4 v0, 0x0

    :goto_117
    if-eqz p1, :cond_11c

    if-eqz v0, :cond_11c

    const/4 v1, 0x1

    .line 406
    :cond_11c
    iput-boolean v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBlockParentIntercept:Z

    move v1, v3

    goto :goto_121

    :cond_120
    move v1, p1

    .line 409
    :goto_121
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mGestureDetector:Landroid/view/GestureDetector;

    if-eqz p1, :cond_12c

    invoke-virtual {p1, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_12c

    const/4 v1, 0x1

    :cond_12c
    return v1
.end method

.method public setAllowParentInterceptOnEdge(Z)V
    .registers 2

    .line 418
    iput-boolean p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mAllowParentInterceptOnEdge:Z

    return-void
.end method

.method public setBaseRotation(F)V
    .registers 3

    const/high16 v0, 0x43b40000    # 360.0f

    rem-float/2addr p1, v0

    .line 299
    iput p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseRotation:F

    .line 300
    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->update()V

    .line 301
    iget p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseRotation:F

    invoke-virtual {p0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setRotationBy(F)V

    .line 302
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->checkAndDisplayMatrix()V

    return-void
.end method

.method public setDisplayMatrix(Landroid/graphics/Matrix;)Z
    .registers 3

    if-eqz p1, :cond_16

    .line 290
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_c

    const/4 p1, 0x0

    return p1

    .line 293
    :cond_c
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 294
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->checkAndDisplayMatrix()V

    const/4 p1, 0x1

    return p1

    .line 288
    :cond_16
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Matrix cannot be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setMaximumScale(F)V
    .registers 4

    .line 432
    iget v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMinScale:F

    iget v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMidScale:F

    invoke-static {v0, v1, p1}, Lcom/lxj/xpopup/photoview/Util;->checkZoomLevels(FFF)V

    .line 433
    iput p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMaxScale:F

    return-void
.end method

.method public setMediumScale(F)V
    .registers 4

    .line 427
    iget v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMinScale:F

    iget v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMaxScale:F

    invoke-static {v0, p1, v1}, Lcom/lxj/xpopup/photoview/Util;->checkZoomLevels(FFF)V

    .line 428
    iput p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMidScale:F

    return-void
.end method

.method public setMinimumScale(F)V
    .registers 4

    .line 422
    iget v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMidScale:F

    iget v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMaxScale:F

    invoke-static {p1, v0, v1}, Lcom/lxj/xpopup/photoview/Util;->checkZoomLevels(FFF)V

    .line 423
    iput p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMinScale:F

    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .registers 2

    .line 448
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mOnClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V
    .registers 3

    .line 265
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mGestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V

    return-void
.end method

.method public setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    .registers 2

    .line 444
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mLongClickListener:Landroid/view/View$OnLongClickListener;

    return-void
.end method

.method public setOnMatrixChangeListener(Lcom/lxj/xpopup/photoview/OnMatrixChangedListener;)V
    .registers 2

    .line 452
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMatrixChangeListener:Lcom/lxj/xpopup/photoview/OnMatrixChangedListener;

    return-void
.end method

.method public setOnOutsidePhotoTapListener(Lcom/lxj/xpopup/photoview/OnOutsidePhotoTapListener;)V
    .registers 2

    .line 460
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mOutsidePhotoTapListener:Lcom/lxj/xpopup/photoview/OnOutsidePhotoTapListener;

    return-void
.end method

.method public setOnPhotoTapListener(Lcom/lxj/xpopup/photoview/OnPhotoTapListener;)V
    .registers 2

    .line 456
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mPhotoTapListener:Lcom/lxj/xpopup/photoview/OnPhotoTapListener;

    return-void
.end method

.method public setOnScaleChangeListener(Lcom/lxj/xpopup/photoview/OnScaleChangedListener;)V
    .registers 2

    .line 269
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleChangeListener:Lcom/lxj/xpopup/photoview/OnScaleChangedListener;

    return-void
.end method

.method public setOnSingleFlingListener(Lcom/lxj/xpopup/photoview/OnSingleFlingListener;)V
    .registers 2

    .line 273
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSingleFlingListener:Lcom/lxj/xpopup/photoview/OnSingleFlingListener;

    return-void
.end method

.method public setOnViewDragListener(Lcom/lxj/xpopup/photoview/OnViewDragListener;)V
    .registers 2

    .line 468
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mOnViewDragListener:Lcom/lxj/xpopup/photoview/OnViewDragListener;

    return-void
.end method

.method public setOnViewTapListener(Lcom/lxj/xpopup/photoview/OnViewTapListener;)V
    .registers 2

    .line 464
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mViewTapListener:Lcom/lxj/xpopup/photoview/OnViewTapListener;

    return-void
.end method

.method public setRotationBy(F)V
    .registers 4

    .line 311
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    const/high16 v1, 0x43b40000    # 360.0f

    rem-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 312
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->checkAndDisplayMatrix()V

    return-void
.end method

.method public setRotationTo(F)V
    .registers 4

    .line 306
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    const/high16 v1, 0x43b40000    # 360.0f

    rem-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 307
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->checkAndDisplayMatrix()V

    return-void
.end method

.method public setScale(F)V
    .registers 3

    const/4 v0, 0x0

    .line 472
    invoke-virtual {p0, p1, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setScale(FZ)V

    return-void
.end method

.method public setScale(FFFZ)V
    .registers 12

    if-eqz p4, :cond_16

    .line 486
    iget-object p4, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    new-instance v6, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;

    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v2

    move-object v0, v6

    move-object v1, p0

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;-><init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;FFFF)V

    invoke-virtual {p4, v6}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    goto :goto_1e

    .line 489
    :cond_16
    iget-object p4, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p4, p1, p1, p2, p3}, Landroid/graphics/Matrix;->setScale(FFFF)V

    .line 490
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->checkAndDisplayMatrix()V

    :goto_1e
    return-void
.end method

.method public setScale(FZ)V
    .registers 5

    .line 476
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getRight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getBottom()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-virtual {p0, p1, v0, v1, p2}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setScale(FFFZ)V

    return-void
.end method

.method public setScaleLevels(FFF)V
    .registers 4

    .line 437
    invoke-static {p1, p2, p3}, Lcom/lxj/xpopup/photoview/Util;->checkZoomLevels(FFF)V

    .line 438
    iput p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMinScale:F

    .line 439
    iput p2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMidScale:F

    .line 440
    iput p3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMaxScale:F

    return-void
.end method

.method public setScaleType(Landroid/widget/ImageView$ScaleType;)V
    .registers 3

    .line 504
    invoke-static {p1}, Lcom/lxj/xpopup/photoview/Util;->isSupportedScaleType(Landroid/widget/ImageView$ScaleType;)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;

    if-eq p1, v0, :cond_f

    .line 505
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;

    .line 506
    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->update()V

    :cond_f
    return-void
.end method

.method public setZoomInterpolator(Landroid/view/animation/Interpolator;)V
    .registers 2

    .line 500
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mInterpolator:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public setZoomTransitionDuration(I)V
    .registers 2

    .line 556
    iput p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mZoomDuration:I

    return-void
.end method

.method public setZoomable(Z)V
    .registers 2

    .line 515
    iput-boolean p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mZoomEnabled:Z

    .line 516
    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->update()V

    return-void
.end method

.method public update()V
    .registers 2

    .line 520
    iget-boolean v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mZoomEnabled:Z

    if-eqz v0, :cond_e

    .line 522
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->updateBaseMatrix(Landroid/graphics/drawable/Drawable;)V

    goto :goto_11

    .line 525
    :cond_e
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->resetMatrix()V

    :goto_11
    return-void
.end method

###### Class com.lxj.xpopup.photoview.PhotoViewAttacher.AnonymousClass1 (com.lxj.xpopup.photoview.PhotoViewAttacher$1)
.class Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;
.super Ljava/lang/Object;
.source "PhotoViewAttacher.java"

# interfaces
.implements Lcom/lxj/xpopup/photoview/OnGestureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)V
    .registers 2

    .line 100
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDrag(FF)V
    .registers 9

    .line 103
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$000(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/CustomGestureDetector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->isScaling()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 106
    :cond_d
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$100(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnViewDragListener;

    move-result-object v0

    if-eqz v0, :cond_1e

    .line 107
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$100(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnViewDragListener;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/lxj/xpopup/photoview/OnViewDragListener;->onDrag(FF)V

    .line 109
    :cond_1e
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$200(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/graphics/Matrix;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 110
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$300(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)V

    .line 111
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v1, :cond_44

    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v1

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_44

    const/4 v1, 0x1

    goto :goto_45

    :cond_44
    const/4 v1, 0x0

    :goto_45
    iput-boolean v1, v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isTopEnd:Z

    .line 112
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I

    move-result v1

    if-ne v1, v4, :cond_5b

    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v1

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_5b

    const/4 v1, 0x1

    goto :goto_5c

    :cond_5b
    const/4 v1, 0x0

    :goto_5c
    iput-boolean v1, v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isBottomEnd:Z

    .line 113
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I

    move-result v1

    if-nez v1, :cond_72

    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v1

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_72

    const/4 v1, 0x1

    goto :goto_73

    :cond_72
    const/4 v1, 0x0

    :goto_73
    iput-boolean v1, v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isLeftEnd:Z

    .line 114
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I

    move-result v1

    if-ne v1, v4, :cond_89

    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v1

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_89

    const/4 v1, 0x1

    goto :goto_8a

    :cond_89
    const/4 v1, 0x0

    :goto_8a
    iput-boolean v1, v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isRightEnd:Z

    .line 116
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_99

    return-void

    .line 118
    :cond_99
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$700(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_155

    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$000(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/CustomGestureDetector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->isScaling()Z

    move-result v1

    if-nez v1, :cond_155

    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$800(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Z

    move-result v1

    if-nez v1, :cond_155

    .line 119
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I

    move-result v1

    if-ne v1, v2, :cond_c6

    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$900(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Z

    move-result v1

    if-eqz v1, :cond_ed

    :cond_c6
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    .line 120
    invoke-static {v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I

    move-result v1

    const/4 v5, 0x0

    if-nez v1, :cond_d9

    cmpl-float v1, p1, v5

    if-ltz v1, :cond_d9

    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    iget-boolean v1, v1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isHorizontal:Z

    if-nez v1, :cond_ed

    :cond_d9
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    .line 121
    invoke-static {v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I

    move-result v1

    if-ne v1, v4, :cond_f2

    const/high16 v1, -0x80000000

    cmpg-float p1, p1, v1

    if-gtz p1, :cond_f2

    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    iget-boolean p1, p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isHorizontal:Z

    if-eqz p1, :cond_f2

    .line 125
    :cond_ed
    invoke-interface {v0, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto/16 :goto_194

    .line 126
    :cond_f2
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I

    move-result p1

    if-ne p1, v2, :cond_100

    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    iget-boolean p1, p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isVertical:Z

    if-nez p1, :cond_120

    :cond_100
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    iget-boolean p1, p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isTopEnd:Z

    if-eqz p1, :cond_110

    cmpl-float p1, p2, v5

    if-lez p1, :cond_110

    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    iget-boolean p1, p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isVertical:Z

    if-nez p1, :cond_120

    :cond_110
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    iget-boolean p1, p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isBottomEnd:Z

    if-eqz p1, :cond_125

    cmpg-float p1, p2, v5

    if-gez p1, :cond_125

    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    iget-boolean p1, p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isVertical:Z

    if-eqz p1, :cond_125

    .line 129
    :cond_120
    invoke-interface {v0, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto/16 :goto_194

    .line 130
    :cond_125
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$900(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Z

    move-result p1

    if-eqz p1, :cond_194

    .line 132
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I

    move-result p1

    if-nez p1, :cond_13f

    cmpl-float p1, p2, v5

    if-lez p1, :cond_13f

    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    iget-boolean p1, p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isVertical:Z

    if-nez p1, :cond_151

    :cond_13f
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    .line 133
    invoke-static {p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I

    move-result p1

    if-ne p1, v4, :cond_194

    cmpg-float p1, p2, v5

    if-gez p1, :cond_194

    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    iget-boolean p1, p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isVertical:Z

    if-eqz p1, :cond_194

    .line 134
    :cond_151
    invoke-interface {v0, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_194

    .line 139
    :cond_155
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I

    move-result p1

    if-ne p1, v2, :cond_16f

    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$900(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Z

    move-result p1

    if-eqz p1, :cond_16f

    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    iget-boolean p1, p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isHorizontal:Z

    if-eqz p1, :cond_16f

    .line 141
    invoke-interface {v0, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_194

    .line 142
    :cond_16f
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I

    move-result p1

    if-eq p1, v4, :cond_17f

    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    .line 143
    invoke-static {p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I

    move-result p1

    if-nez p1, :cond_191

    :cond_17f
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$900(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Z

    move-result p1

    if-nez p1, :cond_191

    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    iget-boolean p1, p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isHorizontal:Z

    if-nez p1, :cond_191

    .line 144
    invoke-interface {v0, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_194

    .line 146
    :cond_191
    invoke-interface {v0, v4}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_194
    :goto_194
    return-void
.end method

.method public onFling(FFFF)V
    .registers 7

    .line 153
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    new-instance p2, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;

    invoke-static {p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, p1, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;-><init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;Landroid/content/Context;)V

    invoke-static {p1, p2}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1002(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;)Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;

    .line 154
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1000(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;

    move-result-object p1

    iget-object p2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {p2}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1100(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;Landroid/widget/ImageView;)I

    move-result p2

    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    .line 155
    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1200(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;Landroid/widget/ImageView;)I

    move-result v0

    float-to-int p3, p3

    float-to-int p4, p4

    .line 154
    invoke-virtual {p1, p2, v0, p3, p4}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->fling(IIII)V

    .line 156
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;

    move-result-object p1

    iget-object p2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {p2}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1000(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onScale(FFF)V
    .registers 6

    .line 161
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v0

    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1300(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)F

    move-result v1

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_16

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, p1, v0

    if-gez v0, :cond_35

    .line 162
    :cond_16
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnScaleChangedListener;

    move-result-object v0

    if-eqz v0, :cond_27

    .line 163
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnScaleChangedListener;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/lxj/xpopup/photoview/OnScaleChangedListener;->onScaleChange(FFF)V

    .line 165
    :cond_27
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$200(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/graphics/Matrix;

    move-result-object v0

    invoke-virtual {v0, p1, p1, p2, p3}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 166
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$300(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)V

    :cond_35
    return-void
.end method

###### Class com.lxj.xpopup.photoview.PhotoViewAttacher.AnonymousClass2 (com.lxj.xpopup.photoview.PhotoViewAttacher$2)
.class Lcom/lxj/xpopup/photoview/PhotoViewAttacher$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "PhotoViewAttacher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/photoview/PhotoViewAttacher;-><init>(Landroid/widget/ImageView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)V
    .registers 2

    .line 181
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$2;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 8

    .line 193
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$2;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnSingleFlingListener;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_38

    .line 194
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$2;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v0

    invoke-static {}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1700()F

    move-result v2

    cmpl-float v0, v0, v2

    if-lez v0, :cond_18

    return v1

    .line 197
    :cond_18
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    invoke-static {}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1800()I

    move-result v2

    if-gt v0, v2, :cond_38

    .line 198
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    invoke-static {}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1800()I

    move-result v2

    if-le v0, v2, :cond_2d

    goto :goto_38

    .line 201
    :cond_2d
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$2;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnSingleFlingListener;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/lxj/xpopup/photoview/OnSingleFlingListener;->onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z

    move-result p1

    return p1

    :cond_38
    :goto_38
    return v1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .registers 3

    .line 185
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$2;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/view/View$OnLongClickListener;

    move-result-object p1

    if-eqz p1, :cond_17

    .line 186
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$2;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/view/View$OnLongClickListener;

    move-result-object p1

    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$2;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/view/View$OnLongClickListener;->onLongClick(Landroid/view/View;)Z

    :cond_17
    return-void
.end method

###### Class com.lxj.xpopup.photoview.PhotoViewAttacher.AnonymousClass3 (com.lxj.xpopup.photoview.PhotoViewAttacher$3)
.class Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;
.super Ljava/lang/Object;
.source "PhotoViewAttacher.java"

# interfaces
.implements Landroid/view/GestureDetector$OnDoubleTapListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/photoview/PhotoViewAttacher;-><init>(Landroid/widget/ImageView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)V
    .registers 2

    .line 206
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .registers 6

    const/4 v0, 0x1

    .line 240
    :try_start_1
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v1

    .line 241
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    .line 242
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 243
    iget-object v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v3}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getMediumScale()F

    move-result v3

    cmpg-float v3, v1, v3

    if-gez v3, :cond_25

    .line 244
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    iget-object v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v3}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getMediumScale()F

    move-result v3

    invoke-virtual {v1, v3, v2, p1, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setScale(FFFZ)V

    goto :goto_50

    .line 245
    :cond_25
    iget-object v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v3}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getMediumScale()F

    move-result v3

    cmpl-float v3, v1, v3

    if-ltz v3, :cond_45

    iget-object v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v3}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getMaximumScale()F

    move-result v3

    cmpg-float v1, v1, v3

    if-gez v1, :cond_45

    .line 246
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    iget-object v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v3}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getMaximumScale()F

    move-result v3

    invoke-virtual {v1, v3, v2, p1, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setScale(FFFZ)V

    goto :goto_50

    .line 248
    :cond_45
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    iget-object v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v3}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getMinimumScale()F

    move-result v3

    invoke-virtual {v1, v3, v2, p1, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setScale(FFFZ)V
    :try_end_50
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_1 .. :try_end_50} :catch_50

    :catch_50
    :goto_50
    return v0
.end method

.method public onDoubleTapEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 209
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1900(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/view/View$OnClickListener;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 210
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1900(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/view/View$OnClickListener;

    move-result-object v0

    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    .line 212
    :cond_17
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDisplayRect()Landroid/graphics/RectF;

    move-result-object v0

    .line 213
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 214
    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v2}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$2000(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnViewTapListener;

    move-result-object v2

    if-eqz v2, :cond_3c

    .line 215
    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v2}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$2000(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnViewTapListener;

    move-result-object v2

    iget-object v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v3}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;

    move-result-object v3

    invoke-interface {v2, v3, v1, p1}, Lcom/lxj/xpopup/photoview/OnViewTapListener;->onViewTap(Landroid/view/View;FF)V

    :cond_3c
    if-eqz v0, :cond_84

    .line 219
    invoke-virtual {v0, v1, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_6d

    .line 220
    iget v2, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v2

    .line 221
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v1, v2

    .line 222
    iget v2, v0, Landroid/graphics/RectF;->top:F

    sub-float/2addr p1, v2

    .line 223
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    div-float/2addr p1, v0

    .line 224
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$2100(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnPhotoTapListener;

    move-result-object v0

    if-eqz v0, :cond_6b

    .line 225
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$2100(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnPhotoTapListener;

    move-result-object v0

    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v2}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;

    move-result-object v2

    invoke-interface {v0, v2, v1, p1}, Lcom/lxj/xpopup/photoview/OnPhotoTapListener;->onPhotoTap(Landroid/widget/ImageView;FF)V

    :cond_6b
    const/4 p1, 0x1

    return p1

    .line 229
    :cond_6d
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$2200(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnOutsidePhotoTapListener;

    move-result-object p1

    if-eqz p1, :cond_84

    .line 230
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$2200(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnOutsidePhotoTapListener;

    move-result-object p1

    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/lxj/xpopup/photoview/OnOutsidePhotoTapListener;->onOutsidePhotoTap(Landroid/widget/ImageView;)V

    :cond_84
    const/4 p1, 0x0

    return p1
.end method

###### Class com.lxj.xpopup.photoview.PhotoViewAttacher.AnonymousClass4 (com.lxj.xpopup.photoview.PhotoViewAttacher$4)
.class synthetic Lcom/lxj/xpopup/photoview/PhotoViewAttacher$4;
.super Ljava/lang/Object;
.source "PhotoViewAttacher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$android$widget$ImageView$ScaleType:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 656
    invoke-static {}, Landroid/widget/ImageView$ScaleType;->values()[Landroid/widget/ImageView$ScaleType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$4;->$SwitchMap$android$widget$ImageView$ScaleType:[I

    :try_start_9
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$4;->$SwitchMap$android$widget$ImageView$ScaleType:[I

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_START:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$4;->$SwitchMap$android$widget$ImageView$ScaleType:[I

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_END:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$4;->$SwitchMap$android$widget$ImageView$ScaleType:[I

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    return-void
.end method

###### Class com.lxj.xpopup.photoview.PhotoViewAttacher.AnimatedZoomRunnable (com.lxj.xpopup.photoview.PhotoViewAttacher$AnimatedZoomRunnable)
.class Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;
.super Ljava/lang/Object;
.source "PhotoViewAttacher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AnimatedZoomRunnable"
.end annotation


# instance fields
.field private final mFocalX:F

.field private final mFocalY:F

.field private final mStartTime:J

.field private final mZoomEnd:F

.field private final mZoomStart:F

.field final synthetic this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;


# direct methods
.method public constructor <init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;FFFF)V
    .registers 6

    .line 767
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 768
    iput p4, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->mFocalX:F

    .line 769
    iput p5, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->mFocalY:F

    .line 770
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p4

    iput-wide p4, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->mStartTime:J

    .line 771
    iput p2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->mZoomStart:F

    .line 772
    iput p3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->mZoomEnd:F

    return-void
.end method

.method private interpolate()F
    .registers 5

    .line 788
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->mStartTime:J

    sub-long/2addr v0, v2

    long-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float v0, v0, v1

    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v2}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$2400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 789
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 790
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$2500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/view/animation/Interpolator;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v0

    return v0
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 777
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->interpolate()F

    move-result v0

    .line 778
    iget v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->mZoomStart:F

    iget v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->mZoomEnd:F

    sub-float/2addr v2, v1

    mul-float v2, v2, v0

    add-float/2addr v1, v2

    .line 779
    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v2}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v2

    div-float/2addr v1, v2

    .line 780
    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v2}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$2300(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnGestureListener;

    move-result-object v2

    iget v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->mFocalX:F

    iget v4, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->mFocalY:F

    invoke-interface {v2, v1, v3, v4}, Lcom/lxj/xpopup/photoview/OnGestureListener;->onScale(FFF)V

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2f

    .line 783
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/lxj/xpopup/photoview/Compat;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V

    :cond_2f
    return-void
.end method

###### Class com.lxj.xpopup.photoview.PhotoViewAttacher.FlingRunnable (com.lxj.xpopup.photoview.PhotoViewAttacher$FlingRunnable)
.class Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;
.super Ljava/lang/Object;
.source "PhotoViewAttacher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FlingRunnable"
.end annotation


# instance fields
.field private mCurrentX:I

.field private mCurrentY:I

.field private final mScroller:Landroid/widget/OverScroller;

.field final synthetic this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;


# direct methods
.method public constructor <init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;Landroid/content/Context;)V
    .registers 3

    .line 800
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 801
    new-instance p1, Landroid/widget/OverScroller;

    invoke-direct {p1, p2}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->mScroller:Landroid/widget/OverScroller;

    return-void
.end method


# virtual methods
.method public cancelFling()V
    .registers 3

    .line 805
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->mScroller:Landroid/widget/OverScroller;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/OverScroller;->forceFinished(Z)V

    return-void
.end method

.method public fling(IIII)V
    .registers 19

    move-object v0, p0

    .line 810
    iget-object v1, v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-virtual {v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDisplayRect()Landroid/graphics/RectF;

    move-result-object v1

    if-nez v1, :cond_a

    return-void

    .line 814
    :cond_a
    iget v2, v1, Landroid/graphics/RectF;->left:F

    neg-float v2, v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v4

    move v2, p1

    int-to-float v2, v2

    .line 816
    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/4 v5, 0x0

    cmpg-float v3, v2, v3

    if-gez v3, :cond_28

    .line 818
    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v3

    sub-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    move v9, v2

    const/4 v8, 0x0

    goto :goto_2a

    :cond_28
    move v8, v4

    move v9, v8

    .line 822
    :goto_2a
    iget v2, v1, Landroid/graphics/RectF;->top:F

    neg-float v2, v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    move/from16 v3, p2

    int-to-float v3, v3

    .line 823
    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v6

    cmpg-float v6, v3, v6

    if-gez v6, :cond_48

    .line 825
    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    move v11, v1

    const/4 v10, 0x0

    goto :goto_4a

    :cond_48
    move v10, v2

    move v11, v10

    .line 829
    :goto_4a
    iput v4, v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->mCurrentX:I

    .line 830
    iput v2, v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->mCurrentY:I

    if-ne v4, v9, :cond_52

    if-eq v2, v11, :cond_5e

    .line 833
    :cond_52
    iget-object v3, v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->mScroller:Landroid/widget/OverScroller;

    const/4 v12, 0x0

    const/4 v13, 0x0

    move v5, v2

    move/from16 v6, p3

    move/from16 v7, p4

    invoke-virtual/range {v3 .. v13}, Landroid/widget/OverScroller;->fling(IIIIIIIIII)V

    :cond_5e
    return-void
.end method

.method public run()V
    .registers 6

    .line 840
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 843
    :cond_9
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_40

    .line 844
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->getCurrX()I

    move-result v0

    .line 845
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v1}, Landroid/widget/OverScroller;->getCurrY()I

    move-result v1

    .line 846
    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v2}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$200(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/graphics/Matrix;

    move-result-object v2

    iget v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->mCurrentX:I

    sub-int/2addr v3, v0

    int-to-float v3, v3

    iget v4, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->mCurrentY:I

    sub-int/2addr v4, v1

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 847
    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v2}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$300(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)V

    .line 848
    iput v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->mCurrentX:I

    .line 849
    iput v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->mCurrentY:I

    .line 851
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/lxj/xpopup/photoview/Compat;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V

    :cond_40
    return-void
.end method
