###### Class io.github.muntashirakon.adb.AndroidPubkey (io.github.muntashirakon.adb.AndroidPubkey)
.class final Lio/github/muntashirakon/adb/AndroidPubkey;
.super Ljava/lang/Object;
.source "AndroidPubkey.java"


# static fields
.field public static final ANDROID_PUBKEY_ENCODED_SIZE:I = 0x20c

.field public static final ANDROID_PUBKEY_MODULUS_SIZE:I = 0x100

.field public static final ANDROID_PUBKEY_MODULUS_SIZE_WORDS:I = 0x40

.field private static final RSA_SHA_PKCS1_SIGNATURE_PADDING:[B

.field private static final SIGNATURE_PADDING_AS_INT:[I


# direct methods
.method static constructor <clinit>()V
    .registers 15

    const/16 v0, 0xec

    .line 45
    new-array v0, v0, [I

    const/4 v1, 0x1

    .line 46
    aput v1, v0, v1

    const/4 v1, 0x2

    const/16 v2, 0xff

    aput v2, v0, v1

    const/4 v3, 0x3

    aput v2, v0, v3

    const/4 v4, 0x4

    aput v2, v0, v4

    const/4 v5, 0x5

    aput v2, v0, v5

    const/4 v6, 0x6

    aput v2, v0, v6

    const/4 v7, 0x7

    aput v2, v0, v7

    const/16 v7, 0x8

    aput v2, v0, v7

    const/16 v7, 0x9

    aput v2, v0, v7

    const/16 v8, 0xa

    aput v2, v0, v8

    const/16 v8, 0xb

    aput v2, v0, v8

    const/16 v8, 0xc

    aput v2, v0, v8

    const/16 v8, 0xd

    .line 47
    aput v2, v0, v8

    const/16 v8, 0xe

    aput v2, v0, v8

    const/16 v9, 0xf

    aput v2, v0, v9

    const/16 v9, 0x10

    aput v2, v0, v9

    const/16 v9, 0x11

    aput v2, v0, v9

    const/16 v9, 0x12

    aput v2, v0, v9

    const/16 v9, 0x13

    aput v2, v0, v9

    const/16 v9, 0x14

    aput v2, v0, v9

    const/16 v10, 0x15

    aput v2, v0, v10

    const/16 v10, 0x16

    aput v2, v0, v10

    const/16 v10, 0x17

    aput v2, v0, v10

    const/16 v10, 0x18

    aput v2, v0, v10

    const/16 v10, 0x19

    aput v2, v0, v10

    const/16 v10, 0x1a

    .line 48
    aput v2, v0, v10

    const/16 v11, 0x1b

    aput v2, v0, v11

    const/16 v11, 0x1c

    aput v2, v0, v11

    const/16 v11, 0x1d

    aput v2, v0, v11

    const/16 v11, 0x1e

    aput v2, v0, v11

    const/16 v11, 0x1f

    aput v2, v0, v11

    const/16 v11, 0x20

    aput v2, v0, v11

    const/16 v11, 0x21

    aput v2, v0, v11

    const/16 v12, 0x22

    aput v2, v0, v12

    const/16 v12, 0x23

    aput v2, v0, v12

    const/16 v12, 0x24

    aput v2, v0, v12

    const/16 v12, 0x25

    aput v2, v0, v12

    const/16 v12, 0x26

    aput v2, v0, v12

    const/16 v12, 0x27

    .line 49
    aput v2, v0, v12

    const/16 v12, 0x28

    aput v2, v0, v12

    const/16 v12, 0x29

    aput v2, v0, v12

    const/16 v12, 0x2a

    aput v2, v0, v12

    const/16 v12, 0x2b

    aput v2, v0, v12

    const/16 v13, 0x2c

    aput v2, v0, v13

    const/16 v13, 0x2d

    aput v2, v0, v13

    const/16 v13, 0x2e

    aput v2, v0, v13

    const/16 v13, 0x2f

    aput v2, v0, v13

    const/16 v13, 0x30

    aput v2, v0, v13

    const/16 v14, 0x31

    aput v2, v0, v14

    const/16 v14, 0x32

    aput v2, v0, v14

    const/16 v14, 0x33

    aput v2, v0, v14

    const/16 v14, 0x34

    .line 50
    aput v2, v0, v14

    const/16 v14, 0x35

    aput v2, v0, v14

    const/16 v14, 0x36

    aput v2, v0, v14

    const/16 v14, 0x37

    aput v2, v0, v14

    const/16 v14, 0x38

    aput v2, v0, v14

    const/16 v14, 0x39

    aput v2, v0, v14

    const/16 v14, 0x3a

    aput v2, v0, v14

    const/16 v14, 0x3b

    aput v2, v0, v14

    const/16 v14, 0x3c

    aput v2, v0, v14

    const/16 v14, 0x3d

    aput v2, v0, v14

    const/16 v14, 0x3e

    aput v2, v0, v14

    const/16 v14, 0x3f

    aput v2, v0, v14

    const/16 v14, 0x40

    aput v2, v0, v14

    const/16 v14, 0x41

    .line 51
    aput v2, v0, v14

    const/16 v14, 0x42

    aput v2, v0, v14

    const/16 v14, 0x43

    aput v2, v0, v14

    const/16 v14, 0x44

    aput v2, v0, v14

    const/16 v14, 0x45

    aput v2, v0, v14

    const/16 v14, 0x46

    aput v2, v0, v14

    const/16 v14, 0x47

    aput v2, v0, v14

    const/16 v14, 0x48

    aput v2, v0, v14

    const/16 v14, 0x49

    aput v2, v0, v14

    const/16 v14, 0x4a

    aput v2, v0, v14

    const/16 v14, 0x4b

    aput v2, v0, v14

    const/16 v14, 0x4c

    aput v2, v0, v14

    const/16 v14, 0x4d

    aput v2, v0, v14

    const/16 v14, 0x4e

    .line 52
    aput v2, v0, v14

    const/16 v14, 0x4f

    aput v2, v0, v14

    const/16 v14, 0x50

    aput v2, v0, v14

    const/16 v14, 0x51

    aput v2, v0, v14

    const/16 v14, 0x52

    aput v2, v0, v14

    const/16 v14, 0x53

    aput v2, v0, v14

    const/16 v14, 0x54

    aput v2, v0, v14

    const/16 v14, 0x55

    aput v2, v0, v14

    const/16 v14, 0x56

    aput v2, v0, v14

    const/16 v14, 0x57

    aput v2, v0, v14

    const/16 v14, 0x58

    aput v2, v0, v14

    const/16 v14, 0x59

    aput v2, v0, v14

    const/16 v14, 0x5a

    aput v2, v0, v14

    const/16 v14, 0x5b

    .line 53
    aput v2, v0, v14

    const/16 v14, 0x5c

    aput v2, v0, v14

    const/16 v14, 0x5d

    aput v2, v0, v14

    const/16 v14, 0x5e

    aput v2, v0, v14

    const/16 v14, 0x5f

    aput v2, v0, v14

    const/16 v14, 0x60

    aput v2, v0, v14

    const/16 v14, 0x61

    aput v2, v0, v14

    const/16 v14, 0x62

    aput v2, v0, v14

    const/16 v14, 0x63

    aput v2, v0, v14

    const/16 v14, 0x64

    aput v2, v0, v14

    const/16 v14, 0x65

    aput v2, v0, v14

    const/16 v14, 0x66

    aput v2, v0, v14

    const/16 v14, 0x67

    aput v2, v0, v14

    const/16 v14, 0x68

    .line 54
    aput v2, v0, v14

    const/16 v14, 0x69

    aput v2, v0, v14

    const/16 v14, 0x6a

    aput v2, v0, v14

    const/16 v14, 0x6b

    aput v2, v0, v14

    const/16 v14, 0x6c

    aput v2, v0, v14

    const/16 v14, 0x6d

    aput v2, v0, v14

    const/16 v14, 0x6e

    aput v2, v0, v14

    const/16 v14, 0x6f

    aput v2, v0, v14

    const/16 v14, 0x70

    aput v2, v0, v14

    const/16 v14, 0x71

    aput v2, v0, v14

    const/16 v14, 0x72

    aput v2, v0, v14

    const/16 v14, 0x73

    aput v2, v0, v14

    const/16 v14, 0x74

    aput v2, v0, v14

    const/16 v14, 0x75

    .line 55
    aput v2, v0, v14

    const/16 v14, 0x76

    aput v2, v0, v14

    const/16 v14, 0x77

    aput v2, v0, v14

    const/16 v14, 0x78

    aput v2, v0, v14

    const/16 v14, 0x79

    aput v2, v0, v14

    const/16 v14, 0x7a

    aput v2, v0, v14

    const/16 v14, 0x7b

    aput v2, v0, v14

    const/16 v14, 0x7c

    aput v2, v0, v14

    const/16 v14, 0x7d

    aput v2, v0, v14

    const/16 v14, 0x7e

    aput v2, v0, v14

    const/16 v14, 0x7f

    aput v2, v0, v14

    const/16 v14, 0x80

    aput v2, v0, v14

    const/16 v14, 0x81

    aput v2, v0, v14

    const/16 v14, 0x82

    .line 56
    aput v2, v0, v14

    const/16 v14, 0x83

    aput v2, v0, v14

    const/16 v14, 0x84

    aput v2, v0, v14

    const/16 v14, 0x85

    aput v2, v0, v14

    const/16 v14, 0x86

    aput v2, v0, v14

    const/16 v14, 0x87

    aput v2, v0, v14

    const/16 v14, 0x88

    aput v2, v0, v14

    const/16 v14, 0x89

    aput v2, v0, v14

    const/16 v14, 0x8a

    aput v2, v0, v14

    const/16 v14, 0x8b

    aput v2, v0, v14

    const/16 v14, 0x8c

    aput v2, v0, v14

    const/16 v14, 0x8d

    aput v2, v0, v14

    const/16 v14, 0x8e

    aput v2, v0, v14

    const/16 v14, 0x8f

    .line 57
    aput v2, v0, v14

    const/16 v14, 0x90

    aput v2, v0, v14

    const/16 v14, 0x91

    aput v2, v0, v14

    const/16 v14, 0x92

    aput v2, v0, v14

    const/16 v14, 0x93

    aput v2, v0, v14

    const/16 v14, 0x94

    aput v2, v0, v14

    const/16 v14, 0x95

    aput v2, v0, v14

    const/16 v14, 0x96

    aput v2, v0, v14

    const/16 v14, 0x97

    aput v2, v0, v14

    const/16 v14, 0x98

    aput v2, v0, v14

    const/16 v14, 0x99

    aput v2, v0, v14

    const/16 v14, 0x9a

    aput v2, v0, v14

    const/16 v14, 0x9b

    aput v2, v0, v14

    const/16 v14, 0x9c

    .line 58
    aput v2, v0, v14

    const/16 v14, 0x9d

    aput v2, v0, v14

    const/16 v14, 0x9e

    aput v2, v0, v14

    const/16 v14, 0x9f

    aput v2, v0, v14

    const/16 v14, 0xa0

    aput v2, v0, v14

    const/16 v14, 0xa1

    aput v2, v0, v14

    const/16 v14, 0xa2

    aput v2, v0, v14

    const/16 v14, 0xa3

    aput v2, v0, v14

    const/16 v14, 0xa4

    aput v2, v0, v14

    const/16 v14, 0xa5

    aput v2, v0, v14

    const/16 v14, 0xa6

    aput v2, v0, v14

    const/16 v14, 0xa7

    aput v2, v0, v14

    const/16 v14, 0xa8

    aput v2, v0, v14

    const/16 v14, 0xa9

    .line 59
    aput v2, v0, v14

    const/16 v14, 0xaa

    aput v2, v0, v14

    const/16 v14, 0xab

    aput v2, v0, v14

    const/16 v14, 0xac

    aput v2, v0, v14

    const/16 v14, 0xad

    aput v2, v0, v14

    const/16 v14, 0xae

    aput v2, v0, v14

    const/16 v14, 0xaf

    aput v2, v0, v14

    const/16 v14, 0xb0

    aput v2, v0, v14

    const/16 v14, 0xb1

    aput v2, v0, v14

    const/16 v14, 0xb2

    aput v2, v0, v14

    const/16 v14, 0xb3

    aput v2, v0, v14

    const/16 v14, 0xb4

    aput v2, v0, v14

    const/16 v14, 0xb5

    aput v2, v0, v14

    const/16 v14, 0xb6

    .line 60
    aput v2, v0, v14

    const/16 v14, 0xb7

    aput v2, v0, v14

    const/16 v14, 0xb8

    aput v2, v0, v14

    const/16 v14, 0xb9

    aput v2, v0, v14

    const/16 v14, 0xba

    aput v2, v0, v14

    const/16 v14, 0xbb

    aput v2, v0, v14

    const/16 v14, 0xbc

    aput v2, v0, v14

    const/16 v14, 0xbd

    aput v2, v0, v14

    const/16 v14, 0xbe

    aput v2, v0, v14

    const/16 v14, 0xbf

    aput v2, v0, v14

    const/16 v14, 0xc0

    aput v2, v0, v14

    const/16 v14, 0xc1

    aput v2, v0, v14

    const/16 v14, 0xc2

    aput v2, v0, v14

    const/16 v14, 0xc3

    .line 61
    aput v2, v0, v14

    const/16 v14, 0xc4

    aput v2, v0, v14

    const/16 v14, 0xc5

    aput v2, v0, v14

    const/16 v14, 0xc6

    aput v2, v0, v14

    const/16 v14, 0xc7

    aput v2, v0, v14

    const/16 v14, 0xc8

    aput v2, v0, v14

    const/16 v14, 0xc9

    aput v2, v0, v14

    const/16 v14, 0xca

    aput v2, v0, v14

    const/16 v14, 0xcb

    aput v2, v0, v14

    const/16 v14, 0xcc

    aput v2, v0, v14

    const/16 v14, 0xcd

    aput v2, v0, v14

    const/16 v14, 0xce

    aput v2, v0, v14

    const/16 v14, 0xcf

    aput v2, v0, v14

    const/16 v14, 0xd0

    .line 62
    aput v2, v0, v14

    const/16 v14, 0xd1

    aput v2, v0, v14

    const/16 v14, 0xd2

    aput v2, v0, v14

    const/16 v14, 0xd3

    aput v2, v0, v14

    const/16 v14, 0xd4

    aput v2, v0, v14

    const/16 v14, 0xd5

    aput v2, v0, v14

    const/16 v14, 0xd6

    aput v2, v0, v14

    const/16 v14, 0xd7

    aput v2, v0, v14

    const/16 v14, 0xd8

    aput v2, v0, v14

    const/16 v14, 0xd9

    aput v2, v0, v14

    const/16 v14, 0xda

    aput v2, v0, v14

    const/16 v14, 0xdb

    aput v2, v0, v14

    const/16 v2, 0xdd

    .line 63
    aput v13, v0, v2

    const/16 v2, 0xde

    aput v11, v0, v2

    const/16 v2, 0xdf

    aput v13, v0, v2

    const/16 v2, 0xe0

    aput v7, v0, v2

    const/16 v2, 0xe1

    aput v6, v0, v2

    const/16 v2, 0xe2

    aput v5, v0, v2

    const/16 v2, 0xe3

    aput v12, v0, v2

    const/16 v2, 0xe4

    aput v8, v0, v2

    const/16 v2, 0xe5

    aput v3, v0, v2

    const/16 v2, 0xe6

    aput v1, v0, v2

    const/16 v1, 0xe7

    aput v10, v0, v1

    const/16 v1, 0xe8

    aput v5, v0, v1

    const/16 v1, 0xea

    .line 64
    aput v4, v0, v1

    const/16 v1, 0xeb

    aput v9, v0, v1

    .line 45
    sput-object v0, Lio/github/muntashirakon/adb/AndroidPubkey;->SIGNATURE_PADDING_AS_INT:[I

    .line 73
    array-length v0, v0

    new-array v0, v0, [B

    sput-object v0, Lio/github/muntashirakon/adb/AndroidPubkey;->RSA_SHA_PKCS1_SIGNATURE_PADDING:[B

    const/4 v0, 0x0

    .line 75
    :goto_3ab
    sget-object v1, Lio/github/muntashirakon/adb/AndroidPubkey;->RSA_SHA_PKCS1_SIGNATURE_PADDING:[B

    array-length v2, v1

    if-lt v0, v2, :cond_3b1

    return-void

    .line 76
    :cond_3b1
    sget-object v2, Lio/github/muntashirakon/adb/AndroidPubkey;->SIGNATURE_PADDING_AS_INT:[I

    aget v2, v2, v0

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_3ab
.end method

.method constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static BigEndianToLittleEndianPadded(ILjava/math/BigInteger;)[B
    .registers 4

    .line 214
    new-array v0, p0, [B

    .line 215
    invoke-virtual {p1}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object p1

    invoke-static {p1}, Lio/github/muntashirakon/adb/AndroidPubkey;->swapEndianness([B)[B

    move-result-object p1

    .line 216
    array-length v1, p1

    if-ge p0, v1, :cond_15

    .line 218
    invoke-static {p1, v1, p0}, Lio/github/muntashirakon/adb/AndroidPubkey;->fitsInBytes([BII)Z

    move-result v1

    if-nez v1, :cond_16

    const/4 p0, 0x0

    return-object p0

    :cond_15
    move p0, v1

    :cond_16
    const/4 v1, 0x0

    .line 223
    invoke-static {p1, v1, v0, v1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method public static adbAuthSign(Ljava/security/PrivateKey;[B)[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 91
    const-string v0, "RSA/ECB/NoPadding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    const/4 v1, 0x1

    .line 92
    invoke-virtual {v0, v1, p0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 93
    sget-object p0, Lio/github/muntashirakon/adb/AndroidPubkey;->RSA_SHA_PKCS1_SIGNATURE_PADDING:[B

    invoke-virtual {v0, p0}, Ljavax/crypto/Cipher;->update([B)[B

    .line 94
    invoke-virtual {v0, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0

    return-object p0
.end method

.method public static decode([B)Ljava/security/interfaces/RSAPublicKey;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;,
            Ljava/security/NoSuchAlgorithmException;,
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    .line 147
    array-length v0, p0

    const/16 v1, 0x20c

    if-lt v0, v1, :cond_55

    .line 150
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 151
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    const/16 v1, 0x40

    if-ne v0, v1, :cond_4d

    const/16 v0, 0x100

    .line 157
    new-array v0, v0, [B

    const/16 v1, 0x8

    .line 158
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    .line 159
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 160
    new-instance v1, Ljava/math/BigInteger;

    const/4 v2, 0x1

    invoke-static {v0}, Lio/github/muntashirakon/adb/AndroidPubkey;->swapEndianness([B)[B

    move-result-object v0

    invoke-direct {v1, v2, v0}, Ljava/math/BigInteger;-><init>(I[B)V

    const/16 v0, 0x208

    .line 163
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    .line 164
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    int-to-long v2, p0

    invoke-static {v2, v3}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object p0

    .line 166
    const-string v0, "RSA"

    invoke-static {v0}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v0

    .line 167
    new-instance v2, Ljava/security/spec/RSAPublicKeySpec;

    invoke-direct {v2, v1, p0}, Ljava/security/spec/RSAPublicKeySpec;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;)V

    .line 168
    invoke-virtual {v0, v2}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object p0

    check-cast p0, Ljava/security/interfaces/RSAPublicKey;

    return-object p0

    .line 153
    :cond_4d
    new-instance p0, Ljava/security/InvalidKeyException;

    const-string v0, "Invalid modulus length."

    invoke-direct {p0, v0}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 148
    :cond_55
    new-instance p0, Ljava/security/InvalidKeyException;

    const-string v0, "Invalid key length"

    invoke-direct {p0, v0}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static encode(Ljava/security/interfaces/RSAPublicKey;)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 183
    invoke-interface {p0}, Ljava/security/interfaces/RSAPublicKey;->getModulus()Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object v0

    array-length v0, v0

    const/16 v1, 0x100

    if-lt v0, v1, :cond_81

    const/16 v0, 0x20c

    .line 187
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/16 v2, 0x40

    .line 189
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 192
    sget-object v2, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/math/BigInteger;->setBit(I)Ljava/math/BigInteger;

    move-result-object v2

    .line 193
    invoke-interface {p0}, Ljava/security/interfaces/RSAPublicKey;->getModulus()Ljava/math/BigInteger;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v3

    .line 194
    invoke-virtual {v3, v2}, Ljava/math/BigInteger;->modInverse(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v3

    .line 195
    invoke-virtual {v2, v3}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v2

    .line 196
    invoke-virtual {v2}, Ljava/math/BigInteger;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 199
    invoke-interface {p0}, Ljava/security/interfaces/RSAPublicKey;->getModulus()Ljava/math/BigInteger;

    move-result-object v2

    invoke-static {v1, v2}, Lio/github/muntashirakon/adb/AndroidPubkey;->BigEndianToLittleEndianPadded(ILjava/math/BigInteger;)[B

    move-result-object v2

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 202
    sget-object v2, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    const/16 v3, 0x800

    invoke-virtual {v2, v3}, Ljava/math/BigInteger;->setBit(I)Ljava/math/BigInteger;

    move-result-object v2

    const-wide/16 v3, 0x2

    .line 203
    invoke-static {v3, v4}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v3

    invoke-interface {p0}, Ljava/security/interfaces/RSAPublicKey;->getModulus()Ljava/math/BigInteger;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/math/BigInteger;->modPow(Ljava/math/BigInteger;Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v2

    .line 204
    invoke-static {v1, v2}, Lio/github/muntashirakon/adb/AndroidPubkey;->BigEndianToLittleEndianPadded(ILjava/math/BigInteger;)[B

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 207
    invoke-interface {p0}, Ljava/security/interfaces/RSAPublicKey;->getPublicExponent()Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {p0}, Ljava/math/BigInteger;->intValue()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 209
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0

    .line 184
    :cond_81
    new-instance v0, Ljava/security/InvalidKeyException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid key length "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/security/interfaces/RSAPublicKey;->getModulus()Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {p0}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object p0

    array-length p0, p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static encodeWithName(Ljava/security/interfaces/RSAPublicKey;Ljava/lang/String;)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    const-wide v0, 0x4065d55555555555L    # 174.66666666666666

    .line 107
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    mul-int/lit8 v0, v0, 0x4

    const/4 v1, 0x0

    .line 108
    :try_start_d
    new-instance v2, Lio/github/muntashirakon/adb/ByteArrayNoThrowOutputStream;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v0, v3

    add-int/lit8 v0, v0, 0x2

    invoke-direct {v2, v0}, Lio/github/muntashirakon/adb/ByteArrayNoThrowOutputStream;-><init>(I)V
    :try_end_19
    .catchall {:try_start_d .. :try_end_19} :catchall_39

    .line 109
    :try_start_19
    invoke-static {p0}, Lio/github/muntashirakon/adb/AndroidPubkey;->encode(Ljava/security/interfaces/RSAPublicKey;)[B

    move-result-object p0

    invoke-static {p0}, Lorg/bouncycastle/util/encoders/Base64;->encode([B)[B

    move-result-object p0

    invoke-virtual {v2, p0}, Lio/github/muntashirakon/adb/ByteArrayNoThrowOutputStream;->write([B)V

    .line 110
    invoke-static {p1}, Lio/github/muntashirakon/adb/AndroidPubkey;->getUserInfo(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v2, p0}, Lio/github/muntashirakon/adb/ByteArrayNoThrowOutputStream;->write([B)V

    .line 111
    invoke-virtual {v2}, Lio/github/muntashirakon/adb/ByteArrayNoThrowOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_2f
    .catchall {:try_start_19 .. :try_end_2f} :catchall_33

    .line 112
    :try_start_2f
    invoke-virtual {v2}, Lio/github/muntashirakon/adb/ByteArrayNoThrowOutputStream;->close()V

    return-object p0

    :catchall_33
    move-exception p0

    move-object v1, p0

    invoke-virtual {v2}, Lio/github/muntashirakon/adb/ByteArrayNoThrowOutputStream;->close()V

    throw v1
    :try_end_39
    .catchall {:try_start_2f .. :try_end_39} :catchall_39

    :catchall_39
    move-exception p0

    if-eqz v1, :cond_42

    if-eq v1, p0, :cond_41

    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_41
    move-object p0, v1

    :cond_42
    throw p0
.end method

.method static fitsInBytes([BII)Z
    .registers 6

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    if-lt p2, p1, :cond_9

    if-nez v1, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    return v0

    .line 230
    :cond_9
    aget-byte v2, p0, p2

    or-int/2addr v1, v2

    int-to-byte v1, v1

    add-int/lit8 p2, p2, 0x1

    goto :goto_2
.end method

.method static getUserInfo(Ljava/lang/String;)[B
    .registers 2

    .line 119
    const-string v0, " %s\u0000"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "UTF-8"

    invoke-static {p0, v0}, Lio/github/muntashirakon/adb/StringCompat;->getBytes(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private static swapEndianness([B)[B
    .registers 5

    .line 237
    array-length v0, p0

    .line 238
    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_4
    if-lt v2, v0, :cond_7

    return-object v1

    :cond_7
    sub-int v3, v0, v2

    add-int/lit8 v3, v3, -0x1

    .line 240
    aget-byte v3, p0, v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_4
.end method
