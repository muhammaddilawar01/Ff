###### Class com.jatodoshackers.returnsffh4v151.SketchwareUtil (com.jatodoshackers.returnsffh4v151.SketchwareUtil)
.class public Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;
.super Ljava/lang/Object;
.source "SketchwareUtil.java"


# static fields
.field public static BOTTOM:I

.field public static CENTER:I

.field public static TOP:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 16
    const/4 v0, 0x1

    sput v0, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->TOP:I

    .line 17
    const/4 v0, 0x2

    sput v0, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->CENTER:I

    .line 18
    const/4 v0, 0x3

    sput v0, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->BOTTOM:I

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static CropImage(Landroid/app/Activity;Ljava/lang/String;I)V
    .registers 7

    .prologue
    const/4 v3, 0x0

    .line 108
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.camera.action.CROP"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 109
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 110
    invoke-static {v1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    .line 111
    const-string v2, "image/*"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 112
    const-string v1, "crop"

    const-string v2, "true"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 113
    const-string v1, "aspectX"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 114
    const-string v1, "aspectY"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 115
    const-string v1, "outputX"

    const/16 v2, 0x118

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 116
    const-string v1, "outputY"

    const/16 v2, 0x118

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 117
    const-string v1, "return-data"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 118
    invoke-virtual {p0, v0, p2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_40
    .catch Landroid/content/ActivityNotFoundException; {:try_start_1 .. :try_end_40} :catch_41

    .line 122
    :goto_40
    return-void

    .line 120
    :catch_41
    move-exception v0

    const-string v0, "Your device doesn\'t support the crop action!"

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_40
.end method

.method public static CustomToast(Landroid/content/Context;Ljava/lang/String;IIIII)V
    .registers 16

    .prologue
    const/16 v8, 0x96

    const/16 v7, 0x11

    const/16 v6, 0xf

    const/16 v5, 0xa

    const/4 v4, 0x0

    .line 21
    invoke-static {p0, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    .line 22
    invoke-virtual {v1}, Landroid/widget/Toast;->getView()Landroid/view/View;

    move-result-object v2

    .line 23
    const v0, 0x102000b

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 24
    int-to-float v3, p3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 25
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 26
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 28
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 29
    invoke-virtual {v0, p4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 30
    int-to-float v3, p5

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 31
    invoke-virtual {v2, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 32
    invoke-virtual {v2, v6, v5, v6, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 33
    const/high16 v0, 0x41200000    # 10.0f

    invoke-virtual {v2, v0}, Landroid/view/View;->setElevation(F)V

    .line 35
    packed-switch p6, :pswitch_data_52

    .line 48
    :goto_3e
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 49
    return-void

    .line 37
    :pswitch_42
    const/16 v0, 0x30

    invoke-virtual {v1, v0, v4, v8}, Landroid/widget/Toast;->setGravity(III)V

    goto :goto_3e

    .line 41
    :pswitch_48
    invoke-virtual {v1, v7, v4, v4}, Landroid/widget/Toast;->setGravity(III)V

    goto :goto_3e

    .line 45
    :pswitch_4c
    const/16 v0, 0x50

    invoke-virtual {v1, v0, v4, v8}, Landroid/widget/Toast;->setGravity(III)V

    goto :goto_3e

    .line 35
    :pswitch_data_52
    .packed-switch 0x1
        :pswitch_42
        :pswitch_48
        :pswitch_4c
    .end packed-switch
.end method

.method public static CustomToastWithIcon(Landroid/content/Context;Ljava/lang/String;IIIIII)V
    .registers 16

    .prologue
    const/16 v7, 0x96

    const/16 v6, 0x11

    const/16 v5, 0xa

    const/4 v4, 0x0

    .line 52
    invoke-static {p0, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    .line 53
    invoke-virtual {v1}, Landroid/widget/Toast;->getView()Landroid/view/View;

    move-result-object v2

    .line 54
    const v0, 0x102000b

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 55
    int-to-float v3, p3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 56
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 57
    invoke-virtual {v0, p7, v4, v4, v4}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 58
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 59
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 61
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 62
    invoke-virtual {v0, p4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 63
    int-to-float v3, p5

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 64
    invoke-virtual {v2, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 65
    invoke-virtual {v2, v5, v5, v5, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 66
    const/high16 v0, 0x41200000    # 10.0f

    invoke-virtual {v2, v0}, Landroid/view/View;->setElevation(F)V

    .line 68
    packed-switch p6, :pswitch_data_56

    .line 81
    :goto_42
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 82
    return-void

    .line 70
    :pswitch_46
    const/16 v0, 0x30

    invoke-virtual {v1, v0, v4, v7}, Landroid/widget/Toast;->setGravity(III)V

    goto :goto_42

    .line 74
    :pswitch_4c
    invoke-virtual {v1, v6, v4, v4}, Landroid/widget/Toast;->setGravity(III)V

    goto :goto_42

    .line 78
    :pswitch_50
    const/16 v0, 0x50

    invoke-virtual {v1, v0, v4, v7}, Landroid/widget/Toast;->setGravity(III)V

    goto :goto_42

    .line 68
    :pswitch_data_56
    .packed-switch 0x1
        :pswitch_46
        :pswitch_4c
        :pswitch_50
    .end packed-switch
.end method

.method public static copyFromInputStream(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5

    .prologue
    .line 131
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 132
    const/16 v1, 0x400

    new-array v1, v1, [B

    .line 135
    :goto_9
    :try_start_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_1b

    .line 138
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 139
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_16} :catch_20

    .line 143
    :goto_16
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 136
    :cond_1b
    const/4 v3, 0x0

    :try_start_1c
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_1f} :catch_20

    goto :goto_9

    :catch_20
    move-exception v1

    goto :goto_16
.end method

.method public static getAllKeysFromMap(Ljava/util/Map;Ljava/util/ArrayList;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 199
    if-nez p1, :cond_3

    .line 205
    :cond_2
    return-void

    .line 200
    :cond_3
    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 201
    if-eqz p0, :cond_2

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_2

    .line 202
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_17
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 203
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_17
.end method

.method public static getCheckedItemPositionsToArray(Landroid/widget/ListView;)Ljava/util/ArrayList;
    .registers 7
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

    .prologue
    .line 177
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 178
    invoke-virtual {p0}, Landroid/widget/ListView;->getCheckedItemPositions()Landroid/util/SparseBooleanArray;

    move-result-object v2

    .line 179
    const/4 v0, 0x0

    :goto_a
    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->size()I

    move-result v3

    if-lt v0, v3, :cond_11

    .line 183
    return-object v1

    .line 180
    :cond_11
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 181
    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v3

    int-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 179
    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_a
.end method

.method public static getDip(Landroid/content/Context;I)F
    .registers 5

    .prologue
    .line 187
    const/4 v0, 0x1

    int-to-float v1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    return v0
.end method

.method public static getDisplayHeightPixels(Landroid/content/Context;)I
    .registers 2

    .prologue
    .line 195
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    return v0
.end method

.method public static getDisplayWidthPixels(Landroid/content/Context;)I
    .registers 2

    .prologue
    .line 191
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    return v0
.end method

.method public static getLocationX(Landroid/view/View;)I
    .registers 3

    .prologue
    .line 160
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 161
    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 162
    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public static getLocationY(Landroid/view/View;)I
    .registers 3

    .prologue
    .line 166
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 167
    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 168
    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method public static getRandom(II)I
    .registers 4

    .prologue
    .line 172
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 173
    sub-int v1, p1, p0

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    add-int/2addr v0, p0

    return v0
.end method

.method public static hideKeyboard(Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 147
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 148
    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->toggleSoftInput(II)V

    .line 149
    return-void
.end method

.method public static isConnected(Landroid/content/Context;)Z
    .registers 2

    .prologue
    .line 125
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 126
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    .line 127
    if-eqz v0, :cond_16

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    :goto_15
    return v0

    :cond_16
    const/4 v0, 0x0

    goto :goto_15
.end method

.method public static showKeyboard(Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 152
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 153
    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->toggleSoftInput(II)V

    .line 154
    return-void
.end method

.method public static showMessage(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 157
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 158
    return-void
.end method

.method public static sortListMap(Ljava/util/ArrayList;Ljava/lang/String;ZZ)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;",
            "Ljava/lang/String;",
            "ZZ)V"
        }
    .end annotation

    .prologue
    .line 85
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil$1;

    invoke-direct {v0, p2, p1, p3}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil$1;-><init>(ZLjava/lang/String;Z)V

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 104
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.SketchwareUtil.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.SketchwareUtil$1)
.class Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil$1;
.super Ljava/lang/Object;
.source "SketchwareUtil.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil;->sortListMap(Ljava/util/ArrayList;Ljava/lang/String;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Ljava/util/HashMap",
        "<",
        "Ljava/lang/String;",
        "Ljava/lang/Object;",
        ">;>;"
    }
.end annotation


# instance fields
.field private final synthetic val$ascending:Z

.field private final synthetic val$isNumber:Z

.field private final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(ZLjava/lang/String;Z)V
    .registers 4

    .prologue
    .line 85
    iput-boolean p1, p0, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil$1;->val$isNumber:Z

    iput-object p2, p0, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil$1;->val$key:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil$1;->val$ascending:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    .prologue
    .line 1
    check-cast p1, Ljava/util/HashMap;

    check-cast p2, Ljava/util/HashMap;

    invoke-virtual {p0, p1, p2}, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil$1;->compare(Ljava/util/HashMap;Ljava/util/HashMap;)I

    move-result v0

    return v0
.end method

.method public compare(Ljava/util/HashMap;Ljava/util/HashMap;)I
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)I"
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v0, -0x1

    .line 87
    iget-boolean v3, p0, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil$1;->val$isNumber:Z

    if-eqz v3, :cond_40

    .line 88
    iget-object v3, p0, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil$1;->val$key:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 89
    iget-object v4, p0, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil$1;->val$key:Ljava/lang/String;

    invoke-virtual {p2, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 90
    iget-boolean v5, p0, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil$1;->val$ascending:Z

    if-eqz v5, :cond_38

    .line 91
    if-ge v3, v4, :cond_32

    .line 99
    :cond_31
    :goto_31
    return v0

    .line 91
    :cond_32
    if-ge v3, v4, :cond_36

    move v0, v1

    goto :goto_31

    :cond_36
    move v0, v2

    goto :goto_31

    .line 93
    :cond_38
    if-gt v3, v4, :cond_31

    if-le v3, v4, :cond_3e

    move v0, v1

    goto :goto_31

    :cond_3e
    move v0, v2

    goto :goto_31

    .line 96
    :cond_40
    iget-boolean v0, p0, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil$1;->val$ascending:Z

    if-eqz v0, :cond_5d

    .line 97
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil$1;->val$key:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil$1;->val$key:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    goto :goto_31

    .line 99
    :cond_5d
    iget-object v0, p0, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil$1;->val$key:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/SketchwareUtil$1;->val$key:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    goto :goto_31
.end method
