###### Class com.google.android.gms.internal.firebase_messaging.zzn (com.google.android.gms.internal.firebase_messaging.zzn)
.class public final Lcom/google/android/gms/internal/firebase_messaging/zzn;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/firebase_messaging/zzn$zza;
    }
.end annotation


# static fields
.field private static final zzk:Lcom/google/android/gms/internal/firebase_messaging/zzm;

.field private static final zzl:I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 11
    :try_start_0
    invoke-static {}, Lcom/google/android/gms/internal/firebase_messaging/zzn;->zzb()Ljava/lang/Integer;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_2a

    if-eqz v0, :cond_14

    .line 12
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x13

    if-lt v1, v2, :cond_14

    .line 13
    new-instance v1, Lcom/google/android/gms/internal/firebase_messaging/zzr;

    invoke-direct {v1}, Lcom/google/android/gms/internal/firebase_messaging/zzr;-><init>()V

    goto :goto_61

    .line 14
    :cond_14
    const-string v1, "com.google.devtools.build.android.desugar.runtime.twr_disable_mimic"

    invoke-static {v1}, Ljava/lang/Boolean;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_22

    .line 16
    new-instance v1, Lcom/google/android/gms/internal/firebase_messaging/zzq;

    invoke-direct {v1}, Lcom/google/android/gms/internal/firebase_messaging/zzq;-><init>()V

    goto :goto_61

    .line 17
    :cond_22
    new-instance v1, Lcom/google/android/gms/internal/firebase_messaging/zzn$zza;

    invoke-direct {v1}, Lcom/google/android/gms/internal/firebase_messaging/zzn$zza;-><init>()V
    :try_end_27
    .catchall {:try_start_6 .. :try_end_27} :catchall_28

    goto :goto_61

    :catchall_28
    move-exception v1

    goto :goto_2c

    :catchall_2a
    move-exception v1

    const/4 v0, 0x0

    .line 20
    :goto_2c
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-class v3, Lcom/google/android/gms/internal/firebase_messaging/zzn$zza;

    .line 21
    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit16 v4, v4, 0x85

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v4, "An error has occurred when initializing the try-with-resources desuguring strategy. The default strategy "

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "will be used. The error is: "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 22
    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 23
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintStream;)V

    .line 24
    new-instance v1, Lcom/google/android/gms/internal/firebase_messaging/zzn$zza;

    invoke-direct {v1}, Lcom/google/android/gms/internal/firebase_messaging/zzn$zza;-><init>()V

    .line 25
    :goto_61
    sput-object v1, Lcom/google/android/gms/internal/firebase_messaging/zzn;->zzk:Lcom/google/android/gms/internal/firebase_messaging/zzm;

    if-nez v0, :cond_67

    const/4 v0, 0x1

    goto :goto_6b

    .line 26
    :cond_67
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_6b
    sput v0, Lcom/google/android/gms/internal/firebase_messaging/zzn;->zzl:I

    return-void
.end method

.method public static zza(Ljava/lang/Throwable;Ljava/lang/Throwable;)V
    .registers 3

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/firebase_messaging/zzn;->zzk:Lcom/google/android/gms/internal/firebase_messaging/zzm;

    invoke-virtual {v0, p0, p1}, Lcom/google/android/gms/internal/firebase_messaging/zzm;->zza(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    return-void
.end method

.method private static zzb()Ljava/lang/Integer;
    .registers 4

    const/4 v0, 0x0

    .line 3
    :try_start_1
    const-string v1, "android.os.Build$VERSION"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 4
    const-string v2, "SDK_INT"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 5
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_13} :catch_14

    return-object v1

    :catch_14
    move-exception v1

    .line 7
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v3, "Failed to retrieve value from android.os.Build$VERSION.SDK_INT due to the following exception."

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 8
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v1, v2}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintStream;)V

    return-object v0
.end method

###### Class com.google.android.gms.internal.firebase_messaging.zzn.zza (com.google.android.gms.internal.firebase_messaging.zzn$zza)
.class final Lcom/google/android/gms/internal/firebase_messaging/zzn$zza;
.super Lcom/google/android/gms/internal/firebase_messaging/zzm;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/firebase_messaging/zzn;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "zza"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase_messaging/zzm;-><init>()V

    return-void
.end method


# virtual methods
.method public final zza(Ljava/lang/Throwable;Ljava/lang/Throwable;)V
    .registers 3

    return-void
.end method
