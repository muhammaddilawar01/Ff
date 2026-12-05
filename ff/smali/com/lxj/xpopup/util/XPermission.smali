###### Class com.lxj.xpopup.util.XPermission (com.lxj.xpopup.util.XPermission)
.class public final Lcom/lxj/xpopup/util/XPermission;
.super Ljava/lang/Object;
.source "XPermission.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lxj/xpopup/util/XPermission$ThemeCallback;,
        Lcom/lxj/xpopup/util/XPermission$FullCallback;,
        Lcom/lxj/xpopup/util/XPermission$SimpleCallback;,
        Lcom/lxj/xpopup/util/XPermission$OnRationaleListener;,
        Lcom/lxj/xpopup/util/XPermission$PermissionActivity;
    }
.end annotation


# static fields
.field private static PERMISSIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sInstance:Lcom/lxj/xpopup/util/XPermission;

.field private static sSimpleCallback4DrawOverlays:Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

.field private static sSimpleCallback4WriteSettings:Lcom/lxj/xpopup/util/XPermission$SimpleCallback;


# instance fields
.field private context:Landroid/content/Context;

.field private mFullCallback:Lcom/lxj/xpopup/util/XPermission$FullCallback;

.field private mOnRationaleListener:Lcom/lxj/xpopup/util/XPermission$OnRationaleListener;

.field private mPermissions:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mPermissionsDenied:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mPermissionsDeniedForever:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mPermissionsGranted:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mPermissionsRequest:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mSimpleCallback:Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

.field private mThemeCallback:Lcom/lxj/xpopup/util/XPermission$ThemeCallback;


# direct methods
.method private varargs constructor <init>(Landroid/content/Context;[Ljava/lang/String;)V
    .registers 3

    .line 192
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 193
    sput-object p0, Lcom/lxj/xpopup/util/XPermission;->sInstance:Lcom/lxj/xpopup/util/XPermission;

    .line 194
    iput-object p1, p0, Lcom/lxj/xpopup/util/XPermission;->context:Landroid/content/Context;

    .line 195
    invoke-direct {p0, p2}, Lcom/lxj/xpopup/util/XPermission;->prepare([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/util/XPermission;)V
    .registers 1

    .line 30
    invoke-direct {p0}, Lcom/lxj/xpopup/util/XPermission;->startPermissionActivity()V

    return-void
.end method

.method static synthetic access$100(Lcom/lxj/xpopup/util/XPermission;)V
    .registers 1

    .line 30
    invoke-direct {p0}, Lcom/lxj/xpopup/util/XPermission;->requestCallback()V

    return-void
.end method

.method static synthetic access$1000()Lcom/lxj/xpopup/util/XPermission$SimpleCallback;
    .registers 1

    .line 30
    sget-object v0, Lcom/lxj/xpopup/util/XPermission;->sSimpleCallback4DrawOverlays:Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

    return-object v0
.end method

.method static synthetic access$1002(Lcom/lxj/xpopup/util/XPermission$SimpleCallback;)Lcom/lxj/xpopup/util/XPermission$SimpleCallback;
    .registers 1

    .line 30
    sput-object p0, Lcom/lxj/xpopup/util/XPermission;->sSimpleCallback4DrawOverlays:Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

    return-object p0
.end method

.method static synthetic access$200()Lcom/lxj/xpopup/util/XPermission;
    .registers 1

    .line 30
    sget-object v0, Lcom/lxj/xpopup/util/XPermission;->sInstance:Lcom/lxj/xpopup/util/XPermission;

    return-object v0
.end method

.method static synthetic access$300(Lcom/lxj/xpopup/util/XPermission;)Lcom/lxj/xpopup/util/XPermission$ThemeCallback;
    .registers 1

    .line 30
    iget-object p0, p0, Lcom/lxj/xpopup/util/XPermission;->mThemeCallback:Lcom/lxj/xpopup/util/XPermission$ThemeCallback;

    return-object p0
.end method

.method static synthetic access$400(Lcom/lxj/xpopup/util/XPermission;Landroid/app/Activity;)Z
    .registers 2

    .line 30
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/util/XPermission;->rationale(Landroid/app/Activity;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lcom/lxj/xpopup/util/XPermission;)Ljava/util/List;
    .registers 1

    .line 30
    iget-object p0, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsRequest:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$600(Lcom/lxj/xpopup/util/XPermission;Landroid/app/Activity;I)V
    .registers 3

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/lxj/xpopup/util/XPermission;->startWriteSettingsActivity(Landroid/app/Activity;I)V

    return-void
.end method

.method static synthetic access$700(Lcom/lxj/xpopup/util/XPermission;Landroid/app/Activity;I)V
    .registers 3

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/lxj/xpopup/util/XPermission;->startOverlayPermissionActivity(Landroid/app/Activity;I)V

    return-void
.end method

.method static synthetic access$800(Lcom/lxj/xpopup/util/XPermission;Landroid/app/Activity;)V
    .registers 2

    .line 30
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/util/XPermission;->onRequestPermissionsResult(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$900()Lcom/lxj/xpopup/util/XPermission$SimpleCallback;
    .registers 1

    .line 30
    sget-object v0, Lcom/lxj/xpopup/util/XPermission;->sSimpleCallback4WriteSettings:Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

    return-object v0
.end method

.method static synthetic access$902(Lcom/lxj/xpopup/util/XPermission$SimpleCallback;)Lcom/lxj/xpopup/util/XPermission$SimpleCallback;
    .registers 1

    .line 30
    sput-object p0, Lcom/lxj/xpopup/util/XPermission;->sSimpleCallback4WriteSettings:Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

    return-object p0
.end method

.method public static varargs create(Landroid/content/Context;[Ljava/lang/String;)Lcom/lxj/xpopup/util/XPermission;
    .registers 3

    .line 180
    sget-object v0, Lcom/lxj/xpopup/util/XPermission;->sInstance:Lcom/lxj/xpopup/util/XPermission;

    if-nez v0, :cond_a

    new-instance v0, Lcom/lxj/xpopup/util/XPermission;

    invoke-direct {v0, p0, p1}, Lcom/lxj/xpopup/util/XPermission;-><init>(Landroid/content/Context;[Ljava/lang/String;)V

    return-object v0

    .line 181
    :cond_a
    invoke-direct {v0, p1}, Lcom/lxj/xpopup/util/XPermission;->prepare([Ljava/lang/String;)V

    .line 182
    sget-object p0, Lcom/lxj/xpopup/util/XPermission;->sInstance:Lcom/lxj/xpopup/util/XPermission;

    return-object p0
.end method

.method private getPermissionsStatus(Landroid/app/Activity;)V
    .registers 5

    .line 301
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsRequest:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 302
    invoke-direct {p0, v1}, Lcom/lxj/xpopup/util/XPermission;->isGranted(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 303
    iget-object v2, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsGranted:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 305
    :cond_1e
    iget-object v2, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsDenied:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 306
    invoke-virtual {p1, v1}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 307
    iget-object v2, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsDeniedForever:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_2f
    return-void
.end method

.method private isGranted(Ljava/lang/String;)Z
    .registers 4

    .line 96
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_11

    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->context:Landroid/content/Context;

    .line 98
    invoke-static {v0, p1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_f

    goto :goto_11

    :cond_f
    const/4 p1, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 p1, 0x1

    :goto_12
    return p1
.end method

.method private isIntentAvailable(Landroid/content/Intent;)Z
    .registers 4

    .line 186
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->context:Landroid/content/Context;

    .line 187
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/high16 v1, 0x10000

    .line 188
    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p1

    .line 189
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_14

    const/4 p1, 0x1

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    :goto_15
    return p1
.end method

.method private onRequestPermissionsResult(Landroid/app/Activity;)V
    .registers 2

    .line 341
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/util/XPermission;->getPermissionsStatus(Landroid/app/Activity;)V

    .line 342
    invoke-direct {p0}, Lcom/lxj/xpopup/util/XPermission;->requestCallback()V

    return-void
.end method

.method private varargs prepare([Ljava/lang/String;)V
    .registers 10

    .line 199
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissions:Ljava/util/Set;

    .line 200
    invoke-virtual {p0}, Lcom/lxj/xpopup/util/XPermission;->getPermissions()Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/lxj/xpopup/util/XPermission;->PERMISSIONS:Ljava/util/List;

    if-nez p1, :cond_10

    return-void

    .line 202
    :cond_10
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_13
    if-ge v2, v0, :cond_34

    aget-object v3, p1, v2

    .line 203
    invoke-static {v3}, Lcom/lxj/xpopup/util/PermissionConstants;->getPermissions(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    :goto_1d
    if-ge v5, v4, :cond_31

    aget-object v6, v3, v5

    .line 204
    sget-object v7, Lcom/lxj/xpopup/util/XPermission;->PERMISSIONS:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2e

    .line 205
    iget-object v7, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissions:Ljava/util/Set;

    invoke-interface {v7, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2e
    add-int/lit8 v5, v5, 0x1

    goto :goto_1d

    :cond_31
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    :cond_34
    return-void
.end method

.method private rationale(Landroid/app/Activity;)Z
    .registers 5
    .annotation build Landroidx/annotation/RequiresApi;
        api = 0x17
    .end annotation

    .line 277
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mOnRationaleListener:Lcom/lxj/xpopup/util/XPermission$OnRationaleListener;

    const/4 v1, 0x0

    if-eqz v0, :cond_2f

    .line 278
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsRequest:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 279
    invoke-virtual {p1, v2}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 280
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/util/XPermission;->getPermissionsStatus(Landroid/app/Activity;)V

    .line 281
    iget-object p1, p0, Lcom/lxj/xpopup/util/XPermission;->mOnRationaleListener:Lcom/lxj/xpopup/util/XPermission$OnRationaleListener;

    new-instance v0, Lcom/lxj/xpopup/util/XPermission$1;

    invoke-direct {v0, p0}, Lcom/lxj/xpopup/util/XPermission$1;-><init>(Lcom/lxj/xpopup/util/XPermission;)V

    invoke-interface {p1, v0}, Lcom/lxj/xpopup/util/XPermission$OnRationaleListener;->rationale(Lcom/lxj/xpopup/util/XPermission$OnRationaleListener$ShouldRequest;)V

    const/4 p1, 0x1

    const/4 v1, 0x1

    :cond_2c
    const/4 p1, 0x0

    .line 295
    iput-object p1, p0, Lcom/lxj/xpopup/util/XPermission;->mOnRationaleListener:Lcom/lxj/xpopup/util/XPermission$OnRationaleListener;

    :cond_2f
    return v1
.end method

.method private requestCallback()V
    .registers 5

    .line 314
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mSimpleCallback:Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

    const/4 v1, 0x0

    if-eqz v0, :cond_31

    .line 315
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsRequest:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissions:Ljava/util/Set;

    .line 316
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    iget-object v2, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsGranted:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ne v0, v2, :cond_1c

    goto :goto_2a

    .line 319
    :cond_1c
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsDenied:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2f

    .line 320
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mSimpleCallback:Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

    invoke-interface {v0}, Lcom/lxj/xpopup/util/XPermission$SimpleCallback;->onDenied()V

    goto :goto_2f

    .line 317
    :cond_2a
    :goto_2a
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mSimpleCallback:Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

    invoke-interface {v0}, Lcom/lxj/xpopup/util/XPermission$SimpleCallback;->onGranted()V

    .line 323
    :cond_2f
    :goto_2f
    iput-object v1, p0, Lcom/lxj/xpopup/util/XPermission;->mSimpleCallback:Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

    .line 325
    :cond_31
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mFullCallback:Lcom/lxj/xpopup/util/XPermission$FullCallback;

    if-eqz v0, :cond_67

    .line 326
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsRequest:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_5e

    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissions:Ljava/util/Set;

    .line 327
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    iget-object v2, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsGranted:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ne v0, v2, :cond_4c

    goto :goto_5e

    .line 330
    :cond_4c
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsDenied:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_65

    .line 331
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mFullCallback:Lcom/lxj/xpopup/util/XPermission$FullCallback;

    iget-object v2, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsDeniedForever:Ljava/util/List;

    iget-object v3, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsDenied:Ljava/util/List;

    invoke-interface {v0, v2, v3}, Lcom/lxj/xpopup/util/XPermission$FullCallback;->onDenied(Ljava/util/List;Ljava/util/List;)V

    goto :goto_65

    .line 328
    :cond_5e
    :goto_5e
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mFullCallback:Lcom/lxj/xpopup/util/XPermission$FullCallback;

    iget-object v2, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsGranted:Ljava/util/List;

    invoke-interface {v0, v2}, Lcom/lxj/xpopup/util/XPermission$FullCallback;->onGranted(Ljava/util/List;)V

    .line 334
    :cond_65
    :goto_65
    iput-object v1, p0, Lcom/lxj/xpopup/util/XPermission;->mFullCallback:Lcom/lxj/xpopup/util/XPermission$FullCallback;

    .line 336
    :cond_67
    iput-object v1, p0, Lcom/lxj/xpopup/util/XPermission;->mOnRationaleListener:Lcom/lxj/xpopup/util/XPermission$OnRationaleListener;

    .line 337
    iput-object v1, p0, Lcom/lxj/xpopup/util/XPermission;->mThemeCallback:Lcom/lxj/xpopup/util/XPermission$ThemeCallback;

    return-void
.end method

.method private startOverlayPermissionActivity(Landroid/app/Activity;I)V
    .registers 6
    .annotation build Landroid/annotation/TargetApi;
        value = 0x17
    .end annotation

    .line 154
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 155
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lxj/xpopup/util/XPermission;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 156
    invoke-direct {p0, v0}, Lcom/lxj/xpopup/util/XPermission;->isIntentAvailable(Landroid/content/Intent;)Z

    move-result v1

    if-nez v1, :cond_2f

    .line 157
    invoke-virtual {p0}, Lcom/lxj/xpopup/util/XPermission;->launchAppDetailsSettings()V

    return-void

    .line 160
    :cond_2f
    invoke-virtual {p1, v0, p2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private startPermissionActivity()V
    .registers 3
    .annotation build Landroidx/annotation/RequiresApi;
        api = 0x17
    .end annotation

    .line 269
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsDenied:Ljava/util/List;

    .line 270
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsDeniedForever:Ljava/util/List;

    .line 271
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->context:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->start(Landroid/content/Context;I)V

    return-void
.end method

.method private startWriteSettingsActivity(Landroid/app/Activity;I)V
    .registers 6
    .annotation build Landroid/annotation/TargetApi;
        value = 0x17
    .end annotation

    .line 123
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.action.MANAGE_WRITE_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 124
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lxj/xpopup/util/XPermission;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 125
    invoke-direct {p0, v0}, Lcom/lxj/xpopup/util/XPermission;->isIntentAvailable(Landroid/content/Intent;)Z

    move-result v1

    if-nez v1, :cond_2f

    .line 126
    invoke-virtual {p0}, Lcom/lxj/xpopup/util/XPermission;->launchAppDetailsSettings()V

    return-void

    .line 129
    :cond_2f
    invoke-virtual {p1, v0, p2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method


# virtual methods
.method public callback(Lcom/lxj/xpopup/util/XPermission$FullCallback;)Lcom/lxj/xpopup/util/XPermission;
    .registers 2

    .line 238
    iput-object p1, p0, Lcom/lxj/xpopup/util/XPermission;->mFullCallback:Lcom/lxj/xpopup/util/XPermission$FullCallback;

    return-object p0
.end method

.method public callback(Lcom/lxj/xpopup/util/XPermission$SimpleCallback;)Lcom/lxj/xpopup/util/XPermission;
    .registers 2

    .line 228
    iput-object p1, p0, Lcom/lxj/xpopup/util/XPermission;->mSimpleCallback:Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

    return-object p0
.end method

.method public getPermissions()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/util/XPermission;->getPermissions(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getPermissions(Ljava/lang/String;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 66
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/16 v1, 0x1000

    .line 68
    :try_start_8
    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    if-nez p1, :cond_15

    .line 71
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 73
    :cond_15
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1
    :try_end_19
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_8 .. :try_end_19} :catch_1a

    return-object p1

    :catch_1a
    move-exception p1

    .line 75
    invoke-virtual {p1}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    .line 76
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public varargs isGranted([Ljava/lang/String;)Z
    .registers 6

    .line 87
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3
    if-ge v2, v0, :cond_11

    aget-object v3, p1, v2

    .line 88
    invoke-direct {p0, v3}, Lcom/lxj/xpopup/util/XPermission;->isGranted(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_e

    return v1

    :cond_e
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_11
    const/4 p1, 0x1

    return p1
.end method

.method public isGrantedDrawOverlays()Z
    .registers 2
    .annotation build Landroidx/annotation/RequiresApi;
        api = 0x17
    .end annotation

    .line 139
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->context:Landroid/content/Context;

    invoke-static {v0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public isGrantedWriteSettings()Z
    .registers 2
    .annotation build Landroidx/annotation/RequiresApi;
        api = 0x17
    .end annotation

    .line 108
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->context:Landroid/content/Context;

    invoke-static {v0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public launchAppDetailsSettings()V
    .registers 4

    .line 167
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 168
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lxj/xpopup/util/XPermission;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 169
    invoke-direct {p0, v0}, Lcom/lxj/xpopup/util/XPermission;->isIntentAvailable(Landroid/content/Intent;)Z

    move-result v1

    if-nez v1, :cond_2c

    return-void

    .line 170
    :cond_2c
    iget-object v1, p0, Lcom/lxj/xpopup/util/XPermission;->context:Landroid/content/Context;

    const/high16 v2, 0x10000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public rationale(Lcom/lxj/xpopup/util/XPermission$OnRationaleListener;)Lcom/lxj/xpopup/util/XPermission;
    .registers 2

    .line 218
    iput-object p1, p0, Lcom/lxj/xpopup/util/XPermission;->mOnRationaleListener:Lcom/lxj/xpopup/util/XPermission$OnRationaleListener;

    return-object p0
.end method

.method public request()V
    .registers 4

    .line 246
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsGranted:Ljava/util/List;

    .line 247
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsRequest:Ljava/util/List;

    .line 248
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_1f

    .line 249
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsGranted:Ljava/util/List;

    iget-object v1, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissions:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 250
    invoke-direct {p0}, Lcom/lxj/xpopup/util/XPermission;->requestCallback()V

    goto :goto_52

    .line 252
    :cond_1f
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissions:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_25
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_43

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 253
    invoke-direct {p0, v1}, Lcom/lxj/xpopup/util/XPermission;->isGranted(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3d

    .line 254
    iget-object v2, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsGranted:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_25

    .line 256
    :cond_3d
    iget-object v2, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsRequest:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_25

    .line 259
    :cond_43
    iget-object v0, p0, Lcom/lxj/xpopup/util/XPermission;->mPermissionsRequest:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4f

    .line 260
    invoke-direct {p0}, Lcom/lxj/xpopup/util/XPermission;->requestCallback()V

    goto :goto_52

    .line 262
    :cond_4f
    invoke-direct {p0}, Lcom/lxj/xpopup/util/XPermission;->startPermissionActivity()V

    :goto_52
    return-void
.end method

.method public requestDrawOverlays(Lcom/lxj/xpopup/util/XPermission$SimpleCallback;)V
    .registers 3
    .annotation build Landroidx/annotation/RequiresApi;
        api = 0x17
    .end annotation

    .line 144
    invoke-virtual {p0}, Lcom/lxj/xpopup/util/XPermission;->isGrantedDrawOverlays()Z

    move-result v0

    if-eqz v0, :cond_c

    if-eqz p1, :cond_b

    .line 145
    invoke-interface {p1}, Lcom/lxj/xpopup/util/XPermission$SimpleCallback;->onGranted()V

    :cond_b
    return-void

    .line 148
    :cond_c
    sput-object p1, Lcom/lxj/xpopup/util/XPermission;->sSimpleCallback4DrawOverlays:Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

    .line 149
    iget-object p1, p0, Lcom/lxj/xpopup/util/XPermission;->context:Landroid/content/Context;

    const/4 v0, 0x3

    invoke-static {p1, v0}, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->start(Landroid/content/Context;I)V

    return-void
.end method

.method public requestWriteSettings(Lcom/lxj/xpopup/util/XPermission$SimpleCallback;)V
    .registers 3
    .annotation build Landroidx/annotation/RequiresApi;
        api = 0x17
    .end annotation

    .line 113
    invoke-virtual {p0}, Lcom/lxj/xpopup/util/XPermission;->isGrantedWriteSettings()Z

    move-result v0

    if-eqz v0, :cond_c

    if-eqz p1, :cond_b

    .line 114
    invoke-interface {p1}, Lcom/lxj/xpopup/util/XPermission$SimpleCallback;->onGranted()V

    :cond_b
    return-void

    .line 117
    :cond_c
    sput-object p1, Lcom/lxj/xpopup/util/XPermission;->sSimpleCallback4WriteSettings:Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

    .line 118
    iget-object p1, p0, Lcom/lxj/xpopup/util/XPermission;->context:Landroid/content/Context;

    const/4 v0, 0x2

    invoke-static {p1, v0}, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->start(Landroid/content/Context;I)V

    return-void
.end method

###### Class com.lxj.xpopup.util.XPermission.AnonymousClass1 (com.lxj.xpopup.util.XPermission$1)
.class Lcom/lxj/xpopup/util/XPermission$1;
.super Ljava/lang/Object;
.source "XPermission.java"

# interfaces
.implements Lcom/lxj/xpopup/util/XPermission$OnRationaleListener$ShouldRequest;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/util/XPermission;->rationale(Landroid/app/Activity;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/util/XPermission;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/util/XPermission;)V
    .registers 2

    .line 281
    iput-object p1, p0, Lcom/lxj/xpopup/util/XPermission$1;->this$0:Lcom/lxj/xpopup/util/XPermission;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public again(Z)V
    .registers 2

    if-eqz p1, :cond_8

    .line 285
    iget-object p1, p0, Lcom/lxj/xpopup/util/XPermission$1;->this$0:Lcom/lxj/xpopup/util/XPermission;

    invoke-static {p1}, Lcom/lxj/xpopup/util/XPermission;->access$000(Lcom/lxj/xpopup/util/XPermission;)V

    goto :goto_d

    .line 287
    :cond_8
    iget-object p1, p0, Lcom/lxj/xpopup/util/XPermission$1;->this$0:Lcom/lxj/xpopup/util/XPermission;

    invoke-static {p1}, Lcom/lxj/xpopup/util/XPermission;->access$100(Lcom/lxj/xpopup/util/XPermission;)V

    :goto_d
    return-void
.end method

###### Class com.lxj.xpopup.util.XPermission.FullCallback (com.lxj.xpopup.util.XPermission$FullCallback)
.class public interface abstract Lcom/lxj/xpopup/util/XPermission$FullCallback;
.super Ljava/lang/Object;
.source "XPermission.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/util/XPermission;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "FullCallback"
.end annotation


# virtual methods
.method public abstract onDenied(Ljava/util/List;Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onGranted(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

###### Class com.lxj.xpopup.util.XPermission.OnRationaleListener (com.lxj.xpopup.util.XPermission$OnRationaleListener)
.class public interface abstract Lcom/lxj/xpopup/util/XPermission$OnRationaleListener;
.super Ljava/lang/Object;
.source "XPermission.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/util/XPermission;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnRationaleListener"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lxj/xpopup/util/XPermission$OnRationaleListener$ShouldRequest;
    }
.end annotation


# virtual methods
.method public abstract rationale(Lcom/lxj/xpopup/util/XPermission$OnRationaleListener$ShouldRequest;)V
.end method

###### Class com.lxj.xpopup.util.XPermission.OnRationaleListener.ShouldRequest (com.lxj.xpopup.util.XPermission$OnRationaleListener$ShouldRequest)
.class public interface abstract Lcom/lxj/xpopup/util/XPermission$OnRationaleListener$ShouldRequest;
.super Ljava/lang/Object;
.source "XPermission.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/util/XPermission$OnRationaleListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ShouldRequest"
.end annotation


# virtual methods
.method public abstract again(Z)V
.end method

###### Class com.lxj.xpopup.util.XPermission.PermissionActivity (com.lxj.xpopup.util.XPermission$PermissionActivity)
.class public Lcom/lxj/xpopup/util/XPermission$PermissionActivity;
.super Landroid/app/Activity;
.source "XPermission.java"


# annotations
.annotation build Landroidx/annotation/RequiresApi;
    api = 0x17
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/util/XPermission;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PermissionActivity"
.end annotation


# static fields
.field private static final TYPE:Ljava/lang/String; = "TYPE"

.field public static final TYPE_DRAW_OVERLAYS:I = 0x3

.field public static final TYPE_RUNTIME:I = 0x1

.field public static final TYPE_WRITE_SETTINGS:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 347
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method public static start(Landroid/content/Context;I)V
    .registers 4

    .line 355
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10000000

    .line 356
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v1, "TYPE"

    .line 357
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 358
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    .line 411
    invoke-virtual {p0}, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->finish()V

    const/4 p1, 0x1

    return p1
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 4

    const/4 p2, 0x0

    const/4 p3, 0x2

    if-ne p1, p3, :cond_28

    .line 418
    invoke-static {}, Lcom/lxj/xpopup/util/XPermission;->access$900()Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

    move-result-object p1

    if-nez p1, :cond_b

    return-void

    .line 419
    :cond_b
    invoke-static {}, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;

    move-result-object p1

    invoke-virtual {p1}, Lcom/lxj/xpopup/util/XPermission;->isGrantedWriteSettings()Z

    move-result p1

    if-eqz p1, :cond_1d

    .line 420
    invoke-static {}, Lcom/lxj/xpopup/util/XPermission;->access$900()Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

    move-result-object p1

    invoke-interface {p1}, Lcom/lxj/xpopup/util/XPermission$SimpleCallback;->onGranted()V

    goto :goto_24

    .line 422
    :cond_1d
    invoke-static {}, Lcom/lxj/xpopup/util/XPermission;->access$900()Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

    move-result-object p1

    invoke-interface {p1}, Lcom/lxj/xpopup/util/XPermission$SimpleCallback;->onDenied()V

    .line 424
    :goto_24
    invoke-static {p2}, Lcom/lxj/xpopup/util/XPermission;->access$902(Lcom/lxj/xpopup/util/XPermission$SimpleCallback;)Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

    goto :goto_4e

    :cond_28
    const/4 p3, 0x3

    if-ne p1, p3, :cond_4e

    .line 426
    invoke-static {}, Lcom/lxj/xpopup/util/XPermission;->access$1000()Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

    move-result-object p1

    if-nez p1, :cond_32

    return-void

    .line 427
    :cond_32
    invoke-static {}, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;

    move-result-object p1

    invoke-virtual {p1}, Lcom/lxj/xpopup/util/XPermission;->isGrantedDrawOverlays()Z

    move-result p1

    if-eqz p1, :cond_44

    .line 428
    invoke-static {}, Lcom/lxj/xpopup/util/XPermission;->access$1000()Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

    move-result-object p1

    invoke-interface {p1}, Lcom/lxj/xpopup/util/XPermission$SimpleCallback;->onGranted()V

    goto :goto_4b

    .line 430
    :cond_44
    invoke-static {}, Lcom/lxj/xpopup/util/XPermission;->access$1000()Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

    move-result-object p1

    invoke-interface {p1}, Lcom/lxj/xpopup/util/XPermission$SimpleCallback;->onDenied()V

    .line 432
    :goto_4b
    invoke-static {p2}, Lcom/lxj/xpopup/util/XPermission;->access$1002(Lcom/lxj/xpopup/util/XPermission$SimpleCallback;)Lcom/lxj/xpopup/util/XPermission$SimpleCallback;

    .line 434
    :cond_4e
    :goto_4e
    invoke-virtual {p0}, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 363
    invoke-virtual {p0}, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x40210

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 366
    invoke-virtual {p0}, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, 0x0

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 367
    invoke-virtual {p0}, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "TYPE"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_8c

    .line 369
    invoke-static {}, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;

    move-result-object v0

    if-nez v0, :cond_36

    .line 370
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string p1, "XPermission"

    const-string v0, "request permissions failed"

    .line 371
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 372
    invoke-virtual {p0}, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->finish()V

    return-void

    .line 375
    :cond_36
    invoke-static {}, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpopup/util/XPermission;->access$300(Lcom/lxj/xpopup/util/XPermission;)Lcom/lxj/xpopup/util/XPermission$ThemeCallback;

    move-result-object v0

    if-eqz v0, :cond_4b

    .line 376
    invoke-static {}, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpopup/util/XPermission;->access$300(Lcom/lxj/xpopup/util/XPermission;)Lcom/lxj/xpopup/util/XPermission$ThemeCallback;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/lxj/xpopup/util/XPermission$ThemeCallback;->onActivityCreate(Landroid/app/Activity;)V

    .line 378
    :cond_4b
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 380
    invoke-static {}, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/lxj/xpopup/util/XPermission;->access$400(Lcom/lxj/xpopup/util/XPermission;Landroid/app/Activity;)Z

    move-result p1

    if-eqz p1, :cond_5c

    .line 381
    invoke-virtual {p0}, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->finish()V

    return-void

    .line 384
    :cond_5c
    invoke-static {}, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;

    move-result-object p1

    invoke-static {p1}, Lcom/lxj/xpopup/util/XPermission;->access$500(Lcom/lxj/xpopup/util/XPermission;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_a7

    .line 385
    invoke-static {}, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;

    move-result-object p1

    invoke-static {p1}, Lcom/lxj/xpopup/util/XPermission;->access$500(Lcom/lxj/xpopup/util/XPermission;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-gtz p1, :cond_78

    .line 387
    invoke-virtual {p0}, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->finish()V

    return-void

    .line 390
    :cond_78
    invoke-static {}, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpopup/util/XPermission;->access$500(Lcom/lxj/xpopup/util/XPermission;)Ljava/util/List;

    move-result-object v0

    new-array p1, p1, [Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1, v2}, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_a7

    :cond_8c
    const/4 v1, 0x2

    if-ne v0, v1, :cond_9a

    .line 393
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 394
    invoke-static {}, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;

    move-result-object p1

    invoke-static {p1, p0, v1}, Lcom/lxj/xpopup/util/XPermission;->access$600(Lcom/lxj/xpopup/util/XPermission;Landroid/app/Activity;I)V

    goto :goto_a7

    :cond_9a
    const/4 v1, 0x3

    if-ne v0, v1, :cond_a7

    .line 396
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 397
    invoke-static {}, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;

    move-result-object p1

    invoke-static {p1, p0, v1}, Lcom/lxj/xpopup/util/XPermission;->access$700(Lcom/lxj/xpopup/util/XPermission;Landroid/app/Activity;I)V

    :cond_a7
    :goto_a7
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 4
    .param p2    # [Ljava/lang/String;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # [I
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 405
    invoke-static {}, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/lxj/xpopup/util/XPermission;->access$800(Lcom/lxj/xpopup/util/XPermission;Landroid/app/Activity;)V

    .line 406
    invoke-virtual {p0}, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->finish()V

    return-void
.end method

###### Class com.lxj.xpopup.util.XPermission.SimpleCallback (com.lxj.xpopup.util.XPermission$SimpleCallback)
.class public interface abstract Lcom/lxj/xpopup/util/XPermission$SimpleCallback;
.super Ljava/lang/Object;
.source "XPermission.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/util/XPermission;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "SimpleCallback"
.end annotation


# virtual methods
.method public abstract onDenied()V
.end method

.method public abstract onGranted()V
.end method

###### Class com.lxj.xpopup.util.XPermission.ThemeCallback (com.lxj.xpopup.util.XPermission$ThemeCallback)
.class public interface abstract Lcom/lxj/xpopup/util/XPermission$ThemeCallback;
.super Ljava/lang/Object;
.source "XPermission.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/util/XPermission;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ThemeCallback"
.end annotation


# virtual methods
.method public abstract onActivityCreate(Landroid/app/Activity;)V
.end method
