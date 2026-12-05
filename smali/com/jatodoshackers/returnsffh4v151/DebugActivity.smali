###### Class com.jatodoshackers.returnsffh4v151.DebugActivity (com.jatodoshackers.returnsffh4v151.DebugActivity)
.class public Lcom/jatodoshackers/returnsffh4v151/DebugActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "DebugActivity.java"


# instance fields
.field private button1:Landroid/widget/Button;

.field private button2:Landroid/widget/Button;

.field private linear1:Landroid/widget/LinearLayout;

.field private telee:Landroid/content/Intent;

.field private textview1:Landroid/widget/TextView;

.field private textview2:Landroid/widget/TextView;

.field private vscroll1:Landroid/widget/ScrollView;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 44
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 53
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->telee:Landroid/content/Intent;

    .line 44
    return-void
.end method

.method static synthetic access$0(Lcom/jatodoshackers/returnsffh4v151/DebugActivity;)Landroid/content/Intent;
    .registers 2

    .prologue
    .line 53
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->telee:Landroid/content/Intent;

    return-object v0
.end method

.method private initialize(Landroid/os/Bundle;)V
    .registers 4

    .prologue
    .line 65
    const v0, 0x7f0801c3

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->linear1:Landroid/widget/LinearLayout;

    .line 66
    const v0, 0x7f080398

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->textview2:Landroid/widget/TextView;

    .line 67
    const v0, 0x7f08040b

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->vscroll1:Landroid/widget/ScrollView;

    .line 68
    const v0, 0x7f080099

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->button1:Landroid/widget/Button;

    .line 69
    const v0, 0x7f0800a6

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->button2:Landroid/widget/Button;

    .line 70
    const v0, 0x7f08038d

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->textview1:Landroid/widget/TextView;

    .line 72
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->button1:Landroid/widget/Button;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/DebugActivity$1;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/DebugActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 79
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->button2:Landroid/widget/Button;

    new-instance v1, Lcom/jatodoshackers/returnsffh4v151/DebugActivity$2;

    invoke-direct {v1, p0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity$2;-><init>(Lcom/jatodoshackers/returnsffh4v151/DebugActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 87
    return-void
.end method

.method private initializeLogic()V
    .registers 7

    .prologue
    const/high16 v5, -0x10000

    const/high16 v4, 0x41000000    # 8.0f

    const/high16 v3, 0x40000000    # 2.0f

    .line 90
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->textview1:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "error"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 91
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->textview1:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 92
    const-string v0, "Error..."

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 93
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->textview2:Landroid/widget/TextView;

    invoke-virtual {v0, v4, v3, v3, v5}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 94
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->textview1:Landroid/widget/TextView;

    invoke-virtual {v0, v4, v3, v3, v5}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 95
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->button1:Landroid/widget/Button;

    invoke-virtual {v0, v4, v3, v3, v5}, Landroid/widget/Button;->setShadowLayer(FFFI)V

    .line 96
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->button2:Landroid/widget/Button;

    invoke-virtual {v0, v4, v3, v3, v5}, Landroid/widget/Button;->setShadowLayer(FFFI)V

    .line 97
    return-void
.end method


# virtual methods
.method public _RestartApplication()V
    .registers 3

    .prologue
    .line 100
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->finishAffinity()V

    .line 102
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 104
    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->startActivity(Landroid/content/Intent;)V

    .line 105
    return-void
.end method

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
    .line 135
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 136
    invoke-virtual {p1}, Landroid/widget/ListView;->getCheckedItemPositions()Landroid/util/SparseBooleanArray;

    move-result-object v2

    .line 137
    const/4 v0, 0x0

    :goto_a
    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->size()I

    move-result v3

    if-lt v0, v3, :cond_11

    .line 141
    return-object v1

    .line 138
    :cond_11
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 139
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v3

    int-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_a
.end method

.method public getDip(I)F
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 146
    const/4 v0, 0x1

    int-to-float v1, p1

    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->getResources()Landroid/content/res/Resources;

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
    .line 156
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->getResources()Landroid/content/res/Resources;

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
    .line 151
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->getResources()Landroid/content/res/Resources;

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
    .line 115
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 116
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 117
    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public getLocationY(Landroid/view/View;)I
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 122
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 123
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 124
    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method public getRandom(II)I
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 129
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 130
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
    .line 57
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 58
    const v0, 0x7f0b0039

    invoke-virtual {p0, v0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->setContentView(I)V

    .line 59
    invoke-direct {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->initialize(Landroid/os/Bundle;)V

    .line 60
    invoke-static {p0}, Lcom/google/firebase/FirebaseApp;->initializeApp(Landroid/content/Context;)Lcom/google/firebase/FirebaseApp;

    .line 61
    invoke-direct {p0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->initializeLogic()V

    .line 62
    return-void
.end method

.method public showMessage(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 110
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 111
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.DebugActivity.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.DebugActivity$1)
.class Lcom/jatodoshackers/returnsffh4v151/DebugActivity$1;
.super Ljava/lang/Object;
.source "DebugActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/DebugActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/DebugActivity;)V
    .registers 2

    .prologue
    .line 72
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/DebugActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 75
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/DebugActivity;

    invoke-virtual {v0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->_RestartApplication()V

    .line 76
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.DebugActivity.AnonymousClass2 (com.jatodoshackers.returnsffh4v151.DebugActivity$2)
.class Lcom/jatodoshackers/returnsffh4v151/DebugActivity$2;
.super Ljava/lang/Object;
.source "DebugActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->initialize(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/DebugActivity;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/DebugActivity;)V
    .registers 2

    .prologue
    .line 79
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/DebugActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 82
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/DebugActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->access$0(Lcom/jatodoshackers/returnsffh4v151/DebugActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.action.VIEW"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 83
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/DebugActivity;

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->access$0(Lcom/jatodoshackers/returnsffh4v151/DebugActivity;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "https://t.me/JATODOSHACKERS"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 84
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/DebugActivity;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/DebugActivity$2;->this$0:Lcom/jatodoshackers/returnsffh4v151/DebugActivity;

    invoke-static {v1}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->access$0(Lcom/jatodoshackers/returnsffh4v151/DebugActivity;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;->startActivity(Landroid/content/Intent;)V

    .line 85
    return-void
.end method
