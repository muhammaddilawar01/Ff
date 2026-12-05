###### Class org.bouncycastle.pqc.crypto.slhdsa.NodeEntry (org.bouncycastle.pqc.crypto.slhdsa.NodeEntry)
.class Lorg/bouncycastle/pqc/crypto/slhdsa/NodeEntry;
.super Ljava/lang/Object;


# instance fields
.field final nodeHeight:I

.field final nodeValue:[B


# direct methods
.method constructor <init>([BI)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/NodeEntry;->nodeValue:[B

    iput p2, p0, Lorg/bouncycastle/pqc/crypto/slhdsa/NodeEntry;->nodeHeight:I

    return-void
.end method
