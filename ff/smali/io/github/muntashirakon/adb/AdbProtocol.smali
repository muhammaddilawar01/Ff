###### Class io.github.muntashirakon.adb.AdbProtocol (io.github.muntashirakon.adb.AdbProtocol)
.class final Lio/github/muntashirakon/adb/AdbProtocol;
.super Ljava/lang/Object;
.source "AdbProtocol.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/muntashirakon/adb/AdbProtocol$AuthType;,
        Lio/github/muntashirakon/adb/AdbProtocol$Command;,
        Lio/github/muntashirakon/adb/AdbProtocol$Message;
    }
.end annotation


# static fields
.field public static final ADB_AUTH_RSAPUBLICKEY:I = 0x3

.field public static final ADB_AUTH_SIGNATURE:I = 0x2

.field public static final ADB_AUTH_TOKEN:I = 0x1

.field public static final ADB_HEADER_LENGTH:I = 0x18

.field public static final A_AUTH:I = 0x48545541

.field public static final A_CLSE:I = 0x45534c43

.field public static final A_CNXN:I = 0x4e584e43

.field public static final A_OKAY:I = 0x59414b4f

.field public static final A_OPEN:I = 0x4e45504f

.field public static final A_STLS:I = 0x534c5453

.field public static final A_STLS_VERSION:I = 0x1000000

.field public static final A_STLS_VERSION_MIN:I = 0x1000000

.field public static final A_SYNC:I = 0x434e5953

.field public static final A_VERSION:I = 0x1000000

.field public static final A_VERSION_MIN:I = 0x1000000

.field public static final A_VERSION_SKIP_CHECKSUM:I = 0x1000001

.field public static final A_WRTE:I = 0x45545257

.field public static final MAX_PAYLOAD:I = 0x1000

.field public static final MAX_PAYLOAD_V1:I = 0x1000

.field public static final MAX_PAYLOAD_V2:I = 0x40000

.field public static final MAX_PAYLOAD_V3:I = 0x100000

.field public static final SYSTEM_IDENTITY_STRING_HOST:[B


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 45
    const-string v0, "host::\u0000"

    const-string v1, "UTF-8"

    invoke-static {v0, v1}, Lio/github/muntashirakon/adb/StringCompat;->getBytes(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lio/github/muntashirakon/adb/AdbProtocol;->SYSTEM_IDENTITY_STRING_HOST:[B

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0([B)I
    .registers 1

    .line 159
    invoke-static {p0}, Lio/github/muntashirakon/adb/AdbProtocol;->getPayloadChecksum([B)I

    move-result p0

    return p0
.end method

.method public static generateAuth(I[B)[B
    .registers 4

    const v0, 0x48545541

    const/4 v1, 0x0

    .line 269
    invoke-static {v0, p0, v1, p1}, Lio/github/muntashirakon/adb/AdbProtocol;->generateMessage(III[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static generateClose(II)[B
    .registers 4

    const v0, 0x45534c43

    const/4 v1, 0x0

    .line 329
    invoke-static {v0, p0, p1, v1}, Lio/github/muntashirakon/adb/AdbProtocol;->generateMessage(III[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static generateConnect(I)[B
    .registers 4

    .line 255
    invoke-static {p0}, Lio/github/muntashirakon/adb/AdbProtocol;->getProtocolVersion(I)I

    move-result v0

    invoke-static {p0}, Lio/github/muntashirakon/adb/AdbProtocol;->getMaxData(I)I

    move-result p0

    sget-object v1, Lio/github/muntashirakon/adb/AdbProtocol;->SYSTEM_IDENTITY_STRING_HOST:[B

    const v2, 0x4e584e43    # 9.072519E8f

    invoke-static {v2, v0, p0, v1}, Lio/github/muntashirakon/adb/AdbProtocol;->generateMessage(III[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static generateMessage(III[B)[B
    .registers 11

    if-nez p3, :cond_4

    const/4 v0, 0x0

    goto :goto_5

    .line 190
    :cond_4
    array-length v0, p3

    :goto_5
    move v6, v0

    const/4 v5, 0x0

    move v1, p0

    move v2, p1

    move v3, p2

    move-object v4, p3

    invoke-static/range {v1 .. v6}, Lio/github/muntashirakon/adb/AdbProtocol;->generateMessage(III[BII)[B

    move-result-object p0

    return-object p0
.end method

.method public static generateMessage(III[BII)[B
    .registers 8

    if-eqz p3, :cond_f

    add-int/lit8 v0, p5, 0x18

    .line 219
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    goto :goto_1b

    :cond_f
    const/16 v0, 0x18

    .line 221
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 224
    :goto_1b
    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 225
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 226
    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    if-eqz p3, :cond_31

    .line 229
    invoke-virtual {v0, p5}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 230
    invoke-static {p3, p4, p5}, Lio/github/muntashirakon/adb/AdbProtocol;->getPayloadChecksum([BII)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_38

    :cond_31
    const/4 p1, 0x0

    .line 232
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 233
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    :goto_38
    not-int p0, p0

    .line 236
    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    if-eqz p3, :cond_41

    .line 239
    invoke-virtual {v0, p3, p4, p5}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 242
    :cond_41
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method public static generateOpen(ILjava/lang/String;)[B
    .registers 4

    .line 295
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 296
    const-string v1, "UTF-8"

    invoke-static {p1, v1}, Lio/github/muntashirakon/adb/StringCompat;->getBytes(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/4 p1, 0x0

    .line 297
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const v1, 0x4e45504f    # 8.2759366E8f

    .line 298
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-static {v1, p0, p1, v0}, Lio/github/muntashirakon/adb/AdbProtocol;->generateMessage(III[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static generateReady(II)[B
    .registers 4

    const v0, 0x59414b4f

    const/4 v1, 0x0

    .line 343
    invoke-static {v0, p0, p1, v1}, Lio/github/muntashirakon/adb/AdbProtocol;->generateMessage(III[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static generateStls()[B
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    const v2, 0x534c5453

    const/high16 v3, 0x1000000

    .line 281
    invoke-static {v2, v3, v0, v1}, Lio/github/muntashirakon/adb/AdbProtocol;->generateMessage(III[B)[B

    move-result-object v0

    return-object v0
.end method

.method public static generateWrite(II[BII)[B
    .registers 11

    const v0, 0x45545257

    move v1, p0

    move v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    .line 315
    invoke-static/range {v0 .. v5}, Lio/github/muntashirakon/adb/AdbProtocol;->generateMessage(III[BII)[B

    move-result-object p0

    return-object p0
.end method

.method public static getMaxData(I)I
    .registers 2

    const/16 v0, 0x1c

    if-lt p0, v0, :cond_7

    const/high16 p0, 0x100000

    return p0

    :cond_7
    const/16 v0, 0x18

    if-lt p0, v0, :cond_e

    const/high16 p0, 0x40000

    return p0

    :cond_e
    const/16 p0, 0x1000

    return p0
.end method

.method private static getPayloadChecksum([B)I
    .registers 3

    const/4 v0, 0x0

    .line 160
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lio/github/muntashirakon/adb/AdbProtocol;->getPayloadChecksum([BII)I

    move-result p0

    return p0
.end method

.method private static getPayloadChecksum([BII)I
    .registers 6

    const/4 v0, 0x0

    move v1, p1

    :goto_2
    add-int v2, p1, p2

    if-lt v1, v2, :cond_7

    return v0

    .line 174
    :cond_7
    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    add-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method public static getProtocolVersion(I)I
    .registers 2

    const/16 v0, 0x1c

    if-lt p0, v0, :cond_8

    const p0, 0x1000001

    return p0

    :cond_8
    const/high16 p0, 0x1000000

    return p0
.end method

###### Class io.github.muntashirakon.adb.AdbProtocol.AuthType (io.github.muntashirakon.adb.AdbProtocol$AuthType)
.class interface abstract annotation Lio/github/muntashirakon/adb/AdbProtocol$AuthType;
.super Ljava/lang/Object;
.source "AdbProtocol.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/muntashirakon/adb/AdbProtocol;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x260a
    name = "AuthType"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation

###### Class io.github.muntashirakon.adb.AdbProtocol.Command (io.github.muntashirakon.adb.AdbProtocol$Command)
.class interface abstract annotation Lio/github/muntashirakon/adb/AdbProtocol$Command;
.super Ljava/lang/Object;
.source "AdbProtocol.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/muntashirakon/adb/AdbProtocol;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x260a
    name = "Command"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation

###### Class io.github.muntashirakon.adb.AdbProtocol.Message (io.github.muntashirakon.adb.AdbProtocol$Message)
.class final Lio/github/muntashirakon/adb/AdbProtocol$Message;
.super Ljava/lang/Object;
.source "AdbProtocol.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/muntashirakon/adb/AdbProtocol;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Message"
.end annotation


# instance fields
.field public final arg0:I

.field public final arg1:I

.field public final command:I

.field public final dataCheck:I

.field public final dataLength:I

.field public final magic:I

.field public payload:[B


# direct methods
.method private constructor <init>(Ljava/nio/ByteBuffer;)V
    .registers 3

    .line 443
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 444
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->command:I

    .line 445
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->arg0:I

    .line 446
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->arg1:I

    .line 447
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->dataLength:I

    .line 448
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->dataCheck:I

    .line 449
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    iput p1, p0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->magic:I

    return-void
.end method

.method public static parse(Ljava/io/InputStream;II)Lio/github/muntashirakon/adb/AdbProtocol$Message;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x18

    .line 392
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    .line 397
    :cond_e
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    rsub-int/lit8 v5, v3, 0x18

    invoke-virtual {p0, v4, v3, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    .line 398
    const-string v5, "Stream closed"

    if-ltz v4, :cond_d8

    add-int/2addr v3, v4

    if-lt v3, v0, :cond_e

    .line 403
    new-instance v0, Lio/github/muntashirakon/adb/AdbProtocol$Message;

    invoke-direct {v0, v1}, Lio/github/muntashirakon/adb/AdbProtocol$Message;-><init>(Ljava/nio/ByteBuffer;)V

    .line 406
    iget v1, v0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->command:I

    iget v3, v0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->magic:I

    not-int v3, v3

    if-ne v1, v3, :cond_c2

    const v3, 0x434e5953

    const v4, 0x4e584e43    # 9.072519E8f

    if-eq v1, v3, :cond_6a

    if-eq v1, v4, :cond_6a

    const v3, 0x4e45504f    # 8.2759366E8f

    if-eq v1, v3, :cond_6a

    const v3, 0x59414b4f

    if-eq v1, v3, :cond_6a

    const v3, 0x45534c43

    if-eq v1, v3, :cond_6a

    const v3, 0x45545257

    if-eq v1, v3, :cond_6a

    const v3, 0x48545541

    if-eq v1, v3, :cond_6a

    const v3, 0x534c5453

    if-ne v1, v3, :cond_54

    goto :goto_6a

    .line 412
    :cond_54
    new-instance p0, Ljava/io/StreamCorruptedException;

    iget p1, v0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->command:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Invalid header: Invalid command 0x%x."

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/StreamCorruptedException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 414
    :cond_6a
    :goto_6a
    iget v1, v0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->dataLength:I

    if-ltz v1, :cond_ac

    if-gt v1, p2, :cond_ac

    if-nez v1, :cond_73

    return-object v0

    .line 424
    :cond_73
    new-array p2, v1, [B

    iput-object p2, v0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->payload:[B

    .line 427
    :cond_77
    iget-object p2, v0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->payload:[B

    iget v1, v0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->dataLength:I

    sub-int/2addr v1, v2

    invoke-virtual {p0, p2, v2, v1}, Ljava/io/InputStream;->read([BII)I

    move-result p2

    if-ltz p2, :cond_a6

    add-int/2addr v2, p2

    .line 431
    iget p2, v0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->dataLength:I

    if-lt v2, p2, :cond_77

    const/high16 p0, 0x1000000

    if-le p1, p0, :cond_93

    .line 434
    iget p1, v0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->command:I

    if-ne p1, v4, :cond_9d

    iget p1, v0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->arg0:I

    if-gt p1, p0, :cond_9d

    .line 435
    :cond_93
    iget-object p0, v0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->payload:[B

    invoke-static {p0}, Lio/github/muntashirakon/adb/AdbProtocol;->access$0([B)I

    move-result p0

    iget p1, v0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->dataCheck:I

    if-ne p0, p1, :cond_9e

    :cond_9d
    return-object v0

    .line 437
    :cond_9e
    new-instance p0, Ljava/io/StreamCorruptedException;

    const-string p1, "Invalid header: Checksum mismatched."

    invoke-direct {p0, p1}, Ljava/io/StreamCorruptedException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 429
    :cond_a6
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 415
    :cond_ac
    new-instance p0, Ljava/io/StreamCorruptedException;

    iget p1, v0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->dataLength:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Invalid header: Invalid data length %d"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/StreamCorruptedException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 407
    :cond_c2
    new-instance p0, Ljava/io/StreamCorruptedException;

    iget p1, v0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->magic:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Invalid header: Invalid magic 0x%x."

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/StreamCorruptedException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 399
    :cond_d8
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 4

    .line 456
    iget v0, p0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->command:I

    sparse-switch v0, :sswitch_data_80

    .line 482
    const-string v0, "????"

    goto :goto_1f

    .line 468
    :sswitch_8
    const-string v0, "OKAY"

    goto :goto_1f

    .line 480
    :sswitch_b
    const-string v0, "STLS"

    goto :goto_1f

    .line 462
    :sswitch_e
    const-string v0, "CNXN"

    goto :goto_1f

    .line 465
    :sswitch_11
    const-string v0, "OPEN"

    goto :goto_1f

    .line 477
    :sswitch_14
    const-string v0, "AUTH"

    goto :goto_1f

    .line 474
    :sswitch_17
    const-string v0, "WRTE"

    goto :goto_1f

    .line 471
    :sswitch_1a
    const-string v0, "CLSE"

    goto :goto_1f

    .line 459
    :sswitch_1d
    const-string v0, "SYNC"

    .line 485
    :goto_1f
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Message{command="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 486
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 487
    const-string v0, ", arg0=0x"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->arg0:I

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 488
    const-string v0, ", arg1=0x"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->arg1:I

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 489
    const-string v0, ", payloadLength="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->dataLength:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 490
    const-string v0, ", checksum="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->dataCheck:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 491
    const-string v0, ", magic=0x"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->magic:I

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 492
    const-string v0, ", payload="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lio/github/muntashirakon/adb/AdbProtocol$Message;->payload:[B

    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    .line 493
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 485
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_80
    .sparse-switch
        0x434e5953 -> :sswitch_1d
        0x45534c43 -> :sswitch_1a
        0x45545257 -> :sswitch_17
        0x48545541 -> :sswitch_14
        0x4e45504f -> :sswitch_11
        0x4e584e43 -> :sswitch_e
        0x534c5453 -> :sswitch_b
        0x59414b4f -> :sswitch_8
    .end sparse-switch
.end method
