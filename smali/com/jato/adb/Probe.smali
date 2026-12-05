###### Class com.jato.adb.Probe (com.jato.adb.Probe)
.class final Lcom/jato/adb/Probe;
.super Ljava/lang/Object;
.source "Probe.java"


# instance fields
.field final androidVersion:Ljava/lang/String;

.field final model:Ljava/lang/String;

.field final uid:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput-object p1, p0, Lcom/jato/adb/Probe;->uid:Ljava/lang/String;

    .line 10
    iput-object p2, p0, Lcom/jato/adb/Probe;->model:Ljava/lang/String;

    .line 11
    iput-object p3, p0, Lcom/jato/adb/Probe;->androidVersion:Ljava/lang/String;

    return-void
.end method

.method static command(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 15
    const-string v0, "[a-f0-9]{32}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 16
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "shell:printf \'JATO_BEGIN_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\\n\'; id -u; getprop ro.product.model; getprop ro.build.version.release; printf \'JATO_END_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\\n\'"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 15
    :cond_24
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Nonce inv\u00e1lido"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static parse(Ljava/lang/String;Ljava/lang/String;)Lcom/jato/adb/Probe;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    const-string v0, "\r"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\n"

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 22
    array-length v0, p0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_9f

    const/4 v0, 0x0

    aget-object v0, p0, v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "JATO_BEGIN_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9f

    const/4 v0, 0x4

    .line 23
    aget-object v0, p0, v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "JATO_END_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9f

    const/4 p1, 0x1

    .line 26
    aget-object v0, p0, p1

    const-string v1, "2000"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_71

    aget-object v0, p0, p1

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5b

    goto :goto_71

    .line 27
    :cond_5b
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "A resposta n\u00e3o veio de uma sess\u00e3o ADB shell/root: UID "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object p0, p0, p1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_71
    :goto_71
    const/4 v0, 0x2

    .line 29
    aget-object v1, p0, v0

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_97

    const/4 v1, 0x3

    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_97

    .line 32
    new-instance v2, Lcom/jato/adb/Probe;

    aget-object p1, p0, p1

    aget-object v0, p0, v0

    aget-object p0, p0, v1

    invoke-direct {v2, p1, v0, p0}, Lcom/jato/adb/Probe;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    .line 30
    :cond_97
    new-instance p0, Ljava/io/IOException;

    const-string p1, "O Android n\u00e3o retornou o modelo ou a vers\u00e3o."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 24
    :cond_9f
    new-instance p0, Ljava/io/IOException;

    const-string p1, "O ADB n\u00e3o devolveu a resposta completa desta verifica\u00e7\u00e3o."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
