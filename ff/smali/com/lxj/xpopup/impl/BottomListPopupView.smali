###### Class com.lxj.xpopup.impl.BottomListPopupView (com.lxj.xpopup.impl.BottomListPopupView)
.class public Lcom/lxj/xpopup/impl/BottomListPopupView;
.super Lcom/lxj/xpopup/core/BottomPopupView;
.source "BottomListPopupView.java"


# instance fields
.field protected bindItemLayoutId:I

.field protected bindLayoutId:I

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

    .line 43
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/BottomPopupView;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 145
    iput p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->checkedPosition:I

    .line 44
    iput p2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->bindLayoutId:I

    .line 45
    iput p3, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->bindItemLayoutId:I

    .line 46
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->addInnerContent()V

    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/impl/BottomListPopupView;)Lcom/lxj/xpopup/interfaces/OnSelectListener;
    .registers 1

    .line 30
    iget-object p0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->selectListener:Lcom/lxj/xpopup/interfaces/OnSelectListener;

    return-object p0
.end method


# virtual methods
.method protected applyDarkTheme()V
    .registers 6

    .line 169
    invoke-super {p0}, Lcom/lxj/xpopup/core/BottomPopupView;->applyDarkTheme()V

    .line 170
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    check-cast v0, Lcom/lxj/xpopup/widget/VerticalRecyclerView;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/VerticalRecyclerView;->setupDivider(Ljava/lang/Boolean;)V

    .line 171
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->tv_title:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_white_color:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 172
    sget v0, Lcom/lxj/xpopup/R$id;->xpopup_divider:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 173
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_list_dark_divider:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    .line 172
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 175
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->getPopupImplView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_dark_color:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    iget-object v2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->borderRadius:F

    iget-object v3, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v3, v3, Lcom/lxj/xpopup/core/PopupInfo;->borderRadius:F

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4, v4}, Lcom/lxj/xpopup/util/XPopupUtils;->createDrawable(IFFFF)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method protected applyLightTheme()V
    .registers 6

    .line 181
    invoke-super {p0}, Lcom/lxj/xpopup/core/BottomPopupView;->applyLightTheme()V

    .line 182
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    check-cast v0, Lcom/lxj/xpopup/widget/VerticalRecyclerView;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/VerticalRecyclerView;->setupDivider(Ljava/lang/Boolean;)V

    .line 183
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->tv_title:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_dark_color:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 184
    sget v0, Lcom/lxj/xpopup/R$id;->xpopup_divider:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_list_divider:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 185
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->getPopupImplView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_light_color:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    iget-object v2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v2, v2, Lcom/lxj/xpopup/core/PopupInfo;->borderRadius:F

    iget-object v3, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget v3, v3, Lcom/lxj/xpopup/core/PopupInfo;->borderRadius:F

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4, v4}, Lcom/lxj/xpopup/util/XPopupUtils;->createDrawable(IFFFF)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method protected applyTheme()V
    .registers 2

    .line 158
    iget v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->bindLayoutId:I

    if-nez v0, :cond_11

    .line 159
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isDarkTheme:Z

    if-eqz v0, :cond_e

    .line 160
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->applyDarkTheme()V

    goto :goto_11

    .line 162
    :cond_e
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->applyLightTheme()V

    :cond_11
    :goto_11
    return-void
.end method

.method protected getImplLayoutId()I
    .registers 2

    .line 51
    iget v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->bindLayoutId:I

    if-nez v0, :cond_6

    sget v0, Lcom/lxj/xpopup/R$layout;->_xpopup_bottom_impl_list:I

    :cond_6
    return v0
.end method

.method protected initPopupContent()V
    .registers 4

    .line 56
    invoke-super {p0}, Lcom/lxj/xpopup/core/BottomPopupView;->initPopupContent()V

    .line 57
    sget v0, Lcom/lxj/xpopup/R$id;->recyclerView:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 58
    iget v1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->bindLayoutId:I

    if-eqz v1, :cond_1d

    .line 59
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 61
    :cond_1d
    sget v0, Lcom/lxj/xpopup/R$id;->tv_title:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->tv_title:Landroid/widget/TextView;

    if-eqz v0, :cond_51

    .line 64
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->title:Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 65
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->tv_title:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 66
    sget v0, Lcom/lxj/xpopup/R$id;->xpopup_divider:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_51

    sget v0, Lcom/lxj/xpopup/R$id;->xpopup_divider:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_51

    .line 68
    :cond_4a
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->tv_title:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->title:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    :cond_51
    :goto_51
    new-instance v0, Lcom/lxj/xpopup/impl/BottomListPopupView$1;

    iget-object v1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->data:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iget v2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->bindItemLayoutId:I

    if-nez v2, :cond_5f

    sget v2, Lcom/lxj/xpopup/R$layout;->_xpopup_adapter_text_match:I

    :cond_5f
    invoke-direct {v0, p0, v1, v2}, Lcom/lxj/xpopup/impl/BottomListPopupView$1;-><init>(Lcom/lxj/xpopup/impl/BottomListPopupView;Ljava/util/List;I)V

    .line 105
    new-instance v1, Lcom/lxj/xpopup/impl/BottomListPopupView$2;

    invoke-direct {v1, p0, v0}, Lcom/lxj/xpopup/impl/BottomListPopupView$2;-><init>(Lcom/lxj/xpopup/impl/BottomListPopupView;Lcom/lxj/easyadapter/EasyAdapter;)V

    invoke-virtual {v0, v1}, Lcom/lxj/easyadapter/EasyAdapter;->setOnItemClickListener(Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;)V

    .line 123
    iget-object v1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 124
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->applyTheme()V

    return-void
.end method

.method public setCheckedPosition(I)Lcom/lxj/xpopup/impl/BottomListPopupView;
    .registers 2

    .line 154
    iput p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->checkedPosition:I

    return-object p0
.end method

.method public setOnSelectListener(Lcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/BottomListPopupView;
    .registers 2

    .line 141
    iput-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->selectListener:Lcom/lxj/xpopup/interfaces/OnSelectListener;

    return-object p0
.end method

.method public setStringData(Ljava/lang/CharSequence;[Ljava/lang/String;[I)Lcom/lxj/xpopup/impl/BottomListPopupView;
    .registers 4

    .line 132
    iput-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->title:Ljava/lang/CharSequence;

    .line 133
    iput-object p2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->data:[Ljava/lang/String;

    .line 134
    iput-object p3, p0, Lcom/lxj/xpopup/impl/BottomListPopupView;->iconIds:[I

    return-object p0
.end method

###### Class com.lxj.xpopup.impl.BottomListPopupView.AnonymousClass1 (com.lxj.xpopup.impl.BottomListPopupView$1)
.class Lcom/lxj/xpopup/impl/BottomListPopupView$1;
.super Lcom/lxj/easyadapter/EasyAdapter;
.source "BottomListPopupView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/impl/BottomListPopupView;->initPopupContent()V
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
.field final synthetic this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/impl/BottomListPopupView;Ljava/util/List;I)V
    .registers 4

    .line 72
    iput-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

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

    .line 72
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2, p3}, Lcom/lxj/xpopup/impl/BottomListPopupView$1;->bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/String;I)V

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

    .line 75
    sget v0, Lcom/lxj/xpopup/R$id;->tv_text:I

    invoke-virtual {p1, v0, p2}, Lcom/lxj/easyadapter/ViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/lxj/easyadapter/ViewHolder;

    .line 76
    iget-object p2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    iget-object p2, p2, Lcom/lxj/xpopup/impl/BottomListPopupView;->iconIds:[I

    const/4 v0, 0x0

    const/16 v1, 0x8

    if-eqz p2, :cond_2e

    iget-object p2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    iget-object p2, p2, Lcom/lxj/xpopup/impl/BottomListPopupView;->iconIds:[I

    array-length p2, p2

    if-le p2, p3, :cond_2e

    .line 77
    sget p2, Lcom/lxj/xpopup/R$id;->iv_image:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 78
    sget p2, Lcom/lxj/xpopup/R$id;->iv_image:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    iget-object v2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    iget-object v2, v2, Lcom/lxj/xpopup/impl/BottomListPopupView;->iconIds:[I

    aget v2, v2, p3

    invoke-virtual {p2, v2}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_37

    .line 80
    :cond_2e
    sget p2, Lcom/lxj/xpopup/R$id;->iv_image:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 84
    :goto_37
    iget-object p2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    iget p2, p2, Lcom/lxj/xpopup/impl/BottomListPopupView;->checkedPosition:I

    const/4 v2, -0x1

    if-eq p2, v2, :cond_8a

    .line 85
    sget p2, Lcom/lxj/xpopup/R$id;->check_view:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getViewOrNull(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_67

    .line 86
    sget p2, Lcom/lxj/xpopup/R$id;->check_view:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    iget-object v2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    iget v2, v2, Lcom/lxj/xpopup/impl/BottomListPopupView;->checkedPosition:I

    if-ne p3, v2, :cond_53

    goto :goto_55

    :cond_53
    const/16 v0, 0x8

    :goto_55
    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 87
    sget p2, Lcom/lxj/xpopup/R$id;->check_view:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/lxj/xpopup/widget/CheckView;

    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getPrimaryColor()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/lxj/xpopup/widget/CheckView;->setColor(I)V

    .line 89
    :cond_67
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    iget v0, v0, Lcom/lxj/xpopup/impl/BottomListPopupView;->checkedPosition:I

    if-ne p3, v0, :cond_7a

    .line 90
    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getPrimaryColor()I

    move-result p3

    goto :goto_86

    :cond_7a
    iget-object p3, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    invoke-virtual {p3}, Lcom/lxj/xpopup/impl/BottomListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/lxj/xpopup/R$color;->_xpopup_title_color:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    .line 89
    :goto_86
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_a8

    .line 92
    :cond_8a
    sget p2, Lcom/lxj/xpopup/R$id;->check_view:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getViewOrNull(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_9b

    sget p2, Lcom/lxj/xpopup/R$id;->check_view:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 94
    :cond_9b
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    const/16 p3, 0x11

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setGravity(I)V

    .line 96
    :goto_a8
    iget-object p2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    iget p2, p2, Lcom/lxj/xpopup/impl/BottomListPopupView;->bindItemLayoutId:I

    if-nez p2, :cond_e5

    .line 97
    iget-object p2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    iget-object p2, p2, Lcom/lxj/xpopup/impl/BottomListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean p2, p2, Lcom/lxj/xpopup/core/PopupInfo;->isDarkTheme:Z

    if-eqz p2, :cond_ce

    .line 98
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object p2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    invoke-virtual {p2}, Lcom/lxj/xpopup/impl/BottomListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/lxj/xpopup/R$color;->_xpopup_white_color:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_e5

    .line 100
    :cond_ce
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object p2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    invoke-virtual {p2}, Lcom/lxj/xpopup/impl/BottomListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/lxj/xpopup/R$color;->_xpopup_dark_color:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_e5
    :goto_e5
    return-void
.end method

###### Class com.lxj.xpopup.impl.BottomListPopupView.AnonymousClass2 (com.lxj.xpopup.impl.BottomListPopupView$2)
.class Lcom/lxj/xpopup/impl/BottomListPopupView$2;
.super Lcom/lxj/easyadapter/MultiItemTypeAdapter$SimpleOnItemClickListener;
.source "BottomListPopupView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/impl/BottomListPopupView;->initPopupContent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

.field final synthetic val$adapter:Lcom/lxj/easyadapter/EasyAdapter;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/impl/BottomListPopupView;Lcom/lxj/easyadapter/EasyAdapter;)V
    .registers 3

    .line 105
    iput-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    iput-object p2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->val$adapter:Lcom/lxj/easyadapter/EasyAdapter;

    invoke-direct {p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter$SimpleOnItemClickListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .registers 6

    .line 108
    iget-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    invoke-static {p1}, Lcom/lxj/xpopup/impl/BottomListPopupView;->access$000(Lcom/lxj/xpopup/impl/BottomListPopupView;)Lcom/lxj/xpopup/interfaces/OnSelectListener;

    move-result-object p1

    if-eqz p1, :cond_1d

    .line 109
    iget-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    invoke-static {p1}, Lcom/lxj/xpopup/impl/BottomListPopupView;->access$000(Lcom/lxj/xpopup/impl/BottomListPopupView;)Lcom/lxj/xpopup/interfaces/OnSelectListener;

    move-result-object p1

    iget-object p2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->val$adapter:Lcom/lxj/easyadapter/EasyAdapter;

    invoke-virtual {p2}, Lcom/lxj/easyadapter/EasyAdapter;->getData()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-interface {p1, p3, p2}, Lcom/lxj/xpopup/interfaces/OnSelectListener;->onSelect(ILjava/lang/String;)V

    .line 111
    :cond_1d
    iget-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    iget p1, p1, Lcom/lxj/xpopup/impl/BottomListPopupView;->checkedPosition:I

    const/4 p2, -0x1

    if-eq p1, p2, :cond_2d

    .line 112
    iget-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    iput p3, p1, Lcom/lxj/xpopup/impl/BottomListPopupView;->checkedPosition:I

    .line 113
    iget-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->val$adapter:Lcom/lxj/easyadapter/EasyAdapter;

    invoke-virtual {p1}, Lcom/lxj/easyadapter/EasyAdapter;->notifyDataSetChanged()V

    .line 115
    :cond_2d
    iget-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    new-instance p2, Lcom/lxj/xpopup/impl/BottomListPopupView$2$1;

    invoke-direct {p2, p0}, Lcom/lxj/xpopup/impl/BottomListPopupView$2$1;-><init>(Lcom/lxj/xpopup/impl/BottomListPopupView$2;)V

    const-wide/16 v0, 0x64

    invoke-virtual {p1, p2, v0, v1}, Lcom/lxj/xpopup/impl/BottomListPopupView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

###### Class com.lxj.xpopup.impl.BottomListPopupView.AnonymousClass2.AnonymousClass1 (com.lxj.xpopup.impl.BottomListPopupView$2$1)
.class Lcom/lxj/xpopup/impl/BottomListPopupView$2$1;
.super Ljava/lang/Object;
.source "BottomListPopupView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/impl/BottomListPopupView$2;->onItemClick(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/lxj/xpopup/impl/BottomListPopupView$2;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/impl/BottomListPopupView$2;)V
    .registers 2

    .line 115
    iput-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2$1;->this$1:Lcom/lxj/xpopup/impl/BottomListPopupView$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 118
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2$1;->this$1:Lcom/lxj/xpopup/impl/BottomListPopupView$2;

    iget-object v0, v0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/impl/BottomListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->autoDismiss:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2$1;->this$1:Lcom/lxj/xpopup/impl/BottomListPopupView$2;

    iget-object v0, v0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

    invoke-virtual {v0}, Lcom/lxj/xpopup/impl/BottomListPopupView;->dismiss()V

    :cond_15
    return-void
.end method
