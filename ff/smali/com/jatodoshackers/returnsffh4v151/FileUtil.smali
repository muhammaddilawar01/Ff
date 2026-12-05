###### Class com.jatodoshackers.returnsffh4v151.FileUtil (com.jatodoshackers.returnsffh4v151.FileUtil)
.class public Lcom/jatodoshackers/returnsffh4v151/FileUtil;
.super Ljava/lang/Object;
.source "FileUtil.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I
    .registers 7

    .prologue
    .line 373
    iget v1, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 374
    iget v2, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 375
    const/4 v0, 0x1

    .line 377
    if-gt v2, p2, :cond_9

    if-le v1, p1, :cond_15

    .line 378
    :cond_9
    div-int/lit8 v2, v2, 0x2

    .line 379
    div-int/lit8 v1, v1, 0x2

    .line 381
    :goto_d
    div-int v3, v2, v0

    if-lt v3, p2, :cond_15

    div-int v3, v1, v0

    if-ge v3, p1, :cond_16

    .line 386
    :cond_15
    return v0

    .line 382
    :cond_16
    mul-int/lit8 v0, v0, 0x2

    goto :goto_d
.end method

.method public static convertUriToFilePath(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .registers 10

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x1

    const/4 v1, 0x0

    .line 245
    .line 246
    invoke-static {p0, p1}, Landroid/provider/DocumentsContract;->isDocumentUri(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_da

    .line 247
    invoke-static {p1}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isExternalStorageDocument(Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_49

    .line 248
    invoke-static {p1}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 249
    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 250
    aget-object v2, v0, v7

    .line 252
    const-string v3, "primary"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_101

    .line 253
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v0, v0, v6

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 303
    :goto_40
    if-eqz v0, :cond_48

    .line 305
    :try_start_42
    const-string v2, "UTF-8"

    invoke-static {v0, v2}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_47} :catch_fe

    move-result-object v1

    .line 310
    :cond_48
    :goto_48
    return-object v1

    .line 255
    :cond_49
    invoke-static {p1}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isDownloadsDocument(Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_9a

    .line 256
    invoke-static {p1}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 257
    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 258
    aget-object v3, v2, v7

    .line 260
    const-string v4, "raw"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_66

    .line 261
    aget-object v1, v2, v6

    goto :goto_48

    .line 262
    :cond_66
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1d

    if-lt v4, v5, :cond_83

    const-string v4, "msf"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_83

    .line 264
    new-array v0, v6, [Ljava/lang/String;

    .line 265
    aget-object v2, v2, v6

    aput-object v2, v0, v7

    .line 268
    sget-object v2, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const-string v3, "_id=?"

    invoke-static {p0, v2, v3, v0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_40

    .line 272
    :cond_83
    const-string v2, "content://downloads/public_downloads"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-static {v2, v4, v5}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    .line 274
    invoke-static {p0, v0, v1, v1}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_40

    .line 276
    :cond_9a
    invoke-static {p1}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isMediaDocument(Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_101

    .line 277
    invoke-static {p1}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 278
    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 279
    aget-object v0, v2, v7

    .line 282
    const-string v3, "image"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c4

    .line 283
    sget-object v0, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 291
    :goto_b6
    new-array v3, v6, [Ljava/lang/String;

    .line 292
    aget-object v2, v2, v6

    aput-object v2, v3, v7

    .line 295
    const-string v2, "_id=?"

    invoke-static {p0, v0, v2, v3}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_40

    .line 284
    :cond_c4
    const-string v3, "video"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_cf

    .line 285
    sget-object v0, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    goto :goto_b6

    .line 286
    :cond_cf
    const-string v3, "audio"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_104

    .line 287
    sget-object v0, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    goto :goto_b6

    .line 297
    :cond_da
    const-string v0, "content"

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_ec

    .line 298
    invoke-static {p0, p1, v1, v1}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_40

    .line 299
    :cond_ec
    const-string v0, "file"

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_101

    .line 300
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_40

    .line 307
    :catch_fe
    move-exception v0

    goto/16 :goto_48

    :cond_101
    move-object v0, v1

    goto/16 :goto_40

    :cond_104
    move-object v0, v1

    goto :goto_b6
.end method

.method public static copyDir(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    .prologue
    .line 144
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 145
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 146
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 147
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_17

    .line 148
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 150
    :cond_17
    array-length v2, v1

    const/4 v0, 0x0

    :goto_19
    if-lt v0, v2, :cond_1c

    .line 157
    return-void

    .line 150
    :cond_1c
    aget-object v3, v1, v0

    .line 151
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_49

    .line 152
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->copyFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    :cond_46
    :goto_46
    add-int/lit8 v0, v0, 0x1

    goto :goto_19

    .line 153
    :cond_49
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_46

    .line 154
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->copyDir(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_46
.end method

.method public static copyFile(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 107
    invoke-static {p0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isExistFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 141
    :cond_7
    :goto_7
    return-void

    .line 108
    :cond_8
    invoke-static {p1}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->createNewFile(Ljava/lang/String;)V

    .line 114
    :try_start_b
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_10} :catch_70
    .catchall {:try_start_b .. :try_end_10} :catchall_4e

    .line 115
    :try_start_10
    new-instance v1, Ljava/io/FileOutputStream;

    const/4 v0, 0x0

    invoke-direct {v1, p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;Z)V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_16} :catch_74
    .catchall {:try_start_10 .. :try_end_16} :catchall_6b

    .line 117
    const/16 v0, 0x400

    :try_start_18
    new-array v0, v0, [B

    .line 120
    :goto_1a
    invoke-virtual {v3, v0}, Ljava/io/FileInputStream;->read([B)I
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_1d} :catch_35
    .catchall {:try_start_18 .. :try_end_1d} :catchall_6e

    move-result v2

    if-gtz v2, :cond_30

    .line 126
    if-eqz v3, :cond_25

    .line 128
    :try_start_22
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_25} :catch_66

    .line 133
    :cond_25
    :goto_25
    if-eqz v1, :cond_7

    .line 135
    :try_start_27
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_2a} :catch_2b

    goto :goto_7

    .line 136
    :catch_2b
    move-exception v0

    .line 137
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_7

    .line 121
    :cond_30
    const/4 v4, 0x0

    :try_start_31
    invoke-virtual {v1, v0, v4, v2}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_34
    .catch Ljava/io/IOException; {:try_start_31 .. :try_end_34} :catch_35
    .catchall {:try_start_31 .. :try_end_34} :catchall_6e

    goto :goto_1a

    .line 123
    :catch_35
    move-exception v0

    .line 124
    :goto_36
    :try_start_36
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_6e

    .line 126
    if-eqz v3, :cond_3e

    .line 128
    :try_start_3b
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_3e
    .catch Ljava/io/IOException; {:try_start_3b .. :try_end_3e} :catch_49

    .line 133
    :cond_3e
    :goto_3e
    if-eqz v1, :cond_7

    .line 135
    :try_start_40
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_43
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_43} :catch_44

    goto :goto_7

    .line 136
    :catch_44
    move-exception v0

    .line 137
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_7

    .line 129
    :catch_49
    move-exception v0

    .line 130
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_3e

    .line 125
    :catchall_4e
    move-exception v0

    move-object v1, v2

    move-object v3, v2

    .line 126
    :goto_51
    if-eqz v3, :cond_56

    .line 128
    :try_start_53
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_56
    .catch Ljava/io/IOException; {:try_start_53 .. :try_end_56} :catch_5c

    .line 133
    :cond_56
    :goto_56
    if-eqz v1, :cond_5b

    .line 135
    :try_start_58
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_5b
    .catch Ljava/io/IOException; {:try_start_58 .. :try_end_5b} :catch_61

    .line 140
    :cond_5b
    :goto_5b
    throw v0

    .line 129
    :catch_5c
    move-exception v2

    .line 130
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_56

    .line 136
    :catch_61
    move-exception v1

    .line 137
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_5b

    .line 129
    :catch_66
    move-exception v0

    .line 130
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_25

    .line 125
    :catchall_6b
    move-exception v0

    move-object v1, v2

    goto :goto_51

    :catchall_6e
    move-exception v0

    goto :goto_51

    .line 123
    :catch_70
    move-exception v0

    move-object v1, v2

    move-object v3, v2

    goto :goto_36

    :catch_74
    move-exception v0

    move-object v1, v2

    goto :goto_36
.end method

.method private static createNewFile(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 42
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    .line 43
    if-lez v0, :cond_10

    .line 44
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 45
    invoke-static {v0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->makeDir(Ljava/lang/String;)V

    .line 48
    :cond_10
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 51
    :try_start_15
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1e

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_1e} :catch_1f

    .line 55
    :cond_1e
    :goto_1e
    return-void

    .line 52
    :catch_1f
    move-exception v0

    .line 53
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1e
.end method

.method public static createNewPictureFile(Landroid/content/Context;)Ljava/io/File;
    .registers 5

    .prologue
    .line 600
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyyMMdd_HHmmss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 601
    new-instance v1, Ljava/lang/StringBuilder;

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, ".jpg"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 602
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    sget-object v3, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    invoke-virtual {p0, v3}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v1
.end method

.method public static cropBitmapFileFromCenter(Ljava/lang/String;Ljava/lang/String;II)V
    .registers 9

    .prologue
    const/4 v2, 0x0

    .line 460
    invoke-static {p0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isExistFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 484
    :cond_7
    :goto_7
    return-void

    .line 461
    :cond_8
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 463
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 464
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    .line 466
    if-ge v1, p2, :cond_18

    if-lt v0, p3, :cond_7

    .line 471
    :cond_18
    if-le v1, p2, :cond_32

    sub-int v3, v1, p2

    div-int/lit8 v3, v3, 0x2

    .line 473
    :goto_1e
    if-le v0, p3, :cond_24

    sub-int v2, v0, p3

    div-int/lit8 v2, v2, 0x2

    .line 478
    :cond_24
    if-le p2, v1, :cond_27

    move p2, v1

    .line 480
    :cond_27
    if-le p3, v0, :cond_2a

    move p3, v0

    .line 482
    :cond_2a
    invoke-static {v4, v3, v2, p2, p3}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 483
    invoke-static {v0, p1}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->saveBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    goto :goto_7

    :cond_32
    move v3, v2

    goto :goto_1e
.end method

.method public static decodeSampleBitmapFromPath(Ljava/lang/String;II)Landroid/graphics/Bitmap;
    .registers 5

    .prologue
    .line 390
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 391
    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 392
    invoke-static {p0, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 394
    invoke-static {v0, p1, p2}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I

    move-result v1

    iput v1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 396
    const/4 v1, 0x0

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 397
    invoke-static {p0, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public static deleteFile(Ljava/lang/String;)V
    .registers 7

    .prologue
    .line 165
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 167
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_c

    .line 189
    :goto_b
    return-void

    .line 169
    :cond_c
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 170
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    goto :goto_b

    .line 174
    :cond_16
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 176
    if-eqz v2, :cond_20

    .line 177
    array-length v3, v2

    const/4 v0, 0x0

    :goto_1e
    if-lt v0, v3, :cond_24

    .line 188
    :cond_20
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    goto :goto_b

    .line 177
    :cond_24
    aget-object v4, v2, v0

    .line 178
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_33

    .line 179
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->deleteFile(Ljava/lang/String;)V

    .line 182
    :cond_33
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_3c

    .line 183
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 177
    :cond_3c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1e
.end method

.method private static getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    .prologue
    const/4 v6, 0x0

    .line 315
    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    .line 316
    const-string v1, "_data"

    aput-object v1, v2, v0

    .line 319
    :try_start_9
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v5, 0x0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_14
    .catchall {:try_start_9 .. :try_end_14} :catchall_49

    move-result-object v2

    .line 320
    if-eqz v2, :cond_2d

    :try_start_17
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 321
    const-string v0, "_data"

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 322
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    :try_end_26
    .catchall {:try_start_17 .. :try_end_26} :catchall_34

    move-result-object v0

    .line 324
    if-eqz v2, :cond_2c

    :try_start_29
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 327
    :cond_2c
    :goto_2c
    return-object v0

    .line 324
    :cond_2d
    if-eqz v2, :cond_32

    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_32
    .catchall {:try_start_29 .. :try_end_32} :catchall_49

    :cond_32
    :goto_32
    move-object v0, v6

    .line 327
    goto :goto_2c

    .line 324
    :catchall_34
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_3b

    :try_start_38
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    :cond_3b
    throw v1
    :try_end_3c
    .catchall {:try_start_38 .. :try_end_3c} :catchall_3c

    :catchall_3c
    move-exception v0

    :goto_3d
    if-nez v1, :cond_42

    :goto_3f
    :try_start_3f
    throw v0

    :catch_40
    move-exception v0

    goto :goto_32

    :cond_42
    if-eq v1, v0, :cond_47

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_47} :catch_40

    :cond_47
    move-object v0, v1

    goto :goto_3f

    :catchall_49
    move-exception v0

    move-object v1, v6

    goto :goto_3d
.end method

.method public static getExternalStorageDir()Ljava/lang/String;
    .registers 1

    .prologue
    .line 233
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getFileLength(Ljava/lang/String;)J
    .registers 3

    .prologue
    .line 228
    invoke-static {p0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isExistFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    const-wide/16 v0, 0x0

    .line 229
    :goto_8
    return-wide v0

    :cond_9
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    goto :goto_8
.end method

.method public static getJpegRotate(Ljava/lang/String;)I
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 574
    .line 576
    :try_start_1
    new-instance v1, Landroid/media/ExifInterface;

    invoke-direct {v1, p0}, Landroid/media/ExifInterface;-><init>(Ljava/lang/String;)V

    .line 577
    const-string v2, "Orientation"

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Landroid/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_c} :catch_1a

    move-result v1

    .line 579
    packed-switch v1, :pswitch_data_1c

    .line 596
    :goto_10
    :pswitch_10
    return v0

    .line 581
    :pswitch_11
    const/16 v0, 0x5a

    .line 582
    goto :goto_10

    .line 585
    :pswitch_14
    const/16 v0, 0xb4

    .line 586
    goto :goto_10

    .line 589
    :pswitch_17
    const/16 v0, 0x10e

    goto :goto_10

    .line 593
    :catch_1a
    move-exception v1

    goto :goto_10

    .line 579
    :pswitch_data_1c
    .packed-switch 0x3
        :pswitch_14
        :pswitch_10
        :pswitch_10
        :pswitch_11
        :pswitch_10
        :pswitch_17
    .end packed-switch
.end method

.method public static getPackageDataDir(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 237
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getPublicDir(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 241
    invoke-static {p0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getScaledBitmap(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 6

    .prologue
    .line 353
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 355
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 356
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 359
    if-le v0, v1, :cond_1c

    .line 360
    int-to-float v3, p1

    int-to-float v0, v0

    div-float v0, v3, v0

    .line 361
    int-to-float v1, v1

    mul-float/2addr v0, v1

    float-to-int v0, v0

    move v1, p1

    .line 369
    :goto_16
    const/4 v3, 0x1

    invoke-static {v2, v1, v0, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    .line 364
    :cond_1c
    int-to-float v3, p1

    int-to-float v1, v1

    div-float v1, v3, v1

    .line 365
    int-to-float v0, v0

    mul-float/2addr v0, v1

    float-to-int v1, v0

    move v0, p1

    .line 366
    goto :goto_16
.end method

.method public static isDirectory(Ljava/lang/String;)Z
    .registers 2

    .prologue
    .line 218
    invoke-static {p0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isExistFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    .line 219
    :goto_7
    return v0

    :cond_8
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    goto :goto_7
.end method

.method private static isDownloadsDocument(Landroid/net/Uri;)Z
    .registers 3

    .prologue
    .line 336
    const-string v0, "com.android.providers.downloads.documents"

    invoke-virtual {p0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isExistFile(Ljava/lang/String;)Z
    .registers 2

    .prologue
    .line 192
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 193
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    return v0
.end method

.method private static isExternalStorageDocument(Landroid/net/Uri;)Z
    .registers 3

    .prologue
    .line 332
    const-string v0, "com.android.externalstorage.documents"

    invoke-virtual {p0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isFile(Ljava/lang/String;)Z
    .registers 2

    .prologue
    .line 223
    invoke-static {p0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isExistFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    .line 224
    :goto_7
    return v0

    :cond_8
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    goto :goto_7
.end method

.method private static isMediaDocument(Landroid/net/Uri;)Z
    .registers 3

    .prologue
    .line 340
    const-string v0, "com.android.providers.media.documents"

    invoke-virtual {p0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static listDir(Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 204
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 205
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 215
    :cond_11
    return-void

    .line 207
    :cond_12
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 208
    if-eqz v1, :cond_11

    array-length v0, v1

    if-lez v0, :cond_11

    .line 210
    if-eqz p1, :cond_11

    .line 211
    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 212
    array-length v2, v1

    const/4 v0, 0x0

    :goto_22
    if-ge v0, v2, :cond_11

    aget-object v3, v1, v0

    .line 213
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 212
    add-int/lit8 v0, v0, 0x1

    goto :goto_22
.end method

.method public static makeDir(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 197
    invoke-static {p0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isExistFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 198
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 199
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 201
    :cond_e
    return-void
.end method

.method public static moveFile(Ljava/lang/String;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 160
    invoke-static {p0, p1}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->copyFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    invoke-static {p0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->deleteFile(Ljava/lang/String;)V

    .line 162
    return-void
.end method

.method public static readFile(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .prologue
    .line 58
    invoke-static {p0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->createNewFile(Ljava/lang/String;)V

    .line 60
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 61
    const/4 v2, 0x0

    .line 63
    :try_start_9
    new-instance v1, Ljava/io/FileReader;

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_13} :catch_54
    .catchall {:try_start_9 .. :try_end_13} :catchall_40

    .line 65
    const/16 v0, 0x400

    :try_start_15
    new-array v0, v0, [C

    .line 68
    :goto_17
    invoke-virtual {v1, v0}, Ljava/io/FileReader;->read([C)I
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_1a} :catch_31
    .catchall {:try_start_15 .. :try_end_1a} :catchall_52

    move-result v2

    if-gtz v2, :cond_27

    .line 74
    if-eqz v1, :cond_22

    .line 76
    :try_start_1f
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_22} :catch_4d

    .line 83
    :cond_22
    :goto_22
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 69
    :cond_27
    :try_start_27
    new-instance v4, Ljava/lang/String;

    const/4 v5, 0x0

    invoke-direct {v4, v0, v5, v2}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_30} :catch_31
    .catchall {:try_start_27 .. :try_end_30} :catchall_52

    goto :goto_17

    .line 71
    :catch_31
    move-exception v0

    .line 72
    :goto_32
    :try_start_32
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_52

    .line 74
    if-eqz v1, :cond_22

    .line 76
    :try_start_37
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_3a} :catch_3b

    goto :goto_22

    .line 77
    :catch_3b
    move-exception v0

    .line 78
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_22

    .line 73
    :catchall_40
    move-exception v0

    move-object v1, v2

    .line 74
    :goto_42
    if-eqz v1, :cond_47

    .line 76
    :try_start_44
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_47} :catch_48

    .line 81
    :cond_47
    :goto_47
    throw v0

    .line 77
    :catch_48
    move-exception v1

    .line 78
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_47

    .line 77
    :catch_4d
    move-exception v0

    .line 78
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_22

    .line 73
    :catchall_52
    move-exception v0

    goto :goto_42

    .line 71
    :catch_54
    move-exception v0

    move-object v1, v2

    goto :goto_32
.end method

.method public static resizeBitmapFileRetainRatio(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4

    .prologue
    .line 401
    invoke-static {p0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isExistFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 404
    :goto_6
    return-void

    .line 402
    :cond_7
    invoke-static {p0, p2}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->getScaledBitmap(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 403
    invoke-static {v0, p1}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->saveBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    goto :goto_6
.end method

.method public static resizeBitmapFileToCircle(Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    .prologue
    const/4 v7, 0x0

    .line 414
    invoke-static {p0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isExistFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 433
    :goto_7
    return-void

    .line 415
    :cond_8
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 416
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 417
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 416
    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 418
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 421
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    .line 422
    new-instance v4, Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    invoke-direct {v4, v7, v7, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 424
    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 425
    invoke-virtual {v2, v7, v7, v7, v7}, Landroid/graphics/Canvas;->drawARGB(IIII)V

    .line 426
    const v5, -0xbdbdbe

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 427
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    int-to-float v5, v5

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    int-to-float v6, v6

    .line 428
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    div-int/lit8 v7, v7, 0x2

    int-to-float v7, v7

    .line 427
    invoke-virtual {v2, v5, v6, v7, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 429
    new-instance v5, Landroid/graphics/PorterDuffXfermode;

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v5, v6}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 430
    invoke-virtual {v2, v0, v4, v4, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 432
    invoke-static {v1, p1}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->saveBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    goto :goto_7
.end method

.method public static resizeBitmapFileToSquare(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    .prologue
    .line 407
    invoke-static {p0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isExistFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 411
    :goto_6
    return-void

    .line 408
    :cond_7
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 409
    const/4 v1, 0x1

    invoke-static {v0, p2, p2, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 410
    invoke-static {v0, p1}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->saveBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    goto :goto_6
.end method

.method public static resizeBitmapFileWithRoundedBorder(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 12

    .prologue
    const/4 v8, 0x0

    .line 436
    invoke-static {p0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isExistFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 457
    :goto_7
    return-void

    .line 437
    :cond_8
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 438
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 439
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 438
    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 440
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 443
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    .line 444
    new-instance v4, Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    invoke-direct {v4, v8, v8, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 445
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5, v4}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 446
    int-to-float v6, p2

    .line 448
    const/4 v7, 0x1

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 449
    invoke-virtual {v2, v8, v8, v8, v8}, Landroid/graphics/Canvas;->drawARGB(IIII)V

    .line 450
    const v7, -0xbdbdbe

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 451
    invoke-virtual {v2, v5, v6, v6, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 453
    new-instance v5, Landroid/graphics/PorterDuffXfermode;

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v5, v6}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 454
    invoke-virtual {v2, v0, v4, v4, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 456
    invoke-static {v1, p1}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->saveBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    goto :goto_7
.end method

.method public static rotateBitmapFile(Ljava/lang/String;Ljava/lang/String;F)V
    .registers 10

    .prologue
    const/4 v1, 0x0

    .line 487
    invoke-static {p0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isExistFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 493
    :goto_7
    return-void

    .line 488
    :cond_8
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 489
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 490
    invoke-virtual {v5, p2}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 491
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x1

    move v2, v1

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 492
    invoke-static {v0, p1}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->saveBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    goto :goto_7
.end method

.method private static saveBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 344
    invoke-static {p1}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->createNewFile(Ljava/lang/String;)V

    .line 345
    const/4 v1, 0x0

    :try_start_4
    new-instance v2, Ljava/io/FileOutputStream;

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_23

    .line 346
    :try_start_e
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {p0, v0, v3, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_15
    .catchall {:try_start_e .. :try_end_15} :catchall_1b

    .line 347
    if-eqz v2, :cond_1a

    :try_start_17
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 350
    :cond_1a
    :goto_1a
    return-void

    .line 347
    :catchall_1b
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_22

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    :cond_22
    throw v1
    :try_end_23
    .catchall {:try_start_17 .. :try_end_23} :catchall_23

    :catchall_23
    move-exception v0

    if-nez v1, :cond_2c

    :goto_26
    :try_start_26
    throw v0
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_27} :catch_27

    :catch_27
    move-exception v0

    .line 348
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1a

    .line 347
    :cond_2c
    if-eq v1, v0, :cond_31

    :try_start_2e
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_31} :catch_27

    :cond_31
    move-object v0, v1

    goto :goto_26
.end method

.method public static scaleBitmapFile(Ljava/lang/String;Ljava/lang/String;FF)V
    .registers 11

    .prologue
    const/4 v1, 0x0

    .line 496
    invoke-static {p0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isExistFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 506
    :goto_7
    return-void

    .line 497
    :cond_8
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 498
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 499
    invoke-virtual {v5, p2, p3}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 501
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    .line 502
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    .line 504
    const/4 v6, 0x1

    move v2, v1

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 505
    invoke-static {v0, p1}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->saveBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    goto :goto_7
.end method

.method public static setBitmapFileBrightness(Ljava/lang/String;Ljava/lang/String;F)V
    .registers 10

    .prologue
    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    .line 535
    invoke-static {p0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isExistFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 551
    :goto_9
    return-void

    .line 536
    :cond_a
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 537
    new-instance v1, Landroid/graphics/ColorMatrix;

    .line 538
    const/16 v2, 0x14

    new-array v2, v2, [F

    const/4 v3, 0x0

    .line 539
    aput v4, v2, v3

    const/4 v3, 0x1

    aput v6, v2, v3

    const/4 v3, 0x2

    aput v6, v2, v3

    const/4 v3, 0x3

    aput v6, v2, v3

    const/4 v3, 0x4

    aput p2, v2, v3

    const/4 v3, 0x5

    .line 540
    aput v6, v2, v3

    const/4 v3, 0x6

    aput v4, v2, v3

    const/4 v3, 0x7

    aput v6, v2, v3

    const/16 v3, 0x8

    aput v6, v2, v3

    const/16 v3, 0x9

    aput p2, v2, v3

    const/16 v3, 0xa

    .line 541
    aput v6, v2, v3

    const/16 v3, 0xb

    aput v6, v2, v3

    const/16 v3, 0xc

    aput v4, v2, v3

    const/16 v3, 0xd

    aput v6, v2, v3

    const/16 v3, 0xe

    aput p2, v2, v3

    const/16 v3, 0xf

    .line 542
    aput v6, v2, v3

    const/16 v3, 0x10

    aput v6, v2, v3

    const/16 v3, 0x11

    aput v6, v2, v3

    const/16 v3, 0x12

    aput v4, v2, v3

    const/16 v3, 0x13

    aput v6, v2, v3

    .line 537
    invoke-direct {v1, v2}, Landroid/graphics/ColorMatrix;-><init>([F)V

    .line 545
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v4

    invoke-static {v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 546
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 547
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    .line 548
    new-instance v5, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v5, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 549
    invoke-virtual {v3, v0, v6, v6, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 550
    invoke-static {v2, p1}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->saveBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    goto :goto_9
.end method

.method public static setBitmapFileColorFilter(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 8

    .prologue
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 522
    invoke-static {p0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isExistFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 532
    :goto_8
    return-void

    .line 523
    :cond_9
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 525
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .line 524
    invoke-static {v0, v3, v3, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 526
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    .line 527
    new-instance v2, Landroid/graphics/LightingColorFilter;

    const/4 v3, 0x1

    invoke-direct {v2, p2, v3}, Landroid/graphics/LightingColorFilter;-><init>(II)V

    .line 528
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 529
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 530
    invoke-virtual {v2, v0, v4, v4, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 531
    invoke-static {v0, p1}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->saveBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    goto :goto_8
.end method

.method public static setBitmapFileContrast(Ljava/lang/String;Ljava/lang/String;F)V
    .registers 10

    .prologue
    const/4 v6, 0x0

    .line 554
    invoke-static {p0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isExistFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 571
    :goto_7
    return-void

    .line 555
    :cond_8
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 556
    new-instance v1, Landroid/graphics/ColorMatrix;

    .line 557
    const/16 v2, 0x14

    new-array v2, v2, [F

    const/4 v3, 0x0

    .line 558
    aput p2, v2, v3

    const/4 v3, 0x1

    aput v6, v2, v3

    const/4 v3, 0x2

    aput v6, v2, v3

    const/4 v3, 0x3

    aput v6, v2, v3

    const/4 v3, 0x4

    aput v6, v2, v3

    const/4 v3, 0x5

    .line 559
    aput v6, v2, v3

    const/4 v3, 0x6

    aput p2, v2, v3

    const/4 v3, 0x7

    aput v6, v2, v3

    const/16 v3, 0x8

    aput v6, v2, v3

    const/16 v3, 0x9

    aput v6, v2, v3

    const/16 v3, 0xa

    .line 560
    aput v6, v2, v3

    const/16 v3, 0xb

    aput v6, v2, v3

    const/16 v3, 0xc

    aput p2, v2, v3

    const/16 v3, 0xd

    aput v6, v2, v3

    const/16 v3, 0xe

    aput v6, v2, v3

    const/16 v3, 0xf

    .line 561
    aput v6, v2, v3

    const/16 v3, 0x10

    aput v6, v2, v3

    const/16 v3, 0x11

    aput v6, v2, v3

    const/16 v3, 0x12

    const/high16 v4, 0x3f800000    # 1.0f

    aput v4, v2, v3

    const/16 v3, 0x13

    aput v6, v2, v3

    .line 556
    invoke-direct {v1, v2}, Landroid/graphics/ColorMatrix;-><init>([F)V

    .line 564
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v4

    invoke-static {v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 565
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 566
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    .line 567
    new-instance v5, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v5, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 568
    invoke-virtual {v3, v0, v6, v6, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 570
    invoke-static {v2, p1}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->saveBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    goto :goto_7
.end method

.method public static skewBitmapFile(Ljava/lang/String;Ljava/lang/String;FF)V
    .registers 11

    .prologue
    const/4 v1, 0x0

    .line 509
    invoke-static {p0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->isExistFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 519
    :goto_7
    return-void

    .line 510
    :cond_8
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 511
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 512
    invoke-virtual {v5, p2, p3}, Landroid/graphics/Matrix;->postSkew(FF)Z

    .line 514
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    .line 515
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    .line 517
    const/4 v6, 0x1

    move v2, v1

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 518
    invoke-static {v0, p1}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->saveBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    goto :goto_7
.end method

.method public static writeFile(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 87
    invoke-static {p0}, Lcom/jatodoshackers/returnsffh4v151/FileUtil;->createNewFile(Ljava/lang/String;)V

    .line 88
    const/4 v2, 0x0

    .line 91
    :try_start_4
    new-instance v1, Ljava/io/FileWriter;

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-direct {v1, v0, v3}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_f} :catch_1b
    .catchall {:try_start_4 .. :try_end_f} :catchall_2b

    .line 92
    :try_start_f
    invoke-virtual {v1, p1}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 93
    invoke-virtual {v1}, Ljava/io/FileWriter;->flush()V
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_15} :catch_3f
    .catchall {:try_start_f .. :try_end_15} :catchall_3c

    .line 98
    if-eqz v1, :cond_1a

    .line 99
    :try_start_17
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_1a} :catch_37

    .line 104
    :cond_1a
    :goto_1a
    return-void

    .line 94
    :catch_1b
    move-exception v0

    move-object v1, v2

    .line 95
    :goto_1d
    :try_start_1d
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_3c

    .line 98
    if-eqz v1, :cond_1a

    .line 99
    :try_start_22
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_25} :catch_26

    goto :goto_1a

    .line 100
    :catch_26
    move-exception v0

    .line 101
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1a

    .line 96
    :catchall_2b
    move-exception v0

    .line 98
    :goto_2c
    if-eqz v2, :cond_31

    .line 99
    :try_start_2e
    invoke-virtual {v2}, Ljava/io/FileWriter;->close()V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_31} :catch_32

    .line 103
    :cond_31
    :goto_31
    throw v0

    .line 100
    :catch_32
    move-exception v1

    .line 101
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_31

    .line 100
    :catch_37
    move-exception v0

    .line 101
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1a

    .line 96
    :catchall_3c
    move-exception v0

    move-object v2, v1

    goto :goto_2c

    .line 94
    :catch_3f
    move-exception v0

    goto :goto_1d
.end method
