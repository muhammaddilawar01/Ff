###### Class com.jatodoshackers.returnsffh4v149.U (com.jatodoshackers.returnsffh4v149.U)
.class public final Lcom/jatodoshackers/returnsffh4v149/U;
.super Ljava/lang/Object;
.source "U.java"


# static fields
.field private static final CACHE_MS:J = 0x7530L

.field private static final CONFIG_URL:Ljava/lang/String; = "https://jatodosmods.com/wp-json/mkz-modules/v1/app-config"

.field private static final FALLBACK_URL:Ljava/lang/String; = "https://jatodosmods.com/getkey/"

.field private static volatile cachedAt:J

.field private static volatile cachedUrl:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 10
    const-string v0, "https://jatodosmods.com/getkey/"

    sput-object v0, Lcom/jatodoshackers/returnsffh4v149/U;->cachedUrl:Ljava/lang/String;

    .line 11
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/jatodoshackers/returnsffh4v149/U;->cachedAt:J

    .line 12
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getKeyUrl()Ljava/lang/String;
    .registers 7

    .prologue
    const/4 v6, 0x1

    .line 17
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 18
    sget-object v0, Lcom/jatodoshackers/returnsffh4v149/U;->cachedUrl:Ljava/lang/String;

    .line 19
    if-eqz v0, :cond_19

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_19

    sget-wide v4, Lcom/jatodoshackers/returnsffh4v149/U;->cachedAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x7530

    cmp-long v1, v2, v4

    if-gez v1, :cond_19

    .line 85
    :goto_18
    return-object v0

    .line 24
    :cond_19
    new-instance v1, Ljava/util/concurrent/FutureTask;

    new-instance v0, Lcom/jatodoshackers/returnsffh4v149/U$1;

    invoke-direct {v0}, Lcom/jatodoshackers/returnsffh4v149/U$1;-><init>()V

    invoke-direct {v1, v0}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 68
    new-instance v0, Ljava/lang/Thread;

    const-string v2, "JatoGetKeyUrl"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 69
    invoke-virtual {v0, v6}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 70
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 73
    const-wide/16 v2, 0xaf0

    :try_start_32
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/concurrent/FutureTask;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 74
    if-eqz v0, :cond_4f

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_4f

    .line 75
    sput-object v0, Lcom/jatodoshackers/returnsffh4v149/U;->cachedUrl:Ljava/lang/String;

    .line 76
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/jatodoshackers/returnsffh4v149/U;->cachedAt:J
    :try_end_4a
    .catch Ljava/lang/Throwable; {:try_start_32 .. :try_end_4a} :catch_4b

    goto :goto_18

    .line 80
    :catch_4b
    move-exception v0

    invoke-virtual {v1, v6}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    .line 83
    :cond_4f
    sget-object v0, Lcom/jatodoshackers/returnsffh4v149/U;->cachedUrl:Ljava/lang/String;

    if-eqz v0, :cond_5b

    sget-object v0, Lcom/jatodoshackers/returnsffh4v149/U;->cachedUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_5f

    :cond_5b
    const-string v0, "https://jatodosmods.com/getkey/"

    sput-object v0, Lcom/jatodoshackers/returnsffh4v149/U;->cachedUrl:Ljava/lang/String;

    .line 84
    :cond_5f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/jatodoshackers/returnsffh4v149/U;->cachedAt:J

    .line 85
    sget-object v0, Lcom/jatodoshackers/returnsffh4v149/U;->cachedUrl:Ljava/lang/String;

    goto :goto_18
.end method

###### Class com.jatodoshackers.returnsffh4v149.U.AnonymousClass1 (com.jatodoshackers.returnsffh4v149.U$1)
.class Lcom/jatodoshackers/returnsffh4v149/U$1;
.super Ljava/lang/Object;
.source "U.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jatodoshackers/returnsffh4v149/U;->getKeyUrl()Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable",
        "<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/jatodoshackers/returnsffh4v149/U$1;->call()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/String;
    .registers 9

    .prologue
    const/4 v3, 0x0

    .line 27
    .line 28
    const/4 v1, 0x0

    .line 29
    const/4 v2, 0x0

    .line 31
    :try_start_3
    new-instance v0, Ljava/net/URL;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "https://jatodosmods.com/wp-json/mkz-modules/v1/app-config?_="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 32
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_21} :catch_146
    .catchall {:try_start_3 .. :try_end_21} :catchall_103

    .line 33
    :try_start_21
    const-string v4, "GET"

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 34
    const/16 v4, 0x898

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 35
    const/16 v4, 0x898

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 36
    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 37
    const-string v4, "Accept"

    const-string v5, "application/json"

    invoke-virtual {v0, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_21 .. :try_end_3e} :catch_14c
    .catchall {:try_start_21 .. :try_end_3e} :catchall_13a

    move-result v4

    .line 40
    const/16 v5, 0xc8

    if-lt v4, v5, :cond_47

    const/16 v5, 0x12c

    if-lt v4, v5, :cond_59

    .line 61
    :cond_47
    if-eqz v3, :cond_4c

    :try_start_49
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4c
    .catch Ljava/lang/Throwable; {:try_start_49 .. :try_end_4c} :catch_118

    .line 62
    :cond_4c
    :goto_4c
    if-eqz v3, :cond_51

    :try_start_4e
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_51
    .catch Ljava/lang/Throwable; {:try_start_4e .. :try_end_51} :catch_11b

    .line 63
    :cond_51
    :goto_51
    if-eqz v0, :cond_56

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 40
    :cond_56
    const-string v0, "https://jatodosmods.com/getkey/"

    .line 59
    :goto_58
    return-object v0

    .line 42
    :cond_59
    :try_start_59
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    :try_end_5c
    .catch Ljava/lang/Throwable; {:try_start_59 .. :try_end_5c} :catch_14c
    .catchall {:try_start_59 .. :try_end_5c} :catchall_13a

    move-result-object v4

    .line 43
    :try_start_5d
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_62
    .catch Ljava/lang/Throwable; {:try_start_5d .. :try_end_62} :catch_151
    .catchall {:try_start_5d .. :try_end_62} :catchall_13f

    .line 44
    const/16 v1, 0x2000

    :try_start_64
    new-array v1, v1, [B

    .line 46
    :goto_66
    invoke-virtual {v4, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v5, -0x1

    if-ne v3, v5, :cond_99

    .line 50
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    const-string v5, "UTF-8"

    invoke-direct {v1, v3, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 51
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 52
    const-string v1, "get_key_url"

    const-string v5, "https://jatodosmods.com/getkey/"

    invoke-virtual {v3, v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_84
    .catch Ljava/lang/Throwable; {:try_start_64 .. :try_end_84} :catch_9e
    .catchall {:try_start_64 .. :try_end_84} :catchall_143

    move-result-object v1

    .line 53
    if-nez v1, :cond_b2

    .line 61
    if-eqz v4, :cond_8c

    :try_start_89
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_8c
    .catch Ljava/lang/Throwable; {:try_start_89 .. :try_end_8c} :catch_11e

    .line 62
    :cond_8c
    :goto_8c
    if-eqz v2, :cond_91

    :try_start_8e
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_91
    .catch Ljava/lang/Throwable; {:try_start_8e .. :try_end_91} :catch_121

    .line 63
    :cond_91
    :goto_91
    if-eqz v0, :cond_96

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 53
    :cond_96
    const-string v0, "https://jatodosmods.com/getkey/"

    goto :goto_58

    .line 47
    :cond_99
    const/4 v5, 0x0

    :try_start_9a
    invoke-virtual {v2, v1, v5, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_9d
    .catch Ljava/lang/Throwable; {:try_start_9a .. :try_end_9d} :catch_9e
    .catchall {:try_start_9a .. :try_end_9d} :catchall_143

    goto :goto_66

    :catch_9e
    move-exception v1

    move-object v1, v2

    .line 61
    :goto_a0
    if-eqz v4, :cond_a5

    :try_start_a2
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_a5
    .catch Ljava/lang/Throwable; {:try_start_a2 .. :try_end_a5} :catch_130

    .line 62
    :cond_a5
    :goto_a5
    if-eqz v1, :cond_aa

    :try_start_a7
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_aa
    .catch Ljava/lang/Throwable; {:try_start_a7 .. :try_end_aa} :catch_133

    .line 63
    :cond_aa
    :goto_aa
    if-eqz v0, :cond_af

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 59
    :cond_af
    const-string v0, "https://jatodosmods.com/getkey/"

    goto :goto_58

    .line 54
    :cond_b2
    :try_start_b2
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 55
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    :try_end_b9
    .catch Ljava/lang/Throwable; {:try_start_b2 .. :try_end_b9} :catch_9e
    .catchall {:try_start_b2 .. :try_end_b9} :catchall_143

    move-result v3

    if-nez v3, :cond_ce

    .line 61
    if-eqz v4, :cond_c1

    :try_start_be
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_c1
    .catch Ljava/lang/Throwable; {:try_start_be .. :try_end_c1} :catch_124

    .line 62
    :cond_c1
    :goto_c1
    if-eqz v2, :cond_c6

    :try_start_c3
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_c6
    .catch Ljava/lang/Throwable; {:try_start_c3 .. :try_end_c6} :catch_126

    .line 63
    :cond_c6
    :goto_c6
    if-eqz v0, :cond_cb

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 55
    :cond_cb
    const-string v0, "https://jatodosmods.com/getkey/"

    goto :goto_58

    .line 56
    :cond_ce
    :try_start_ce
    const-string v3, "https://"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_f1

    const-string v3, "http://"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    :try_end_db
    .catch Ljava/lang/Throwable; {:try_start_ce .. :try_end_db} :catch_9e
    .catchall {:try_start_ce .. :try_end_db} :catchall_143

    move-result v3

    if-nez v3, :cond_f1

    .line 61
    if-eqz v4, :cond_e3

    :try_start_e0
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_e3
    .catch Ljava/lang/Throwable; {:try_start_e0 .. :try_end_e3} :catch_128

    .line 62
    :cond_e3
    :goto_e3
    if-eqz v2, :cond_e8

    :try_start_e5
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_e8
    .catch Ljava/lang/Throwable; {:try_start_e5 .. :try_end_e8} :catch_12a

    .line 63
    :cond_e8
    :goto_e8
    if-eqz v0, :cond_ed

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 56
    :cond_ed
    const-string v0, "https://jatodosmods.com/getkey/"

    goto/16 :goto_58

    .line 61
    :cond_f1
    if-eqz v4, :cond_f6

    :try_start_f3
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_f6
    .catch Ljava/lang/Throwable; {:try_start_f3 .. :try_end_f6} :catch_12c

    .line 62
    :cond_f6
    :goto_f6
    if-eqz v2, :cond_fb

    :try_start_f8
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_fb
    .catch Ljava/lang/Throwable; {:try_start_f8 .. :try_end_fb} :catch_12e

    .line 63
    :cond_fb
    :goto_fb
    if-eqz v0, :cond_100

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_100
    move-object v0, v1

    .line 57
    goto/16 :goto_58

    .line 60
    :catchall_103
    move-exception v0

    move-object v1, v0

    move-object v2, v3

    move-object v4, v3

    move-object v5, v3

    .line 61
    :goto_108
    if-eqz v4, :cond_10d

    :try_start_10a
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_10d
    .catch Ljava/lang/Throwable; {:try_start_10a .. :try_end_10d} :catch_136

    .line 62
    :cond_10d
    :goto_10d
    if-eqz v2, :cond_112

    :try_start_10f
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_112
    .catch Ljava/lang/Throwable; {:try_start_10f .. :try_end_112} :catch_138

    .line 63
    :cond_112
    :goto_112
    if-eqz v5, :cond_117

    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 64
    :cond_117
    throw v1

    :catch_118
    move-exception v1

    goto/16 :goto_4c

    :catch_11b
    move-exception v1

    goto/16 :goto_51

    :catch_11e
    move-exception v1

    goto/16 :goto_8c

    :catch_121
    move-exception v1

    goto/16 :goto_91

    :catch_124
    move-exception v1

    goto :goto_c1

    :catch_126
    move-exception v1

    goto :goto_c6

    :catch_128
    move-exception v1

    goto :goto_e3

    :catch_12a
    move-exception v1

    goto :goto_e8

    :catch_12c
    move-exception v3

    goto :goto_f6

    :catch_12e
    move-exception v2

    goto :goto_fb

    :catch_130
    move-exception v2

    goto/16 :goto_a5

    :catch_133
    move-exception v1

    goto/16 :goto_aa

    :catch_136
    move-exception v0

    goto :goto_10d

    :catch_138
    move-exception v0

    goto :goto_112

    .line 60
    :catchall_13a
    move-exception v1

    move-object v2, v3

    move-object v4, v3

    move-object v5, v0

    goto :goto_108

    :catchall_13f
    move-exception v1

    move-object v2, v3

    move-object v5, v0

    goto :goto_108

    :catchall_143
    move-exception v1

    move-object v5, v0

    goto :goto_108

    :catch_146
    move-exception v0

    move-object v1, v3

    move-object v4, v3

    move-object v0, v3

    goto/16 :goto_a0

    :catch_14c
    move-exception v1

    move-object v1, v3

    move-object v4, v3

    goto/16 :goto_a0

    :catch_151
    move-exception v1

    move-object v1, v3

    goto/16 :goto_a0
.end method
