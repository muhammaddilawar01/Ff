###### Class com.sdsmdg.tastytoast.TastyToast (com.sdsmdg.tastytoast.TastyToast)
.class public Lcom/sdsmdg/tastytoast/TastyToast;
.super Ljava/lang/Object;
.source "TastyToast.java"


# static fields
.field public static final CONFUSING:I = 0x6

.field public static final DEFAULT:I = 0x5

.field public static final ERROR:I = 0x3

.field public static final INFO:I = 0x4

.field public static final LENGTH_LONG:I = 0x1

.field public static final LENGTH_SHORT:I = 0x0

.field public static final SUCCESS:I = 0x1

.field public static final WARNING:I = 0x2

.field static confusingToastView:Lcom/sdsmdg/tastytoast/ConfusingToastView;

.field static defaultToastView:Lcom/sdsmdg/tastytoast/DefaultToastView;

.field static errorToastView:Lcom/sdsmdg/tastytoast/ErrorToastView;

.field static infoToastView:Lcom/sdsmdg/tastytoast/InfoToastView;

.field static successToastView:Lcom/sdsmdg/tastytoast/SuccessToastView;

.field static warningToastView:Lcom/sdsmdg/tastytoast/WarningToastView;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static makeText(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Toast;
    .registers 16
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "msg"    # Ljava/lang/String;
    .param p2, "length"    # I
    .param p3, "type"    # I

    .prologue
    const/4 v10, 0x0

    const/4 v9, 0x0

    .line 39
    new-instance v6, Landroid/widget/Toast;

    invoke-direct {v6, p0}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    .line 42
    .local v6, "toast":Landroid/widget/Toast;
    packed-switch p3, :pswitch_data_186

    .line 143
    :goto_a
    invoke-virtual {v6, p2}, Landroid/widget/Toast;->setDuration(I)V

    .line 144
    invoke-virtual {v6}, Landroid/widget/Toast;->show()V

    .line 145
    return-object v6

    .line 44
    :pswitch_11
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v7

    sget v8, Lcom/sdsmdg/tastytoast/R$layout;->success_toast_layout:I

    invoke-virtual {v7, v8, v10, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 45
    .local v1, "layout":Landroid/view/View;
    sget v7, Lcom/sdsmdg/tastytoast/R$id;->toastMessage:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 46
    .local v5, "text":Landroid/widget/TextView;
    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 47
    sget v7, Lcom/sdsmdg/tastytoast/R$id;->successView:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/sdsmdg/tastytoast/SuccessToastView;

    sput-object v7, Lcom/sdsmdg/tastytoast/TastyToast;->successToastView:Lcom/sdsmdg/tastytoast/SuccessToastView;

    .line 48
    sget-object v7, Lcom/sdsmdg/tastytoast/TastyToast;->successToastView:Lcom/sdsmdg/tastytoast/SuccessToastView;

    invoke-virtual {v7}, Lcom/sdsmdg/tastytoast/SuccessToastView;->startAnim()V

    .line 49
    sget v7, Lcom/sdsmdg/tastytoast/R$drawable;->success_toast:I

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 50
    const-string v7, "#FFFFFF"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 51
    invoke-virtual {v6, v1}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    goto :goto_a

    .line 55
    .end local v1    # "layout":Landroid/view/View;
    .end local v5    # "text":Landroid/widget/TextView;
    :pswitch_47
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v7

    sget v8, Lcom/sdsmdg/tastytoast/R$layout;->warning_toast_layout:I

    invoke-virtual {v7, v8, v10, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 57
    .restart local v1    # "layout":Landroid/view/View;
    sget v7, Lcom/sdsmdg/tastytoast/R$id;->toastMessage:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 58
    .restart local v5    # "text":Landroid/widget/TextView;
    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 60
    sget v7, Lcom/sdsmdg/tastytoast/R$id;->warningView:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/sdsmdg/tastytoast/WarningToastView;

    sput-object v7, Lcom/sdsmdg/tastytoast/TastyToast;->warningToastView:Lcom/sdsmdg/tastytoast/WarningToastView;

    .line 61
    invoke-static {}, Lcom/facebook/rebound/SpringSystem;->create()Lcom/facebook/rebound/SpringSystem;

    move-result-object v3

    .line 62
    .local v3, "springSystem":Lcom/facebook/rebound/SpringSystem;
    invoke-virtual {v3}, Lcom/facebook/rebound/SpringSystem;->createSpring()Lcom/facebook/rebound/Spring;

    move-result-object v2

    .line 63
    .local v2, "spring":Lcom/facebook/rebound/Spring;
    const-wide v8, 0x3ffccccccccccccdL    # 1.8

    invoke-virtual {v2, v8, v9}, Lcom/facebook/rebound/Spring;->setCurrentValue(D)Lcom/facebook/rebound/Spring;

    .line 64
    new-instance v0, Lcom/facebook/rebound/SpringConfig;

    const-wide/high16 v8, 0x4044000000000000L    # 40.0

    const-wide/high16 v10, 0x4014000000000000L    # 5.0

    invoke-direct {v0, v8, v9, v10, v11}, Lcom/facebook/rebound/SpringConfig;-><init>(DD)V

    .line 65
    .local v0, "config":Lcom/facebook/rebound/SpringConfig;
    invoke-virtual {v2, v0}, Lcom/facebook/rebound/Spring;->setSpringConfig(Lcom/facebook/rebound/SpringConfig;)Lcom/facebook/rebound/Spring;

    .line 66
    new-instance v7, Lcom/sdsmdg/tastytoast/TastyToast$1;

    invoke-direct {v7}, Lcom/sdsmdg/tastytoast/TastyToast$1;-><init>()V

    invoke-virtual {v2, v7}, Lcom/facebook/rebound/Spring;->addListener(Lcom/facebook/rebound/SpringListener;)Lcom/facebook/rebound/Spring;

    .line 77
    new-instance v4, Ljava/lang/Thread;

    new-instance v7, Lcom/sdsmdg/tastytoast/TastyToast$2;

    invoke-direct {v7, v2}, Lcom/sdsmdg/tastytoast/TastyToast$2;-><init>(Lcom/facebook/rebound/Spring;)V

    invoke-direct {v4, v7}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 88
    .local v4, "t":Ljava/lang/Thread;
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    .line 89
    sget v7, Lcom/sdsmdg/tastytoast/R$drawable;->warning_toast:I

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 90
    const-string v7, "#FFFFFF"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 91
    invoke-virtual {v6, v1}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    goto/16 :goto_a

    .line 95
    .end local v0    # "config":Lcom/facebook/rebound/SpringConfig;
    .end local v1    # "layout":Landroid/view/View;
    .end local v2    # "spring":Lcom/facebook/rebound/Spring;
    .end local v3    # "springSystem":Lcom/facebook/rebound/SpringSystem;
    .end local v4    # "t":Ljava/lang/Thread;
    .end local v5    # "text":Landroid/widget/TextView;
    :pswitch_aa
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v7

    sget v8, Lcom/sdsmdg/tastytoast/R$layout;->error_toast_layout:I

    invoke-virtual {v7, v8, v10, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 97
    .restart local v1    # "layout":Landroid/view/View;
    sget v7, Lcom/sdsmdg/tastytoast/R$id;->toastMessage:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 98
    .restart local v5    # "text":Landroid/widget/TextView;
    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 99
    sget v7, Lcom/sdsmdg/tastytoast/R$id;->errorView:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/sdsmdg/tastytoast/ErrorToastView;

    sput-object v7, Lcom/sdsmdg/tastytoast/TastyToast;->errorToastView:Lcom/sdsmdg/tastytoast/ErrorToastView;

    .line 100
    sget-object v7, Lcom/sdsmdg/tastytoast/TastyToast;->errorToastView:Lcom/sdsmdg/tastytoast/ErrorToastView;

    invoke-virtual {v7}, Lcom/sdsmdg/tastytoast/ErrorToastView;->startAnim()V

    .line 101
    sget v7, Lcom/sdsmdg/tastytoast/R$drawable;->error_toast:I

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 102
    const-string v7, "#FFFFFF"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 103
    invoke-virtual {v6, v1}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    goto/16 :goto_a

    .line 107
    .end local v1    # "layout":Landroid/view/View;
    .end local v5    # "text":Landroid/widget/TextView;
    :pswitch_e1
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v7

    sget v8, Lcom/sdsmdg/tastytoast/R$layout;->info_toast_layout:I

    invoke-virtual {v7, v8, v10, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 109
    .restart local v1    # "layout":Landroid/view/View;
    sget v7, Lcom/sdsmdg/tastytoast/R$id;->toastMessage:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 110
    .restart local v5    # "text":Landroid/widget/TextView;
    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    sget v7, Lcom/sdsmdg/tastytoast/R$id;->infoView:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/sdsmdg/tastytoast/InfoToastView;

    sput-object v7, Lcom/sdsmdg/tastytoast/TastyToast;->infoToastView:Lcom/sdsmdg/tastytoast/InfoToastView;

    .line 112
    sget-object v7, Lcom/sdsmdg/tastytoast/TastyToast;->infoToastView:Lcom/sdsmdg/tastytoast/InfoToastView;

    invoke-virtual {v7}, Lcom/sdsmdg/tastytoast/InfoToastView;->startAnim()V

    .line 113
    sget v7, Lcom/sdsmdg/tastytoast/R$drawable;->info_toast:I

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 114
    const-string v7, "#FFFFFF"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 115
    invoke-virtual {v6, v1}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    goto/16 :goto_a

    .line 119
    .end local v1    # "layout":Landroid/view/View;
    .end local v5    # "text":Landroid/widget/TextView;
    :pswitch_118
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v7

    sget v8, Lcom/sdsmdg/tastytoast/R$layout;->default_toast_layout:I

    invoke-virtual {v7, v8, v10, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 121
    .restart local v1    # "layout":Landroid/view/View;
    sget v7, Lcom/sdsmdg/tastytoast/R$id;->toastMessage:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 122
    .restart local v5    # "text":Landroid/widget/TextView;
    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    sget v7, Lcom/sdsmdg/tastytoast/R$id;->defaultView:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/sdsmdg/tastytoast/DefaultToastView;

    sput-object v7, Lcom/sdsmdg/tastytoast/TastyToast;->defaultToastView:Lcom/sdsmdg/tastytoast/DefaultToastView;

    .line 124
    sget-object v7, Lcom/sdsmdg/tastytoast/TastyToast;->defaultToastView:Lcom/sdsmdg/tastytoast/DefaultToastView;

    invoke-virtual {v7}, Lcom/sdsmdg/tastytoast/DefaultToastView;->startAnim()V

    .line 125
    sget v7, Lcom/sdsmdg/tastytoast/R$drawable;->default_toast:I

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 126
    const-string v7, "#FFFFFF"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 127
    invoke-virtual {v6, v1}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    goto/16 :goto_a

    .line 131
    .end local v1    # "layout":Landroid/view/View;
    .end local v5    # "text":Landroid/widget/TextView;
    :pswitch_14f
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v7

    sget v8, Lcom/sdsmdg/tastytoast/R$layout;->confusing_toast_layout:I

    invoke-virtual {v7, v8, v10, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 133
    .restart local v1    # "layout":Landroid/view/View;
    sget v7, Lcom/sdsmdg/tastytoast/R$id;->toastMessage:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 134
    .restart local v5    # "text":Landroid/widget/TextView;
    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 135
    sget v7, Lcom/sdsmdg/tastytoast/R$id;->confusingView:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/sdsmdg/tastytoast/ConfusingToastView;

    sput-object v7, Lcom/sdsmdg/tastytoast/TastyToast;->confusingToastView:Lcom/sdsmdg/tastytoast/ConfusingToastView;

    .line 136
    sget-object v7, Lcom/sdsmdg/tastytoast/TastyToast;->confusingToastView:Lcom/sdsmdg/tastytoast/ConfusingToastView;

    invoke-virtual {v7}, Lcom/sdsmdg/tastytoast/ConfusingToastView;->startAnim()V

    .line 137
    sget v7, Lcom/sdsmdg/tastytoast/R$drawable;->confusing_toast:I

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 138
    const-string v7, "#FFFFFF"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 139
    invoke-virtual {v6, v1}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    goto/16 :goto_a

    .line 42
    :pswitch_data_186
    .packed-switch 0x1
        :pswitch_11
        :pswitch_47
        :pswitch_aa
        :pswitch_e1
        :pswitch_118
        :pswitch_14f
    .end packed-switch
.end method

###### Class com.sdsmdg.tastytoast.TastyToast.AnonymousClass1 (com.sdsmdg.tastytoast.TastyToast$1)
.class final Lcom/sdsmdg/tastytoast/TastyToast$1;
.super Lcom/facebook/rebound/SimpleSpringListener;
.source "TastyToast.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sdsmdg/tastytoast/TastyToast;->makeText(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Toast;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 66
    invoke-direct {p0}, Lcom/facebook/rebound/SimpleSpringListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onSpringUpdate(Lcom/facebook/rebound/Spring;)V
    .registers 6
    .param p1, "spring"    # Lcom/facebook/rebound/Spring;

    .prologue
    .line 70
    invoke-virtual {p1}, Lcom/facebook/rebound/Spring;->getCurrentValue()D

    move-result-wide v2

    double-to-float v1, v2

    .line 71
    .local v1, "value":F
    const v2, 0x3f666666    # 0.9f

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v3, v1

    sub-float v0, v2, v3

    .line 73
    .local v0, "scale":F
    sget-object v2, Lcom/sdsmdg/tastytoast/TastyToast;->warningToastView:Lcom/sdsmdg/tastytoast/WarningToastView;

    invoke-virtual {v2, v0}, Lcom/sdsmdg/tastytoast/WarningToastView;->setScaleX(F)V

    .line 74
    sget-object v2, Lcom/sdsmdg/tastytoast/TastyToast;->warningToastView:Lcom/sdsmdg/tastytoast/WarningToastView;

    invoke-virtual {v2, v0}, Lcom/sdsmdg/tastytoast/WarningToastView;->setScaleY(F)V

    .line 75
    return-void
.end method

###### Class com.sdsmdg.tastytoast.TastyToast.AnonymousClass2 (com.sdsmdg.tastytoast.TastyToast$2)
.class final Lcom/sdsmdg/tastytoast/TastyToast$2;
.super Ljava/lang/Object;
.source "TastyToast.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sdsmdg/tastytoast/TastyToast;->makeText(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/Toast;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$spring:Lcom/facebook/rebound/Spring;


# direct methods
.method constructor <init>(Lcom/facebook/rebound/Spring;)V
    .registers 2

    .prologue
    .line 77
    iput-object p1, p0, Lcom/sdsmdg/tastytoast/TastyToast$2;->val$spring:Lcom/facebook/rebound/Spring;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 81
    const-wide/16 v0, 0x1f4

    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_5} :catch_10

    .line 84
    :goto_5
    iget-object v0, p0, Lcom/sdsmdg/tastytoast/TastyToast$2;->val$spring:Lcom/facebook/rebound/Spring;

    const-wide v2, 0x3fd99999a0000000L    # 0.4000000059604645

    invoke-virtual {v0, v2, v3}, Lcom/facebook/rebound/Spring;->setEndValue(D)Lcom/facebook/rebound/Spring;

    .line 85
    return-void

    .line 82
    :catch_10
    move-exception v0

    goto :goto_5
.end method
