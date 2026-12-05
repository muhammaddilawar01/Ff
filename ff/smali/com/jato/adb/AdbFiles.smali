###### Class com.jato.adb.AdbFiles (com.jato.adb.AdbFiles)
.class final Lcom/jato/adb/AdbFiles;
.super Ljava/lang/Object;
.source "AdbFiles.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jato/adb/AdbFiles$Remote;,
        Lcom/jato/adb/AdbFiles$Result;
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static apply(Lcom/jato/adb/AdbFiles$Remote;Ljava/io/InputStream;Ljava/lang/String;)Lcom/jato/adb/AdbFiles$Result;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 21
    const-string v0, "sha256sum "

    invoke-static {p2}, Lcom/jato/adb/AdbFiles;->validateDestination(Ljava/lang/String;)V

    const/16 v1, 0x2f

    .line 22
    invoke-virtual {p2, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p2, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 23
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "/.jato-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".tmp"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 26
    :try_start_32
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "mkdir -p "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/jato/adb/AdbFiles;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " && test ! -d "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/jato/adb/AdbFiles;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Lcom/jato/adb/AdbFiles$Remote;->shell(Ljava/lang/String;)Ljava/lang/String;

    const/4 v1, 0x1

    .line 27
    new-array v4, v1, [J

    .line 28
    invoke-interface {p0, p1, v3, v4}, Lcom/jato/adb/AdbFiles$Remote;->push(Ljava/io/InputStream;Ljava/lang/String;[J)Ljava/lang/String;

    move-result-object p1

    .line 29
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcom/jato/adb/AdbFiles;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p0, v5}, Lcom/jato/adb/AdbFiles$Remote;->shell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, p1}, Lcom/jato/adb/AdbFiles;->requireHash(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "mv -f "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcom/jato/adb/AdbFiles;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/jato/adb/AdbFiles;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p0, v5}, Lcom/jato/adb/AdbFiles$Remote;->shell(Ljava/lang/String;)Ljava/lang/String;
    :try_end_92
    .catchall {:try_start_32 .. :try_end_92} :catchall_b4

    .line 32
    :try_start_92
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/jato/adb/AdbFiles;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/jato/adb/AdbFiles$Remote;->shell(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/jato/adb/AdbFiles;->requireHash(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    new-instance v0, Lcom/jato/adb/AdbFiles$Result;

    aget-wide v4, v4, v2

    invoke-direct {v0, p2, p1, v4, v5}, Lcom/jato/adb/AdbFiles$Result;-><init>(Ljava/lang/String;Ljava/lang/String;J)V
    :try_end_b0
    .catchall {:try_start_92 .. :try_end_b0} :catchall_b1

    return-object v0

    :catchall_b1
    move-exception p1

    move v2, v1

    goto :goto_b5

    :catchall_b4
    move-exception p1

    :goto_b5
    if-nez v2, :cond_cc

    .line 35
    :try_start_b7
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "rm -f "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcom/jato/adb/AdbFiles;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p2}, Lcom/jato/adb/AdbFiles$Remote;->shell(Ljava/lang/String;)Ljava/lang/String;
    :try_end_cc
    .catch Ljava/lang/Exception; {:try_start_b7 .. :try_end_cc} :catch_cc

    .line 36
    :catch_cc
    :cond_cc
    throw p1
.end method

.method private static header(Ljava/io/OutputStream;Ljava/lang/String;I)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    int-to-byte p1, p2

    shr-int/lit8 v0, p2, 0x8

    int-to-byte v0, v0

    shr-int/lit8 v1, p2, 0x10

    int-to-byte v1, v1

    shr-int/lit8 p2, p2, 0x18

    int-to-byte p2, p2

    const/4 v2, 0x4

    .line 80
    new-array v2, v2, [B

    const/4 v3, 0x0

    aput-byte p1, v2, v3

    const/4 p1, 0x1

    aput-byte v0, v2, p1

    const/4 p1, 0x2

    aput-byte v1, v2, p1

    const/4 p1, 0x3

    aput-byte p2, v2, p1

    invoke-virtual {p0, v2}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

.method static push(Lio/github/muntashirakon/adb/AdbConnection;Ljava/io/InputStream;Ljava/lang/String;[J)Ljava/lang/String;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 83
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    const/4 v1, 0x0

    .line 84
    :try_start_7
    const-string v2, "sync:"

    invoke-virtual {p0, v2}, Lio/github/muntashirakon/adb/AdbConnection;->open(Ljava/lang/String;)Lio/github/muntashirakon/adb/AdbStream;

    move-result-object p0
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_105

    .line 85
    :try_start_d
    invoke-virtual {p0}, Lio/github/muntashirakon/adb/AdbStream;->openOutputStream()Lio/github/muntashirakon/adb/AdbOutputStream;

    move-result-object v2

    new-instance v3, Ljava/io/DataInputStream;

    invoke-virtual {p0}, Lio/github/muntashirakon/adb/AdbStream;->openInputStream()Lio/github/muntashirakon/adb/AdbInputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 86
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v4, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, ",33188"

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    .line 87
    array-length v4, p2

    const/16 v5, 0x400

    if-gt v4, v5, :cond_f5

    .line 88
    const-string v4, "SEND"

    array-length v5, p2

    invoke-static {v2, v4, v5}, Lcom/jato/adb/AdbFiles;->header(Ljava/io/OutputStream;Ljava/lang/String;I)V

    invoke-virtual {v2, p2}, Ljava/io/OutputStream;->write([B)V

    const/high16 p2, 0x10000

    .line 89
    new-array v4, p2, [B

    .line 90
    :goto_44
    invoke-virtual {p1, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    const/4 v7, 0x0

    if-ne v5, v6, :cond_de

    .line 94
    const-string p1, "DONE"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v8, 0x3e8

    div-long/2addr v4, v8

    long-to-int p3, v4

    invoke-static {v2, p1, p3}, Lcom/jato/adb/AdbFiles;->header(Ljava/io/OutputStream;Ljava/lang/String;I)V

    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    const/4 p1, 0x4

    .line 95
    new-array p1, p1, [B

    invoke-virtual {v3, p1}, Ljava/io/DataInputStream;->readFully([B)V

    invoke-virtual {v3}, Ljava/io/DataInputStream;->readInt()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result p3

    .line 96
    new-instance v2, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v2, p1, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 97
    const-string p1, "FAIL"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9e

    if-ltz p3, :cond_9e

    if-le p3, p2, :cond_7e

    goto :goto_9e

    .line 98
    :cond_7e
    new-array p1, p3, [B

    invoke-virtual {v3, p1}, Ljava/io/DataInputStream;->readFully([B)V

    .line 99
    new-instance p2, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "O Android recusou o arquivo: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 101
    :cond_9e
    :goto_9e
    const-string p1, "OKAY"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_a4
    .catchall {:try_start_d .. :try_end_a4} :catchall_fd

    if-eqz p1, :cond_d6

    if-eqz p0, :cond_ab

    .line 102
    :try_start_a8
    invoke-virtual {p0}, Lio/github/muntashirakon/adb/AdbStream;->close()V
    :try_end_ab
    .catchall {:try_start_a8 .. :try_end_ab} :catchall_105

    .line 103
    :cond_ab
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p2

    array-length p3, p2

    :goto_b5
    if-lt v7, p3, :cond_bc

    .line 104
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 103
    :cond_bc
    aget-byte p0, p2, v7

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 p0, p0, 0xff

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%02x"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_b5

    .line 101
    :cond_d6
    :try_start_d6
    new-instance p1, Ljava/io/IOException;

    const-string p2, "O Android n\u00e3o confirmou o recebimento do arquivo."

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_de
    if-nez v5, :cond_e2

    goto/16 :goto_44

    .line 92
    :cond_e2
    const-string v6, "DATA"

    invoke-static {v2, v6, v5}, Lcom/jato/adb/AdbFiles;->header(Ljava/io/OutputStream;Ljava/lang/String;I)V

    invoke-virtual {v2, v4, v7, v5}, Ljava/io/OutputStream;->write([BII)V

    invoke-virtual {v0, v4, v7, v5}, Ljava/security/MessageDigest;->update([BII)V

    aget-wide v8, p3, v7

    int-to-long v5, v5

    add-long/2addr v8, v5

    aput-wide v8, p3, v7

    goto/16 :goto_44

    .line 87
    :cond_f5
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Caminho de destino muito longo."

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_fd
    .catchall {:try_start_d6 .. :try_end_fd} :catchall_fd

    :catchall_fd
    move-exception p1

    move-object v1, p1

    if-eqz p0, :cond_104

    .line 102
    :try_start_101
    invoke-virtual {p0}, Lio/github/muntashirakon/adb/AdbStream;->close()V

    :cond_104
    throw v1
    :try_end_105
    .catchall {:try_start_101 .. :try_end_105} :catchall_105

    :catchall_105
    move-exception p0

    if-eqz v1, :cond_10e

    if-eq v1, p0, :cond_10d

    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_10d
    move-object p0, v1

    :cond_10e
    throw p0
.end method

.method static quote(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "\'\"\'\"\'"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readText(Ljava/io/InputStream;I)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 75
    :goto_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_1c

    .line 76
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, p1, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p0

    :cond_1c
    const/4 v3, 0x0

    .line 75
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    if-gt v2, p1, :cond_27

    goto :goto_9

    :cond_27
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Resposta ADB excedeu o limite."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static remote(Lio/github/muntashirakon/adb/AdbConnection;)Lcom/jato/adb/AdbFiles$Remote;
    .registers 2

    .line 39
    new-instance v0, Lcom/jato/adb/AdbFiles$1;

    invoke-direct {v0, p0}, Lcom/jato/adb/AdbFiles$1;-><init>(Lio/github/muntashirakon/adb/AdbConnection;)V

    return-object v0
.end method

.method static requireHash(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 53
    const-string v0, "(?s)[a-fA-F0-9]{64}\\s+.*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v0, 0x0

    const/16 v1, 0x40

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1a

    return-void

    .line 54
    :cond_1a
    new-instance p0, Ljava/io/IOException;

    const-string p1, "A confer\u00eancia SHA-256 do arquivo n\u00e3o passou. Aplica\u00e7\u00e3o n\u00e3o confirmada."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static shell(Lio/github/muntashirakon/adb/AdbConnection;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 57
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 58
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "shell:( "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " ); jato_rc=$?; printf \'\\nJATO_EXIT_"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":%s\\n\' \"$jato_rc\""

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    .line 60
    :try_start_2c
    invoke-virtual {p0, p1}, Lio/github/muntashirakon/adb/AdbConnection;->open(Ljava/lang/String;)Lio/github/muntashirakon/adb/AdbStream;

    move-result-object p0
    :try_end_30
    .catchall {:try_start_2c .. :try_end_30} :catchall_b9

    .line 61
    :try_start_30
    invoke-virtual {p0}, Lio/github/muntashirakon/adb/AdbStream;->openInputStream()Lio/github/muntashirakon/adb/AdbInputStream;

    move-result-object p1

    const/high16 v3, 0x10000

    invoke-static {p1, v3}, Lcom/jato/adb/AdbFiles;->readText(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object p1
    :try_end_3a
    .catchall {:try_start_30 .. :try_end_3a} :catchall_b1

    if-eqz p0, :cond_3f

    .line 62
    :try_start_3c
    invoke-virtual {p0}, Lio/github/muntashirakon/adb/AdbStream;->close()V
    :try_end_3f
    .catchall {:try_start_3c .. :try_end_3f} :catchall_b9

    .line 63
    :cond_3f
    const-string p0, "\r"

    invoke-virtual {p1, p0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 64
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "\nJATO_EXIT_"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 65
    invoke-virtual {p0, p1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_a9

    .line 67
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 68
    const-string v1, "[0-9]{1,3}"

    invoke-virtual {p1, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a1

    const/4 v1, 0x0

    .line 69
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 70
    const-string v0, "0"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_85

    return-object p0

    :cond_85
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Android retornou erro "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 68
    :cond_a1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "C\u00f3digo de sa\u00edda ADB inv\u00e1lido."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 66
    :cond_a9
    new-instance p0, Ljava/io/IOException;

    const-string p1, "O Android n\u00e3o confirmou o t\u00e9rmino do comando."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_b1
    move-exception p1

    move-object v1, p1

    if-eqz p0, :cond_b8

    .line 62
    :try_start_b5
    invoke-virtual {p0}, Lio/github/muntashirakon/adb/AdbStream;->close()V

    :cond_b8
    throw v1
    :try_end_b9
    .catchall {:try_start_b5 .. :try_end_b9} :catchall_b9

    :catchall_b9
    move-exception p0

    if-eqz v1, :cond_c2

    if-eq v1, p0, :cond_c1

    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c1
    move-object p0, v1

    :cond_c2
    throw p0
.end method

.method static validateDestination(Ljava/lang/String;)V
    .registers 5

    if-eqz p0, :cond_4e

    .line 45
    const-string v0, "/storage/emulated/0/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "/sdcard/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 46
    :cond_12
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4e

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_4e

    const/16 v2, 0xa

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_4e

    const/16 v2, 0xd

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_4e

    .line 48
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    :goto_36
    if-lt v1, v0, :cond_39

    return-void

    :cond_39
    aget-object v2, p0, v1

    const-string v3, ".."

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_46

    add-int/lit8 v1, v1, 0x1

    goto :goto_36

    :cond_46
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "O destino n\u00e3o pode conter .."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 47
    :cond_4e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Informe o caminho completo do arquivo no armazenamento do celular."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

###### Class com.jato.adb.AdbFiles.AnonymousClass1 (com.jato.adb.AdbFiles$1)
.class Lcom/jato/adb/AdbFiles$1;
.super Ljava/lang/Object;
.source "AdbFiles.java"

# interfaces
.implements Lcom/jato/adb/AdbFiles$Remote;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jato/adb/AdbFiles;->remote(Lio/github/muntashirakon/adb/AdbConnection;)Lcom/jato/adb/AdbFiles$Remote;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$connection:Lio/github/muntashirakon/adb/AdbConnection;


# direct methods
.method constructor <init>(Lio/github/muntashirakon/adb/AdbConnection;)V
    .registers 2

    .line 39
    iput-object p1, p0, Lcom/jato/adb/AdbFiles$1;->val$connection:Lio/github/muntashirakon/adb/AdbConnection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public push(Ljava/io/InputStream;Ljava/lang/String;[J)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 41
    iget-object p0, p0, Lcom/jato/adb/AdbFiles$1;->val$connection:Lio/github/muntashirakon/adb/AdbConnection;

    invoke-static {p0, p1, p2, p3}, Lcom/jato/adb/AdbFiles;->push(Lio/github/muntashirakon/adb/AdbConnection;Ljava/io/InputStream;Ljava/lang/String;[J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public shell(Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 40
    iget-object p0, p0, Lcom/jato/adb/AdbFiles$1;->val$connection:Lio/github/muntashirakon/adb/AdbConnection;

    invoke-static {p0, p1}, Lcom/jato/adb/AdbFiles;->shell(Lio/github/muntashirakon/adb/AdbConnection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

###### Class com.jato.adb.AdbFiles.Remote (com.jato.adb.AdbFiles$Remote)
.class interface abstract Lcom/jato/adb/AdbFiles$Remote;
.super Ljava/lang/Object;
.source "AdbFiles.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jato/adb/AdbFiles;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Remote"
.end annotation


# virtual methods
.method public abstract push(Ljava/io/InputStream;Ljava/lang/String;[J)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public abstract shell(Ljava/lang/String;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

###### Class com.jato.adb.AdbFiles.Result (com.jato.adb.AdbFiles$Result)
.class final Lcom/jato/adb/AdbFiles$Result;
.super Ljava/lang/Object;
.source "AdbFiles.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jato/adb/AdbFiles;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Result"
.end annotation


# instance fields
.field final bytes:J

.field final path:Ljava/lang/String;

.field final sha256:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;J)V
    .registers 5

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jato/adb/AdbFiles$Result;->path:Ljava/lang/String;

    iput-object p2, p0, Lcom/jato/adb/AdbFiles$Result;->sha256:Ljava/lang/String;

    iput-wide p3, p0, Lcom/jato/adb/AdbFiles$Result;->bytes:J

    return-void
.end method
