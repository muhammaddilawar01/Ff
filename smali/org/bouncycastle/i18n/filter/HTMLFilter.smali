###### Class org.bouncycastle.i18n.filter.HTMLFilter (org.bouncycastle.i18n.filter.HTMLFilter)
.class public Lorg/bouncycastle/i18n/filter/HTMLFilter;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/i18n/filter/Filter;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doFilter(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    new-instance p0, Ljava/lang/StringBuffer;

    invoke-direct {p0, p1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    :goto_6
    invoke-virtual {p0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-ge p1, v0, :cond_73

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v0

    const/16 v1, 0x22

    if-eq v0, v1, :cond_69

    const/16 v1, 0x23

    if-eq v0, v1, :cond_64

    const/16 v1, 0x2b

    if-eq v0, v1, :cond_5f

    const/16 v1, 0x2d

    if-eq v0, v1, :cond_5a

    const/16 v1, 0x3e

    if-eq v0, v1, :cond_55

    const/16 v1, 0x3b

    if-eq v0, v1, :cond_50

    const/16 v1, 0x3c

    if-eq v0, v1, :cond_4b

    packed-switch v0, :pswitch_data_78

    add-int/lit8 p1, p1, -0x3

    goto :goto_70

    :pswitch_32
    add-int/lit8 v0, p1, 0x1

    const-string v1, "&#41"

    goto :goto_6d

    :pswitch_37
    add-int/lit8 v0, p1, 0x1

    const-string v1, "&#40"

    goto :goto_6d

    :pswitch_3c
    add-int/lit8 v0, p1, 0x1

    const-string v1, "&#39"

    goto :goto_6d

    :pswitch_41
    add-int/lit8 v0, p1, 0x1

    const-string v1, "&#38"

    goto :goto_6d

    :pswitch_46
    add-int/lit8 v0, p1, 0x1

    const-string v1, "&#37"

    goto :goto_6d

    :cond_4b
    add-int/lit8 v0, p1, 0x1

    const-string v1, "&#60"

    goto :goto_6d

    :cond_50
    add-int/lit8 v0, p1, 0x1

    const-string v1, "&#59"

    goto :goto_6d

    :cond_55
    add-int/lit8 v0, p1, 0x1

    const-string v1, "&#62"

    goto :goto_6d

    :cond_5a
    add-int/lit8 v0, p1, 0x1

    const-string v1, "&#45"

    goto :goto_6d

    :cond_5f
    add-int/lit8 v0, p1, 0x1

    const-string v1, "&#43"

    goto :goto_6d

    :cond_64
    add-int/lit8 v0, p1, 0x1

    const-string v1, "&#35"

    goto :goto_6d

    :cond_69
    add-int/lit8 v0, p1, 0x1

    const-string v1, "&#34"

    :goto_6d
    invoke-virtual {p0, p1, v0, v1}, Ljava/lang/StringBuffer;->replace(IILjava/lang/String;)Ljava/lang/StringBuffer;

    :goto_70
    add-int/lit8 p1, p1, 0x4

    goto :goto_6

    :cond_73
    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_78
    .packed-switch 0x25
        :pswitch_46
        :pswitch_41
        :pswitch_3c
        :pswitch_37
        :pswitch_32
    .end packed-switch
.end method

.method public doFilterUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-virtual {p0, p1}, Lorg/bouncycastle/i18n/filter/HTMLFilter;->doFilter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
