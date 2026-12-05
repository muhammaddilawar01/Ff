###### Class org.bouncycastle.pqc.crypto.picnic.LowmcConstantsL1 (org.bouncycastle.pqc.crypto.picnic.LowmcConstantsL1)
.class public Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;
.super Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstants;


# direct methods
.method constructor <init>()V
    .registers 7

    invoke-direct {p0}, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstants;-><init>()V

    :try_start_3
    new-instance v0, Ljava/io/DataInputStream;

    new-instance v1, Ljava/util/zip/GZIPInputStream;

    const-class v2, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstants;

    const-string v3, "lowmcL1.bin.properties"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-static {v0}, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->readArray(Ljava/io/DataInputStream;)[I

    move-result-object v1

    iput-object v1, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->linearMatrices:[I

    invoke-static {v0}, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->readArray(Ljava/io/DataInputStream;)[I

    move-result-object v1

    iput-object v1, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->roundConstants:[I

    invoke-static {v0}, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->readArray(Ljava/io/DataInputStream;)[I

    move-result-object v1

    iput-object v1, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->keyMatrices:[I

    invoke-static {v0}, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->readArray(Ljava/io/DataInputStream;)[I

    move-result-object v1

    iput-object v1, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->linearMatrices_full:[I

    invoke-static {v0}, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->readArray(Ljava/io/DataInputStream;)[I

    move-result-object v1

    iput-object v1, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->keyMatrices_full:[I

    invoke-static {v0}, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->readArray(Ljava/io/DataInputStream;)[I

    move-result-object v1

    iput-object v1, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->keyMatrices_inv:[I

    invoke-static {v0}, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->readArray(Ljava/io/DataInputStream;)[I

    move-result-object v1

    iput-object v1, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->linearMatrices_inv:[I

    invoke-static {v0}, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->readArray(Ljava/io/DataInputStream;)[I

    move-result-object v0

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->roundConstants_full:[I
    :try_end_45
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_45} :catch_9a

    new-instance v0, Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;

    const/16 v1, 0x14

    iget-object v2, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->linearMatrices:[I

    const/16 v3, 0x80

    const/4 v4, 0x4

    invoke-direct {v0, v1, v3, v4, v2}, Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;-><init>(III[I)V

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->LMatrix:Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;

    const/16 v1, 0x15

    iget-object v2, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->keyMatrices:[I

    invoke-direct {v0, v1, v3, v4, v2}, Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;-><init>(III[I)V

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->KMatrix:Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;

    const/4 v1, 0x0

    iget-object v2, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->roundConstants:[I

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v4, v2}, Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;-><init>(III[I)V

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->RConstants:Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;

    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->linearMatrices_full:[I

    const/16 v2, 0x81

    const/4 v5, 0x5

    invoke-direct {v0, v4, v2, v5, v1}, Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;-><init>(III[I)V

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->LMatrix_full:Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;

    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->linearMatrices_inv:[I

    invoke-direct {v0, v4, v2, v5, v1}, Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;-><init>(III[I)V

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->LMatrix_inv:Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;

    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->keyMatrices_full:[I

    invoke-direct {v0, v5, v2, v5, v1}, Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;-><init>(III[I)V

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->KMatrix_full:Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;

    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->keyMatrices_inv:[I

    invoke-direct {v0, v3, v2, v5, v1}, Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;-><init>(III[I)V

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->KMatrix_inv:Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;

    new-instance v0, Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;

    iget-object v1, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->roundConstants_full:[I

    invoke-direct {v0, v4, v3, v5, v1}, Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;-><init>(III[I)V

    iput-object v0, p0, Lorg/bouncycastle/pqc/crypto/picnic/LowmcConstantsL1;->RConstants_full:Lorg/bouncycastle/pqc/crypto/picnic/KMatrices;

    return-void

    :catch_9a
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unable to load Picnic properties: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lorg/bouncycastle/util/Exceptions;->illegalStateException(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/IllegalStateException;

    move-result-object p0

    throw p0
.end method
