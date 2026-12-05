###### Class com.google.firebase.iid.zzaz (com.google.firebase.iid.zzaz)
.class final Lcom/google/firebase/iid/zzaz;
.super Ljava/lang/Object;


# instance fields
.field private final zzar:Lcom/google/firebase/iid/zzav;
    .annotation build Landroidx/annotation/GuardedBy;
        value = "itself"
    .end annotation
.end field

.field private zzdp:I
    .annotation build Landroidx/annotation/GuardedBy;
        value = "this"
    .end annotation
.end field

.field private final zzdq:Ljava/util/Map;
    .annotation build Landroidx/annotation/GuardedBy;
        value = "this"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/google/android/gms/tasks/TaskCompletionSource<",
            "Ljava/lang/Void;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/google/firebase/iid/zzav;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lcom/google/firebase/iid/zzaz;->zzdp:I

    .line 3
    new-instance v0, Landroidx/collection/ArrayMap;

    invoke-direct {v0}, Landroidx/collection/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/google/firebase/iid/zzaz;->zzdq:Ljava/util/Map;

    .line 4
    iput-object p1, p0, Lcom/google/firebase/iid/zzaz;->zzar:Lcom/google/firebase/iid/zzav;

    return-void
.end method

.method private static zza(Lcom/google/firebase/iid/FirebaseInstanceId;Ljava/lang/String;)Z
    .registers 8
    .annotation build Landroidx/annotation/WorkerThread;
    .end annotation

    .line 55
    const-string v0, "FirebaseInstanceId"

    const-string v1, "!"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 56
    array-length v1, p1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v1, v2, :cond_76

    const/4 v1, 0x0

    .line 57
    aget-object v2, p1, v1

    .line 58
    aget-object p1, p1, v3

    .line 59
    :try_start_12
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/16 v5, 0x53

    if-eq v4, v5, :cond_29

    const/16 v5, 0x55

    if-eq v4, v5, :cond_1f

    goto :goto_33

    :cond_1f
    const-string v4, "U"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33

    const/4 v2, 0x1

    goto :goto_34

    :cond_29
    const-string v4, "S"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33

    const/4 v2, 0x0

    goto :goto_34

    :cond_33
    :goto_33
    const/4 v2, -0x1

    :goto_34
    if-eqz v2, :cond_48

    if-eq v2, v3, :cond_39

    goto :goto_76

    .line 63
    :cond_39
    invoke-virtual {p0, p1}, Lcom/google/firebase/iid/FirebaseInstanceId;->zzc(Ljava/lang/String;)V

    .line 64
    invoke-static {}, Lcom/google/firebase/iid/FirebaseInstanceId;->zzm()Z

    move-result p0

    if-eqz p0, :cond_76

    .line 65
    const-string p0, "unsubscribe operation succeeded"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_76

    .line 60
    :cond_48
    invoke-virtual {p0, p1}, Lcom/google/firebase/iid/FirebaseInstanceId;->zzb(Ljava/lang/String;)V

    .line 61
    invoke-static {}, Lcom/google/firebase/iid/FirebaseInstanceId;->zzm()Z

    move-result p0

    if-eqz p0, :cond_76

    .line 62
    const-string p0, "subscribe operation succeeded"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_56
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_56} :catch_57

    goto :goto_76

    :catch_57
    move-exception p0

    .line 68
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const-string v2, "Topic sync failed: "

    if-eqz p1, :cond_6d

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_72

    :cond_6d
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_72
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_76
    :goto_76
    return v3
.end method

.method private final zzap()Ljava/lang/String;
    .registers 4
    .annotation build Landroidx/annotation/GuardedBy;
        value = "this"
    .end annotation

    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 36
    iget-object v0, p0, Lcom/google/firebase/iid/zzaz;->zzar:Lcom/google/firebase/iid/zzav;

    monitor-enter v0

    .line 37
    :try_start_3
    iget-object v1, p0, Lcom/google/firebase/iid/zzaz;->zzar:Lcom/google/firebase/iid/zzav;

    invoke-virtual {v1}, Lcom/google/firebase/iid/zzav;->zzai()Ljava/lang/String;

    move-result-object v1

    .line 38
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_27

    .line 39
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_25

    .line 41
    const-string v0, ","

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 43
    array-length v1, v0

    const/4 v2, 0x1

    if-le v1, v2, :cond_25

    aget-object v1, v0, v2

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_25

    .line 44
    aget-object v0, v0, v2

    return-object v0

    :cond_25
    const/4 v0, 0x0

    return-object v0

    :catchall_27
    move-exception v1

    .line 38
    :try_start_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_27

    throw v1
.end method

.method private final declared-synchronized zzk(Ljava/lang/String;)Z
    .registers 7

    monitor-enter p0

    .line 46
    :try_start_1
    iget-object v0, p0, Lcom/google/firebase/iid/zzaz;->zzar:Lcom/google/firebase/iid/zzav;

    monitor-enter v0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_55

    .line 47
    :try_start_4
    iget-object v1, p0, Lcom/google/firebase/iid/zzaz;->zzar:Lcom/google/firebase/iid/zzav;

    invoke-virtual {v1}, Lcom/google/firebase/iid/zzav;->zzai()Ljava/lang/String;

    move-result-object v1

    .line 48
    const-string v2, ","

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_1b

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_21

    :cond_1b
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    move-object v2, v3

    :goto_21
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4e

    .line 49
    const-string v2, ","

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_38

    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_3d

    :cond_38
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_3d
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    .line 50
    invoke-virtual {v1, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 51
    iget-object v1, p0, Lcom/google/firebase/iid/zzaz;->zzar:Lcom/google/firebase/iid/zzav;

    invoke-virtual {v1, p1}, Lcom/google/firebase/iid/zzav;->zzf(Ljava/lang/String;)V

    .line 52
    monitor-exit v0
    :try_end_4b
    .catchall {:try_start_4 .. :try_end_4b} :catchall_52

    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 53
    :cond_4e
    :try_start_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_4e .. :try_end_4f} :catchall_52

    monitor-exit p0

    const/4 p1, 0x0

    return p1

    :catchall_52
    move-exception p1

    .line 54
    :try_start_53
    monitor-exit v0
    :try_end_54
    .catchall {:try_start_53 .. :try_end_54} :catchall_52

    :try_start_54
    throw p1

    :catchall_55
    move-exception p1

    monitor-exit p0
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_55

    throw p1
.end method


# virtual methods
.method final declared-synchronized zza(Ljava/lang/String;)Lcom/google/android/gms/tasks/Task;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/google/android/gms/tasks/Task<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 6
    :try_start_1
    iget-object v0, p0, Lcom/google/firebase/iid/zzaz;->zzar:Lcom/google/firebase/iid/zzav;

    monitor-enter v0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_62

    .line 7
    :try_start_4
    iget-object v1, p0, Lcom/google/firebase/iid/zzaz;->zzar:Lcom/google/firebase/iid/zzav;

    invoke-virtual {v1}, Lcom/google/firebase/iid/zzav;->zzai()Ljava/lang/String;

    move-result-object v1

    .line 8
    iget-object v2, p0, Lcom/google/firebase/iid/zzaz;->zzar:Lcom/google/firebase/iid/zzav;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v3, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/google/firebase/iid/zzav;->zzf(Ljava/lang/String;)V

    .line 9
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_4 .. :try_end_37} :catchall_5f

    .line 10
    :try_start_37
    new-instance p1, Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-direct {p1}, Lcom/google/android/gms/tasks/TaskCompletionSource;-><init>()V

    .line 11
    iget-object v0, p0, Lcom/google/firebase/iid/zzaz;->zzdq:Ljava/util/Map;

    .line 12
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_46

    const/4 v1, 0x0

    goto :goto_4f

    .line 13
    :cond_46
    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 14
    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    .line 15
    :goto_4f
    iget v2, p0, Lcom/google/firebase/iid/zzaz;->zzdp:I

    add-int/2addr v2, v1

    .line 16
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->getTask()Lcom/google/android/gms/tasks/Task;

    move-result-object p1
    :try_end_5d
    .catchall {:try_start_37 .. :try_end_5d} :catchall_62

    monitor-exit p0

    return-object p1

    :catchall_5f
    move-exception p1

    .line 9
    :try_start_60
    monitor-exit v0
    :try_end_61
    .catchall {:try_start_60 .. :try_end_61} :catchall_5f

    :try_start_61
    throw p1

    :catchall_62
    move-exception p1

    monitor-exit p0
    :try_end_64
    .catchall {:try_start_61 .. :try_end_64} :catchall_62

    throw p1
.end method

.method final declared-synchronized zzao()Z
    .registers 2

    monitor-enter p0

    .line 18
    :try_start_1
    invoke-direct {p0}, Lcom/google/firebase/iid/zzaz;->zzap()Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_c

    monitor-exit p0

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0

    :catchall_c
    move-exception v0

    :try_start_d
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_c

    throw v0
.end method

.method final zzc(Lcom/google/firebase/iid/FirebaseInstanceId;)Z
    .registers 6
    .annotation build Landroidx/annotation/WorkerThread;
    .end annotation

    .line 19
    :cond_0
    :goto_0
    monitor-enter p0

    .line 20
    :try_start_1
    invoke-direct {p0}, Lcom/google/firebase/iid/zzaz;->zzap()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_17

    .line 22
    invoke-static {}, Lcom/google/firebase/iid/FirebaseInstanceId;->zzm()Z

    move-result p1

    if-eqz p1, :cond_15

    .line 23
    const-string p1, "FirebaseInstanceId"

    const-string v0, "topic sync succeeded"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 24
    :cond_15
    monitor-exit p0

    return v1

    .line 25
    :cond_17
    monitor-exit p0
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_42

    .line 26
    invoke-static {p1, v0}, Lcom/google/firebase/iid/zzaz;->zza(Lcom/google/firebase/iid/FirebaseInstanceId;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_20

    const/4 p1, 0x0

    return p1

    .line 28
    :cond_20
    monitor-enter p0

    .line 29
    :try_start_21
    iget-object v2, p0, Lcom/google/firebase/iid/zzaz;->zzdq:Ljava/util/Map;

    iget v3, p0, Lcom/google/firebase/iid/zzaz;->zzdp:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/tasks/TaskCompletionSource;

    .line 30
    invoke-direct {p0, v0}, Lcom/google/firebase/iid/zzaz;->zzk(Ljava/lang/String;)Z

    .line 31
    iget v0, p0, Lcom/google/firebase/iid/zzaz;->zzdp:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/google/firebase/iid/zzaz;->zzdp:I

    .line 32
    monitor-exit p0
    :try_end_38
    .catchall {:try_start_21 .. :try_end_38} :catchall_3f

    if-eqz v2, :cond_0

    const/4 v0, 0x0

    .line 34
    invoke-virtual {v2, v0}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setResult(Ljava/lang/Object;)V

    goto :goto_0

    :catchall_3f
    move-exception p1

    .line 32
    :try_start_40
    monitor-exit p0
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_3f

    throw p1

    :catchall_42
    move-exception p1

    .line 25
    :try_start_43
    monitor-exit p0
    :try_end_44
    .catchall {:try_start_43 .. :try_end_44} :catchall_42

    throw p1
.end method
