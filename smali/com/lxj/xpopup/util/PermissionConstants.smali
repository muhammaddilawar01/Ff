###### Class com.lxj.xpopup.util.PermissionConstants (com.lxj.xpopup.util.PermissionConstants)
.class public final Lcom/lxj/xpopup/util/PermissionConstants;
.super Ljava/lang/Object;
.source "PermissionConstants.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "InlinedApi"
    }
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lxj/xpopup/util/PermissionConstants$Permission;
    }
.end annotation


# static fields
.field public static final CALENDAR:Ljava/lang/String; = "android.permission-group.CALENDAR"

.field public static final CAMERA:Ljava/lang/String; = "android.permission-group.CAMERA"

.field public static final CONTACTS:Ljava/lang/String; = "android.permission-group.CONTACTS"

.field private static final GROUP_CALENDAR:[Ljava/lang/String;

.field private static final GROUP_CAMERA:[Ljava/lang/String;

.field private static final GROUP_CONTACTS:[Ljava/lang/String;

.field private static final GROUP_LOCATION:[Ljava/lang/String;

.field private static final GROUP_MICROPHONE:[Ljava/lang/String;

.field private static final GROUP_PHONE:[Ljava/lang/String;

.field private static final GROUP_PHONE_BELOW_O:[Ljava/lang/String;

.field private static final GROUP_SENSORS:[Ljava/lang/String;

.field private static final GROUP_SMS:[Ljava/lang/String;

.field private static final GROUP_STORAGE:[Ljava/lang/String;

.field public static final LOCATION:Ljava/lang/String; = "android.permission-group.LOCATION"

.field public static final MICROPHONE:Ljava/lang/String; = "android.permission-group.MICROPHONE"

.field public static final PHONE:Ljava/lang/String; = "android.permission-group.PHONE"

.field public static final SENSORS:Ljava/lang/String; = "android.permission-group.SENSORS"

.field public static final SMS:Ljava/lang/String; = "android.permission-group.SMS"

.field public static final STORAGE:Ljava/lang/String; = "android.permission-group.STORAGE"


# direct methods
.method static constructor <clinit>()V
    .registers 18

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "android.permission.READ_CALENDAR"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "android.permission.WRITE_CALENDAR"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    .line 31
    sput-object v1, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_CALENDAR:[Ljava/lang/String;

    new-array v1, v4, [Ljava/lang/String;

    const-string v2, "android.permission.CAMERA"

    aput-object v2, v1, v3

    .line 34
    sput-object v1, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_CAMERA:[Ljava/lang/String;

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/String;

    const-string v5, "android.permission.READ_CONTACTS"

    aput-object v5, v2, v3

    const-string v5, "android.permission.WRITE_CONTACTS"

    aput-object v5, v2, v4

    const-string v5, "android.permission.GET_ACCOUNTS"

    aput-object v5, v2, v0

    .line 37
    sput-object v2, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_CONTACTS:[Ljava/lang/String;

    new-array v2, v0, [Ljava/lang/String;

    const-string v5, "android.permission.ACCESS_FINE_LOCATION"

    aput-object v5, v2, v3

    const-string v5, "android.permission.ACCESS_COARSE_LOCATION"

    aput-object v5, v2, v4

    .line 40
    sput-object v2, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_LOCATION:[Ljava/lang/String;

    new-array v2, v4, [Ljava/lang/String;

    const-string v5, "android.permission.RECORD_AUDIO"

    aput-object v5, v2, v3

    .line 43
    sput-object v2, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_MICROPHONE:[Ljava/lang/String;

    const/16 v2, 0x9

    new-array v2, v2, [Ljava/lang/String;

    const-string v5, "android.permission.READ_PHONE_STATE"

    aput-object v5, v2, v3

    const-string v6, "android.permission.READ_PHONE_NUMBERS"

    aput-object v6, v2, v4

    const-string v7, "android.permission.CALL_PHONE"

    aput-object v7, v2, v0

    const-string v8, "android.permission.READ_CALL_LOG"

    aput-object v8, v2, v1

    const/4 v9, 0x4

    const-string v10, "android.permission.WRITE_CALL_LOG"

    aput-object v10, v2, v9

    const/4 v11, 0x5

    const-string v12, "com.android.voicemail.permission.ADD_VOICEMAIL"

    aput-object v12, v2, v11

    const/4 v13, 0x6

    const-string v14, "android.permission.USE_SIP"

    aput-object v14, v2, v13

    const/4 v15, 0x7

    const-string v16, "android.permission.PROCESS_OUTGOING_CALLS"

    aput-object v16, v2, v15

    const-string v17, "android.permission.ANSWER_PHONE_CALLS"

    const/16 v15, 0x8

    aput-object v17, v2, v15

    .line 46
    sput-object v2, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_PHONE:[Ljava/lang/String;

    new-array v2, v15, [Ljava/lang/String;

    aput-object v5, v2, v3

    aput-object v6, v2, v4

    aput-object v7, v2, v0

    aput-object v8, v2, v1

    aput-object v10, v2, v9

    aput-object v12, v2, v11

    aput-object v14, v2, v13

    const/4 v5, 0x7

    aput-object v16, v2, v5

    .line 51
    sput-object v2, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_PHONE_BELOW_O:[Ljava/lang/String;

    new-array v2, v4, [Ljava/lang/String;

    const-string v5, "android.permission.BODY_SENSORS"

    aput-object v5, v2, v3

    .line 56
    sput-object v2, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_SENSORS:[Ljava/lang/String;

    new-array v2, v11, [Ljava/lang/String;

    const-string v5, "android.permission.SEND_SMS"

    aput-object v5, v2, v3

    const-string v5, "android.permission.RECEIVE_SMS"

    aput-object v5, v2, v4

    const-string v5, "android.permission.READ_SMS"

    aput-object v5, v2, v0

    const-string v5, "android.permission.RECEIVE_WAP_PUSH"

    aput-object v5, v2, v1

    const-string v1, "android.permission.RECEIVE_MMS"

    aput-object v1, v2, v9

    .line 59
    sput-object v2, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_SMS:[Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    aput-object v1, v0, v3

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v1, v0, v4

    .line 63
    sput-object v0, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_STORAGE:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getPermissions(Ljava/lang/String;)[Ljava/lang/String;
    .registers 4

    .line 73
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    sparse-switch v0, :sswitch_data_92

    goto :goto_65

    :sswitch_a
    const-string v0, "android.permission-group.SMS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    const/4 v0, 0x7

    goto :goto_66

    :sswitch_14
    const-string v0, "android.permission-group.MICROPHONE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    const/4 v0, 0x4

    goto :goto_66

    :sswitch_1e
    const-string v0, "android.permission-group.STORAGE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    const/16 v0, 0x8

    goto :goto_66

    :sswitch_29
    const-string v0, "android.permission-group.LOCATION"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    const/4 v0, 0x3

    goto :goto_66

    :sswitch_33
    const-string v0, "android.permission-group.SENSORS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    const/4 v0, 0x6

    goto :goto_66

    :sswitch_3d
    const-string v0, "android.permission-group.CAMERA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    const/4 v0, 0x1

    goto :goto_66

    :sswitch_47
    const-string v0, "android.permission-group.CALENDAR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    const/4 v0, 0x0

    goto :goto_66

    :sswitch_51
    const-string v0, "android.permission-group.PHONE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    const/4 v0, 0x5

    goto :goto_66

    :sswitch_5b
    const-string v0, "android.permission-group.CONTACTS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    const/4 v0, 0x2

    goto :goto_66

    :cond_65
    :goto_65
    const/4 v0, -0x1

    :goto_66
    packed-switch v0, :pswitch_data_b8

    new-array v0, v2, [Ljava/lang/String;

    aput-object p0, v0, v1

    return-object v0

    .line 95
    :pswitch_6e
    sget-object p0, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_STORAGE:[Ljava/lang/String;

    return-object p0

    .line 93
    :pswitch_71
    sget-object p0, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_SMS:[Ljava/lang/String;

    return-object p0

    .line 91
    :pswitch_74
    sget-object p0, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_SENSORS:[Ljava/lang/String;

    return-object p0

    .line 85
    :pswitch_77
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-ge p0, v0, :cond_80

    .line 86
    sget-object p0, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_PHONE_BELOW_O:[Ljava/lang/String;

    return-object p0

    .line 88
    :cond_80
    sget-object p0, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_PHONE:[Ljava/lang/String;

    return-object p0

    .line 83
    :pswitch_83
    sget-object p0, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_MICROPHONE:[Ljava/lang/String;

    return-object p0

    .line 81
    :pswitch_86
    sget-object p0, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_LOCATION:[Ljava/lang/String;

    return-object p0

    .line 79
    :pswitch_89
    sget-object p0, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_CONTACTS:[Ljava/lang/String;

    return-object p0

    .line 77
    :pswitch_8c
    sget-object p0, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_CAMERA:[Ljava/lang/String;

    return-object p0

    .line 75
    :pswitch_8f
    sget-object p0, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_CALENDAR:[Ljava/lang/String;

    return-object p0

    :sswitch_data_92
    .sparse-switch
        -0x61be3c1f -> :sswitch_5b
        -0x540bd380 -> :sswitch_51
        -0x4a8ca134 -> :sswitch_47
        -0x440149cd -> :sswitch_3d
        0x1923928b -> :sswitch_33
        0x31640343 -> :sswitch_29
        0x32c9b10d -> :sswitch_1e
        0x5e404d38 -> :sswitch_14
        0x6b004ceb -> :sswitch_a
    .end sparse-switch

    :pswitch_data_b8
    .packed-switch 0x0
        :pswitch_8f
        :pswitch_8c
        :pswitch_89
        :pswitch_86
        :pswitch_83
        :pswitch_77
        :pswitch_74
        :pswitch_71
        :pswitch_6e
    .end packed-switch
.end method

###### Class com.lxj.xpopup.util.PermissionConstants.Permission (com.lxj.xpopup.util.PermissionConstants$Permission)
.class public interface abstract annotation Lcom/lxj/xpopup/util/PermissionConstants$Permission;
.super Ljava/lang/Object;
.source "PermissionConstants.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/util/PermissionConstants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "Permission"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation
