###### Class org.bouncycastle.crypto.engines.TnepresEngine (org.bouncycastle.crypto.engines.TnepresEngine)
.class public final Lorg/bouncycastle/crypto/engines/TnepresEngine;
.super Lorg/bouncycastle/crypto/engines/SerpentEngineBase;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/bouncycastle/crypto/engines/SerpentEngineBase;-><init>()V

    return-void
.end method


# virtual methods
.method protected decryptBlock([BI[BI)V
    .registers 21

    move-object/from16 v6, p0

    move-object/from16 v0, p1

    move-object/from16 v7, p3

    move/from16 v8, p4

    const/4 v9, 0x4

    new-array v10, v9, [I

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x83

    aget v1, v1, v2

    invoke-static/range {p1 .. p2}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result v2

    xor-int/2addr v1, v2

    const/4 v11, 0x3

    aput v1, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x82

    aget v1, v1, v2

    add-int/lit8 v2, p2, 0x4

    invoke-static {v0, v2}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result v2

    xor-int/2addr v1, v2

    const/4 v12, 0x2

    aput v1, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x81

    aget v1, v1, v2

    add-int/lit8 v2, p2, 0x8

    invoke-static {v0, v2}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result v2

    xor-int/2addr v1, v2

    const/4 v13, 0x1

    aput v1, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x80

    aget v1, v1, v2

    const/16 v14, 0xc

    add-int/lit8 v2, p2, 0xc

    invoke-static {v0, v2}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result v0

    xor-int v2, v1, v0

    const/4 v15, 0x0

    aput v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib7([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x7c

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x7d

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x7e

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x7f

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib6([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x78

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x79

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x7a

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x7b

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib5([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x74

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x75

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x76

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x77

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib4([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x70

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x71

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x72

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x73

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib3([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x6c

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x6d

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x6e

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x6f

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib2([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x68

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x69

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x6a

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x6b

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib1([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x64

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x65

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x66

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x67

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib0([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x60

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x61

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x62

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x63

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib7([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x5c

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x5d

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x5e

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x5f

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib6([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x58

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x59

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x5a

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x5b

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib5([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x54

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x55

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x56

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x57

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib4([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x50

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x51

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x52

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x53

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib3([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x4c

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x4d

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x4e

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x4f

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib2([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x48

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x49

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x4a

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x4b

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib1([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x44

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x45

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x46

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x47

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib0([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x40

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x41

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x42

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x43

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib7([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x3c

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x3d

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x3e

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x3f

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib6([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x38

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x39

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x3a

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x3b

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib5([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x34

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x35

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x36

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x37

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib4([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x30

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x31

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x32

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x33

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib3([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x2c

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x2d

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x2e

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x2f

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib2([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x28

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x29

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x2a

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x2b

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib1([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x24

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x25

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x26

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x27

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib0([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x20

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x21

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x22

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x23

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib7([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x1c

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x1d

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x1e

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x1f

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib6([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x18

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x19

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x1a

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x1b

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib5([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x14

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x15

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x16

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x17

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib4([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x10

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x11

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x12

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x13

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib3([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    aget v1, v1, v14

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0xd

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0xe

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0xf

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib2([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x8

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0x9

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0xa

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v2, 0xb

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib1([IIIII)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    aget v1, v1, v9

    xor-int/2addr v0, v1

    aput v0, v10, v15

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/4 v2, 0x5

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v13

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/4 v2, 0x6

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v12

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/4 v2, 0x7

    aget v1, v1, v2

    xor-int/2addr v0, v1

    aput v0, v10, v11

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->inverseLT([I)V

    aget v2, v10, v15

    aget v3, v10, v13

    aget v4, v10, v12

    aget v5, v10, v11

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->ib0([IIIII)V

    aget v0, v10, v11

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    aget v1, v1, v11

    xor-int/2addr v0, v1

    invoke-static {v0, v7, v8}, Lorg/bouncycastle/util/Pack;->intToBigEndian(I[BI)V

    aget v0, v10, v12

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    aget v1, v1, v12

    xor-int/2addr v0, v1

    add-int/lit8 v1, v8, 0x4

    invoke-static {v0, v7, v1}, Lorg/bouncycastle/util/Pack;->intToBigEndian(I[BI)V

    aget v0, v10, v13

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    aget v1, v1, v13

    xor-int/2addr v0, v1

    add-int/lit8 v1, v8, 0x8

    invoke-static {v0, v7, v1}, Lorg/bouncycastle/util/Pack;->intToBigEndian(I[BI)V

    aget v0, v10, v15

    iget-object v1, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    aget v1, v1, v15

    xor-int/2addr v0, v1

    add-int/lit8 v1, v8, 0xc

    invoke-static {v0, v7, v1}, Lorg/bouncycastle/util/Pack;->intToBigEndian(I[BI)V

    return-void
.end method

.method protected encryptBlock([BI[BI)V
    .registers 21

    move-object/from16 v6, p0

    move-object/from16 v0, p1

    move-object/from16 v7, p3

    move/from16 v8, p4

    const/4 v9, 0x4

    new-array v10, v9, [I

    invoke-static/range {p1 .. p2}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result v1

    const/4 v11, 0x3

    aput v1, v10, v11

    add-int/lit8 v1, p2, 0x4

    invoke-static {v0, v1}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result v1

    const/4 v12, 0x2

    aput v1, v10, v12

    add-int/lit8 v1, p2, 0x8

    invoke-static {v0, v1}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result v1

    const/4 v13, 0x1

    aput v1, v10, v13

    const/16 v14, 0xc

    add-int/lit8 v1, p2, 0xc

    invoke-static {v0, v1}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result v0

    const/4 v15, 0x0

    aput v0, v10, v15

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    aget v0, v0, v15

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    aget v0, v0, v13

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    aget v0, v0, v12

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    aget v0, v0, v11

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb0([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    aget v0, v0, v9

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/4 v1, 0x5

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/4 v1, 0x6

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/4 v1, 0x7

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb1([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x8

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x9

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0xa

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0xb

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb2([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    aget v0, v0, v14

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0xd

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0xe

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0xf

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb3([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x10

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x11

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x12

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x13

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb4([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x14

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x15

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x16

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x17

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb5([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x18

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x19

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x1a

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x1b

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb6([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x1c

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x1d

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x1e

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x1f

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb7([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x20

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x21

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x22

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x23

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb0([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x24

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x25

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x26

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x27

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb1([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x28

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x29

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x2a

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x2b

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb2([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x2c

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x2d

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x2e

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x2f

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb3([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x30

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x31

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x32

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x33

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb4([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x34

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x35

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x36

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x37

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb5([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x38

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x39

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x3a

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x3b

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb6([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x3c

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x3d

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x3e

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x3f

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb7([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x40

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x41

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x42

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x43

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb0([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x44

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x45

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x46

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x47

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb1([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x48

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x49

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x4a

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x4b

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb2([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x4c

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x4d

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x4e

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x4f

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb3([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x50

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x51

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x52

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x53

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb4([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x54

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x55

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x56

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x57

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb5([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x58

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x59

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x5a

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x5b

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb6([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x5c

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x5d

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x5e

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x5f

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb7([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x60

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x61

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x62

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x63

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb0([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x64

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x65

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x66

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x67

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb1([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x68

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x69

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x6a

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x6b

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb2([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x6c

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x6d

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x6e

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x6f

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb3([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x70

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x71

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x72

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x73

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb4([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x74

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x75

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x76

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x77

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb5([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x78

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x79

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x7a

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x7b

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb6([IIIII)V

    invoke-virtual {v6, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->LT([I)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x7c

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int v2, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x7d

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int v3, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x7e

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int v4, v0, v1

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x7f

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int v5, v0, v1

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb7([IIIII)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x83

    aget v0, v0, v1

    aget v1, v10, v11

    xor-int/2addr v0, v1

    invoke-static {v0, v7, v8}, Lorg/bouncycastle/util/Pack;->intToBigEndian(I[BI)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x82

    aget v0, v0, v1

    aget v1, v10, v12

    xor-int/2addr v0, v1

    add-int/lit8 v1, v8, 0x4

    invoke-static {v0, v7, v1}, Lorg/bouncycastle/util/Pack;->intToBigEndian(I[BI)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x81

    aget v0, v0, v1

    aget v1, v10, v13

    xor-int/2addr v0, v1

    add-int/lit8 v1, v8, 0x8

    invoke-static {v0, v7, v1}, Lorg/bouncycastle/util/Pack;->intToBigEndian(I[BI)V

    iget-object v0, v6, Lorg/bouncycastle/crypto/engines/TnepresEngine;->wKey:[I

    const/16 v1, 0x80

    aget v0, v0, v1

    aget v1, v10, v15

    xor-int/2addr v0, v1

    add-int/lit8 v1, v8, 0xc

    invoke-static {v0, v7, v1}, Lorg/bouncycastle/util/Pack;->intToBigEndian(I[BI)V

    return-void
.end method

.method public getAlgorithmName()Ljava/lang/String;
    .registers 1

    const-string p0, "Tnepres"

    return-object p0
.end method

.method protected makeWorkingKey([B)[I
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    move-object/from16 v0, p1

    const/16 v1, 0x10

    new-array v2, v1, [I

    array-length v3, v0

    const/4 v4, 0x4

    sub-int/2addr v3, v4

    const/4 v5, 0x0

    move v6, v5

    :goto_b
    if-lez v3, :cond_19

    add-int/lit8 v7, v6, 0x1

    invoke-static {v0, v3}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result v8

    aput v8, v2, v6

    add-int/lit8 v3, v3, -0x4

    move v6, v7

    goto :goto_b

    :cond_19
    if-nez v3, :cond_5d6

    add-int/lit8 v3, v6, 0x1

    invoke-static {v0, v5}, Lorg/bouncycastle/util/Pack;->bigEndianToInt([BI)I

    move-result v0

    aput v0, v2, v6

    const/16 v0, 0x8

    const/4 v6, 0x1

    if-ge v3, v0, :cond_2a

    aput v6, v2, v3

    :cond_2a
    const/16 v3, 0x84

    new-array v7, v3, [I

    move v8, v0

    :goto_2f
    const v9, -0x61c88647

    const/16 v10, 0xb

    if-ge v8, v1, :cond_54

    add-int/lit8 v11, v8, -0x8

    aget v12, v2, v11

    add-int/lit8 v13, v8, -0x5

    aget v13, v2, v13

    xor-int/2addr v12, v13

    add-int/lit8 v13, v8, -0x3

    aget v13, v2, v13

    xor-int/2addr v12, v13

    add-int/lit8 v13, v8, -0x1

    aget v13, v2, v13

    xor-int/2addr v12, v13

    xor-int/2addr v9, v12

    xor-int/2addr v9, v11

    invoke-static {v9, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->rotateLeft(II)I

    move-result v9

    aput v9, v2, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_2f

    :cond_54
    invoke-static {v2, v0, v7, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move v2, v0

    :goto_58
    if-ge v2, v3, :cond_78

    add-int/lit8 v8, v2, -0x8

    aget v8, v7, v8

    add-int/lit8 v11, v2, -0x5

    aget v11, v7, v11

    xor-int/2addr v8, v11

    add-int/lit8 v11, v2, -0x3

    aget v11, v7, v11

    xor-int/2addr v8, v11

    add-int/lit8 v11, v2, -0x1

    aget v11, v7, v11

    xor-int/2addr v8, v11

    xor-int/2addr v8, v9

    xor-int/2addr v8, v2

    invoke-static {v8, v10}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->rotateLeft(II)I

    move-result v8

    aput v8, v7, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_58

    :cond_78
    new-array v2, v4, [I

    aget v13, v7, v5

    aget v14, v7, v6

    const/4 v3, 0x2

    aget v15, v7, v3

    const/4 v8, 0x3

    aget v16, v7, v8

    move-object/from16 v11, p0

    move-object v12, v2

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb3([IIIII)V

    aget v9, v2, v5

    aput v9, v7, v5

    aget v9, v2, v6

    aput v9, v7, v6

    aget v9, v2, v3

    aput v9, v7, v3

    aget v9, v2, v8

    aput v9, v7, v8

    aget v13, v7, v4

    const/4 v9, 0x5

    aget v14, v7, v9

    const/16 v17, 0x6

    aget v15, v7, v17

    const/16 v18, 0x7

    aget v16, v7, v18

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb2([IIIII)V

    aget v11, v2, v5

    aput v11, v7, v4

    aget v4, v2, v6

    aput v4, v7, v9

    aget v4, v2, v3

    aput v4, v7, v17

    aget v4, v2, v8

    aput v4, v7, v18

    aget v13, v7, v0

    const/16 v4, 0x9

    aget v14, v7, v4

    const/16 v9, 0xa

    aget v15, v7, v9

    aget v16, v7, v10

    move-object/from16 v11, p0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb1([IIIII)V

    aget v11, v2, v5

    aput v11, v7, v0

    aget v0, v2, v6

    aput v0, v7, v4

    aget v0, v2, v3

    aput v0, v7, v9

    aget v0, v2, v8

    aput v0, v7, v10

    const/16 v0, 0xc

    aget v13, v7, v0

    const/16 v4, 0xd

    aget v14, v7, v4

    const/16 v9, 0xe

    aget v15, v7, v9

    const/16 v10, 0xf

    aget v16, v7, v10

    move-object/from16 v11, p0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb0([IIIII)V

    aget v11, v2, v5

    aput v11, v7, v0

    aget v0, v2, v6

    aput v0, v7, v4

    aget v0, v2, v3

    aput v0, v7, v9

    aget v0, v2, v8

    aput v0, v7, v10

    aget v13, v7, v1

    const/16 v0, 0x11

    aget v14, v7, v0

    const/16 v4, 0x12

    aget v15, v7, v4

    const/16 v9, 0x13

    aget v16, v7, v9

    move-object/from16 v11, p0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb7([IIIII)V

    aget v10, v2, v5

    aput v10, v7, v1

    aget v1, v2, v6

    aput v1, v7, v0

    aget v0, v2, v3

    aput v0, v7, v4

    aget v0, v2, v8

    aput v0, v7, v9

    const/16 v0, 0x14

    aget v13, v7, v0

    const/16 v1, 0x15

    aget v14, v7, v1

    const/16 v1, 0x16

    aget v15, v7, v1

    const/16 v1, 0x17

    aget v16, v7, v1

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb6([IIIII)V

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x15

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x16

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x17

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x18

    aget v13, v7, v0

    const/16 v0, 0x19

    aget v14, v7, v0

    const/16 v0, 0x1a

    aget v15, v7, v0

    const/16 v0, 0x1b

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb5([IIIII)V

    const/16 v0, 0x18

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x19

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x1a

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x1b

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x1c

    aget v13, v7, v0

    const/16 v0, 0x1d

    aget v14, v7, v0

    const/16 v0, 0x1e

    aget v15, v7, v0

    const/16 v0, 0x1f

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb4([IIIII)V

    const/16 v0, 0x1c

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x1d

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x1e

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x1f

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x20

    aget v13, v7, v0

    const/16 v0, 0x21

    aget v14, v7, v0

    const/16 v0, 0x22

    aget v15, v7, v0

    const/16 v0, 0x23

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb3([IIIII)V

    const/16 v0, 0x20

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x21

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x22

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x23

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x24

    aget v13, v7, v0

    const/16 v0, 0x25

    aget v14, v7, v0

    const/16 v0, 0x26

    aget v15, v7, v0

    const/16 v0, 0x27

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb2([IIIII)V

    const/16 v0, 0x24

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x25

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x26

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x27

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x28

    aget v13, v7, v0

    const/16 v0, 0x29

    aget v14, v7, v0

    const/16 v0, 0x2a

    aget v15, v7, v0

    const/16 v0, 0x2b

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb1([IIIII)V

    const/16 v0, 0x28

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x29

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x2a

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x2b

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x2c

    aget v13, v7, v0

    const/16 v0, 0x2d

    aget v14, v7, v0

    const/16 v0, 0x2e

    aget v15, v7, v0

    const/16 v0, 0x2f

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb0([IIIII)V

    const/16 v0, 0x2c

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x2d

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x2e

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x2f

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x30

    aget v13, v7, v0

    const/16 v0, 0x31

    aget v14, v7, v0

    const/16 v0, 0x32

    aget v15, v7, v0

    const/16 v0, 0x33

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb7([IIIII)V

    const/16 v0, 0x30

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x31

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x32

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x33

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x34

    aget v13, v7, v0

    const/16 v0, 0x35

    aget v14, v7, v0

    const/16 v0, 0x36

    aget v15, v7, v0

    const/16 v0, 0x37

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb6([IIIII)V

    const/16 v0, 0x34

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x35

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x36

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x37

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x38

    aget v13, v7, v0

    const/16 v0, 0x39

    aget v14, v7, v0

    const/16 v0, 0x3a

    aget v15, v7, v0

    const/16 v0, 0x3b

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb5([IIIII)V

    const/16 v0, 0x38

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x39

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x3a

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x3b

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x3c

    aget v13, v7, v0

    const/16 v0, 0x3d

    aget v14, v7, v0

    const/16 v0, 0x3e

    aget v15, v7, v0

    const/16 v0, 0x3f

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb4([IIIII)V

    const/16 v0, 0x3c

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x3d

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x3e

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x3f

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x40

    aget v13, v7, v0

    const/16 v0, 0x41

    aget v14, v7, v0

    const/16 v0, 0x42

    aget v15, v7, v0

    const/16 v0, 0x43

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb3([IIIII)V

    const/16 v0, 0x40

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x41

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x42

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x43

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x44

    aget v13, v7, v0

    const/16 v0, 0x45

    aget v14, v7, v0

    const/16 v0, 0x46

    aget v15, v7, v0

    const/16 v0, 0x47

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb2([IIIII)V

    const/16 v0, 0x44

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x45

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x46

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x47

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x48

    aget v13, v7, v0

    const/16 v0, 0x49

    aget v14, v7, v0

    const/16 v0, 0x4a

    aget v15, v7, v0

    const/16 v0, 0x4b

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb1([IIIII)V

    const/16 v0, 0x48

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x49

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x4a

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x4b

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x4c

    aget v13, v7, v0

    const/16 v0, 0x4d

    aget v14, v7, v0

    const/16 v0, 0x4e

    aget v15, v7, v0

    const/16 v0, 0x4f

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb0([IIIII)V

    const/16 v0, 0x4c

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x4d

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x4e

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x4f

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x50

    aget v13, v7, v0

    const/16 v0, 0x51

    aget v14, v7, v0

    const/16 v0, 0x52

    aget v15, v7, v0

    const/16 v0, 0x53

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb7([IIIII)V

    const/16 v0, 0x50

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x51

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x52

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x53

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x54

    aget v13, v7, v0

    const/16 v0, 0x55

    aget v14, v7, v0

    const/16 v0, 0x56

    aget v15, v7, v0

    const/16 v0, 0x57

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb6([IIIII)V

    const/16 v0, 0x54

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x55

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x56

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x57

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x58

    aget v13, v7, v0

    const/16 v0, 0x59

    aget v14, v7, v0

    const/16 v0, 0x5a

    aget v15, v7, v0

    const/16 v0, 0x5b

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb5([IIIII)V

    const/16 v0, 0x58

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x59

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x5a

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x5b

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x5c

    aget v13, v7, v0

    const/16 v0, 0x5d

    aget v14, v7, v0

    const/16 v0, 0x5e

    aget v15, v7, v0

    const/16 v0, 0x5f

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb4([IIIII)V

    const/16 v0, 0x5c

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x5d

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x5e

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x5f

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x60

    aget v13, v7, v0

    const/16 v0, 0x61

    aget v14, v7, v0

    const/16 v0, 0x62

    aget v15, v7, v0

    const/16 v0, 0x63

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb3([IIIII)V

    const/16 v0, 0x60

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x61

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x62

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x63

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x64

    aget v13, v7, v0

    const/16 v0, 0x65

    aget v14, v7, v0

    const/16 v0, 0x66

    aget v15, v7, v0

    const/16 v0, 0x67

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb2([IIIII)V

    const/16 v0, 0x64

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x65

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x66

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x67

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x68

    aget v13, v7, v0

    const/16 v0, 0x69

    aget v14, v7, v0

    const/16 v0, 0x6a

    aget v15, v7, v0

    const/16 v0, 0x6b

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb1([IIIII)V

    const/16 v0, 0x68

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x69

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x6a

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x6b

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x6c

    aget v13, v7, v0

    const/16 v0, 0x6d

    aget v14, v7, v0

    const/16 v0, 0x6e

    aget v15, v7, v0

    const/16 v0, 0x6f

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb0([IIIII)V

    const/16 v0, 0x6c

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x6d

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x6e

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x6f

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x70

    aget v13, v7, v0

    const/16 v0, 0x71

    aget v14, v7, v0

    const/16 v0, 0x72

    aget v15, v7, v0

    const/16 v0, 0x73

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb7([IIIII)V

    const/16 v0, 0x70

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x71

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x72

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x73

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x74

    aget v13, v7, v0

    const/16 v0, 0x75

    aget v14, v7, v0

    const/16 v0, 0x76

    aget v15, v7, v0

    const/16 v0, 0x77

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb6([IIIII)V

    const/16 v0, 0x74

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x75

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x76

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x77

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x78

    aget v13, v7, v0

    const/16 v0, 0x79

    aget v14, v7, v0

    const/16 v0, 0x7a

    aget v15, v7, v0

    const/16 v0, 0x7b

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb5([IIIII)V

    const/16 v0, 0x78

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x79

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x7a

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x7b

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x7c

    aget v13, v7, v0

    const/16 v0, 0x7d

    aget v14, v7, v0

    const/16 v0, 0x7e

    aget v15, v7, v0

    const/16 v0, 0x7f

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb4([IIIII)V

    const/16 v0, 0x7c

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x7d

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x7e

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x7f

    aget v1, v2, v8

    aput v1, v7, v0

    const/16 v0, 0x80

    aget v13, v7, v0

    const/16 v0, 0x81

    aget v14, v7, v0

    const/16 v0, 0x82

    aget v15, v7, v0

    const/16 v0, 0x83

    aget v16, v7, v0

    invoke-virtual/range {v11 .. v16}, Lorg/bouncycastle/crypto/engines/TnepresEngine;->sb3([IIIII)V

    const/16 v0, 0x80

    aget v1, v2, v5

    aput v1, v7, v0

    const/16 v0, 0x81

    aget v1, v2, v6

    aput v1, v7, v0

    const/16 v0, 0x82

    aget v1, v2, v3

    aput v1, v7, v0

    const/16 v0, 0x83

    aget v1, v2, v8

    aput v1, v7, v0

    return-object v7

    :cond_5d6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "key must be a multiple of 4 bytes"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
