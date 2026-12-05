###### Class org.bouncycastle.crypto.digests.BufferBaseDigest (org.bouncycastle.crypto.digests.BufferBaseDigest)
.class abstract Lorg/bouncycastle/crypto/digests/BufferBaseDigest;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/ExtendedDigest;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/bouncycastle/crypto/digests/BufferBaseDigest$BufferedProcessor;,
        Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ImmediateProcessor;,
        Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBuffer;,
        Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;
    }
.end annotation


# instance fields
.field protected BlockSize:I

.field protected DigestSize:I

.field protected algorithmName:Ljava/lang/String;

.field protected m_buf:[B

.field protected m_bufPos:I

.field protected processor:Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBuffer;


# direct methods
.method protected constructor <init>(Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->BlockSize:I

    new-array p2, p2, [B

    iput-object p2, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_buf:[B

    invoke-static {p1}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;->access$000(Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;)I

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_1a

    const/4 v0, 0x1

    if-eq p1, v0, :cond_14

    goto :goto_21

    :cond_14
    new-instance p1, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ImmediateProcessor;

    invoke-direct {p1, p0, p2}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ImmediateProcessor;-><init>(Lorg/bouncycastle/crypto/digests/BufferBaseDigest;Lorg/bouncycastle/crypto/digests/BufferBaseDigest$1;)V

    goto :goto_1f

    :cond_1a
    new-instance p1, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$BufferedProcessor;

    invoke-direct {p1, p0, p2}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$BufferedProcessor;-><init>(Lorg/bouncycastle/crypto/digests/BufferBaseDigest;Lorg/bouncycastle/crypto/digests/BufferBaseDigest$1;)V

    :goto_1f
    iput-object p1, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->processor:Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBuffer;

    :goto_21
    return-void
.end method


# virtual methods
.method public doFinal([BI)I
    .registers 3

    invoke-virtual {p0, p1, p2}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->ensureSufficientOutputBuffer([BI)V

    invoke-virtual {p0, p1, p2}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->finish([BI)V

    invoke-virtual {p0}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->reset()V

    iget p0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->DigestSize:I

    return p0
.end method

.method protected ensureSufficientInputBuffer([BII)V
    .registers 4

    add-int/2addr p2, p3

    array-length p0, p1

    if-gt p2, p0, :cond_5

    return-void

    :cond_5
    new-instance p0, Lorg/bouncycastle/crypto/DataLengthException;

    const-string p1, "input buffer too short"

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/DataLengthException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected ensureSufficientOutputBuffer([BI)V
    .registers 3

    iget p0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->DigestSize:I

    add-int/2addr p0, p2

    array-length p1, p1

    if-gt p0, p1, :cond_7

    return-void

    :cond_7
    new-instance p0, Lorg/bouncycastle/crypto/OutputLengthException;

    const-string p1, "output buffer is too short"

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/OutputLengthException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected abstract finish([BI)V
.end method

.method public getAlgorithmName()Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->algorithmName:Ljava/lang/String;

    return-object p0
.end method

.method public getByteLength()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->BlockSize:I

    return p0
.end method

.method public getDigestSize()I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->DigestSize:I

    return p0
.end method

.method protected abstract processBytes([BI)V
.end method

.method public reset()V
    .registers 2

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_buf:[B

    invoke-static {v0}, Lorg/bouncycastle/util/Arrays;->clear([B)V

    const/4 v0, 0x0

    iput v0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_bufPos:I

    return-void
.end method

.method public update(B)V
    .registers 2

    iget-object p0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->processor:Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBuffer;

    invoke-interface {p0, p1}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBuffer;->update(B)V

    return-void
.end method

.method public update([BII)V
    .registers 8

    invoke-virtual {p0, p1, p2, p3}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->ensureSufficientInputBuffer([BII)V

    iget v0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->BlockSize:I

    iget v1, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_bufPos:I

    sub-int/2addr v0, v1

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->processor:Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBuffer;

    invoke-interface {v1, p3, v0}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBuffer;->isLengthWithinAvailableSpace(II)Z

    move-result v1

    if-eqz v1, :cond_1d

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_buf:[B

    iget v1, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_bufPos:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_bufPos:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_bufPos:I

    return-void

    :cond_1d
    iget v1, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_bufPos:I

    const/4 v2, 0x0

    if-lez v1, :cond_2e

    iget-object v3, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_buf:[B

    invoke-static {p1, p2, v3, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_buf:[B

    invoke-virtual {p0, v0, v2}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->processBytes([BI)V

    :cond_2e
    :goto_2e
    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->processor:Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBuffer;

    iget v1, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->BlockSize:I

    invoke-interface {v0, p3, v1}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBuffer;->isLengthExceedingBlockSize(II)Z

    move-result v0

    if-eqz v0, :cond_40

    invoke-virtual {p0, p1, p2}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->processBytes([BI)V

    iget v0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->BlockSize:I

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    goto :goto_2e

    :cond_40
    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_buf:[B

    invoke-static {p1, p2, v0, v2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput p3, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_bufPos:I

    return-void
.end method

###### Class org.bouncycastle.crypto.digests.BufferBaseDigest.AnonymousClass1 (org.bouncycastle.crypto.digests.BufferBaseDigest$1)
.class synthetic Lorg/bouncycastle/crypto/digests/BufferBaseDigest$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/digests/BufferBaseDigest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class org.bouncycastle.crypto.digests.BufferBaseDigest.BufferedProcessor (org.bouncycastle.crypto.digests.BufferBaseDigest$BufferedProcessor)
.class Lorg/bouncycastle/crypto/digests/BufferBaseDigest$BufferedProcessor;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBuffer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/digests/BufferBaseDigest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BufferedProcessor"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/bouncycastle/crypto/digests/BufferBaseDigest;


# direct methods
.method private constructor <init>(Lorg/bouncycastle/crypto/digests/BufferBaseDigest;)V
    .registers 2

    iput-object p1, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$BufferedProcessor;->this$0:Lorg/bouncycastle/crypto/digests/BufferBaseDigest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/bouncycastle/crypto/digests/BufferBaseDigest;Lorg/bouncycastle/crypto/digests/BufferBaseDigest$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$BufferedProcessor;-><init>(Lorg/bouncycastle/crypto/digests/BufferBaseDigest;)V

    return-void
.end method


# virtual methods
.method public isLengthExceedingBlockSize(II)Z
    .registers 3

    if-le p1, p2, :cond_4

    const/4 p0, 0x1

    goto :goto_5

    :cond_4
    const/4 p0, 0x0

    :goto_5
    return p0
.end method

.method public isLengthWithinAvailableSpace(II)Z
    .registers 3

    if-gt p1, p2, :cond_4

    const/4 p0, 0x1

    goto :goto_5

    :cond_4
    const/4 p0, 0x0

    :goto_5
    return p0
.end method

.method public update(B)V
    .registers 5

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$BufferedProcessor;->this$0:Lorg/bouncycastle/crypto/digests/BufferBaseDigest;

    iget v0, v0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_bufPos:I

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$BufferedProcessor;->this$0:Lorg/bouncycastle/crypto/digests/BufferBaseDigest;

    iget v1, v1, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->BlockSize:I

    if-ne v0, v1, :cond_16

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$BufferedProcessor;->this$0:Lorg/bouncycastle/crypto/digests/BufferBaseDigest;

    iget-object v1, v0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_buf:[B

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->processBytes([BI)V

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$BufferedProcessor;->this$0:Lorg/bouncycastle/crypto/digests/BufferBaseDigest;

    iput v2, v0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_bufPos:I

    :cond_16
    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$BufferedProcessor;->this$0:Lorg/bouncycastle/crypto/digests/BufferBaseDigest;

    iget-object v0, v0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_buf:[B

    iget-object p0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$BufferedProcessor;->this$0:Lorg/bouncycastle/crypto/digests/BufferBaseDigest;

    iget v1, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_bufPos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_bufPos:I

    aput-byte p1, v0, v1

    return-void
.end method

###### Class org.bouncycastle.crypto.digests.BufferBaseDigest.ImmediateProcessor (org.bouncycastle.crypto.digests.BufferBaseDigest$ImmediateProcessor)
.class Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ImmediateProcessor;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBuffer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/digests/BufferBaseDigest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ImmediateProcessor"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/bouncycastle/crypto/digests/BufferBaseDigest;


# direct methods
.method private constructor <init>(Lorg/bouncycastle/crypto/digests/BufferBaseDigest;)V
    .registers 2

    iput-object p1, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ImmediateProcessor;->this$0:Lorg/bouncycastle/crypto/digests/BufferBaseDigest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/bouncycastle/crypto/digests/BufferBaseDigest;Lorg/bouncycastle/crypto/digests/BufferBaseDigest$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ImmediateProcessor;-><init>(Lorg/bouncycastle/crypto/digests/BufferBaseDigest;)V

    return-void
.end method


# virtual methods
.method public isLengthExceedingBlockSize(II)Z
    .registers 3

    if-lt p1, p2, :cond_4

    const/4 p0, 0x1

    goto :goto_5

    :cond_4
    const/4 p0, 0x0

    :goto_5
    return p0
.end method

.method public isLengthWithinAvailableSpace(II)Z
    .registers 3

    if-ge p1, p2, :cond_4

    const/4 p0, 0x1

    goto :goto_5

    :cond_4
    const/4 p0, 0x0

    :goto_5
    return p0
.end method

.method public update(B)V
    .registers 4

    iget-object v0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ImmediateProcessor;->this$0:Lorg/bouncycastle/crypto/digests/BufferBaseDigest;

    iget-object v0, v0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_buf:[B

    iget-object v1, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ImmediateProcessor;->this$0:Lorg/bouncycastle/crypto/digests/BufferBaseDigest;

    iget v1, v1, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_bufPos:I

    aput-byte p1, v0, v1

    iget-object p1, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ImmediateProcessor;->this$0:Lorg/bouncycastle/crypto/digests/BufferBaseDigest;

    iget v0, p1, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_bufPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_bufPos:I

    iget-object p1, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ImmediateProcessor;->this$0:Lorg/bouncycastle/crypto/digests/BufferBaseDigest;

    iget p1, p1, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->BlockSize:I

    if-ne v0, p1, :cond_24

    iget-object p1, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ImmediateProcessor;->this$0:Lorg/bouncycastle/crypto/digests/BufferBaseDigest;

    iget-object v0, p1, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_buf:[B

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->processBytes([BI)V

    iget-object p0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ImmediateProcessor;->this$0:Lorg/bouncycastle/crypto/digests/BufferBaseDigest;

    iput v1, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest;->m_bufPos:I

    :cond_24
    return-void
.end method

###### Class org.bouncycastle.crypto.digests.BufferBaseDigest.ProcessingBuffer (org.bouncycastle.crypto.digests.BufferBaseDigest$ProcessingBuffer)
.class public interface abstract Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBuffer;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/digests/BufferBaseDigest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60c
    name = "ProcessingBuffer"
.end annotation


# virtual methods
.method public abstract isLengthExceedingBlockSize(II)Z
.end method

.method public abstract isLengthWithinAvailableSpace(II)Z
.end method

.method public abstract update(B)V
.end method

###### Class org.bouncycastle.crypto.digests.BufferBaseDigest.ProcessingBufferType (org.bouncycastle.crypto.digests.BufferBaseDigest$ProcessingBufferType)
.class public Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/bouncycastle/crypto/digests/BufferBaseDigest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "ProcessingBufferType"
.end annotation


# static fields
.field public static final BUFFERED:I = 0x0

.field public static final Buffered:Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;

.field public static final IMMEDIATE:I = 0x1

.field public static final Immediate:Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;


# instance fields
.field private final ord:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;-><init>(I)V

    sput-object v0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;->Buffered:Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;

    new-instance v0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;-><init>(I)V

    sput-object v0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;->Immediate:Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;

    return-void
.end method

.method constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;->ord:I

    return-void
.end method

.method static synthetic access$000(Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;)I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/crypto/digests/BufferBaseDigest$ProcessingBufferType;->ord:I

    return p0
.end method
