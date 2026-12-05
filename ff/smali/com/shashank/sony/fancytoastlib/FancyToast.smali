###### Class com.shashank.sony.fancytoastlib.FancyToast (com.shashank.sony.fancytoastlib.FancyToast)
.class public Lcom/shashank/sony/fancytoastlib/FancyToast;
.super Landroid/widget/Toast;
.source "FancyToast.java"


# static fields
.field public static CONFUSING:I

.field public static DEFAULT:I

.field public static ERROR:I

.field public static INFO:I

.field public static SUCCESS:I

.field public static WARNING:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 21
    const/4 v0, 0x1

    sput v0, Lcom/shashank/sony/fancytoastlib/FancyToast;->SUCCESS:I

    .line 22
    const/4 v0, 0x2

    sput v0, Lcom/shashank/sony/fancytoastlib/FancyToast;->WARNING:I

    .line 23
    const/4 v0, 0x3

    sput v0, Lcom/shashank/sony/fancytoastlib/FancyToast;->ERROR:I

    .line 24
    const/4 v0, 0x4

    sput v0, Lcom/shashank/sony/fancytoastlib/FancyToast;->INFO:I

    .line 25
    const/4 v0, 0x5

    sput v0, Lcom/shashank/sony/fancytoastlib/FancyToast;->DEFAULT:I

    .line 26
    const/4 v0, 0x6

    sput v0, Lcom/shashank/sony/fancytoastlib/FancyToast;->CONFUSING:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 29
    invoke-direct {p0, p1}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    .line 30
    return-void
.end method

.method public static makeText(Landroid/content/Context;Ljava/lang/CharSequence;IIIZ)Landroid/widget/Toast;
    .registers 16
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "message"    # Ljava/lang/CharSequence;
    .param p2, "duration"    # I
    .param p3, "type"    # I
    .param p4, "ImageResource"    # I
    .param p5, "androidIcon"    # Z

    .prologue
    .line 78
    new-instance v5, Landroid/widget/Toast;

    invoke-direct {v5, p0}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    .line 79
    .local v5, "toast":Landroid/widget/Toast;
    invoke-virtual {v5, p2}, Landroid/widget/Toast;->setDuration(I)V

    .line 80
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v6

    sget v7, Lcom/shashank/sony/fancytoastlib/R$layout;->fancytoast_layout:I

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual {v6, v7, v8, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    .line 81
    .local v3, "layout":Landroid/view/View;
    sget v6, Lcom/shashank/sony/fancytoastlib/R$id;->toast_text:I

    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 82
    .local v2, "l1":Landroid/widget/TextView;
    sget v6, Lcom/shashank/sony/fancytoastlib/R$id;->toast_type:I

    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    .line 83
    .local v4, "linearLayout":Landroid/widget/LinearLayout;
    sget v6, Lcom/shashank/sony/fancytoastlib/R$id;->toast_icon:I

    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 84
    .local v0, "img":Landroid/widget/ImageView;
    sget v6, Lcom/shashank/sony/fancytoastlib/R$id;->imageView4:I

    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 85
    .local v1, "img1":Landroid/widget/ImageView;
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    invoke-virtual {v0, p4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 87
    if-eqz p5, :cond_51

    .line 88
    const/4 v6, 0x0

    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 90
    :goto_40
    packed-switch p3, :pswitch_data_80

    .line 111
    sget v6, Lcom/shashank/sony/fancytoastlib/R$drawable;->default_shape:I

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 112
    const/16 v6, 0x8

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 115
    :goto_4d
    invoke-virtual {v5, v3}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    .line 116
    return-object v5

    .line 89
    :cond_51
    const/16 v6, 0x8

    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_40

    .line 92
    :pswitch_57
    sget v6, Lcom/shashank/sony/fancytoastlib/R$drawable;->success_shape:I

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    goto :goto_4d

    .line 95
    :pswitch_5d
    sget v6, Lcom/shashank/sony/fancytoastlib/R$drawable;->warning_shape:I

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    goto :goto_4d

    .line 98
    :pswitch_63
    sget v6, Lcom/shashank/sony/fancytoastlib/R$drawable;->error_shape:I

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    goto :goto_4d

    .line 101
    :pswitch_69
    sget v6, Lcom/shashank/sony/fancytoastlib/R$drawable;->info_shape:I

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    goto :goto_4d

    .line 104
    :pswitch_6f
    sget v6, Lcom/shashank/sony/fancytoastlib/R$drawable;->default_shape:I

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 105
    const/16 v6, 0x8

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_4d

    .line 108
    :pswitch_7a
    sget v6, Lcom/shashank/sony/fancytoastlib/R$drawable;->confusing_shape:I

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    goto :goto_4d

    .line 90
    :pswitch_data_80
    .packed-switch 0x1
        :pswitch_57
        :pswitch_5d
        :pswitch_63
        :pswitch_69
        :pswitch_6f
        :pswitch_7a
    .end packed-switch
.end method

.method public static makeText(Landroid/content/Context;Ljava/lang/CharSequence;IIZ)Landroid/widget/Toast;
    .registers 16
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "message"    # Ljava/lang/CharSequence;
    .param p2, "duration"    # I
    .param p3, "type"    # I
    .param p4, "androidIcon"    # Z

    .prologue
    const/16 v10, 0x8

    const/4 v9, 0x0

    .line 33
    new-instance v5, Landroid/widget/Toast;

    invoke-direct {v5, p0}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    .line 34
    .local v5, "toast":Landroid/widget/Toast;
    invoke-virtual {v5, p2}, Landroid/widget/Toast;->setDuration(I)V

    .line 35
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v6

    sget v7, Lcom/shashank/sony/fancytoastlib/R$layout;->fancytoast_layout:I

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    .line 36
    .local v3, "layout":Landroid/view/View;
    sget v6, Lcom/shashank/sony/fancytoastlib/R$id;->toast_text:I

    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 37
    .local v2, "l1":Landroid/widget/TextView;
    sget v6, Lcom/shashank/sony/fancytoastlib/R$id;->toast_type:I

    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    .line 38
    .local v4, "linearLayout":Landroid/widget/LinearLayout;
    sget v6, Lcom/shashank/sony/fancytoastlib/R$id;->toast_icon:I

    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 39
    .local v0, "img":Landroid/widget/ImageView;
    sget v6, Lcom/shashank/sony/fancytoastlib/R$id;->imageView4:I

    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 40
    .local v1, "img1":Landroid/widget/ImageView;
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 41
    if-eqz p4, :cond_45

    .line 42
    invoke-virtual {v1, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 44
    :goto_3e
    packed-switch p3, :pswitch_data_8a

    .line 70
    :goto_41
    invoke-virtual {v5, v3}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    .line 71
    return-object v5

    .line 43
    :cond_45
    invoke-virtual {v1, v10}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_3e

    .line 46
    :pswitch_49
    sget v6, Lcom/shashank/sony/fancytoastlib/R$drawable;->success_shape:I

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 47
    sget v6, Lcom/shashank/sony/fancytoastlib/R$drawable;->ic_check_black_24dp:I

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_41

    .line 50
    :pswitch_54
    sget v6, Lcom/shashank/sony/fancytoastlib/R$drawable;->warning_shape:I

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 51
    sget v6, Lcom/shashank/sony/fancytoastlib/R$drawable;->ic_pan_tool_black_24dp:I

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_41

    .line 54
    :pswitch_5f
    sget v6, Lcom/shashank/sony/fancytoastlib/R$drawable;->error_shape:I

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 55
    sget v6, Lcom/shashank/sony/fancytoastlib/R$drawable;->ic_clear_black_24dp:I

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_41

    .line 58
    :pswitch_6a
    sget v6, Lcom/shashank/sony/fancytoastlib/R$drawable;->info_shape:I

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 59
    sget v6, Lcom/shashank/sony/fancytoastlib/R$drawable;->ic_info_outline_black_24dp:I

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_41

    .line 62
    :pswitch_75
    sget v6, Lcom/shashank/sony/fancytoastlib/R$drawable;->default_shape:I

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 63
    invoke-virtual {v0, v10}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_41

    .line 66
    :pswitch_7e
    sget v6, Lcom/shashank/sony/fancytoastlib/R$drawable;->confusing_shape:I

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 67
    sget v6, Lcom/shashank/sony/fancytoastlib/R$drawable;->ic_refresh_black_24dp:I

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_41

    .line 44
    nop

    :pswitch_data_8a
    .packed-switch 0x1
        :pswitch_49
        :pswitch_54
        :pswitch_5f
        :pswitch_6a
        :pswitch_75
        :pswitch_7e
    .end packed-switch
.end method
