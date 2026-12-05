###### Class io.github.muntashirakon.adb.LocalServices (io.github.muntashirakon.adb.LocalServices)
.class public Lio/github/muntashirakon/adb/LocalServices;
.super Ljava/lang/Object;
.source "LocalServices.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/muntashirakon/adb/LocalServices$Services;
    }
.end annotation


# static fields
.field public static final BACKUP:I = 0xe

.field public static final CONNECT_JDWP:I = 0xa

.field public static final FILE:I = 0x3

.field public static final FRAMEBUFFER:I = 0x9

.field public static final LOCAL_UNIX_SOCKET:I = 0x5

.field public static final LOCAL_UNIX_SOCKET_ABSTRACT:I = 0x7

.field public static final LOCAL_UNIX_SOCKET_FILE_SYSTEM:I = 0x8

.field public static final LOCAL_UNIX_SOCKET_RESERVED:I = 0x6

.field public static final REMOUNT:I = 0x2

.field public static final RESTORE:I = 0xf

.field public static final REVERSE:I = 0xd

.field static final SERVICE_FIRST:I = 0x1

.field static final SERVICE_LAST:I = 0xf

.field public static final SHELL:I = 0x1

.field public static final SYNC:I = 0xc

.field public static final TCP_CONNECT:I = 0x4

.field public static final TRACK_JDWP:I = 0xb


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static varargs getDestination(I[Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 177
    invoke-static {p0}, Lio/github/muntashirakon/adb/LocalServices;->getServiceName(I)Ljava/lang/String;

    move-result-object v0

    .line 178
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 179
    const-string v0, " "

    const-string v2, " supplied."

    const-string v3, "Service expects exactly one argument, "

    const/4 v4, 0x1

    const/4 v5, 0x0

    packed-switch p0, :pswitch_data_1b4

    goto/16 :goto_1ae

    .line 253
    :pswitch_16
    array-length p0, p1

    if-eqz p0, :cond_1b

    goto/16 :goto_16e

    .line 254
    :cond_1b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "At least one package must be specified or use -shared/-all."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 235
    :pswitch_23
    array-length p0, p1

    if-eqz p0, :cond_89

    .line 237
    array-length p0, p1

    if-ne p0, v4, :cond_73

    .line 241
    aget-object p0, p1, v5

    if-eqz p0, :cond_6b

    .line 244
    const-string v0, "list-forward"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_64

    const-string p0, "killforward-all"

    aget-object v0, p1, v5

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_40

    goto :goto_64

    .line 246
    :cond_40
    aget-object p0, p1, v5

    const-string v0, "forward:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_5d

    aget-object p0, p1, v5

    const-string v0, "killforward:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_55

    goto :goto_5d

    .line 249
    :cond_55
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid forward command."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 247
    :cond_5d
    :goto_5d
    aget-object p0, p1, v5

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_1ae

    .line 245
    :cond_64
    :goto_64
    aget-object p0, p1, v5

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_1ae

    .line 242
    :cond_6b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Forward command is empty"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 238
    :cond_73
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 239
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 238
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 236
    :cond_89
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Forward command must be specified."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 226
    :pswitch_91
    array-length p0, p1

    if-eqz p0, :cond_ba

    .line 228
    array-length p0, p1

    if-ne p0, v4, :cond_a4

    .line 232
    aget-object p0, p1, v5

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_1ae

    .line 229
    :cond_a4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 230
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 229
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 227
    :cond_ba
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "PID must be specified."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 264
    :pswitch_c2
    array-length p0, p1

    if-nez p0, :cond_c7

    goto/16 :goto_1ae

    .line 265
    :cond_c7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Service expects no arguments."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 217
    :pswitch_cf
    array-length p0, p1

    if-eqz p0, :cond_f8

    .line 219
    array-length p0, p1

    if-ne p0, v4, :cond_e2

    .line 223
    aget-object p0, p1, v5

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_1ae

    .line 220
    :cond_e2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 221
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 220
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 218
    :cond_f8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Path must be specified."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 201
    :pswitch_100
    array-length p0, p1

    if-eqz p0, :cond_136

    .line 203
    array-length p0, p1

    if-ne p0, v4, :cond_10d

    .line 204
    aget-object p0, p1, v5

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_1ae

    .line 205
    :cond_10d
    array-length p0, p1

    const/4 v0, 0x2

    if-ne p0, v0, :cond_12e

    .line 206
    aget-object p0, p1, v5

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x3a

    .line 207
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 208
    aget-object p0, p1, v4

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_1ae

    .line 210
    :cond_12e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid number of arguments supplied."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 202
    :cond_136
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Port number must be specified."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 192
    :pswitch_13e
    array-length p0, p1

    if-eqz p0, :cond_166

    .line 194
    array-length p0, p1

    if-ne p0, v4, :cond_150

    .line 198
    aget-object p0, p1, v5

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1ae

    .line 195
    :cond_150
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 196
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 195
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 193
    :cond_166
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "File name must be specified."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 258
    :goto_16e
    :pswitch_16e
    invoke-static {v0, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1ae

    .line 181
    :pswitch_176
    array-length p0, p1

    :goto_177
    if-lt v5, p0, :cond_17a

    goto :goto_1ae

    :cond_17a
    aget-object v2, p1, v5

    .line 182
    const-string v3, "\""

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1a6

    .line 186
    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_19a

    .line 187
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1a3

    .line 188
    :cond_19a
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1a3
    add-int/lit8 v5, v5, 0x1

    goto :goto_177

    .line 183
    :cond_1a6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Arguments for inline shell cannot contain double quotations."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 269
    :goto_1ae
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_1b4
    .packed-switch 0x1
        :pswitch_176
        :pswitch_16e
        :pswitch_13e
        :pswitch_100
        :pswitch_cf
        :pswitch_cf
        :pswitch_cf
        :pswitch_cf
        :pswitch_c2
        :pswitch_91
        :pswitch_c2
        :pswitch_c2
        :pswitch_23
        :pswitch_16
        :pswitch_c2
    .end packed-switch
.end method

.method static getServiceName(I)Ljava/lang/String;
    .registers 4

    packed-switch p0, :pswitch_data_44

    .line 171
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid service: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 169
    :pswitch_17
    const-string p0, "restore:"

    return-object p0

    .line 167
    :pswitch_1a
    const-string p0, "backup:"

    return-object p0

    .line 159
    :pswitch_1d
    const-string p0, "reverse:"

    return-object p0

    .line 161
    :pswitch_20
    const-string p0, "sync:"

    return-object p0

    .line 165
    :pswitch_23
    const-string p0, "track-jdwp"

    return-object p0

    .line 143
    :pswitch_26
    const-string p0, "jdwp:"

    return-object p0

    .line 147
    :pswitch_29
    const-string p0, "framebuffer:"

    return-object p0

    .line 153
    :pswitch_2c
    const-string p0, "localfilesystem:"

    return-object p0

    .line 151
    :pswitch_2f
    const-string p0, "localabstract:"

    return-object p0

    .line 155
    :pswitch_32
    const-string p0, "localreserved:"

    return-object p0

    .line 149
    :pswitch_35
    const-string p0, "local:"

    return-object p0

    .line 163
    :pswitch_38
    const-string p0, "tcp:"

    return-object p0

    .line 145
    :pswitch_3b
    const-string p0, "dev:"

    return-object p0

    .line 157
    :pswitch_3e
    const-string p0, "remount:"

    return-object p0

    .line 141
    :pswitch_41
    const-string p0, "shell:"

    return-object p0

    :pswitch_data_44
    .packed-switch 0x1
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
    .end packed-switch
.end method

###### Class io.github.muntashirakon.adb.LocalServices.Services (io.github.muntashirakon.adb.LocalServices$Services)
.class public interface abstract annotation Lio/github/muntashirakon/adb/LocalServices$Services;
.super Ljava/lang/Object;
.source "LocalServices.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/muntashirakon/adb/LocalServices;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "Services"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation
