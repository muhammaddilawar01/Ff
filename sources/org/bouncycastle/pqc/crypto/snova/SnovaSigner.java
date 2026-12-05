package org.bouncycastle.pqc.crypto.snova;

import java.lang.reflect.Array;
import java.security.SecureRandom;
import org.bouncycastle.crypto.CipherParameters;
import org.bouncycastle.crypto.CryptoServicesRegistrar;
import org.bouncycastle.crypto.digests.SHAKEDigest;
import org.bouncycastle.crypto.params.ParametersWithRandom;
import org.bouncycastle.pqc.crypto.MessageSigner;
import org.bouncycastle.util.Arrays;
import org.bouncycastle.util.GF16;

/* JADX INFO: loaded from: classes84.dex */
public class SnovaSigner implements MessageSigner {
    private SnovaEngine engine;
    private SnovaParameters params;
    private SnovaPrivateKeyParameters privKey;
    private SnovaPublicKeyParameters pubKey;
    private SecureRandom random;
    private final SHAKEDigest shake = new SHAKEDigest(256);

    private void evaluation(byte[] bArr, MapGroup1 mapGroup1, byte[][][][] bArr2, byte[] bArr3) {
        int m = this.params.getM();
        int alpha = this.params.getAlpha();
        int n = this.params.getN();
        int l = this.params.getL();
        int lsq = this.params.getLsq();
        int o = this.params.getO();
        byte[][][] bArr4 = (byte[][][]) Array.newInstance((Class<?>) Byte.TYPE, alpha, n, lsq);
        byte[][][] bArr5 = (byte[][][]) Array.newInstance((Class<?>) Byte.TYPE, alpha, n, lsq);
        byte[] bArr6 = new byte[lsq];
        int i = 0;
        int i2 = 0;
        while (i2 < m) {
            int i3 = 0;
            int i4 = 0;
            while (i3 < n) {
                int i5 = 0;
                while (i5 < alpha) {
                    GF16Utils.gf16mTranMulMul(bArr3, i4, mapGroup1.aAlpha[i2][i5], mapGroup1.bAlpha[i2][i5], mapGroup1.qAlpha1[i2][i5], mapGroup1.qAlpha2[i2][i5], bArr6, bArr4[i5][i3], bArr5[i5][i3], l);
                    i5++;
                    i3 = i3;
                }
                i3++;
                i4 += lsq;
            }
            int i6 = i2;
            int i7 = 0;
            while (i7 < alpha) {
                if (i6 >= o) {
                    i6 -= o;
                }
                int i8 = 0;
                while (i8 < n) {
                    int i9 = i;
                    int i10 = i2;
                    byte[] bArr7 = bArr6;
                    int i11 = o;
                    int i12 = lsq;
                    int i13 = l;
                    GF16Utils.gf16mMul(getPMatrix(mapGroup1, bArr2, i6, i8, 0), bArr5[i7][0], bArr7, i13);
                    int i14 = 1;
                    while (i14 < n) {
                        int i15 = i14;
                        GF16Utils.gf16mMulTo(getPMatrix(mapGroup1, bArr2, i6, i8, i14), bArr5[i7][i15], bArr7, i13);
                        i14 = i15 + 1;
                    }
                    GF16Utils.gf16mMulTo(bArr4[i7][i8], bArr7, bArr, i9, i13);
                    i8++;
                    l = i13;
                    bArr6 = bArr7;
                    i = i9;
                    i2 = i10;
                    o = i11;
                    lsq = i12;
                }
                i7++;
                i6++;
                i2 = i2;
            }
            i2++;
            i += lsq;
            bArr6 = bArr6;
        }
    }

    private byte[] getMessageHash(byte[] bArr) {
        byte[] bArr2 = new byte[this.shake.getDigestSize()];
        this.shake.update(bArr, 0, bArr.length);
        this.shake.doFinal(bArr2, 0);
        return bArr2;
    }

    private byte[] getPMatrix(MapGroup1 mapGroup1, byte[][][][] bArr, int i, int i2, int i3) {
        int v = this.params.getV();
        if (i2 < v) {
            return i3 < v ? mapGroup1.p11[i][i2][i3] : mapGroup1.p12[i][i2][i3 - v];
        }
        return i3 < v ? mapGroup1.p21[i][i2 - v][i3] : bArr[i][i2 - v][i3 - v];
    }

    private int performGaussianElimination(byte[][] bArr, byte[] bArr2, int i) {
        int i2 = i + 1;
        int i3 = 0;
        while (i3 < i) {
            int i4 = i3;
            while (i4 < i && bArr[i4][i3] == 0) {
                i4++;
            }
            if (i4 >= i) {
                return 1;
            }
            if (i4 != i3) {
                byte[] bArr3 = bArr[i3];
                bArr[i3] = bArr[i4];
                bArr[i4] = bArr3;
            }
            byte bInv = GF16.inv(bArr[i3][i3]);
            for (int i5 = i3; i5 < i2; i5++) {
                byte[] bArr4 = bArr[i3];
                bArr4[i5] = GF16.mul(bArr4[i5], bInv);
            }
            int i6 = i3 + 1;
            for (int i7 = i6; i7 < i; i7++) {
                byte b = bArr[i7][i3];
                if (b != 0) {
                    for (int i8 = i3; i8 < i2; i8++) {
                        byte[] bArr5 = bArr[i7];
                        bArr5[i8] = (byte) (bArr5[i8] ^ GF16.mul(bArr[i3][i8], b));
                    }
                }
            }
            i3 = i6;
        }
        for (int i9 = i - 1; i9 >= 0; i9--) {
            byte bMul = bArr[i9][i];
            for (int i10 = i9 + 1; i10 < i; i10++) {
                bMul = (byte) (bMul ^ GF16.mul(bArr[i9][i10], bArr2[i10]));
            }
            bArr2[i9] = bMul;
        }
        return 0;
    }

    void createSignedHash(byte[] bArr, int i, byte[] bArr2, int i2, byte[] bArr3, int i3, int i4, byte[] bArr4, int i5) {
        this.shake.update(bArr, 0, i);
        this.shake.update(bArr2, 0, i2);
        this.shake.update(bArr3, i3, i4);
        this.shake.doFinal(bArr4, 0, i5);
    }

    @Override // org.bouncycastle.pqc.crypto.MessageSigner
    public byte[] generateSignature(byte[] bArr) {
        byte[] bArrCopyOfRange;
        byte[] bArrCopyOfRange2;
        byte[] messageHash = getMessageHash(bArr);
        byte[] bArr2 = new byte[this.params.getSaltLength()];
        this.random.nextBytes(bArr2);
        byte[] bArr3 = new byte[(((this.params.getN() * this.params.getLsq()) + 1) >>> 1) + this.params.getSaltLength()];
        SnovaKeyElements snovaKeyElements = new SnovaKeyElements(this.params);
        if (this.params.isSkIsSeed()) {
            byte[] privateKey = this.privKey.getPrivateKey();
            bArrCopyOfRange = Arrays.copyOfRange(privateKey, 0, 16);
            bArrCopyOfRange2 = Arrays.copyOfRange(privateKey, 16, privateKey.length);
            this.engine.genMap1T12Map2(snovaKeyElements, bArrCopyOfRange, bArrCopyOfRange2);
        } else {
            byte[] privateKey2 = this.privKey.getPrivateKey();
            int length = (privateKey2.length - 48) << 1;
            byte[] bArr4 = new byte[length];
            GF16Utils.decodeMergeInHalf(privateKey2, bArr4, length);
            SnovaKeyElements.copy4d(bArr4, SnovaKeyElements.copy4d(bArr4, SnovaKeyElements.copy4d(bArr4, SnovaKeyElements.copy3d(bArr4, SnovaKeyElements.copy3d(bArr4, SnovaKeyElements.copy3d(bArr4, SnovaKeyElements.copy3d(bArr4, SnovaKeyElements.copy3d(bArr4, 0, snovaKeyElements.map1.aAlpha), snovaKeyElements.map1.bAlpha), snovaKeyElements.map1.qAlpha1), snovaKeyElements.map1.qAlpha2), snovaKeyElements.T12), snovaKeyElements.map2.f11), snovaKeyElements.map2.f12), snovaKeyElements.map2.f21);
            bArrCopyOfRange = Arrays.copyOfRange(privateKey2, privateKey2.length - 48, privateKey2.length - 32);
            bArrCopyOfRange2 = Arrays.copyOfRange(privateKey2, privateKey2.length - 32, privateKey2.length);
        }
        signDigestCore(bArr3, messageHash, bArr2, snovaKeyElements.map1.aAlpha, snovaKeyElements.map1.bAlpha, snovaKeyElements.map1.qAlpha1, snovaKeyElements.map1.qAlpha2, snovaKeyElements.T12, snovaKeyElements.map2.f11, snovaKeyElements.map2.f12, snovaKeyElements.map2.f21, bArrCopyOfRange, bArrCopyOfRange2);
        return Arrays.concatenate(bArr3, bArr);
    }

    @Override // org.bouncycastle.pqc.crypto.MessageSigner
    public void init(boolean z, CipherParameters cipherParameters) {
        SecureRandom secureRandom;
        if (z) {
            this.pubKey = null;
            if (cipherParameters instanceof ParametersWithRandom) {
                ParametersWithRandom parametersWithRandom = (ParametersWithRandom) cipherParameters;
                this.privKey = (SnovaPrivateKeyParameters) parametersWithRandom.getParameters();
                secureRandom = parametersWithRandom.getRandom();
            } else {
                this.privKey = (SnovaPrivateKeyParameters) cipherParameters;
                secureRandom = CryptoServicesRegistrar.getSecureRandom();
            }
            this.random = secureRandom;
            this.params = this.privKey.getParameters();
        } else {
            SnovaPublicKeyParameters snovaPublicKeyParameters = (SnovaPublicKeyParameters) cipherParameters;
            this.pubKey = snovaPublicKeyParameters;
            this.params = snovaPublicKeyParameters.getParameters();
            this.privKey = null;
            this.random = null;
        }
        this.engine = new SnovaEngine(this.params);
    }

    void signDigestCore(byte[] bArr, byte[] bArr2, byte[] bArr3, byte[][][] bArr4, byte[][][] bArr5, byte[][][] bArr6, byte[][][] bArr7, byte[][][] bArr8, byte[][][][] bArr9, byte[][][][] bArr10, byte[][][][] bArr11, byte[] bArr12, byte[] bArr13) {
        int i;
        int i2;
        byte[] bArr14;
        int i3;
        int i4;
        int i5;
        byte b;
        byte b2;
        byte[] bArr15 = bArr2;
        int m = this.params.getM();
        int l = this.params.getL();
        int lsq = this.params.getLsq();
        int alpha = this.params.getAlpha();
        int v = this.params.getV();
        int o = this.params.getO();
        int n = this.params.getN();
        int i6 = m * lsq;
        int i7 = o * lsq;
        int i8 = v * lsq;
        int i9 = (i7 + 1) >>> 1;
        byte[][] bArr16 = (byte[][]) Array.newInstance((Class<?>) Byte.TYPE, i6, i6 + 1);
        byte[][] bArr17 = (byte[][]) Array.newInstance((Class<?>) Byte.TYPE, lsq, lsq);
        byte[][][] bArr18 = (byte[][][]) Array.newInstance((Class<?>) Byte.TYPE, alpha, v, lsq);
        byte[][][] bArr19 = (byte[][][]) Array.newInstance((Class<?>) Byte.TYPE, alpha, v, lsq);
        byte[] bArr20 = new byte[lsq];
        byte[] bArr21 = new byte[lsq];
        int i10 = n * lsq;
        byte[] bArr22 = new byte[i9];
        int i11 = (i8 + 1) >>> 1;
        byte[] bArr23 = new byte[i11];
        byte[] bArr24 = new byte[l];
        int i12 = m;
        int i13 = o;
        byte[] bArr25 = new byte[i6];
        int i14 = v;
        byte[] bArr26 = new byte[lsq];
        byte[] bArr27 = new byte[i10];
        int i15 = i11;
        byte[] bArr28 = bArr23;
        byte[] bArr29 = new byte[i6];
        int i16 = alpha;
        int i17 = lsq;
        int i18 = l;
        createSignedHash(bArr12, bArr12.length, bArr2, bArr15.length, bArr3, 0, bArr3.length, bArr22, i9);
        byte b3 = 0;
        GF16.decode(bArr22, 0, bArr29, 0, i6);
        byte b4 = 0;
        while (true) {
            for (int i19 = b3; i19 < bArr16.length; i19++) {
                Arrays.fill(bArr16[i19], b3);
            }
            byte b5 = (byte) (b4 + 1);
            for (int i20 = b3; i20 < i6; i20++) {
                bArr16[i20][i6] = bArr29[i20];
            }
            this.shake.update(bArr13, b3, bArr13.length);
            this.shake.update(bArr15, b3, bArr15.length);
            this.shake.update(bArr3, b3, bArr3.length);
            this.shake.update(b5);
            byte[] bArr30 = bArr28;
            int i21 = i15;
            this.shake.doFinal(bArr30, b3, i21);
            byte[] bArr31 = bArr27;
            GF16.decode(bArr30, bArr31, i21 << 1);
            int i22 = b3;
            int i23 = i22;
            int i24 = i12;
            while (i22 < i24) {
                Arrays.fill(bArr26, b3);
                int i25 = i22;
                int i26 = b3;
                int i27 = i16;
                while (i26 < i27) {
                    byte b6 = b5;
                    int i28 = i13;
                    if (i25 >= i28) {
                        i25 -= i28;
                    }
                    int i29 = i25;
                    int i30 = i21;
                    int i31 = i14;
                    int i32 = 0;
                    int i33 = 0;
                    while (i32 < i31) {
                        GF16Utils.gf16mTranMulMul(bArr31, i33, bArr4[i22][i26], bArr5[i22][i26], bArr6[i22][i26], bArr7[i22][i26], bArr24, bArr18[i26][i32], bArr19[i26][i32], i18);
                        i32++;
                        i33 += i17;
                        bArr29 = bArr29;
                    }
                    byte[] bArr32 = bArr29;
                    int i34 = i17;
                    int i35 = 0;
                    while (i35 < i31) {
                        int i36 = 0;
                        while (i36 < i31) {
                            GF16Utils.gf16mMulMulTo(bArr18[i26][i35], bArr9[i29][i35][i36], bArr19[i26][i36], bArr24, bArr26, i18);
                            i36++;
                            i24 = i24;
                            i22 = i22;
                            i26 = i26;
                            i35 = i35;
                            bArr30 = bArr30;
                            bArr31 = bArr31;
                        }
                        i35++;
                    }
                    i26++;
                    i25 = i29 + 1;
                    i13 = i28;
                    i14 = i31;
                    i17 = i34;
                    bArr29 = bArr32;
                    b5 = b6;
                    i21 = i30;
                }
                int i37 = i24;
                int i38 = i22;
                byte[] bArr33 = bArr31;
                byte[] bArr34 = bArr30;
                byte b7 = b5;
                int i39 = i21;
                byte[] bArr35 = bArr29;
                int i40 = i13;
                int i41 = i14;
                byte[] bArr36 = bArr26;
                int i42 = i17;
                int i43 = i18;
                int i44 = 0;
                for (int i45 = 0; i45 < i43; i45++) {
                    int i46 = 0;
                    while (i46 < i43) {
                        byte[] bArr37 = bArr16[i23 + i44];
                        bArr37[i6] = (byte) (bArr36[i44] ^ bArr37[i6]);
                        i46++;
                        i44++;
                    }
                }
                int i47 = 0;
                int i48 = 0;
                while (i47 < i40) {
                    int i49 = i38;
                    int i50 = 0;
                    while (i50 < i27) {
                        if (i49 >= i40) {
                            i49 -= i40;
                        }
                        int i51 = i49;
                        for (int i52 = 0; i52 < i42; i52++) {
                            Arrays.fill(bArr17[i52], (byte) 0);
                        }
                        int i53 = 0;
                        while (i53 < i41) {
                            int i54 = i53;
                            int i55 = i50;
                            int i56 = i47;
                            GF16Utils.gf16mMulMul(bArr18[i50][i53], bArr10[i51][i53][i47], bArr7[i38][i50], bArr24, bArr20, i43);
                            GF16Utils.gf16mMulMul(bArr6[i38][i55], bArr11[i51][i56][i54], bArr19[i55][i54], bArr24, bArr21, i43);
                            int i57 = 0;
                            int i58 = 0;
                            int i59 = 0;
                            while (i59 < i42) {
                                if (i57 == i43) {
                                    i58 += i43;
                                    i57 = 0;
                                }
                                byte b8 = bArr20[i58];
                                byte b9 = bArr21[i57];
                                int i60 = 0;
                                int i61 = 0;
                                int i62 = 0;
                                int i63 = 0;
                                int i64 = 0;
                                while (i60 < i42) {
                                    if (i61 == i43) {
                                        int i65 = i62 + 1;
                                        i63 += i43;
                                        byte b10 = bArr20[i58 + i65];
                                        i5 = i65;
                                        b2 = bArr21[i63 + i57];
                                        i64 = 0;
                                        b = b10;
                                        i61 = 0;
                                    } else {
                                        i5 = i62;
                                        b = b8;
                                        b2 = b9;
                                    }
                                    byte b11 = bArr5[i38][i55][i64 + i57];
                                    int i66 = i58;
                                    byte b12 = bArr4[i38][i55][i58 + i61];
                                    byte[] bArr38 = bArr17[i59];
                                    bArr38[i60] = (byte) (bArr38[i60] ^ (GF16.mul(b12, b2) ^ GF16.mul(b, b11)));
                                    i60++;
                                    i61++;
                                    i64 += i43;
                                    b8 = b;
                                    b9 = b2;
                                    i58 = i66;
                                    i27 = i27;
                                    i62 = i5;
                                }
                                i59++;
                                i57++;
                            }
                            i53 = i54 + 1;
                            i50 = i55;
                            i47 = i56;
                        }
                        int i67 = i50;
                        int i68 = i47;
                        int i69 = i27;
                        for (int i70 = 0; i70 < i42; i70++) {
                            for (int i71 = 0; i71 < i42; i71++) {
                                byte[] bArr39 = bArr16[i23 + i70];
                                int i72 = i48 + i71;
                                bArr39[i72] = (byte) (bArr39[i72] ^ bArr17[i70][i71]);
                            }
                        }
                        i50 = i67 + 1;
                        i49 = i51 + 1;
                        i47 = i68;
                        i27 = i69;
                    }
                    i47++;
                    i48 += i42;
                }
                i16 = i27;
                i22 = i38 + 1;
                i23 += i42;
                i13 = i40;
                i14 = i41;
                i17 = i42;
                i18 = i43;
                bArr26 = bArr36;
                i24 = i37;
                bArr30 = bArr34;
                bArr29 = bArr35;
                b5 = b7;
                bArr31 = bArr33;
                i21 = i39;
                b3 = 0;
            }
            int i73 = i24;
            bArr27 = bArr31;
            byte[] bArr40 = bArr30;
            byte b13 = b5;
            i15 = i21;
            byte[] bArr41 = bArr29;
            i = i18;
            i2 = i13;
            bArr14 = bArr25;
            i3 = i14;
            byte[] bArr42 = bArr26;
            i4 = i17;
            if (performGaussianElimination(bArr16, bArr14, i6) == 0) {
                break;
            }
            bArr25 = bArr14;
            i13 = i2;
            i14 = i3;
            i17 = i4;
            i18 = i;
            bArr26 = bArr42;
            i12 = i73;
            bArr28 = bArr40;
            bArr29 = bArr41;
            b4 = b13;
            b3 = 0;
            bArr15 = bArr2;
        }
        int i74 = 0;
        int i75 = 0;
        while (i74 < i3) {
            int i76 = 0;
            int i77 = 0;
            while (i76 < i2) {
                GF16Utils.gf16mMulTo(bArr8[i74][i76], bArr14, i77, bArr27, i75, i);
                i76++;
                i77 += i4;
            }
            i74++;
            i75 += i4;
        }
        System.arraycopy(bArr14, 0, bArr27, i8, i7);
        GF16.encode(bArr27, bArr, i10);
        System.arraycopy(bArr3, 0, bArr, bArr.length - 16, 16);
    }

    @Override // org.bouncycastle.pqc.crypto.MessageSigner
    public boolean verifySignature(byte[] bArr, byte[] bArr2) {
        byte[] messageHash = getMessageHash(bArr);
        MapGroup1 mapGroup1 = new MapGroup1(this.params);
        byte[] encoded = this.pubKey.getEncoded();
        byte[] bArrCopyOf = Arrays.copyOf(encoded, 16);
        byte[] bArrCopyOfRange = Arrays.copyOfRange(encoded, 16, encoded.length);
        this.engine.genABQP(mapGroup1, bArrCopyOf);
        byte[][][][] bArr3 = (byte[][][][]) Array.newInstance((Class<?>) Byte.TYPE, this.params.getM(), this.params.getO(), this.params.getO(), this.params.getLsq());
        if ((this.params.getLsq() & 1) == 0) {
            MapGroup1.decodeP(bArrCopyOfRange, 0, bArr3, bArrCopyOfRange.length << 1);
        } else {
            int length = bArrCopyOfRange.length << 1;
            byte[] bArr4 = new byte[length];
            GF16.decode(bArrCopyOfRange, bArr4, length);
            MapGroup1.fillP(bArr4, 0, bArr3, length);
        }
        return verifySignatureCore(messageHash, bArr2, bArrCopyOf, mapGroup1, bArr3);
    }

    boolean verifySignatureCore(byte[] bArr, byte[] bArr2, byte[] bArr3, MapGroup1 mapGroup1, byte[][][][] bArr4) {
        int lsq = this.params.getLsq();
        int o = this.params.getO() * lsq;
        int i = (o + 1) >>> 1;
        int saltLength = this.params.getSaltLength();
        int m = this.params.getM();
        int n = this.params.getN() * lsq;
        byte[] bArr5 = new byte[i];
        createSignedHash(bArr3, bArr3.length, bArr, bArr.length, bArr2, (n + 1) >>> 1, saltLength, bArr5, i);
        if ((o & 1) != 0) {
            int i2 = i - 1;
            bArr5[i2] = (byte) (bArr5[i2] & 15);
        }
        byte[] bArr6 = new byte[n];
        GF16.decode(bArr2, 0, bArr6, 0, n);
        int i3 = m * lsq;
        byte[] bArr7 = new byte[i3];
        evaluation(bArr7, mapGroup1, bArr4, bArr6);
        byte[] bArr8 = new byte[i];
        GF16.encode(bArr7, bArr8, i3);
        return Arrays.areEqual(bArr5, bArr8);
    }
}
