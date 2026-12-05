package org.bouncycastle.pqc.crypto.mayo;

import java.security.SecureRandom;
import kotlin.UByte;
import org.bouncycastle.crypto.CipherParameters;
import org.bouncycastle.crypto.CryptoServicesRegistrar;
import org.bouncycastle.crypto.digests.SHAKEDigest;
import org.bouncycastle.crypto.params.ParametersWithRandom;
import org.bouncycastle.pqc.crypto.MessageSigner;
import org.bouncycastle.util.Arrays;
import org.bouncycastle.util.Bytes;
import org.bouncycastle.util.GF16;
import org.bouncycastle.util.Longs;
import org.bouncycastle.util.Pack;

/* JADX INFO: loaded from: classes84.dex */
public class MayoSigner implements MessageSigner {
    private static final long EVEN_2BYTES = 281470681808895L;
    private static final long EVEN_BYTES = 71777214294589695L;
    private static final int F_TAIL_LEN = 4;
    private MayoParameters params;
    private MayoPrivateKeyParameters privKey;
    private MayoPublicKeyParameters pubKey;
    private SecureRandom random;

    private static long ctCompare64(int i, int i2) {
        return (-(i ^ i2)) >> 63;
    }

    private static void mVecMultiplyBins(int i, int i2, long[] jArr, long[] jArr2) {
        int i3 = i + i;
        int i4 = i3 + i;
        int i5 = i4 + i;
        int i6 = i5 + i;
        int i7 = i6 + i;
        int i8 = i7 + i;
        int i9 = i8 + i;
        int i10 = i9 + i;
        int i11 = i10 + i;
        int i12 = i11 + i;
        int i13 = i12 + i;
        int i14 = i13 + i;
        int i15 = i14 + i;
        int i16 = i15 + i;
        int i17 = 0;
        int i18 = 0;
        while (i17 < i2) {
            int i19 = i18;
            int i20 = 0;
            while (i20 < i) {
                long j = jArr[i19 + i6];
                long j2 = j & 1229782938247303441L;
                long j3 = (jArr[i19 + i11] ^ ((j & (-1229782938247303442L)) >>> 1)) ^ ((j2 << 3) + j2);
                long j4 = jArr[i19 + i12];
                long j5 = (j4 & (-8608480567731124088L)) >>> 3;
                long j6 = (jArr[i19 + i13] ^ ((j4 & 8608480567731124087L) << 1)) ^ ((j5 << 1) + j5);
                long j7 = j3 & 1229782938247303441L;
                long j8 = (jArr[i19 + i8] ^ ((j3 & (-1229782938247303442L)) >>> 1)) ^ ((j7 << 3) + j7);
                long j9 = (j6 & (-8608480567731124088L)) >>> 3;
                long j10 = (jArr[i19 + i7] ^ ((j6 & 8608480567731124087L) << 1)) ^ ((j9 << 1) + j9);
                long j11 = j8 & 1229782938247303441L;
                long j12 = (jArr[i19 + i15] ^ ((j8 & (-1229782938247303442L)) >>> 1)) ^ ((j11 << 3) + j11);
                long j13 = (j10 & (-8608480567731124088L)) >>> 3;
                long j14 = (jArr[i19 + i4] ^ ((j10 & 8608480567731124087L) << 1)) ^ ((j13 << 1) + j13);
                long j15 = j12 & 1229782938247303441L;
                long j16 = (jArr[i19 + i16] ^ ((j12 & (-1229782938247303442L)) >>> 1)) ^ ((j15 << 3) + j15);
                long j17 = (j14 & (-8608480567731124088L)) >>> 3;
                long j18 = (jArr[i19 + i9] ^ ((j14 & 8608480567731124087L) << 1)) ^ ((j17 << 1) + j17);
                long j19 = j16 & 1229782938247303441L;
                long j20 = (jArr[i19 + i14] ^ ((j16 & (-1229782938247303442L)) >>> 1)) ^ ((j19 << 3) + j19);
                long j21 = (j18 & (-8608480567731124088L)) >>> 3;
                long j22 = (jArr[i19 + i5] ^ ((j18 & 8608480567731124087L) << 1)) ^ ((j21 << 1) + j21);
                long j23 = j20 & 1229782938247303441L;
                long j24 = (jArr[i19 + i10] ^ ((j20 & (-1229782938247303442L)) >>> 1)) ^ ((j23 << 3) + j23);
                long j25 = (j22 & (-8608480567731124088L)) >>> 3;
                long j26 = (jArr[i19 + i3] ^ ((j22 & 8608480567731124087L) << 1)) ^ ((j25 << 1) + j25);
                long j27 = j24 & 1229782938247303441L;
                long j28 = (jArr[i19 + i] ^ ((j24 & (-1229782938247303442L)) >>> 1)) ^ ((j27 << 3) + j27);
                long j29 = (j26 & (-8608480567731124088L)) >>> 3;
                jArr2[(i18 >> 4) + i20] = (j28 ^ ((j26 & 8608480567731124087L) << 1)) ^ ((j29 << 1) + j29);
                i20++;
                i19++;
            }
            i17++;
            i18 += i << 4;
        }
    }

    private static void mayoGenericMCalculatePS(MayoParameters mayoParameters, long[] jArr, int i, int i2, byte[] bArr, int i3, int i4, int i5, long[] jArr2) {
        int i6 = i3;
        int i7 = i4;
        int i8 = i7 + i6;
        int mVecLimbs = mayoParameters.getMVecLimbs();
        long[] jArr3 = new long[(((mayoParameters.getK() * mVecLimbs) * mayoParameters.getN()) * mVecLimbs) << 4];
        int i9 = i7 * mVecLimbs;
        int i10 = 0;
        int i11 = 0;
        int i12 = 0;
        int i13 = 0;
        while (i10 < i6) {
            for (int i14 = i10; i14 < i6; i14++) {
                int i15 = 0;
                int i16 = 0;
                while (i15 < i5) {
                    Longs.xorTo(mVecLimbs, jArr, i12, jArr3, (((i13 + i15) << 4) + (bArr[i16 + i14] & 255)) * mVecLimbs);
                    i15++;
                    i16 += i8;
                }
                i12 += mVecLimbs;
            }
            int i17 = i11;
            int i18 = 0;
            while (i18 < i7) {
                int i19 = 0;
                int i20 = 0;
                while (i19 < i5) {
                    Longs.xorTo(mVecLimbs, jArr, i + i17, jArr3, (((i13 + i19) << 4) + (bArr[i20 + i18 + i6] & 255)) * mVecLimbs);
                    i19++;
                    i20 += i8;
                    i12 = i12;
                }
                i18++;
                i17 += mVecLimbs;
                i7 = i4;
            }
            i10++;
            i13 += i5;
            i11 += i9;
            i7 = i4;
        }
        int i21 = i6 * i5;
        int i22 = 0;
        while (i6 < i8) {
            for (int i23 = i6; i23 < i8; i23++) {
                int i24 = 0;
                int i25 = 0;
                while (i24 < i5) {
                    Longs.xorTo(mVecLimbs, jArr, i2 + i22, jArr3, (((i21 + i24) << 4) + (bArr[i25 + i23] & 255)) * mVecLimbs);
                    i24++;
                    i25 += i8;
                }
                i22 += mVecLimbs;
            }
            i6++;
            i21 += i5;
        }
        mVecMultiplyBins(mVecLimbs, i8 * i5, jArr3, jArr2);
    }

    private static void mayoGenericMCalculateSPS(long[] jArr, byte[] bArr, int i, int i2, int i3, long[] jArr2) {
        int i4 = i2;
        int i5 = i4 * i4;
        long[] jArr3 = new long[(i * i5) << 4];
        int i6 = i4 * i;
        int i7 = 0;
        int i8 = 0;
        int i9 = 0;
        while (i7 < i4) {
            int i10 = 0;
            int i11 = 0;
            while (i10 < i3) {
                int i12 = ((bArr[i8 + i10] & 255) * i) + i9;
                int i13 = 0;
                int i14 = 0;
                while (i13 < i4) {
                    Longs.xorTo(i, jArr, i11 + i14, jArr3, i12 + (i14 << 4));
                    i13++;
                    i14 += i;
                    i4 = i2;
                }
                i10++;
                i11 += i6;
                i4 = i2;
            }
            i7++;
            i8 += i3;
            i9 += i6 << 4;
            i4 = i2;
        }
        mVecMultiplyBins(i, i5, jArr3, jArr2);
    }

    private static int mulTable(int i) {
        int i2 = i * 134480385;
        int i3 = (-252645136) & i2;
        return (i2 ^ (i3 >>> 4)) ^ (i3 >>> 3);
    }

    private static void transpose16x16Nibbles(long[] jArr, int i) {
        for (int i2 = 0; i2 < 16; i2 += 2) {
            int i3 = i + i2;
            int i4 = i3 + 1;
            long j = jArr[i3];
            long j2 = ((j >>> 4) ^ jArr[i4]) & 1085102592571150095L;
            jArr[i3] = j ^ (j2 << 4);
            jArr[i4] = jArr[i4] ^ j2;
        }
        int i5 = i;
        for (int i6 = 0; i6 < 16; i6 += 4) {
            long j3 = jArr[i5];
            long j4 = ((j3 >>> 8) ^ jArr[i5 + 2]) & EVEN_BYTES;
            int i7 = i5 + 1;
            long j5 = EVEN_BYTES & ((jArr[i7] >>> 8) ^ jArr[i5 + 3]);
            jArr[i5] = j3 ^ (j4 << 8);
            int i8 = i5 + 2;
            jArr[i7] = jArr[i7] ^ (j5 << 8);
            int i9 = i5 + 3;
            jArr[i8] = jArr[i8] ^ j4;
            i5 += 4;
            jArr[i9] = jArr[i9] ^ j5;
        }
        for (int i10 = 0; i10 < 4; i10++) {
            int i11 = i + i10;
            long j6 = jArr[i11];
            int i12 = i11 + 4;
            long j7 = ((j6 >>> 16) ^ jArr[i12]) & EVEN_2BYTES;
            int i13 = i11 + 8;
            int i14 = i11 + 12;
            long j8 = EVEN_2BYTES & ((jArr[i13] >>> 16) ^ jArr[i14]);
            jArr[i11] = j6 ^ (j7 << 16);
            jArr[i13] = jArr[i13] ^ (j8 << 16);
            jArr[i12] = jArr[i12] ^ j7;
            jArr[i14] = jArr[i14] ^ j8;
        }
        for (int i15 = 0; i15 < 8; i15++) {
            int i16 = i + i15;
            long j9 = jArr[i16];
            int i17 = i16 + 8;
            long j10 = ((j9 >>> 32) ^ jArr[i17]) & 4294967295L;
            jArr[i16] = j9 ^ (j10 << 32);
            jArr[i17] = jArr[i17] ^ j10;
        }
    }

    private static void vecMulAddU64(int i, long[] jArr, byte b, long[] jArr2) {
        int iMulTable = mulTable(b & UByte.MAX_VALUE);
        for (int i2 = 0; i2 < i; i2++) {
            long j = jArr[i2];
            jArr2[i2] = ((((j >>> 3) & 1229782938247303441L) * ((long) ((iMulTable >>> 24) & 15))) ^ ((((j & 1229782938247303441L) * ((long) (iMulTable & 255))) ^ (((j >>> 1) & 1229782938247303441L) * ((long) ((iMulTable >>> 8) & 15)))) ^ (((j >>> 2) & 1229782938247303441L) * ((long) ((iMulTable >>> 16) & 15))))) ^ jArr2[i2];
        }
    }

    private static void vecMulAddU64(int i, long[] jArr, byte b, long[] jArr2, int i2) {
        int iMulTable = mulTable(b & UByte.MAX_VALUE);
        for (int i3 = 0; i3 < i; i3++) {
            long j = jArr[i3];
            int i4 = i2 + i3;
            jArr2[i4] = ((((j >>> 3) & 1229782938247303441L) * ((long) ((iMulTable >>> 24) & 15))) ^ ((((j & 1229782938247303441L) * ((long) (iMulTable & 255))) ^ (((j >>> 1) & 1229782938247303441L) * ((long) ((iMulTable >>> 8) & 15)))) ^ (((j >>> 2) & 1229782938247303441L) * ((long) ((iMulTable >>> 16) & 15))))) ^ jArr2[i4];
        }
    }

    void computeA(long[] jArr, byte[] bArr) {
        int i;
        int i2;
        char c;
        int k = this.params.getK();
        int o = this.params.getO();
        int m = this.params.getM();
        int mVecLimbs = this.params.getMVecLimbs();
        int aCols = this.params.getACols();
        int[] fTail = this.params.getFTail();
        int i3 = o * k;
        int i4 = o * mVecLimbs;
        int i5 = ((i3 + 15) >> 4) << 4;
        long[] jArr2 = new long[(((m + 7) >>> 3) * i5) << 4];
        int i6 = m & 15;
        if (i6 != 0) {
            long j = (1 << (i6 << 2)) - 1;
            int i7 = mVecLimbs - 1;
            int i8 = 0;
            while (i8 < i3) {
                jArr[i7] = jArr[i7] & j;
                i8++;
                i7 += mVecLimbs;
            }
        }
        int i9 = 0;
        int i10 = 0;
        int i11 = 0;
        int i12 = 0;
        int i13 = 0;
        while (i9 < k) {
            int i14 = k - 1;
            int i15 = i14 * i4;
            int i16 = i14 * o;
            int i17 = i14;
            while (i17 >= i9) {
                int i18 = 0;
                int i19 = 0;
                while (i18 < o) {
                    int i20 = 0;
                    int i21 = 0;
                    while (i20 < mVecLimbs) {
                        long j2 = jArr[i15 + i20 + i19];
                        int i22 = i10 + i18 + i13 + i21;
                        jArr2[i22] = jArr2[i22] ^ (j2 << i12);
                        if (i12 > 0) {
                            int i23 = i22 + i5;
                            jArr2[i23] = jArr2[i23] ^ (j2 >>> (64 - i12));
                        }
                        i20++;
                        i21 += i5;
                    }
                    i18++;
                    i19 += mVecLimbs;
                }
                if (i9 != i17) {
                    int i24 = 0;
                    int i25 = 0;
                    while (i24 < o) {
                        int i26 = 0;
                        int i27 = 0;
                        while (i26 < mVecLimbs) {
                            long j3 = jArr[i11 + i26 + i25];
                            int i28 = i16 + i24 + i13 + i27;
                            jArr2[i28] = jArr2[i28] ^ (j3 << i12);
                            if (i12 > 0) {
                                int i29 = i28 + i5;
                                jArr2[i29] = jArr2[i29] ^ (j3 >>> (64 - i12));
                            }
                            i26++;
                            i27 += i5;
                        }
                        i24++;
                        i25 += mVecLimbs;
                    }
                }
                int i30 = i12 + 4;
                if (i30 == 64) {
                    i13 += i5;
                    i12 = 0;
                } else {
                    i12 = i30;
                }
                i17--;
                i15 -= i4;
                i16 -= o;
            }
            i9++;
            i10 += o;
            i11 += i4;
        }
        int i31 = 0;
        while (true) {
            i = (k + 1) * k;
            i2 = 4;
            if (i31 >= ((((i >> 1) + m) + 15) >>> 4) * i5) {
                break;
            }
            transpose16x16Nibbles(jArr2, i31);
            i31 += 16;
        }
        byte[] bArr2 = new byte[16];
        int i32 = 0;
        int i33 = 0;
        while (true) {
            c = 1;
            if (i32 >= i2) {
                break;
            }
            int i34 = fTail[i32];
            bArr2[i33] = (byte) GF16.mul(i34, 1);
            bArr2[i33 + 1] = (byte) GF16.mul(i34, 2);
            int i35 = i33 + 3;
            bArr2[i33 + 2] = (byte) GF16.mul(i34, 4);
            i33 += 4;
            bArr2[i35] = (byte) GF16.mul(i34, 8);
            i32++;
            i2 = 4;
        }
        int i36 = 0;
        while (i36 < i5) {
            int i37 = m;
            while (i37 < (i >>> 1) + m) {
                long j4 = jArr2[((i37 >>> 4) * i5) + i36 + (i37 & 15)];
                long j5 = j4 & 1229782938247303441L;
                long j6 = (j4 >>> c) & 1229782938247303441L;
                long j7 = (j4 >>> 2) & 1229782938247303441L;
                long j8 = (j4 >>> 3) & 1229782938247303441L;
                int i38 = 4;
                int i39 = 0;
                int i40 = 0;
                while (i39 < i38) {
                    int i41 = (i37 + i39) - m;
                    int i42 = ((i41 >> 4) * i5) + i36 + (i41 & 15);
                    byte[] bArr3 = bArr2;
                    jArr2[i42] = jArr2[i42] ^ ((((((long) bArr2[i40]) * j5) ^ (((long) bArr3[i40 + 1]) * j6)) ^ (((long) bArr3[i40 + 2]) * j7)) ^ (((long) bArr3[i40 + 3]) * j8));
                    i39++;
                    i40 += 4;
                    i38 = 4;
                    bArr2 = bArr3;
                    j5 = j5;
                }
                i37++;
                c = 1;
            }
            i36 += 16;
            c = 1;
        }
        byte[] bArrLongToLittleEndian = Pack.longToLittleEndian(jArr2);
        for (int i43 = 0; i43 < m; i43 += 16) {
            int i44 = 0;
            while (true) {
                int i45 = aCols - 1;
                if (i44 < i45) {
                    int i46 = 0;
                    while (true) {
                        int i47 = i46 + i43;
                        if (i47 < m) {
                            GF16.decode(bArrLongToLittleEndian, ((((i43 * i5) >> 4) + i44) + i46) << 3, bArr, (i47 * aCols) + i44, Math.min(16, i45 - i44));
                            i46++;
                        }
                    }
                    i44 += 16;
                }
            }
        }
    }

    void computeRHS(long[] jArr, byte[] bArr, byte[] bArr2) {
        int i;
        int m = this.params.getM();
        int mVecLimbs = this.params.getMVecLimbs();
        int k = this.params.getK();
        int[] fTail = this.params.getFTail();
        int i2 = ((m - 1) & 15) << 2;
        int i3 = m & 15;
        if (i3 != 0) {
            long j = (1 << (i3 << 2)) - 1;
            int i4 = k * k;
            int i5 = mVecLimbs - 1;
            int i6 = 0;
            while (i6 < i4) {
                jArr[i5] = jArr[i5] & j;
                i6++;
                i5 += mVecLimbs;
            }
        }
        long[] jArr2 = new long[mVecLimbs];
        byte[] bArr3 = new byte[mVecLimbs << 3];
        int i7 = k * mVecLimbs;
        int i8 = k - 1;
        int i9 = i8 * mVecLimbs;
        int i10 = i9 * k;
        while (true) {
            char c = 4;
            if (i8 < 0) {
                break;
            }
            int i11 = i8;
            int i12 = i9;
            int i13 = i10;
            while (i11 < k) {
                int i14 = mVecLimbs - 1;
                long j2 = jArr2[i14];
                byte[] bArr4 = bArr3;
                int i15 = (int) ((j2 >>> i2) & 15);
                jArr2[i14] = j2 << c;
                for (int i16 = mVecLimbs - 2; i16 >= 0; i16--) {
                    int i17 = i16 + 1;
                    jArr2[i17] = jArr2[i17] ^ (jArr2[i16] >>> 60);
                    jArr2[i16] = jArr2[i16] << c;
                }
                bArr3 = bArr4;
                Pack.longToLittleEndian(jArr2, bArr3, 0);
                int i18 = k;
                int i19 = 0;
                for (int i20 = 4; i19 < i20; i20 = 4) {
                    int i21 = fTail[i19];
                    if (i21 == 0) {
                        i = i2;
                    } else {
                        i = i2;
                        long jMul = GF16.mul(i15, i21);
                        if ((i19 & 1) == 0) {
                            int i22 = i19 >> 1;
                            bArr3[i22] = (byte) (bArr3[i22] ^ ((byte) (jMul & 15)));
                        } else {
                            int i23 = i19 >> 1;
                            bArr3[i23] = (byte) (bArr3[i23] ^ ((byte) ((jMul & 15) << 4)));
                        }
                    }
                    i19++;
                    i2 = i;
                }
                int i24 = i2;
                Pack.littleEndianToLong(bArr3, 0, jArr2);
                int i25 = i10 + i12;
                int i26 = i13 + i9;
                boolean z = i8 == i11;
                for (int i27 = 0; i27 < mVecLimbs; i27++) {
                    long j3 = jArr[i25 + i27];
                    if (!z) {
                        j3 ^= jArr[i26 + i27];
                    }
                    jArr2[i27] = jArr2[i27] ^ j3;
                }
                i11++;
                i12 += mVecLimbs;
                i13 += i7;
                k = i18;
                i2 = i24;
                c = 4;
            }
            i8--;
            i9 -= mVecLimbs;
            i10 -= i7;
        }
        Pack.longToLittleEndian(jArr2, bArr3, 0);
        for (int i28 = 0; i28 < m; i28 += 2) {
            int i29 = i28 >> 1;
            bArr2[i28] = (byte) (bArr[i28] ^ (bArr3[i29] & 15));
            int i30 = i28 + 1;
            bArr2[i30] = (byte) (((bArr3[i29] >>> 4) & 15) ^ bArr[i30]);
        }
    }

    void ef(byte[] bArr, int i, int i2) {
        int i3 = i;
        int i4 = i2;
        int i5 = (i4 + 15) >> 4;
        long[] jArr = new long[i5];
        long[] jArr2 = new long[i5];
        long[] jArr3 = new long[i3 * i5];
        int i6 = 16;
        int o = (this.params.getO() * this.params.getK()) + 16;
        byte[] bArr2 = new byte[o >> 1];
        int i7 = o >> 4;
        int i8 = 0;
        int i9 = 0;
        int i10 = 0;
        while (i8 < i3) {
            int i11 = 0;
            while (i11 < i5) {
                long j = 0;
                int i12 = 0;
                while (i12 < i6) {
                    int i13 = (i11 << 4) + i12;
                    if (i13 < i4) {
                        j |= (((long) bArr[i13 + i9]) & 15) << (i12 << 2);
                    }
                    i12++;
                    bArr = bArr;
                    i6 = 16;
                }
                jArr3[i11 + i10] = j;
                i11++;
                bArr = bArr;
                i6 = 16;
            }
            i8++;
            i9 += i4;
            i10 += i5;
            i6 = 16;
        }
        int i14 = 0;
        int i15 = 0;
        while (i14 < i4) {
            int iMax = Math.max(0, (i14 + i3) - i4);
            int i16 = i3 - 1;
            int iMin = Math.min(i16, i14);
            Arrays.clear(jArr);
            Arrays.clear(jArr2);
            int iMin2 = Math.min(i16, iMin + 32);
            int i17 = iMax * i5;
            int i18 = i7;
            int i19 = i17;
            byte[] bArr3 = bArr2;
            long j2 = -1;
            int i20 = 0;
            while (iMax <= iMin2) {
                int i21 = i17;
                long j3 = ~ctCompare64(iMax, i15);
                int i22 = iMin2;
                int i23 = iMin;
                long j4 = (((long) i15) - ((long) iMax)) >> 63;
                for (int i24 = 0; i24 < i5; i24++) {
                    jArr[i24] = jArr[i24] ^ ((j3 | (j4 & j2)) & jArr3[i19 + i24]);
                }
                i20 = (int) ((jArr[i14 >>> 4] >>> ((i14 & 15) << 2)) & 15);
                j2 = ~((-i20) >> 63);
                iMax++;
                i19 += i5;
                i17 = i21;
                iMin = i23;
                iMin2 = i22;
            }
            int i25 = iMin;
            int i26 = i17;
            vecMulAddU64(i5, jArr, GF16.inv((byte) i20), jArr2);
            int i27 = iMax;
            int i28 = i26;
            while (true) {
                int i29 = i25;
                if (i27 > i29) {
                    break;
                }
                int i30 = i20;
                long j5 = (~ctCompare64(i27, i15)) & (~j2);
                long j6 = ~j5;
                i25 = i29;
                int i31 = i28;
                int i32 = 0;
                while (i32 < i5) {
                    jArr3[i31] = (j6 & jArr3[i31]) | (j5 & jArr2[i32]);
                    i32++;
                    i31++;
                }
                i27++;
                i28 += i5;
                i20 = i30;
            }
            int i33 = i20;
            i3 = i;
            int i34 = iMax;
            int i35 = i26;
            while (i34 < i3) {
                vecMulAddU64(i5, jArr2, (byte) (((int) ((jArr3[(i14 >>> 4) + i35] >>> ((i14 & 15) << 2)) & 15)) & (i34 > i15 ? -1 : 0)), jArr3, i35);
                i34++;
                i35 += i5;
            }
            if (i33 != 0) {
                i15++;
            }
            i14++;
            i4 = i2;
            bArr2 = bArr3;
            i7 = i18;
        }
        int i36 = i7;
        byte[] bArr4 = bArr2;
        int i37 = 0;
        int i38 = 0;
        int i39 = 0;
        while (i39 < i3) {
            Pack.longToLittleEndian(jArr3, i37, i36, bArr4, 0);
            GF16.decode(bArr4, 0, bArr, i38, i2);
            i38 += i2;
            i39++;
            i37 += i5;
        }
    }

    @Override // org.bouncycastle.pqc.crypto.MessageSigner
    public byte[] generateSignature(byte[] bArr) throws Throwable {
        byte[] bArr2;
        byte[] bArr3;
        byte[] bArr4;
        byte[] bArr5;
        byte[] bArr6;
        byte[] bArr7;
        byte[] bArr8;
        byte[] bArr9;
        byte b;
        byte[] bArr10;
        byte[] bArr11;
        int i;
        byte[] bArr12;
        int i2;
        byte[] bArr13;
        byte[] bArr14;
        int i3;
        int i4;
        int i5;
        int k = this.params.getK();
        int v = this.params.getV();
        int o = this.params.getO();
        int n = this.params.getN();
        int m = this.params.getM();
        int vBytes = this.params.getVBytes();
        int oBytes = this.params.getOBytes();
        int saltBytes = this.params.getSaltBytes();
        int mVecLimbs = this.params.getMVecLimbs();
        int p1Limbs = this.params.getP1Limbs();
        int pkSeedBytes = this.params.getPkSeedBytes();
        int digestBytes = this.params.getDigestBytes();
        int skSeedBytes = this.params.getSkSeedBytes();
        byte[] bArr15 = new byte[this.params.getMBytes()];
        byte[] bArr16 = new byte[m];
        byte[] bArr17 = new byte[m];
        byte[] bArr18 = new byte[saltBytes];
        int i6 = k * vBytes;
        int rBytes = this.params.getRBytes() + i6;
        int i7 = i6;
        byte[] bArr19 = new byte[rBytes];
        int i8 = v * k;
        int i9 = rBytes;
        byte[] bArr20 = new byte[i8];
        int i10 = k * o;
        int i11 = k * n;
        int i12 = i10 + 1;
        byte[] bArr21 = new byte[((m + 7) / 8) * 8 * i12];
        byte[] bArr22 = new byte[i12];
        byte[] bArr23 = new byte[i11];
        int i13 = digestBytes + saltBytes;
        byte[] bArr24 = new byte[i11];
        int i14 = i13 + skSeedBytes;
        int i15 = i11;
        int i16 = i14 + 1;
        byte[] bArr25 = bArr15;
        byte[] bArr26 = new byte[i16];
        int i17 = i16;
        int sigBytes = this.params.getSigBytes();
        byte[] bArr27 = new byte[sigBytes];
        int i18 = sigBytes;
        long[] jArr = new long[p1Limbs + this.params.getP2Limbs()];
        int i19 = v * o;
        byte[] bArr28 = new byte[i19];
        long[] jArr2 = new long[i10 * mVecLimbs];
        int i20 = i10;
        long[] jArr3 = new long[k * k * mVecLimbs];
        SHAKEDigest sHAKEDigest = new SHAKEDigest(256);
        try {
            byte[] seedSk = this.privKey.getSeedSk();
            int i21 = oBytes + pkSeedBytes;
            int i22 = k;
            byte[] bArr29 = new byte[i21];
            try {
                sHAKEDigest.update(seedSk, 0, seedSk.length);
                sHAKEDigest.doFinal(bArr29, 0, i21);
                GF16.decode(bArr29, pkSeedBytes, bArr28, 0, i19);
                try {
                    Utils.expandP1P2(this.params, jArr, bArr29);
                    int i23 = o * mVecLimbs;
                    int i24 = 0;
                    int i25 = 0;
                    int i26 = 0;
                    int i27 = 0;
                    while (i24 < v) {
                        byte[] bArr30 = seedSk;
                        int i28 = i25;
                        int i29 = i26;
                        int i30 = i24;
                        while (i30 < v) {
                            if (i30 == i24) {
                                i27 += mVecLimbs;
                            } else {
                                int i31 = p1Limbs;
                                int i32 = 0;
                                while (i32 < o) {
                                    GF16Utils.mVecMulAdd(mVecLimbs, jArr, i27, bArr28[i28 + i32], jArr, i26 + i31);
                                    GF16Utils.mVecMulAdd(mVecLimbs, jArr, i27, bArr28[i25 + i32], jArr, i29 + i31);
                                    i32++;
                                    i31 += mVecLimbs;
                                }
                                i27 += mVecLimbs;
                            }
                            i30++;
                            i28 += o;
                            i29 += i23;
                            v = v;
                        }
                        i24++;
                        i25 += o;
                        i26 += i23;
                        seedSk = bArr30;
                    }
                    byte[] bArr31 = seedSk;
                    int i33 = v;
                    try {
                        Arrays.fill(bArr29, (byte) 0);
                        sHAKEDigest.update(bArr, 0, bArr.length);
                        sHAKEDigest.doFinal(bArr26, 0, digestBytes);
                        byte[] bArr32 = bArr18;
                        try {
                            this.random.nextBytes(bArr32);
                            int i34 = saltBytes;
                            System.arraycopy(bArr32, 0, bArr26, digestBytes, i34);
                            System.arraycopy(bArr31, 0, bArr26, i13, skSeedBytes);
                            int i35 = i14;
                            sHAKEDigest.update(bArr26, 0, i35);
                            sHAKEDigest.doFinal(bArr32, 0, i34);
                            System.arraycopy(bArr32, 0, bArr26, digestBytes, i34);
                            sHAKEDigest.update(bArr26, 0, i13);
                            byte[] bArr33 = bArr25;
                            try {
                                sHAKEDigest.doFinal(bArr33, 0, this.params.getMBytes());
                                bArr4 = bArr16;
                                try {
                                    GF16.decode(bArr33, bArr4, m);
                                    long[] jArr4 = new long[i8 * mVecLimbs];
                                    int i36 = i33;
                                    byte[] bArr34 = new byte[i36];
                                    int i37 = 0;
                                    while (true) {
                                        if (i37 > 255) {
                                            i = i34;
                                            bArr12 = bArr34;
                                            i2 = i36;
                                            bArr32 = bArr32;
                                            bArr13 = bArr26;
                                            bArr33 = bArr33;
                                            bArr4 = bArr4;
                                            bArr17 = bArr17;
                                            bArr5 = bArr19;
                                            bArr6 = bArr20;
                                            bArr7 = bArr21;
                                            bArr9 = bArr22;
                                            bArr14 = bArr23;
                                            i3 = i15;
                                            i4 = i18;
                                            i5 = i22;
                                            break;
                                        }
                                        try {
                                            bArr26[i35] = (byte) i37;
                                            int i38 = i35;
                                            int i39 = i17;
                                            int i40 = 0;
                                            sHAKEDigest.update(bArr26, 0, i39);
                                            byte[] bArr35 = bArr26;
                                            byte[] bArr36 = bArr19;
                                            int i41 = i9;
                                            try {
                                                sHAKEDigest.doFinal(bArr36, 0, i41);
                                                i9 = i41;
                                                i5 = i22;
                                                while (i40 < i5) {
                                                    int i42 = i37;
                                                    byte[] bArr37 = bArr34;
                                                    bArr25 = bArr33;
                                                    bArr6 = bArr20;
                                                    try {
                                                        GF16.decode(bArr36, i40 * vBytes, bArr6, i40 * i36, i36);
                                                        i40++;
                                                        bArr20 = bArr6;
                                                        i37 = i42;
                                                        bArr34 = bArr37;
                                                        bArr33 = bArr25;
                                                    } catch (Throwable th) {
                                                        th = th;
                                                        bArr2 = bArr32;
                                                        bArr5 = bArr36;
                                                        bArr4 = bArr4;
                                                        bArr3 = bArr35;
                                                        bArr17 = bArr17;
                                                        bArr7 = bArr21;
                                                        bArr9 = bArr22;
                                                        bArr8 = bArr23;
                                                        bArr10 = bArr24;
                                                        bArr11 = bArr25;
                                                        b = 0;
                                                        Arrays.fill(bArr11, b);
                                                        Arrays.fill(bArr4, b);
                                                        Arrays.fill(bArr17, b);
                                                        Arrays.fill(bArr2, b);
                                                        Arrays.fill(bArr5, b);
                                                        Arrays.fill(bArr6, b);
                                                        Arrays.fill(bArr7, b);
                                                        Arrays.fill(bArr8, b);
                                                        Arrays.fill(bArr9, b);
                                                        Arrays.fill(bArr10, b);
                                                        Arrays.fill(bArr3, b);
                                                        throw th;
                                                    }
                                                }
                                                int i43 = i37;
                                                byte[] bArr38 = bArr33;
                                                bArr6 = bArr20;
                                                SHAKEDigest sHAKEDigest2 = sHAKEDigest;
                                                byte[] bArr39 = bArr4;
                                                bArr12 = bArr34;
                                                bArr7 = bArr21;
                                                i2 = i36;
                                                long[] jArr5 = jArr4;
                                                bArr32 = bArr32;
                                                bArr17 = bArr17;
                                                i = i34;
                                                bArr23 = bArr23;
                                                int i44 = i7;
                                                i3 = i15;
                                                long[] jArr6 = jArr;
                                                bArr5 = bArr36;
                                                i4 = i18;
                                                bArr13 = bArr35;
                                                bArr33 = bArr38;
                                                bArr4 = bArr39;
                                                try {
                                                    GF16Utils.mulAddMatXMMat(mVecLimbs, bArr6, jArr, p1Limbs, jArr2, i5, i2, o);
                                                    GF16Utils.mulAddMUpperTriangularMatXMatTrans(mVecLimbs, jArr6, bArr6, jArr5, i2, i5);
                                                    GF16Utils.mulAddMatXMMat(mVecLimbs, bArr6, jArr5, jArr3, i5, i2);
                                                    long[] jArr7 = jArr3;
                                                    computeRHS(jArr7, bArr4, bArr17);
                                                    long[] jArr8 = jArr2;
                                                    computeA(jArr8, bArr7);
                                                    bArr9 = bArr22;
                                                    int i45 = i20;
                                                    try {
                                                        GF16.decode(bArr5, i44, bArr9, 0, i45);
                                                        bArr14 = bArr23;
                                                        try {
                                                            if (sampleSolution(bArr7, bArr17, bArr9, bArr14)) {
                                                                break;
                                                            }
                                                            Arrays.fill(jArr8, 0L);
                                                            Arrays.fill(jArr7, 0L);
                                                            jArr3 = jArr7;
                                                            jArr2 = jArr8;
                                                            i20 = i45;
                                                            i37 = i43 + 1;
                                                            bArr23 = bArr14;
                                                            bArr22 = bArr9;
                                                            i22 = i5;
                                                            bArr20 = bArr6;
                                                            bArr19 = bArr5;
                                                            bArr21 = bArr7;
                                                            i36 = i2;
                                                            jArr4 = jArr5;
                                                            sHAKEDigest = sHAKEDigest2;
                                                            i17 = i39;
                                                            i18 = i4;
                                                            jArr = jArr6;
                                                            i35 = i38;
                                                            bArr32 = bArr32;
                                                            i15 = i3;
                                                            bArr33 = bArr33;
                                                            bArr26 = bArr13;
                                                            bArr17 = bArr17;
                                                            bArr4 = bArr4;
                                                            i7 = i44;
                                                            bArr34 = bArr12;
                                                            i34 = i;
                                                        } catch (Throwable th2) {
                                                            th = th2;
                                                            bArr8 = bArr14;
                                                        }
                                                    } catch (Throwable th3) {
                                                        th = th3;
                                                        bArr14 = bArr23;
                                                        bArr8 = bArr14;
                                                        bArr10 = bArr24;
                                                        bArr2 = bArr32;
                                                        bArr11 = bArr33;
                                                        bArr3 = bArr13;
                                                        b = 0;
                                                        Arrays.fill(bArr11, b);
                                                        Arrays.fill(bArr4, b);
                                                        Arrays.fill(bArr17, b);
                                                        Arrays.fill(bArr2, b);
                                                        Arrays.fill(bArr5, b);
                                                        Arrays.fill(bArr6, b);
                                                        Arrays.fill(bArr7, b);
                                                        Arrays.fill(bArr8, b);
                                                        Arrays.fill(bArr9, b);
                                                        Arrays.fill(bArr10, b);
                                                        Arrays.fill(bArr3, b);
                                                        throw th;
                                                    }
                                                } catch (Throwable th4) {
                                                    th = th4;
                                                    bArr9 = bArr22;
                                                    bArr14 = bArr23;
                                                    bArr8 = bArr14;
                                                    bArr10 = bArr24;
                                                    bArr2 = bArr32;
                                                    bArr11 = bArr33;
                                                    bArr3 = bArr13;
                                                    b = 0;
                                                    Arrays.fill(bArr11, b);
                                                    Arrays.fill(bArr4, b);
                                                    Arrays.fill(bArr17, b);
                                                    Arrays.fill(bArr2, b);
                                                    Arrays.fill(bArr5, b);
                                                    Arrays.fill(bArr6, b);
                                                    Arrays.fill(bArr7, b);
                                                    Arrays.fill(bArr8, b);
                                                    Arrays.fill(bArr9, b);
                                                    Arrays.fill(bArr10, b);
                                                    Arrays.fill(bArr3, b);
                                                    throw th;
                                                }
                                            } catch (Throwable th5) {
                                                th = th5;
                                                bArr5 = bArr36;
                                                bArr13 = bArr35;
                                                bArr6 = bArr20;
                                                bArr7 = bArr21;
                                                bArr9 = bArr22;
                                                bArr14 = bArr23;
                                                bArr8 = bArr14;
                                                bArr10 = bArr24;
                                                bArr2 = bArr32;
                                                bArr11 = bArr33;
                                                bArr3 = bArr13;
                                                b = 0;
                                                Arrays.fill(bArr11, b);
                                                Arrays.fill(bArr4, b);
                                                Arrays.fill(bArr17, b);
                                                Arrays.fill(bArr2, b);
                                                Arrays.fill(bArr5, b);
                                                Arrays.fill(bArr6, b);
                                                Arrays.fill(bArr7, b);
                                                Arrays.fill(bArr8, b);
                                                Arrays.fill(bArr9, b);
                                                Arrays.fill(bArr10, b);
                                                Arrays.fill(bArr3, b);
                                                throw th;
                                            }
                                        } catch (Throwable th6) {
                                            th = th6;
                                            bArr13 = bArr26;
                                            bArr5 = bArr19;
                                        }
                                        bArr10 = bArr24;
                                        bArr2 = bArr32;
                                        bArr11 = bArr33;
                                        bArr3 = bArr13;
                                        b = 0;
                                        Arrays.fill(bArr11, b);
                                        Arrays.fill(bArr4, b);
                                        Arrays.fill(bArr17, b);
                                        Arrays.fill(bArr2, b);
                                        Arrays.fill(bArr5, b);
                                        Arrays.fill(bArr6, b);
                                        Arrays.fill(bArr7, b);
                                        Arrays.fill(bArr8, b);
                                        Arrays.fill(bArr9, b);
                                        Arrays.fill(bArr10, b);
                                        Arrays.fill(bArr3, b);
                                        throw th;
                                    }
                                    int i46 = 0;
                                    int i47 = 0;
                                    int i48 = 0;
                                    int i49 = 0;
                                    while (i46 < i5) {
                                        int i50 = i5;
                                        bArr8 = bArr14;
                                        try {
                                            GF16Utils.matMul(bArr28, bArr14, i47, bArr12, o, i2);
                                            Bytes.xor(i2, bArr6, i48, bArr12, bArr24, i49);
                                            bArr10 = bArr24;
                                            try {
                                                System.arraycopy(bArr8, i47, bArr10, i49 + i2, o);
                                                i46++;
                                                i47 += o;
                                                i49 += n;
                                                i48 += i2;
                                                bArr24 = bArr10;
                                                bArr14 = bArr8;
                                                i5 = i50;
                                            } catch (Throwable th7) {
                                                th = th7;
                                            }
                                        } catch (Throwable th8) {
                                            th = th8;
                                        }
                                    }
                                    bArr8 = bArr14;
                                    bArr10 = bArr24;
                                    GF16.encode(bArr10, bArr27, i3);
                                    bArr2 = bArr32;
                                    b = 0;
                                    try {
                                        System.arraycopy(bArr2, 0, bArr27, i4 - i, i);
                                        byte[] bArrConcatenate = Arrays.concatenate(bArr27, bArr);
                                        Arrays.fill(bArr33, (byte) 0);
                                        Arrays.fill(bArr4, (byte) 0);
                                        Arrays.fill(bArr17, (byte) 0);
                                        Arrays.fill(bArr2, (byte) 0);
                                        Arrays.fill(bArr5, (byte) 0);
                                        Arrays.fill(bArr6, (byte) 0);
                                        Arrays.fill(bArr7, (byte) 0);
                                        Arrays.fill(bArr8, (byte) 0);
                                        Arrays.fill(bArr9, (byte) 0);
                                        Arrays.fill(bArr10, (byte) 0);
                                        Arrays.fill(bArr13, (byte) 0);
                                        return bArrConcatenate;
                                    } catch (Throwable th9) {
                                        th = th9;
                                        bArr11 = bArr33;
                                        bArr3 = bArr13;
                                    }
                                } catch (Throwable th10) {
                                    th = th10;
                                    bArr2 = bArr32;
                                    bArr3 = bArr26;
                                    bArr11 = bArr33;
                                    bArr4 = bArr4;
                                    bArr17 = bArr17;
                                    bArr5 = bArr19;
                                    bArr6 = bArr20;
                                    bArr7 = bArr21;
                                    bArr9 = bArr22;
                                    bArr8 = bArr23;
                                    bArr10 = bArr24;
                                }
                            } catch (Throwable th11) {
                                th = th11;
                                b = 0;
                                bArr2 = bArr32;
                                bArr3 = bArr26;
                                bArr11 = bArr33;
                                bArr17 = bArr17;
                                bArr4 = bArr16;
                                bArr5 = bArr19;
                                bArr6 = bArr20;
                                bArr7 = bArr21;
                                bArr9 = bArr22;
                                bArr8 = bArr23;
                                bArr10 = bArr24;
                            }
                        } catch (Throwable th12) {
                            th = th12;
                            b = 0;
                            bArr2 = bArr32;
                            bArr3 = bArr26;
                            bArr17 = bArr17;
                            bArr4 = bArr16;
                            bArr5 = bArr19;
                            bArr6 = bArr20;
                            bArr7 = bArr21;
                            bArr9 = bArr22;
                            bArr8 = bArr23;
                            bArr10 = bArr24;
                            bArr11 = bArr25;
                        }
                    } catch (Throwable th13) {
                        th = th13;
                        b = 0;
                        bArr3 = bArr26;
                        bArr17 = bArr17;
                        bArr4 = bArr16;
                        bArr5 = bArr19;
                        bArr6 = bArr20;
                        bArr7 = bArr21;
                        bArr9 = bArr22;
                        bArr8 = bArr23;
                        bArr10 = bArr24;
                        bArr11 = bArr25;
                        bArr2 = bArr18;
                    }
                } catch (Throwable th14) {
                    th = th14;
                    bArr3 = bArr26;
                    bArr17 = bArr17;
                    bArr4 = bArr16;
                    bArr5 = bArr19;
                    bArr6 = bArr20;
                    bArr7 = bArr21;
                    bArr9 = bArr22;
                    bArr8 = bArr23;
                    bArr10 = bArr24;
                    bArr11 = bArr25;
                    bArr2 = bArr18;
                }
            } catch (Throwable th15) {
                th = th15;
                b = 0;
            }
        } catch (Throwable th16) {
            th = th16;
            bArr2 = bArr18;
            bArr3 = bArr26;
            bArr17 = bArr17;
            bArr4 = bArr16;
            bArr5 = bArr19;
            bArr6 = bArr20;
        }
    }

    @Override // org.bouncycastle.pqc.crypto.MessageSigner
    public void init(boolean z, CipherParameters cipherParameters) {
        SecureRandom secureRandom;
        if (!z) {
            MayoPublicKeyParameters mayoPublicKeyParameters = (MayoPublicKeyParameters) cipherParameters;
            this.pubKey = mayoPublicKeyParameters;
            this.params = mayoPublicKeyParameters.getParameters();
            this.privKey = null;
            this.random = null;
            return;
        }
        this.pubKey = null;
        if (cipherParameters instanceof ParametersWithRandom) {
            ParametersWithRandom parametersWithRandom = (ParametersWithRandom) cipherParameters;
            this.privKey = (MayoPrivateKeyParameters) parametersWithRandom.getParameters();
            secureRandom = parametersWithRandom.getRandom();
        } else {
            this.privKey = (MayoPrivateKeyParameters) cipherParameters;
            secureRandom = CryptoServicesRegistrar.getSecureRandom();
        }
        this.random = secureRandom;
        this.params = this.privKey.getParameters();
    }

    /* JADX WARN: Multi-variable type inference failed */
    boolean sampleSolution(byte[] bArr, byte[] bArr2, byte[] bArr3, byte[] bArr4) {
        int i;
        int i2;
        int i3;
        byte[] bArr5 = bArr4;
        int k = this.params.getK();
        int o = this.params.getO();
        int m = this.params.getM();
        int aCols = this.params.getACols();
        int i4 = k * o;
        byte b = 0;
        System.arraycopy(bArr3, 0, bArr5, 0, i4);
        byte[] bArr6 = new byte[m];
        int i5 = i4 + 1;
        GF16Utils.matMul(bArr, bArr3, 0, bArr6, i5, m);
        int i6 = i4;
        int i7 = 0;
        while (i7 < m) {
            bArr[i6] = (byte) (bArr2[i7] ^ bArr6[i7]);
            i7++;
            i6 += i5;
        }
        ef(bArr, m, aCols);
        int i8 = m - 1;
        int i9 = i8 * aCols;
        int i10 = i9;
        int i11 = 0;
        int i12 = 0;
        while (true) {
            i = aCols - 1;
            i2 = 1;
            if (i11 >= i) {
                break;
            }
            if (bArr[i10] == 0) {
                i2 = 0;
            }
            i12 |= i2;
            i11++;
            i10++;
        }
        if (i12 == 0) {
            return false;
        }
        while (i8 >= 0) {
            int iMin = Math.min((32 / (m - i8)) + i8, i4);
            int i13 = i8;
            byte b2 = b;
            while (i13 <= iMin) {
                byte b3 = (byte) ((-(bArr[i9 + i13] & UByte.MAX_VALUE)) >> 31);
                byte b4 = (byte) ((~b2) & b3 & bArr[(i9 + aCols) - i2]);
                bArr5[i13] = (byte) (bArr5[i13] ^ b4);
                int i14 = i13;
                int i15 = i;
                int i16 = b;
                while (i16 < i8) {
                    int i17 = iMin;
                    int i18 = b;
                    byte b5 = b3;
                    long j = 0;
                    int i19 = i18;
                    while (true) {
                        if (i18 >= 8) {
                            break;
                        }
                        j ^= ((long) (bArr[i14 + i19] & UByte.MAX_VALUE)) << (i18 << 3);
                        i18++;
                        i19 += aCols;
                        m = m;
                    }
                    int i20 = m;
                    long jMulFx8 = GF16Utils.mulFx8(b4, j);
                    int i21 = 0;
                    int i22 = 0;
                    for (i3 = 8; i21 < i3; i3 = 8) {
                        int i23 = i15 + i22;
                        bArr[i23] = (byte) (bArr[i23] ^ ((byte) ((jMulFx8 >> (i21 << 3)) & 15)));
                        i21++;
                        i22 += aCols;
                        i13 = i13;
                    }
                    i16 += 8;
                    int i24 = aCols << 3;
                    i14 += i24;
                    i15 += i24;
                    b3 = b5;
                    iMin = i17;
                    m = i20;
                    b = 0;
                }
                b2 = (byte) (b2 | b3);
                i13++;
                iMin = iMin;
                bArr5 = bArr4;
                i2 = 1;
                b = 0;
            }
            i8--;
            i9 -= aCols;
            bArr5 = bArr4;
            i2 = 1;
            b = 0;
        }
        return i2;
    }

    @Override // org.bouncycastle.pqc.crypto.MessageSigner
    public boolean verifySignature(byte[] bArr, byte[] bArr2) {
        int m = this.params.getM();
        int n = this.params.getN();
        int k = this.params.getK();
        int i = k * n;
        int p1Limbs = this.params.getP1Limbs();
        int p2Limbs = this.params.getP2Limbs();
        int p3Limbs = this.params.getP3Limbs();
        int mBytes = this.params.getMBytes();
        int sigBytes = this.params.getSigBytes();
        int digestBytes = this.params.getDigestBytes();
        int saltBytes = this.params.getSaltBytes();
        int mVecLimbs = this.params.getMVecLimbs();
        byte[] bArr3 = new byte[mBytes];
        byte[] bArr4 = new byte[m];
        byte[] bArr5 = new byte[m << 1];
        byte[] bArr6 = new byte[i];
        int i2 = p1Limbs + p2Limbs;
        long[] jArr = new long[i2 + p3Limbs];
        byte[] bArr7 = new byte[digestBytes + saltBytes];
        byte[] encoded = this.pubKey.getEncoded();
        Utils.expandP1P2(this.params, jArr, encoded);
        Utils.unpackMVecs(encoded, this.params.getPkSeedBytes(), jArr, i2, p3Limbs / mVecLimbs, m);
        SHAKEDigest sHAKEDigest = new SHAKEDigest(256);
        sHAKEDigest.update(bArr, 0, bArr.length);
        sHAKEDigest.doFinal(bArr7, 0, digestBytes);
        sHAKEDigest.update(bArr7, 0, digestBytes);
        sHAKEDigest.update(bArr2, sigBytes - saltBytes, saltBytes);
        sHAKEDigest.doFinal(bArr3, 0, mBytes);
        GF16.decode(bArr3, bArr4, m);
        GF16.decode(bArr2, bArr6, i);
        long[] jArr2 = new long[k * k * mVecLimbs];
        long[] jArr3 = new long[i * mVecLimbs];
        MayoParameters mayoParameters = this.params;
        mayoGenericMCalculatePS(mayoParameters, jArr, p1Limbs, i2, bArr6, mayoParameters.getV(), this.params.getO(), k, jArr3);
        mayoGenericMCalculateSPS(jArr3, bArr6, mVecLimbs, k, n, jArr2);
        computeRHS(jArr2, new byte[m], bArr5);
        return Arrays.constantTimeAreEqual(m, bArr5, 0, bArr4, 0);
    }
}
