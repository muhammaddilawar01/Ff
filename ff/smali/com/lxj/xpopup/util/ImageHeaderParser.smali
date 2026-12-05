###### Class com.lxj.xpopup.util.ImageHeaderParser (com.lxj.xpopup.util.ImageHeaderParser)
.class public Lcom/lxj/xpopup/util/ImageHeaderParser;
.super Ljava/lang/Object;
.source "ImageHeaderParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lxj/xpopup/util/ImageHeaderParser$StreamReader;,
        Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;
    }
.end annotation


# static fields
.field static final EXIF_MAGIC_NUMBER:I = 0xffd8

.field private static final GIF_HEADER:I = 0x474946

.field private static final PNG_HEADER:I = -0x76afb1b9

.field private static final RIFF_HEADER:I = 0x52494646

.field private static final VP8_HEADER:I = 0x56503800

.field private static final VP8_HEADER_MASK:I = -0x100

.field private static final VP8_HEADER_TYPE_EXTENDED:I = 0x58

.field private static final VP8_HEADER_TYPE_LOSSLESS:I = 0x4c

.field private static final VP8_HEADER_TYPE_MASK:I = 0xff

.field private static final WEBP_EXTENDED_ALPHA_FLAG:I = 0x10

.field private static final WEBP_HEADER:I = 0x57454250

.field private static final WEBP_LOSSLESS_ALPHA_FLAG:I = 0x8


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static getImageType(Ljava/io/InputStream;)Lcom/lxj/xpopup/enums/ImageType;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    new-instance v0, Lcom/lxj/xpopup/util/ImageHeaderParser$StreamReader;

    invoke-direct {v0, p0}, Lcom/lxj/xpopup/util/ImageHeaderParser$StreamReader;-><init>(Ljava/io/InputStream;)V

    .line 39
    invoke-interface {v0}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->getUInt16()I

    move-result v1

    const v2, 0xffd8

    if-ne v1, v2, :cond_11

    .line 43
    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->JPEG:Lcom/lxj/xpopup/enums/ImageType;

    return-object p0

    :cond_11
    shl-int/lit8 v1, v1, 0x10

    const/high16 v2, -0x10000

    and-int/2addr v1, v2

    .line 46
    invoke-interface {v0}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->getUInt16()I

    move-result v3

    const v4, 0xffff

    and-int/2addr v3, v4

    or-int/2addr v1, v3

    const v3, -0x76afb1b9

    if-ne v1, v3, :cond_36

    const-wide/16 v1, 0x15

    .line 51
    invoke-interface {v0, v1, v2}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->skip(J)J

    .line 52
    invoke-interface {v0}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->getByte()I

    move-result p0

    const/4 v0, 0x3

    if-lt p0, v0, :cond_33

    .line 54
    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->PNG_A:Lcom/lxj/xpopup/enums/ImageType;

    goto :goto_35

    :cond_33
    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->PNG:Lcom/lxj/xpopup/enums/ImageType;

    :goto_35
    return-object p0

    :cond_36
    shr-int/lit8 v3, v1, 0x8

    const v5, 0x474946

    if-ne v3, v5, :cond_40

    .line 59
    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->GIF:Lcom/lxj/xpopup/enums/ImageType;

    return-object p0

    :cond_40
    const v3, 0x52494646

    if-eq v1, v3, :cond_48

    .line 65
    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->UNKNOWN:Lcom/lxj/xpopup/enums/ImageType;

    return-object p0

    :cond_48
    const-wide/16 v5, 0x4

    .line 68
    invoke-interface {v0, v5, v6}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->skip(J)J

    .line 70
    invoke-interface {v0}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->getUInt16()I

    move-result v1

    shl-int/lit8 v1, v1, 0x10

    and-int/2addr v1, v2

    invoke-interface {v0}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->getUInt16()I

    move-result v3

    and-int/2addr v3, v4

    or-int/2addr v1, v3

    const v3, 0x57454250

    if-eq v1, v3, :cond_62

    .line 72
    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->UNKNOWN:Lcom/lxj/xpopup/enums/ImageType;

    return-object p0

    .line 75
    :cond_62
    invoke-interface {v0}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->getUInt16()I

    move-result v1

    shl-int/lit8 v1, v1, 0x10

    and-int/2addr v1, v2

    invoke-interface {v0}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->getUInt16()I

    move-result v2

    and-int/2addr v2, v4

    or-int/2addr v1, v2

    and-int/lit16 v2, v1, -0x100

    const v3, 0x56503800

    if-eq v2, v3, :cond_79

    .line 77
    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->UNKNOWN:Lcom/lxj/xpopup/enums/ImageType;

    return-object p0

    :cond_79
    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0x58

    if-ne v1, v2, :cond_90

    .line 81
    invoke-interface {v0, v5, v6}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->skip(J)J

    .line 82
    invoke-interface {v0}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->getByte()I

    move-result p0

    and-int/lit8 p0, p0, 0x10

    if-eqz p0, :cond_8d

    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->WEBP_A:Lcom/lxj/xpopup/enums/ImageType;

    goto :goto_8f

    :cond_8d
    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->WEBP:Lcom/lxj/xpopup/enums/ImageType;

    :goto_8f
    return-object p0

    :cond_90
    const/16 v2, 0x4c

    if-ne v1, v2, :cond_a5

    .line 87
    invoke-interface {v0, v5, v6}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->skip(J)J

    .line 88
    invoke-interface {v0}, Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;->getByte()I

    move-result p0

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_a2

    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->WEBP_A:Lcom/lxj/xpopup/enums/ImageType;

    goto :goto_a4

    :cond_a2
    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->WEBP:Lcom/lxj/xpopup/enums/ImageType;

    :goto_a4
    return-object p0

    .line 90
    :cond_a5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 91
    sget-object p0, Lcom/lxj/xpopup/enums/ImageType;->WEBP:Lcom/lxj/xpopup/enums/ImageType;

    return-object p0
.end method

###### Class com.lxj.xpopup.util.ImageHeaderParser.Reader (com.lxj.xpopup.util.ImageHeaderParser$Reader)
.class interface abstract Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;
.super Ljava/lang/Object;
.source "ImageHeaderParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/util/ImageHeaderParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "Reader"
.end annotation


# virtual methods
.method public abstract getByte()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getUInt16()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getUInt8()S
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract read([BI)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract skip(J)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class com.lxj.xpopup.util.ImageHeaderParser.StreamReader (com.lxj.xpopup.util.ImageHeaderParser$StreamReader)
.class final Lcom/lxj/xpopup/util/ImageHeaderParser$StreamReader;
.super Ljava/lang/Object;
.source "ImageHeaderParser.java"

# interfaces
.implements Lcom/lxj/xpopup/util/ImageHeaderParser$Reader;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/util/ImageHeaderParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "StreamReader"
.end annotation


# instance fields
.field private final is:Ljava/io/InputStream;


# direct methods
.method constructor <init>(Ljava/io/InputStream;)V
    .registers 2

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    iput-object p1, p0, Lcom/lxj/xpopup/util/ImageHeaderParser$StreamReader;->is:Ljava/io/InputStream;

    return-void
.end method


# virtual methods
.method public getByte()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 157
    iget-object v0, p0, Lcom/lxj/xpopup/util/ImageHeaderParser$StreamReader;->is:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    return v0
.end method

.method public getUInt16()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    iget-object v0, p0, Lcom/lxj/xpopup/util/ImageHeaderParser$StreamReader;->is:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    shl-int/lit8 v0, v0, 0x8

    const v1, 0xff00

    and-int/2addr v0, v1

    iget-object v1, p0, Lcom/lxj/xpopup/util/ImageHeaderParser$StreamReader;->is:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    return v0
.end method

.method public getUInt8()S
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    iget-object v0, p0, Lcom/lxj/xpopup/util/ImageHeaderParser$StreamReader;->is:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    int-to-short v0, v0

    return v0
.end method

.method public read([BI)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move v0, p2

    :goto_1
    if-lez v0, :cond_10

    .line 149
    iget-object v1, p0, Lcom/lxj/xpopup/util/ImageHeaderParser$StreamReader;->is:Ljava/io/InputStream;

    sub-int v2, p2, v0

    invoke-virtual {v1, p1, v2, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_10

    sub-int/2addr v0, v1

    goto :goto_1

    :cond_10
    sub-int/2addr p2, v0

    return p2
.end method

.method public skip(J)J
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_7

    return-wide v0

    :cond_7
    move-wide v2, p1

    :goto_8
    cmp-long v4, v2, v0

    if-lez v4, :cond_25

    .line 126
    iget-object v4, p0, Lcom/lxj/xpopup/util/ImageHeaderParser$StreamReader;->is:Ljava/io/InputStream;

    invoke-virtual {v4, v2, v3}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v4

    cmp-long v6, v4, v0

    if-lez v6, :cond_18

    :goto_16
    sub-long/2addr v2, v4

    goto :goto_8

    .line 134
    :cond_18
    iget-object v4, p0, Lcom/lxj/xpopup/util/ImageHeaderParser$StreamReader;->is:Ljava/io/InputStream;

    invoke-virtual {v4}, Ljava/io/InputStream;->read()I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_22

    goto :goto_25

    :cond_22
    const-wide/16 v4, 0x1

    goto :goto_16

    :cond_25
    :goto_25
    sub-long/2addr p1, v2

    return-wide p1
.end method
