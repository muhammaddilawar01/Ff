###### Class org.conscrypt.OpenSSLRandom (org.conscrypt.OpenSSLRandom)
.class public final Lorg/conscrypt/OpenSSLRandom;
.super Ljava/security/SecureRandomSpi;
.source "OpenSSLRandom.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x760c2179bb8f6dadL


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/security/SecureRandomSpi;-><init>()V

    return-void
.end method


# virtual methods
.method protected engineGenerateSeed(I)[B
    .registers 2

    .line 45
    new-array p0, p1, [B

    .line 46
    invoke-static {p0}, Lorg/conscrypt/NativeCrypto;->RAND_bytes([B)V

    return-object p0
.end method

.method protected engineNextBytes([B)V
    .registers 2

    .line 40
    invoke-static {p1}, Lorg/conscrypt/NativeCrypto;->RAND_bytes([B)V

    return-void
.end method

.method protected engineSetSeed([B)V
    .registers 2

    if-eqz p1, :cond_3

    return-void

    .line 34
    :cond_3
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "seed == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
