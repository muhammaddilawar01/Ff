###### Class org.bouncycastle.pqc.crypto.slhdsa.SLHDSAParameters (org.bouncycastle.pqc.crypto.slhdsa.SLHDSAParameters)
.class public Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;,
        Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;
    }
.end annotation


# static fields
.field public static final TYPE_PURE:I = 0x0

.field public static final TYPE_SHA2_256:I = 0x1

.field public static final TYPE_SHA2_512:I = 0x2

.field public static final TYPE_SHAKE128:I = 0x3

.field public static final TYPE_SHAKE256:I = 0x4

.field public static final sha2_128f:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final sha2_128f_with_sha256:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final sha2_128s:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final sha2_128s_with_sha256:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final sha2_192f:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final sha2_192f_with_sha512:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final sha2_192s:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final sha2_192s_with_sha512:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final sha2_256f:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final sha2_256f_with_sha512:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final sha2_256s:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final sha2_256s_with_sha512:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final shake_128f:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final shake_128f_with_shake128:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final shake_128s:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final shake_128s_with_shake128:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final shake_192f:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final shake_192f_with_shake256:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final shake_192s:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final shake_192s_with_shake256:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final shake_256f:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final shake_256f_with_shake256:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final shake_256s:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

.field public static final shake_256s_with_shake256:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;


# instance fields
.field private final engineProvider:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;

.field private final name:Ljava/lang/String;

.field private final preHashDigest:I


# direct methods
.method static constructor <clinit>()V
    .registers 10

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v8, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;

    const/16 v6, 0x21

    const/16 v7, 0x42

    const/16 v2, 0x10

    const/16 v3, 0x10

    const/16 v4, 0x16

    const/4 v5, 0x6

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;-><init>(IIIIII)V

    const-string v1, "sha2-128f"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v8, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->sha2_128f:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v1, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;

    const/16 v8, 0xe

    const/16 v9, 0x3f

    const/16 v4, 0x10

    const/16 v5, 0x10

    const/4 v6, 0x7

    const/16 v7, 0xc

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;-><init>(IIIIII)V

    const-string v3, "sha2-128s"

    invoke-direct {v0, v3, v1, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->sha2_128s:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v1, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;

    const/16 v8, 0x21

    const/16 v9, 0x42

    const/16 v4, 0x18

    const/16 v6, 0x16

    const/16 v7, 0x8

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;-><init>(IIIIII)V

    const-string v3, "sha2-192f"

    invoke-direct {v0, v3, v1, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->sha2_192f:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v1, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;

    const/16 v8, 0x11

    const/16 v9, 0x3f

    const/4 v6, 0x7

    const/16 v7, 0xe

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;-><init>(IIIIII)V

    const-string v3, "sha2-192s"

    invoke-direct {v0, v3, v1, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->sha2_192s:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v1, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;

    const/16 v8, 0x23

    const/16 v9, 0x44

    const/16 v4, 0x20

    const/16 v6, 0x11

    const/16 v7, 0x9

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;-><init>(IIIIII)V

    const-string v3, "sha2-256f"

    invoke-direct {v0, v3, v1, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->sha2_256f:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v1, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;

    const/16 v8, 0x16

    const/16 v9, 0x40

    const/16 v6, 0x8

    const/16 v7, 0xe

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;-><init>(IIIIII)V

    const-string v3, "sha2-256s"

    invoke-direct {v0, v3, v1, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->sha2_256s:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v1, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;

    const/16 v8, 0x21

    const/16 v9, 0x42

    const/16 v4, 0x10

    const/16 v6, 0x16

    const/4 v7, 0x6

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;-><init>(IIIIII)V

    const-string v3, "shake-128f"

    invoke-direct {v0, v3, v1, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->shake_128f:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v1, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;

    const/16 v8, 0xe

    const/16 v9, 0x3f

    const/4 v6, 0x7

    const/16 v7, 0xc

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;-><init>(IIIIII)V

    const-string v3, "shake-128s"

    invoke-direct {v0, v3, v1, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->shake_128s:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v1, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;

    const/16 v8, 0x21

    const/16 v9, 0x42

    const/16 v4, 0x18

    const/16 v6, 0x16

    const/16 v7, 0x8

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;-><init>(IIIIII)V

    const-string v3, "shake-192f"

    invoke-direct {v0, v3, v1, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->shake_192f:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v1, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;

    const/16 v8, 0x11

    const/16 v9, 0x3f

    const/4 v6, 0x7

    const/16 v7, 0xe

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;-><init>(IIIIII)V

    const-string v3, "shake-192s"

    invoke-direct {v0, v3, v1, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->shake_192s:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v1, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;

    const/16 v8, 0x23

    const/16 v9, 0x44

    const/16 v4, 0x20

    const/16 v6, 0x11

    const/16 v7, 0x9

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;-><init>(IIIIII)V

    const-string v3, "shake-256f"

    invoke-direct {v0, v3, v1, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->shake_256f:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v1, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;

    const/16 v8, 0x16

    const/16 v9, 0x40

    const/16 v6, 0x8

    const/16 v7, 0xe

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;-><init>(IIIIII)V

    const-string v3, "shake-256s"

    invoke-direct {v0, v3, v1, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->shake_256s:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v8, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;

    const/16 v6, 0x21

    const/16 v7, 0x42

    const/16 v2, 0x10

    const/16 v3, 0x10

    const/16 v4, 0x16

    const/4 v5, 0x6

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;-><init>(IIIIII)V

    const-string v1, "sha2-128f-with-sha256"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v8, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->sha2_128f_with_sha256:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v1, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;

    const/16 v8, 0xe

    const/16 v9, 0x3f

    const/16 v4, 0x10

    const/16 v5, 0x10

    const/4 v6, 0x7

    const/16 v7, 0xc

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;-><init>(IIIIII)V

    const-string v3, "sha2-128s-with-sha256"

    invoke-direct {v0, v3, v1, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->sha2_128s_with_sha256:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v8, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;

    const/16 v6, 0x21

    const/16 v7, 0x42

    const/16 v2, 0x18

    const/16 v3, 0x10

    const/16 v4, 0x16

    const/16 v5, 0x8

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;-><init>(IIIIII)V

    const-string v1, "sha2-192f-with-sha512"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v8, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->sha2_192f_with_sha512:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v1, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;

    const/16 v8, 0x11

    const/16 v4, 0x18

    const/16 v5, 0x10

    const/4 v6, 0x7

    const/16 v7, 0xe

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;-><init>(IIIIII)V

    const-string v3, "sha2-192s-with-sha512"

    invoke-direct {v0, v3, v1, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->sha2_192s_with_sha512:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v1, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;

    const/16 v8, 0x23

    const/16 v9, 0x44

    const/16 v4, 0x20

    const/16 v6, 0x11

    const/16 v7, 0x9

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;-><init>(IIIIII)V

    const-string v3, "sha2-256f-with-sha512"

    invoke-direct {v0, v3, v1, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->sha2_256f_with_sha512:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v1, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;

    const/16 v8, 0x16

    const/16 v9, 0x40

    const/16 v6, 0x8

    const/16 v7, 0xe

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;-><init>(IIIIII)V

    const-string v3, "sha2-256s-with-sha512"

    invoke-direct {v0, v3, v1, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->sha2_256s_with_sha512:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v8, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;

    const/16 v6, 0x21

    const/16 v7, 0x42

    const/16 v2, 0x10

    const/16 v3, 0x10

    const/16 v4, 0x16

    const/4 v5, 0x6

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;-><init>(IIIIII)V

    const-string v1, "shake-128f-with-shake128"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v8, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->shake_128f_with_shake128:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v1, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;

    const/16 v8, 0xe

    const/16 v9, 0x3f

    const/16 v4, 0x10

    const/16 v5, 0x10

    const/4 v6, 0x7

    const/16 v7, 0xc

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;-><init>(IIIIII)V

    const-string v3, "shake-128s-with-shake128"

    invoke-direct {v0, v3, v1, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->shake_128s_with_shake128:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v8, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;

    const/16 v6, 0x21

    const/16 v7, 0x42

    const/16 v2, 0x18

    const/16 v3, 0x10

    const/16 v4, 0x16

    const/16 v5, 0x8

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;-><init>(IIIIII)V

    const-string v1, "shake-192f-with-shake256"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v8, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->shake_192f_with_shake256:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v1, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;

    const/16 v8, 0x11

    const/16 v4, 0x18

    const/16 v5, 0x10

    const/4 v6, 0x7

    const/16 v7, 0xe

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;-><init>(IIIIII)V

    const-string v3, "shake-192s-with-shake256"

    invoke-direct {v0, v3, v1, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->shake_192s_with_shake256:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v1, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;

    const/16 v8, 0x23

    const/16 v9, 0x44

    const/16 v4, 0x20

    const/16 v6, 0x11

    const/16 v7, 0x9

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;-><init>(IIIIII)V

    const-string v3, "shake-256f-with-shake256"

    invoke-direct {v0, v3, v1, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->shake_256f_with_shake256:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    new-instance v1, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;

    const/16 v8, 0x16

    const/16 v9, 0x40

    const/16 v6, 0x8

    const/16 v7, 0xe

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;-><init>(IIIIII)V

    const-string v3, "shake-256s-with-shake256"

    invoke-direct {v0, v3, v1, v2}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;-><init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V

    sput-object v0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->shake_256s_with_shake256:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->name:Ljava/lang/String;

    iput-object p2, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->engineProvider:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;

    iput p3, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->preHashDigest:I

    return-void
.end method


# virtual methods
.method getEngine()Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngine;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->engineProvider:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;

    invoke-interface {p0}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;->get()Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngine;

    move-result-object p0

    return-object p0
.end method

.method public getN()I
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->engineProvider:Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;

    invoke-interface {p0}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;->getN()I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getType()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->preHashDigest:I

    return p0
.end method

.method public isPreHash()Z
    .registers 1

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;->preHashDigest:I

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method

###### Class org.bouncycastle.pqc.crypto.slhdsa.SLHDSAParameters.Sha2EngineProvider (org.bouncycastle.pqc.crypto.slhdsa.SLHDSAParameters$Sha2EngineProvider)
.class Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Sha2EngineProvider"
.end annotation


# instance fields
.field private final a:I

.field private final d:I

.field private final h:I

.field private final k:I

.field private final n:I

.field private final w:I


# direct methods
.method public constructor <init>(IIIIII)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;->n:I

    iput p2, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;->w:I

    iput p3, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;->d:I

    iput p4, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;->a:I

    iput p5, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;->k:I

    iput p6, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;->h:I

    return-void
.end method


# virtual methods
.method public get()Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngine;
    .registers 9

    new-instance v7, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngine$Sha2Engine;

    iget v1, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;->n:I

    iget v2, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;->w:I

    iget v3, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;->d:I

    iget v4, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;->a:I

    iget v5, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;->k:I

    iget v6, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;->h:I

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngine$Sha2Engine;-><init>(IIIIII)V

    return-object v7
.end method

.method public getN()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Sha2EngineProvider;->n:I

    return p0
.end method

###### Class org.bouncycastle.pqc.crypto.slhdsa.SLHDSAParameters.Shake256EngineProvider (org.bouncycastle.pqc.crypto.slhdsa.SLHDSAParameters$Shake256EngineProvider)
.class Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngineProvider;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Shake256EngineProvider"
.end annotation


# instance fields
.field private final a:I

.field private final d:I

.field private final h:I

.field private final k:I

.field private final n:I

.field private final w:I


# direct methods
.method public constructor <init>(IIIIII)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;->n:I

    iput p2, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;->w:I

    iput p3, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;->d:I

    iput p4, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;->a:I

    iput p5, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;->k:I

    iput p6, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;->h:I

    return-void
.end method


# virtual methods
.method public get()Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngine;
    .registers 9

    new-instance v7, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngine$Shake256Engine;

    iget v1, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;->n:I

    iget v2, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;->w:I

    iget v3, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;->d:I

    iget v4, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;->a:I

    iget v5, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;->k:I

    iget v6, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;->h:I

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAEngine$Shake256Engine;-><init>(IIIIII)V

    return-object v7
.end method

.method public getN()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/SLHDSAParameters$Shake256EngineProvider;->n:I

    return p0
.end method
