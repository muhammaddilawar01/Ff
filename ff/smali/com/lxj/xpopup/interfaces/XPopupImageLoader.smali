###### Class com.lxj.xpopup.interfaces.XPopupImageLoader (com.lxj.xpopup.interfaces.XPopupImageLoader)
.class public interface abstract Lcom/lxj/xpopup/interfaces/XPopupImageLoader;
.super Ljava/lang/Object;
.source "XPopupImageLoader.java"


# virtual methods
.method public abstract getImageFile(Landroid/content/Context;Ljava/lang/Object;)Ljava/io/File;
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract loadImage(ILjava/lang/Object;Landroid/widget/ImageView;)V
    .param p2    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/widget/ImageView;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
.end method
