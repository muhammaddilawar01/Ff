###### Class com.jatodoshackers.returnsffh4v151.SketchLogger (com.jatodoshackers.returnsffh4v151.SketchLogger)
.class public Lcom/jatodoshackers/returnsffh4v151/SketchLogger;
.super Ljava/lang/Object;
.source "SketchLogger.java"


# static fields
.field private static volatile isRunning:Z

.field private static loggerThread:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 23
    const/4 v0, 0x0

    sput-boolean v0, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->isRunning:Z

    .line 24
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/SketchLogger$1;

    invoke-direct {v0}, Lcom/jatodoshackers/returnsffh4v151/SketchLogger$1;-><init>()V

    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->loggerThread:Ljava/lang/Thread;

    .line 50
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Z)V
    .registers 1

    .prologue
    .line 23
    sput-boolean p0, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->isRunning:Z

    return-void
.end method

.method static synthetic access$1()Z
    .registers 1

    .prologue
    .line 23
    sget-boolean v0, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->isRunning:Z

    return v0
.end method

.method public static broadcastLog(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 70
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/SketchApplication;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 72
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 73
    const-string v2, "pro.sketchware.ACTION_NEW_DEBUG_LOG"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 74
    const-string v2, "log"

    invoke-virtual {v1, v2, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 75
    const-string v2, "packageName"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 76
    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 77
    return-void
.end method

.method public static declared-synchronized startLogging()V
    .registers 2

    .prologue
    .line 53
    const-class v1, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;

    monitor-enter v1

    :try_start_3
    sget-boolean v0, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->isRunning:Z

    if-nez v0, :cond_e

    .line 54
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->loggerThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_14

    .line 58
    :goto_c
    monitor-exit v1

    return-void

    .line 56
    :cond_e
    :try_start_e
    const-string v0, "Logger already running"

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->broadcastLog(Ljava/lang/String;)V
    :try_end_13
    .catchall {:try_start_e .. :try_end_13} :catchall_14

    goto :goto_c

    .line 53
    :catchall_14
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static declared-synchronized stopLogging()V
    .registers 2

    .prologue
    .line 61
    const-class v1, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;

    monitor-enter v1

    :try_start_3
    sget-boolean v0, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->isRunning:Z

    if-eqz v0, :cond_11

    .line 62
    const/4 v0, 0x0

    sput-boolean v0, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->isRunning:Z

    .line 63
    const-string v0, "Stopping logger by user request."

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->broadcastLog(Ljava/lang/String;)V
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_17

    .line 67
    :goto_f
    monitor-exit v1

    return-void

    .line 65
    :cond_11
    :try_start_11
    const-string v0, "Logger not running"

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->broadcastLog(Ljava/lang/String;)V
    :try_end_16
    .catchall {:try_start_11 .. :try_end_16} :catchall_17

    goto :goto_f

    .line 61
    :catchall_17
    move-exception v0

    monitor-exit v1

    throw v0
.end method

###### Class com.jatodoshackers.returnsffh4v151.SketchLogger.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.SketchLogger$1)
.class Lcom/jatodoshackers/returnsffh4v151/SketchLogger$1;
.super Ljava/lang/Thread;
.source "SketchLogger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jatodoshackers/returnsffh4v151/SketchLogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 24
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 27
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->access$0(Z)V

    .line 30
    :try_start_4
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const-string v1, "logcat -c"

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    .line 31
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const-string v1, "logcat"

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_16} :catch_5f

    move-result-object v0

    .line 33
    const/4 v1, 0x0

    :try_start_18
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_26
    .catchall {:try_start_18 .. :try_end_26} :catchall_5b

    .line 34
    :try_start_26
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    .line 36
    :cond_2a
    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->broadcastLog(Ljava/lang/String;)V

    .line 37
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->access$1()Z

    move-result v0

    if-eqz v0, :cond_39

    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2a

    .line 39
    :cond_39
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->access$1()Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 40
    const-string v0, "Logger got killed. Restarting."

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->broadcastLog(Ljava/lang/String;)V

    .line 41
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->startLogging()V
    :try_end_47
    .catchall {:try_start_26 .. :try_end_47} :catchall_53

    .line 45
    :goto_47
    if-eqz v2, :cond_4c

    :try_start_49
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_4c
    .catchall {:try_start_49 .. :try_end_4c} :catchall_5b

    .line 49
    :cond_4c
    :goto_4c
    return-void

    .line 43
    :cond_4d
    :try_start_4d
    const-string v0, "Logger stopped."

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->broadcastLog(Ljava/lang/String;)V
    :try_end_52
    .catchall {:try_start_4d .. :try_end_52} :catchall_53

    goto :goto_47

    .line 45
    :catchall_53
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_5a

    :try_start_57
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    :cond_5a
    throw v1
    :try_end_5b
    .catchall {:try_start_57 .. :try_end_5b} :catchall_5b

    :catchall_5b
    move-exception v0

    if-nez v1, :cond_68

    :goto_5e
    :try_start_5e
    throw v0
    :try_end_5f
    .catch Ljava/io/IOException; {:try_start_5e .. :try_end_5f} :catch_5f

    .line 46
    :catch_5f
    move-exception v0

    .line 47
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->broadcastLog(Ljava/lang/String;)V

    goto :goto_4c

    .line 45
    :cond_68
    if-eq v1, v0, :cond_6d

    :try_start_6a
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
    :try_end_6d
    .catch Ljava/io/IOException; {:try_start_6a .. :try_end_6d} :catch_5f

    :cond_6d
    move-object v0, v1

    goto :goto_5e
.end method
