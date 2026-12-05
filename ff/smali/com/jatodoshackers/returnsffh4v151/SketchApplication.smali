###### Class com.jatodoshackers.returnsffh4v151.SketchApplication (com.jatodoshackers.returnsffh4v151.SketchApplication)
.class public Lcom/jatodoshackers/returnsffh4v151/SketchApplication;
.super Landroid/app/Application;
.source "SketchApplication.java"


# static fields
.field private static mApplicationContext:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 9
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method public static getContext()Landroid/content/Context;
    .registers 1

    .prologue
    .line 14
    sget-object v0, Lcom/jatodoshackers/returnsffh4v151/SketchApplication;->mApplicationContext:Landroid/content/Context;

    return-object v0
.end method


# virtual methods
.method public onCreate()V
    .registers 2

    .prologue
    .line 19
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v151/SketchApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/jatodoshackers/returnsffh4v151/SketchApplication;->mApplicationContext:Landroid/content/Context;

    .line 22
    new-instance v0, Lcom/jatodoshackers/returnsffh4v151/SketchApplication$1;

    invoke-direct {v0, p0}, Lcom/jatodoshackers/returnsffh4v151/SketchApplication$1;-><init>(Lcom/jatodoshackers/returnsffh4v151/SketchApplication;)V

    .line 21
    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 34
    invoke-static {}, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->startLogging()V

    .line 35
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 36
    return-void
.end method

###### Class com.jatodoshackers.returnsffh4v151.SketchApplication.AnonymousClass1 (com.jatodoshackers.returnsffh4v151.SketchApplication$1)
.class Lcom/jatodoshackers/returnsffh4v151/SketchApplication$1;
.super Ljava/lang/Object;
.source "SketchApplication.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v151/SketchApplication;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jatodoshackers/returnsffh4v151/SketchApplication;


# direct methods
.method constructor <init>(Lcom/jatodoshackers/returnsffh4v151/SketchApplication;)V
    .registers 2

    .prologue
    .line 22
    iput-object p1, p0, Lcom/jatodoshackers/returnsffh4v151/SketchApplication$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/SketchApplication;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 6

    .prologue
    .line 25
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/SketchApplication$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/SketchApplication;

    invoke-virtual {v1}, Lcom/jatodoshackers/returnsffh4v151/SketchApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/jatodoshackers/returnsffh4v151/DebugActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 26
    const v1, 0x10008000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 27
    const-string v1, "error"

    invoke-static {p2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 28
    iget-object v1, p0, Lcom/jatodoshackers/returnsffh4v151/SketchApplication$1;->this$0:Lcom/jatodoshackers/returnsffh4v151/SketchApplication;

    invoke-virtual {v1, v0}, Lcom/jatodoshackers/returnsffh4v151/SketchApplication;->startActivity(Landroid/content/Intent;)V

    .line 29
    invoke-static {p2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/SketchLogger;->broadcastLog(Ljava/lang/String;)V

    .line 30
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 31
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 32
    return-void
.end method
