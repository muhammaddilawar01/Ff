###### Class com.lxj.xpopup.impl.CenterListPopupView (com.lxj.xpopup.impl.CenterListPopupView)
.class public Lcom/lxj/xpopup/impl/CenterListPopupView;
.super Lcom/lxj/xpopup/core/CenterPopupView;
.source "CenterListPopupView.java"


# instance fields
.field checkedPosition:I

.field data:[Ljava/lang/String;

.field iconIds:[I

.field recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private selectListener:Lcom/lxj/xpopup/interfaces/OnSelectListener;

.field title:Ljava/lang/CharSequence;

.field tv_title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .registers 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 40
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/CenterPopupView;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 153
    iput p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->checkedPosition:I

    .line 41
    iput p2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->bindLayoutId:I

    .line 42
    iput p3, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->bindItemLayoutId:I

    .line 43
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/CenterListPopupView;->addInnerContent()V

    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/impl/CenterListPopupView;)I
    .registers 1

    .line 29
    iget p0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->bindItemLayoutId:I

    return p0
.end method

.method static synthetic access$100(Lcom/lxj/xpopup/impl/CenterListPopupView;)Lcom/lxj/xpopup/interfaces/OnSelectListener;
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->selectListener:Lcom/lxj/xpopup/interfaces/OnSelectListener;

    return-object p0
.end method


# virtual methods
.method protected applyDarkTheme()V
    .registers 4

    .line 121
    invoke-super {p0}, Lcom/lxj/xpopup/core/CenterPopupView;->applyDarkTheme()V

    .line 122
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    check-cast v0, Lcom/lxj/xpopup/widget/VerticalRecyclerView;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/VerticalRecyclerView;->setupDivider(Ljava/lang/Boolean;)V

    .line 123
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->tv_title:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/CenterListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_white_color:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 124
    sget v0, Lcom/lxj/xpopup/R$id;->xpopup_divider:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/CenterListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/CenterListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_list_dark_divider:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method protected applyLightTheme()V
    .registers 4

    .line 129
    invoke-super {p0}, Lcom/lxj/xpopup/core/CenterPopupView;->applyLightTheme()V

    .line 130
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    check-cast v0, Lcom/lxj/xpopup/widget/VerticalRecyclerView;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/VerticalRecyclerView;->setupDivider(Ljava/lang/Boolean;)V

    .line 131
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->tv_title:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/CenterListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_dark_color:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 132
    sget v0, Lcom/lxj/xpopup/R$id;->xpopup_divider:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/CenterListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/CenterListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_list_divider:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method protected getImplLayoutId()I
    .registers 2

    .line 48
    iget v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->bindLayoutId:I

    if-nez v0, :cond_7

    sget v0, Lcom/lxj/xpopup/R$layout;->_xpopup_center_impl_list:I

    goto :goto_9

    :cond_7
    iget v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->bindLayoutId:I

    :goto_9
    return v0
.end method

.method protected getMaxWidth()I
    .registers 3

    .line 168
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->maxWidth:I

    if-nez v0, :cond_12

    invoke-super {p0}, Lcom/lxj/xpopup/core/CenterPopupView;->getMaxWidth()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3f4ccccd    # 0.8f

    mul-float v0, v0, v1

    float-to-int v0, v0

    goto :goto_16

    .line 169
    :cond_12
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->maxWidth:I

    :goto_16
    return v0
.end method

.method protected initPopupContent()V
    .registers 4

    .line 53
    invoke-super {p0}, Lcom/lxj/xpopup/core/CenterPopupView;->initPopupContent()V

    .line 54
    sget v0, Lcom/lxj/xpopup/R$id;->recyclerView:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/CenterListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 55
    iget v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->bindLayoutId:I

    if-eqz v0, :cond_1f

    .line 56
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/CenterListPopupView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 58
    :cond_1f
    sget v0, Lcom/lxj/xpopup/R$id;->tv_title:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/CenterListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->tv_title:Landroid/widget/TextView;

    if-eqz v0, :cond_53

    .line 61
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->title:Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 62
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->tv_title:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 63
    sget v0, Lcom/lxj/xpopup/R$id;->xpopup_divider:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/CenterListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_53

    sget v0, Lcom/lxj/xpopup/R$id;->xpopup_divider:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/CenterListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_53

    .line 65
    :cond_4c
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->tv_title:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->title:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    :cond_53
    :goto_53
    new-instance v0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;

    iget-object v1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->data:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iget v2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->bindItemLayoutId:I

    if-nez v2, :cond_62

    sget v2, Lcom/lxj/xpopup/R$layout;->_xpopup_adapter_text_match:I

    goto :goto_64

    :cond_62
    iget v2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->bindItemLayoutId:I

    :goto_64
    invoke-direct {v0, p0, v1, v2}, Lcom/lxj/xpopup/impl/CenterListPopupView$1;-><init>(Lcom/lxj/xpopup/impl/CenterListPopupView;Ljava/util/List;I)V

    .line 102
    new-instance v1, Lcom/lxj/xpopup/impl/CenterListPopupView$2;

    invoke-direct {v1, p0, v0}, Lcom/lxj/xpopup/impl/CenterListPopupView$2;-><init>(Lcom/lxj/xpopup/impl/CenterListPopupView;Lcom/lxj/easyadapter/EasyAdapter;)V

    invoke-virtual {v0, v1}, Lcom/lxj/easyadapter/EasyAdapter;->setOnItemClickListener(Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;)V

    .line 116
    iget-object v1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 117
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/CenterListPopupView;->applyTheme()V

    return-void
.end method

.method public setCheckedPosition(I)Lcom/lxj/xpopup/impl/CenterListPopupView;
    .registers 2

    .line 162
    iput p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->checkedPosition:I

    return-object p0
.end method

.method public setOnSelectListener(Lcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/CenterListPopupView;
    .registers 2

    .line 149
    iput-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->selectListener:Lcom/lxj/xpopup/interfaces/OnSelectListener;

    return-object p0
.end method

.method public setStringData(Ljava/lang/CharSequence;[Ljava/lang/String;[I)Lcom/lxj/xpopup/impl/CenterListPopupView;
    .registers 4

    .line 140
    iput-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->title:Ljava/lang/CharSequence;

    .line 141
    iput-object p2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->data:[Ljava/lang/String;

    .line 142
    iput-object p3, p0, Lcom/lxj/xpopup/impl/CenterListPopupView;->iconIds:[I

    return-object p0
.end method

###### Class com.lxj.xpopup.impl.CenterListPopupView.AnonymousClass1 (com.lxj.xpopup.impl.CenterListPopupView$1)
.class Lcom/lxj/xpopup/impl/CenterListPopupView$1;
.super Lcom/lxj/easyadapter/EasyAdapter;
.source "CenterListPopupView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/impl/CenterListPopupView;->initPopupContent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/lxj/easyadapter/EasyAdapter<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/impl/CenterListPopupView;Ljava/util/List;I)V
    .registers 4

    .line 69
    iput-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

    invoke-direct {p0, p2, p3}, Lcom/lxj/easyadapter/EasyAdapter;-><init>(Ljava/util/List;I)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;I)V
    .registers 4
    .param p1    # Lcom/lxj/easyadapter/ViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 69
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2, p3}, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/String;I)V

    return-void
.end method

.method protected bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/String;I)V
    .registers 7
    .param p1    # Lcom/lxj/easyadapter/ViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 72
    sget v0, Lcom/lxj/xpopup/R$id;->tv_text:I

    invoke-virtual {p1, v0, p2}, Lcom/lxj/easyadapter/ViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/lxj/easyadapter/ViewHolder;

    .line 73
    iget-object p2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

    iget-object p2, p2, Lcom/lxj/xpopup/impl/CenterListPopupView;->iconIds:[I

    const/4 v0, 0x0

    const/16 v1, 0x8

    if-eqz p2, :cond_2e

    iget-object p2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

    iget-object p2, p2, Lcom/lxj/xpopup/impl/CenterListPopupView;->iconIds:[I

    array-length p2, p2

    if-le p2, p3, :cond_2e

    .line 74
    sget p2, Lcom/lxj/xpopup/R$id;->iv_image:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 75
    sget p2, Lcom/lxj/xpopup/R$id;->iv_image:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    iget-object v2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

    iget-object v2, v2, Lcom/lxj/xpopup/impl/CenterListPopupView;->iconIds:[I

    aget v2, v2, p3

    invoke-virtual {p2, v2}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_37

    .line 77
    :cond_2e
    sget p2, Lcom/lxj/xpopup/R$id;->iv_image:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 81
    :goto_37
    iget-object p2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

    iget p2, p2, Lcom/lxj/xpopup/impl/CenterListPopupView;->checkedPosition:I

    const/4 v2, -0x1

    if-eq p2, v2, :cond_8a

    .line 82
    sget p2, Lcom/lxj/xpopup/R$id;->check_view:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getViewOrNull(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_67

    .line 83
    sget p2, Lcom/lxj/xpopup/R$id;->check_view:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    iget-object v2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

    iget v2, v2, Lcom/lxj/xpopup/impl/CenterListPopupView;->checkedPosition:I

    if-ne p3, v2, :cond_53

    goto :goto_55

    :cond_53
    const/16 v0, 0x8

    :goto_55
    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 84
    sget p2, Lcom/lxj/xpopup/R$id;->check_view:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/lxj/xpopup/widget/CheckView;

    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getPrimaryColor()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/lxj/xpopup/widget/CheckView;->setColor(I)V

    .line 86
    :cond_67
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

    iget v0, v0, Lcom/lxj/xpopup/impl/CenterListPopupView;->checkedPosition:I

    if-ne p3, v0, :cond_7a

    .line 87
    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getPrimaryColor()I

    move-result p3

    goto :goto_86

    :cond_7a
    iget-object p3, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

    invoke-virtual {p3}, Lcom/lxj/xpopup/impl/CenterListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/lxj/xpopup/R$color;->_xpopup_title_color:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    .line 86
    :goto_86
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_a8

    .line 89
    :cond_8a
    sget p2, Lcom/lxj/xpopup/R$id;->check_view:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getViewOrNull(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_9b

    sget p2, Lcom/lxj/xpopup/R$id;->check_view:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 91
    :cond_9b
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    const/16 p3, 0x11

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setGravity(I)V

    .line 93
    :goto_a8
    iget-object p2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

    invoke-static {p2}, Lcom/lxj/xpopup/impl/CenterListPopupView;->access$000(Lcom/lxj/xpopup/impl/CenterListPopupView;)I

    move-result p2

    if-nez p2, :cond_e7

    .line 94
    iget-object p2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

    iget-object p2, p2, Lcom/lxj/xpopup/impl/CenterListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean p2, p2, Lcom/lxj/xpopup/core/PopupInfo;->isDarkTheme:Z

    if-eqz p2, :cond_d0

    .line 95
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object p2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

    invoke-virtual {p2}, Lcom/lxj/xpopup/impl/CenterListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/lxj/xpopup/R$color;->_xpopup_white_color:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_e7

    .line 97
    :cond_d0
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object p2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

    invoke-virtual {p2}, Lcom/lxj/xpopup/impl/CenterListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/lxj/xpopup/R$color;->_xpopup_dark_color:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_e7
    :goto_e7
    return-void
.end method

###### Class com.lxj.xpopup.impl.CenterListPopupView.AnonymousClass2 (com.lxj.xpopup.impl.CenterListPopupView$2)
.class Lcom/lxj/xpopup/impl/CenterListPopupView$2;
.super Lcom/lxj/easyadapter/MultiItemTypeAdapter$SimpleOnItemClickListener;
.source "CenterListPopupView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/impl/CenterListPopupView;->initPopupContent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

.field final synthetic val$adapter:Lcom/lxj/easyadapter/EasyAdapter;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/impl/CenterListPopupView;Lcom/lxj/easyadapter/EasyAdapter;)V
    .registers 3

    .line 102
    iput-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

    iput-object p2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->val$adapter:Lcom/lxj/easyadapter/EasyAdapter;

    invoke-direct {p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter$SimpleOnItemClickListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .registers 4

    .line 105
    iget-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

    invoke-static {p1}, Lcom/lxj/xpopup/impl/CenterListPopupView;->access$100(Lcom/lxj/xpopup/impl/CenterListPopupView;)Lcom/lxj/xpopup/interfaces/OnSelectListener;

    move-result-object p1

    if-eqz p1, :cond_2b

    if-ltz p3, :cond_2b

    .line 106
    iget-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->val$adapter:Lcom/lxj/easyadapter/EasyAdapter;

    invoke-virtual {p1}, Lcom/lxj/easyadapter/EasyAdapter;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge p3, p1, :cond_2b

    .line 107
    iget-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

    invoke-static {p1}, Lcom/lxj/xpopup/impl/CenterListPopupView;->access$100(Lcom/lxj/xpopup/impl/CenterListPopupView;)Lcom/lxj/xpopup/interfaces/OnSelectListener;

    move-result-object p1

    iget-object p2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->val$adapter:Lcom/lxj/easyadapter/EasyAdapter;

    invoke-virtual {p2}, Lcom/lxj/easyadapter/EasyAdapter;->getData()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-interface {p1, p3, p2}, Lcom/lxj/xpopup/interfaces/OnSelectListener;->onSelect(ILjava/lang/String;)V

    .line 109
    :cond_2b
    iget-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

    iget p1, p1, Lcom/lxj/xpopup/impl/CenterListPopupView;->checkedPosition:I

    const/4 p2, -0x1

    if-eq p1, p2, :cond_3b

    .line 110
    iget-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

    iput p3, p1, Lcom/lxj/xpopup/impl/CenterListPopupView;->checkedPosition:I

    .line 111
    iget-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->val$adapter:Lcom/lxj/easyadapter/EasyAdapter;

    invoke-virtual {p1}, Lcom/lxj/easyadapter/EasyAdapter;->notifyDataSetChanged()V

    .line 113
    :cond_3b
    iget-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/impl/CenterListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->autoDismiss:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_4c

    iget-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

    invoke-virtual {p1}, Lcom/lxj/xpopup/impl/CenterListPopupView;->dismiss()V

    :cond_4c
    return-void
.end method
