###### Class com.lxj.xpopup.impl.AttachListPopupView (com.lxj.xpopup.impl.AttachListPopupView)
.class public Lcom/lxj/xpopup/impl/AttachListPopupView;
.super Lcom/lxj/xpopup/core/AttachPopupView;
.source "AttachListPopupView.java"


# instance fields
.field protected bindItemLayoutId:I

.field protected bindLayoutId:I

.field data:[Ljava/lang/String;

.field iconIds:[I

.field recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private selectListener:Lcom/lxj/xpopup/interfaces/OnSelectListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .registers 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 36
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/AttachPopupView;-><init>(Landroid/content/Context;)V

    .line 37
    iput p2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->bindLayoutId:I

    .line 38
    iput p3, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->bindItemLayoutId:I

    .line 39
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/AttachListPopupView;->addInnerContent()V

    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/impl/AttachListPopupView;)Lcom/lxj/xpopup/interfaces/OnSelectListener;
    .registers 1

    .line 24
    iget-object p0, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->selectListener:Lcom/lxj/xpopup/interfaces/OnSelectListener;

    return-object p0
.end method


# virtual methods
.method protected applyDarkTheme()V
    .registers 3

    .line 99
    invoke-super {p0}, Lcom/lxj/xpopup/core/AttachPopupView;->applyDarkTheme()V

    .line 100
    iget-object v0, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    check-cast v0, Lcom/lxj/xpopup/widget/VerticalRecyclerView;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/VerticalRecyclerView;->setupDivider(Ljava/lang/Boolean;)V

    return-void
.end method

.method protected applyLightTheme()V
    .registers 3

    .line 105
    invoke-super {p0}, Lcom/lxj/xpopup/core/AttachPopupView;->applyLightTheme()V

    .line 106
    iget-object v0, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    check-cast v0, Lcom/lxj/xpopup/widget/VerticalRecyclerView;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lxj/xpopup/widget/VerticalRecyclerView;->setupDivider(Ljava/lang/Boolean;)V

    return-void
.end method

.method protected applyTheme()V
    .registers 2

    .line 88
    iget v0, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->bindLayoutId:I

    if-nez v0, :cond_11

    .line 89
    iget-object v0, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isDarkTheme:Z

    if-eqz v0, :cond_e

    .line 90
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/AttachListPopupView;->applyDarkTheme()V

    goto :goto_11

    .line 92
    :cond_e
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/AttachListPopupView;->applyLightTheme()V

    :cond_11
    :goto_11
    return-void
.end method

.method protected getImplLayoutId()I
    .registers 2

    .line 44
    iget v0, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->bindLayoutId:I

    if-nez v0, :cond_6

    sget v0, Lcom/lxj/xpopup/R$layout;->_xpopup_attach_impl_list:I

    :cond_6
    return v0
.end method

.method protected onCreate()V
    .registers 4

    .line 49
    invoke-super {p0}, Lcom/lxj/xpopup/core/AttachPopupView;->onCreate()V

    .line 50
    sget v0, Lcom/lxj/xpopup/R$id;->recyclerView:I

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/impl/AttachListPopupView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 51
    iget v1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->bindLayoutId:I

    if-eqz v1, :cond_1d

    .line 52
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/AttachListPopupView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 54
    :cond_1d
    new-instance v0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;

    iget-object v1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->data:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iget v2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->bindItemLayoutId:I

    if-nez v2, :cond_2b

    sget v2, Lcom/lxj/xpopup/R$layout;->_xpopup_adapter_text:I

    :cond_2b
    invoke-direct {v0, p0, v1, v2}, Lcom/lxj/xpopup/impl/AttachListPopupView$1;-><init>(Lcom/lxj/xpopup/impl/AttachListPopupView;Ljava/util/List;I)V

    .line 74
    new-instance v1, Lcom/lxj/xpopup/impl/AttachListPopupView$2;

    invoke-direct {v1, p0, v0}, Lcom/lxj/xpopup/impl/AttachListPopupView$2;-><init>(Lcom/lxj/xpopup/impl/AttachListPopupView;Lcom/lxj/easyadapter/EasyAdapter;)V

    invoke-virtual {v0, v1}, Lcom/lxj/easyadapter/EasyAdapter;->setOnItemClickListener(Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;)V

    .line 83
    iget-object v1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 84
    invoke-virtual {p0}, Lcom/lxj/xpopup/impl/AttachListPopupView;->applyTheme()V

    return-void
.end method

.method public setOnSelectListener(Lcom/lxj/xpopup/interfaces/OnSelectListener;)Lcom/lxj/xpopup/impl/AttachListPopupView;
    .registers 2

    .line 127
    iput-object p1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->selectListener:Lcom/lxj/xpopup/interfaces/OnSelectListener;

    return-object p0
.end method

.method public setStringData([Ljava/lang/String;[I)Lcom/lxj/xpopup/impl/AttachListPopupView;
    .registers 3

    .line 113
    iput-object p1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->data:[Ljava/lang/String;

    .line 114
    iput-object p2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView;->iconIds:[I

    return-object p0
.end method

###### Class com.lxj.xpopup.impl.AttachListPopupView.AnonymousClass1 (com.lxj.xpopup.impl.AttachListPopupView$1)
.class Lcom/lxj/xpopup/impl/AttachListPopupView$1;
.super Lcom/lxj/easyadapter/EasyAdapter;
.source "AttachListPopupView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/impl/AttachListPopupView;->onCreate()V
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
.field final synthetic this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/impl/AttachListPopupView;Ljava/util/List;I)V
    .registers 4

    .line 54
    iput-object p1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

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

    .line 54
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2, p3}, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/String;I)V

    return-void
.end method

.method protected bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/String;I)V
    .registers 5
    .param p1    # Lcom/lxj/easyadapter/ViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 57
    sget v0, Lcom/lxj/xpopup/R$id;->tv_text:I

    invoke-virtual {p1, v0, p2}, Lcom/lxj/easyadapter/ViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/lxj/easyadapter/ViewHolder;

    .line 58
    iget-object p2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

    iget-object p2, p2, Lcom/lxj/xpopup/impl/AttachListPopupView;->iconIds:[I

    if-eqz p2, :cond_2c

    iget-object p2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

    iget-object p2, p2, Lcom/lxj/xpopup/impl/AttachListPopupView;->iconIds:[I

    array-length p2, p2

    if-le p2, p3, :cond_2c

    .line 59
    sget p2, Lcom/lxj/xpopup/R$id;->iv_image:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 60
    sget p2, Lcom/lxj/xpopup/R$id;->iv_image:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    iget-object v0, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

    iget-object v0, v0, Lcom/lxj/xpopup/impl/AttachListPopupView;->iconIds:[I

    aget p3, v0, p3

    invoke-virtual {p2, p3}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_37

    .line 62
    :cond_2c
    sget p2, Lcom/lxj/xpopup/R$id;->iv_image:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    .line 65
    :goto_37
    iget-object p2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

    iget p2, p2, Lcom/lxj/xpopup/impl/AttachListPopupView;->bindItemLayoutId:I

    if-nez p2, :cond_74

    .line 66
    iget-object p2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

    iget-object p2, p2, Lcom/lxj/xpopup/impl/AttachListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-boolean p2, p2, Lcom/lxj/xpopup/core/PopupInfo;->isDarkTheme:Z

    if-eqz p2, :cond_5d

    .line 67
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object p2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

    invoke-virtual {p2}, Lcom/lxj/xpopup/impl/AttachListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/lxj/xpopup/R$color;->_xpopup_white_color:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_74

    .line 69
    :cond_5d
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I

    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object p2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

    invoke-virtual {p2}, Lcom/lxj/xpopup/impl/AttachListPopupView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/lxj/xpopup/R$color;->_xpopup_dark_color:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_74
    :goto_74
    return-void
.end method

###### Class com.lxj.xpopup.impl.AttachListPopupView.AnonymousClass2 (com.lxj.xpopup.impl.AttachListPopupView$2)
.class Lcom/lxj/xpopup/impl/AttachListPopupView$2;
.super Lcom/lxj/easyadapter/MultiItemTypeAdapter$SimpleOnItemClickListener;
.source "AttachListPopupView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/impl/AttachListPopupView;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

.field final synthetic val$adapter:Lcom/lxj/easyadapter/EasyAdapter;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/impl/AttachListPopupView;Lcom/lxj/easyadapter/EasyAdapter;)V
    .registers 3

    .line 74
    iput-object p1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

    iput-object p2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$2;->val$adapter:Lcom/lxj/easyadapter/EasyAdapter;

    invoke-direct {p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter$SimpleOnItemClickListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .registers 4

    .line 77
    iget-object p1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

    invoke-static {p1}, Lcom/lxj/xpopup/impl/AttachListPopupView;->access$000(Lcom/lxj/xpopup/impl/AttachListPopupView;)Lcom/lxj/xpopup/interfaces/OnSelectListener;

    move-result-object p1

    if-eqz p1, :cond_1d

    .line 78
    iget-object p1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

    invoke-static {p1}, Lcom/lxj/xpopup/impl/AttachListPopupView;->access$000(Lcom/lxj/xpopup/impl/AttachListPopupView;)Lcom/lxj/xpopup/interfaces/OnSelectListener;

    move-result-object p1

    iget-object p2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$2;->val$adapter:Lcom/lxj/easyadapter/EasyAdapter;

    invoke-virtual {p2}, Lcom/lxj/easyadapter/EasyAdapter;->getData()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-interface {p1, p3, p2}, Lcom/lxj/xpopup/interfaces/OnSelectListener;->onSelect(ILjava/lang/String;)V

    .line 80
    :cond_1d
    iget-object p1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

    iget-object p1, p1, Lcom/lxj/xpopup/impl/AttachListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;

    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->autoDismiss:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_2e

    iget-object p1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

    invoke-virtual {p1}, Lcom/lxj/xpopup/impl/AttachListPopupView;->dismiss()V

    :cond_2e
    return-void
.end method
