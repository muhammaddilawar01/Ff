###### Class com.jatodoshackers.returnsffh4v151.OnlinepaiActivity (com.jatodoshackers.returnsffh4v151.OnlinepaiActivity)
.class public Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "OnlinepaiActivity.java"


# instance fields
.field private _app_bar:Lcom/google/android/material/appbar/AppBarLayout;

.field private _coordinator:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

.field private _toolbar:Landroidx/appcompat/widget/Toolbar;

.field private checkbox1:Landroid/widget/CheckBox;

.field private textview1:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 42
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private initialize(Landroid/os/Bundle;)V
    .registers 4

    .prologue
    const/4 v1, 0x1

    .line 61
    const v0, 0x7f080025

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/appbar/AppBarLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->_app_bar:Lcom/google/android/material/appbar/AppBarLayout;

    .line 62
    const v0, 0x7f080026

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->_coordinator:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    .line 63
    const v0, 0x7f08002a

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->_toolbar:Landroidx/appcompat/widget/Toolbar;

    .line 64
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->_toolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 65
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 66
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/ActionBar;->setHomeButtonEnabled(Z)V

    .line 67
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->_toolbar:Landroidx/appcompat/widget/Toolbar;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity$1;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;)V

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/Toolbar;->setNavigationOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    const v0, 0x7f0800cf

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->checkbox1:Landroid/widget/CheckBox;

    .line 74
    const v0, 0x7f08038d

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->textview1:Landroid/widget/TextView;

    .line 75
    return-void
.end method

.method private initializeLogic()V
    .registers 1

    .prologue
    .line 78
    return-void
.end method


# virtual methods
.method public getCheckedItemPositionsToArray(Landroid/widget/ListView;)Ljava/util/ArrayList;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/ListView;",
            ")",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 108
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 109
    invoke-virtual {p1}, Landroid/widget/ListView;->getCheckedItemPositions()Landroid/util/SparseBooleanArray;

    move-result-object v2

    .line 110
    const/4 v0, 0x0

    :goto_a
    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->size()I

    move-result v3

    if-lt v0, v3, :cond_11

    .line 114
    return-object v1

    .line 111
    :cond_11
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 112
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v3

    int-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 110
    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_a
.end method

.method public getDip(I)F
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 119
    const/4 v0, 0x1

    int-to-float v1, p1

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    return v0
.end method

.method public getDisplayHeightPixels()I
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 129
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    return v0
.end method

.method public getDisplayWidthPixels()I
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 124
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    return v0
.end method

.method public getLocationX(Landroid/view/View;)I
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 88
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 89
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 90
    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public getLocationY(Landroid/view/View;)I
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 95
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 96
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 97
    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method public getRandom(II)I
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 102
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 103
    sub-int v1, p2, p1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    add-int/2addr v0, p1

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .prologue
    .line 53
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 54
    const v0, 0x7f0b00bb

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->setContentView(I)V

    .line 55
    invoke-direct {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->initialize(Landroid/os/Bundle;)V

    .line 56
    invoke-static {p0}, Lcom/google/firebase/FirebaseApp;->initializeApp(Landroid/content/Context;)Lcom/google/firebase/FirebaseApp;

    .line 57
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->initializeLogic()V

    .line 58
    return-void
.end method

.method public showMessage(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 83
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 84
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.OnlinepaiActivity.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.OnlinepaiActivity$1)
.class Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity$1;
.super Ljava/lang/Object;
.source "OnlinepaiActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;)V
    .registers 2

    .prologue
    .line 67
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 70
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/OnlinepaiActivity;->onBackPressed()V

    .line 71
    return-void
.end method
