package org.bouncycastle.crypto.engines;

import org.bouncycastle.crypto.CipherParameters;
import org.bouncycastle.crypto.DataLengthException;
import org.bouncycastle.crypto.InvalidCipherTextException;
import org.bouncycastle.crypto.digests.XoodyakDigest;
import org.bouncycastle.util.Arrays;
import org.bouncycastle.util.Bytes;
import org.bouncycastle.util.Integers;
import org.bouncycastle.util.Pack;

/* JADX INFO: loaded from: classes84.dex */
public class XoodyakEngine extends AEADBaseEngine {
    private static final int ModeHash = 1;
    private static final int ModeKeyed = 0;
    private static final int PhaseDown = 1;
    private static final int PhaseUp = 2;
    private static final int[] RC = {88, 56, 960, 208, 288, 20, 96, 44, 896, 240, 416, 18};
    private static final int f_bPrime_1 = 47;
    private byte[] K;
    private byte aadcd;
    private boolean encrypted;
    private byte[] iv;
    private int mode;
    private int phase;
    private final byte[] state;

    public XoodyakEngine() {
        this.algorithmName = "Xoodyak AEAD";
        this.MAC_SIZE = 16;
        this.IV_SIZE = 16;
        this.KEY_SIZE = 16;
        this.BlockSize = 24;
        this.AADBufferSize = 44;
        this.state = new byte[48];
        setInnerMembers(AEADBaseEngine.ProcessingBufferType.Immediate, AEADBaseEngine.AADOperatorType.Default, AEADBaseEngine.DataOperatorType.Counter);
    }

    private void AbsorbAny(byte[] bArr, int i, int i2, int i3) {
        if (this.phase != 2) {
            up(this.mode, this.state, 0);
        }
        int i4 = i3;
        while (true) {
            int iMin = Math.min(i2, this.AADBufferSize);
            down(this.mode, this.state, bArr, i, iMin, i4);
            this.phase = 1;
            i += iMin;
            i2 -= iMin;
            if (i2 == 0) {
                return;
            } else {
                i4 = 0;
            }
        }
    }

    private static void down(int i, byte[] bArr, byte[] bArr2, int i2, int i3, int i4) {
        Bytes.xorTo(i3, bArr2, i2, bArr);
        bArr[i3] = (byte) (bArr[i3] ^ 1);
        int i5 = bArr[47];
        if (i == 1) {
            i4 &= 1;
        }
        bArr[47] = (byte) (i5 ^ i4);
    }

    public static void down(XoodyakDigest.Friend friend, int i, byte[] bArr, byte[] bArr2, int i2, int i3, int i4) {
        if (friend == null) {
            throw new NullPointerException("This method is only for use by XoodyakDigest");
        }
        down(i, bArr, bArr2, i2, i3, i4);
    }

    private static void up(int i, byte[] bArr, int i2) {
        byte[] bArr2 = bArr;
        if (i != 1) {
            bArr2[47] = (byte) (bArr2[47] ^ i2);
        }
        int iLittleEndianToInt = Pack.littleEndianToInt(bArr2, 0);
        int iLittleEndianToInt2 = Pack.littleEndianToInt(bArr2, 4);
        int iLittleEndianToInt3 = Pack.littleEndianToInt(bArr2, 8);
        int i3 = 12;
        int iLittleEndianToInt4 = Pack.littleEndianToInt(bArr2, 12);
        int iLittleEndianToInt5 = Pack.littleEndianToInt(bArr2, 16);
        int iLittleEndianToInt6 = Pack.littleEndianToInt(bArr2, 20);
        int iLittleEndianToInt7 = Pack.littleEndianToInt(bArr2, 24);
        int iLittleEndianToInt8 = Pack.littleEndianToInt(bArr2, 28);
        int iLittleEndianToInt9 = Pack.littleEndianToInt(bArr2, 32);
        int i4 = 0;
        int iRotateLeft = iLittleEndianToInt8;
        int iRotateLeft2 = iLittleEndianToInt9;
        int iLittleEndianToInt10 = Pack.littleEndianToInt(bArr2, 36);
        int iLittleEndianToInt11 = Pack.littleEndianToInt(bArr2, 40);
        int iLittleEndianToInt12 = Pack.littleEndianToInt(bArr2, 44);
        while (i4 < i3) {
            int i5 = (iLittleEndianToInt ^ iLittleEndianToInt5) ^ iRotateLeft2;
            int i6 = (iLittleEndianToInt2 ^ iLittleEndianToInt6) ^ iLittleEndianToInt10;
            int i7 = (iLittleEndianToInt3 ^ iLittleEndianToInt7) ^ iLittleEndianToInt11;
            int i8 = i4;
            int i9 = (iLittleEndianToInt4 ^ iRotateLeft) ^ iLittleEndianToInt12;
            int i10 = iLittleEndianToInt12;
            int iRotateLeft3 = Integers.rotateLeft(i9, 5) ^ Integers.rotateLeft(i9, 14);
            int iRotateLeft4 = Integers.rotateLeft(i5, 5) ^ Integers.rotateLeft(i5, 14);
            int iRotateLeft5 = Integers.rotateLeft(i6, 5) ^ Integers.rotateLeft(i6, 14);
            int iRotateLeft6 = Integers.rotateLeft(i7, 14) ^ Integers.rotateLeft(i7, 5);
            int i11 = iLittleEndianToInt ^ iRotateLeft3;
            int i12 = iLittleEndianToInt5 ^ iRotateLeft3;
            int i13 = iLittleEndianToInt2 ^ iRotateLeft4;
            int i14 = iLittleEndianToInt6 ^ iRotateLeft4;
            int i15 = iRotateLeft4 ^ iLittleEndianToInt10;
            int i16 = iLittleEndianToInt3 ^ iRotateLeft5;
            int i17 = iLittleEndianToInt7 ^ iRotateLeft5;
            int i18 = iRotateLeft5 ^ iLittleEndianToInt11;
            int i19 = iLittleEndianToInt4 ^ iRotateLeft6;
            int i20 = iRotateLeft ^ iRotateLeft6;
            int iRotateLeft7 = Integers.rotateLeft(iRotateLeft3 ^ iRotateLeft2, 11);
            int iRotateLeft8 = Integers.rotateLeft(i15, 11);
            int iRotateLeft9 = Integers.rotateLeft(i18, 11);
            int iRotateLeft10 = Integers.rotateLeft(i10 ^ iRotateLeft6, 11);
            int i21 = i11 ^ RC[i8];
            int i22 = ((~i20) & iRotateLeft7) ^ i21;
            int i23 = ((~i12) & iRotateLeft8) ^ i13;
            int i24 = ((~i14) & iRotateLeft9) ^ i16;
            int i25 = ((~i17) & iRotateLeft10) ^ i19;
            int i26 = ((~iRotateLeft7) & i21) ^ i20;
            int i27 = ((~iRotateLeft8) & i13) ^ i12;
            int i28 = ((~iRotateLeft9) & i16) ^ i14;
            int i29 = ((~iRotateLeft10) & i19) ^ i17;
            int i30 = ((~i21) & i20) ^ iRotateLeft7;
            int i31 = (i12 & (~i13)) ^ iRotateLeft8;
            int i32 = iRotateLeft9 ^ ((~i16) & i14);
            int i33 = iRotateLeft10 ^ ((~i19) & i17);
            iLittleEndianToInt5 = Integers.rotateLeft(i26, 1);
            iLittleEndianToInt6 = Integers.rotateLeft(i27, 1);
            int iRotateLeft11 = Integers.rotateLeft(i28, 1);
            iRotateLeft = Integers.rotateLeft(i29, 1);
            iRotateLeft2 = Integers.rotateLeft(i32, 8);
            iLittleEndianToInt10 = Integers.rotateLeft(i33, 8);
            int iRotateLeft12 = Integers.rotateLeft(i30, 8);
            iLittleEndianToInt12 = Integers.rotateLeft(i31, 8);
            iLittleEndianToInt7 = iRotateLeft11;
            iLittleEndianToInt = i22;
            iLittleEndianToInt2 = i23;
            iLittleEndianToInt3 = i24;
            iLittleEndianToInt4 = i25;
            i3 = 12;
            iLittleEndianToInt11 = iRotateLeft12;
            bArr2 = bArr;
            i4 = i8 + 1;
        }
        Pack.intToLittleEndian(iLittleEndianToInt, bArr2, 0);
        Pack.intToLittleEndian(iLittleEndianToInt2, bArr2, 4);
        Pack.intToLittleEndian(iLittleEndianToInt3, bArr2, 8);
        Pack.intToLittleEndian(iLittleEndianToInt4, bArr2, 12);
        Pack.intToLittleEndian(iLittleEndianToInt5, bArr2, 16);
        Pack.intToLittleEndian(iLittleEndianToInt6, bArr2, 20);
        Pack.intToLittleEndian(iLittleEndianToInt7, bArr2, 24);
        Pack.intToLittleEndian(iRotateLeft, bArr2, 28);
        Pack.intToLittleEndian(iRotateLeft2, bArr2, 32);
        Pack.intToLittleEndian(iLittleEndianToInt10, bArr2, 36);
        Pack.intToLittleEndian(iLittleEndianToInt11, bArr2, 40);
        Pack.intToLittleEndian(iLittleEndianToInt12, bArr2, 44);
    }

    public static void up(XoodyakDigest.Friend friend, int i, byte[] bArr, int i2) {
        if (friend == null) {
            throw new NullPointerException("This method is only for use by XoodyakDigest");
        }
        up(i, bArr, i2);
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine, org.bouncycastle.crypto.modes.AEADCipher
    public /* bridge */ /* synthetic */ int doFinal(byte[] bArr, int i) throws InvalidCipherTextException, IllegalStateException {
        return super.doFinal(bArr, i);
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine
    protected void finishAAD(AEADBaseEngine.State state, boolean z) {
        finishAAD3(state, z);
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine, org.bouncycastle.crypto.modes.AEADCipher
    public /* bridge */ /* synthetic */ String getAlgorithmName() {
        return super.getAlgorithmName();
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine
    public /* bridge */ /* synthetic */ int getIVBytesSize() {
        return super.getIVBytesSize();
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine
    public /* bridge */ /* synthetic */ int getKeyBytesSize() {
        return super.getKeyBytesSize();
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine, org.bouncycastle.crypto.modes.AEADCipher
    public /* bridge */ /* synthetic */ byte[] getMac() {
        return super.getMac();
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine, org.bouncycastle.crypto.modes.AEADCipher
    public /* bridge */ /* synthetic */ int getOutputSize(int i) {
        return super.getOutputSize(i);
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine, org.bouncycastle.crypto.modes.AEADCipher
    public /* bridge */ /* synthetic */ int getUpdateOutputSize(int i) {
        return super.getUpdateOutputSize(i);
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine, org.bouncycastle.crypto.modes.AEADCipher
    public /* bridge */ /* synthetic */ void init(boolean z, CipherParameters cipherParameters) {
        super.init(z, cipherParameters);
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine
    protected void init(byte[] bArr, byte[] bArr2) throws IllegalArgumentException {
        this.K = bArr;
        this.iv = bArr2;
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine, org.bouncycastle.crypto.modes.AEADCipher
    public /* bridge */ /* synthetic */ void processAADByte(byte b) {
        super.processAADByte(b);
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine, org.bouncycastle.crypto.modes.AEADCipher
    public /* bridge */ /* synthetic */ void processAADBytes(byte[] bArr, int i, int i2) {
        super.processAADBytes(bArr, i, i2);
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine
    protected void processBufferAAD(byte[] bArr, int i) {
        AbsorbAny(bArr, i, this.AADBufferSize, this.aadcd);
        this.aadcd = (byte) 0;
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine
    protected void processBufferDecrypt(byte[] bArr, int i, byte[] bArr2, int i2) {
        up(this.mode, this.state, this.encrypted ? 0 : 128);
        Bytes.xor(this.BlockSize, this.state, bArr, i, bArr2, i2);
        down(this.mode, this.state, bArr2, i2, this.BlockSize, 0);
        this.phase = 1;
        this.encrypted = true;
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine
    protected void processBufferEncrypt(byte[] bArr, int i, byte[] bArr2, int i2) {
        up(this.mode, this.state, this.encrypted ? 0 : 128);
        Bytes.xor(this.BlockSize, this.state, bArr, i, bArr2, i2);
        down(this.mode, this.state, bArr, i, this.BlockSize, 0);
        this.phase = 1;
        this.encrypted = true;
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine, org.bouncycastle.crypto.modes.AEADCipher
    public /* bridge */ /* synthetic */ int processByte(byte b, byte[] bArr, int i) throws DataLengthException {
        return super.processByte(b, bArr, i);
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine, org.bouncycastle.crypto.modes.AEADCipher
    public /* bridge */ /* synthetic */ int processBytes(byte[] bArr, int i, int i2, byte[] bArr2, int i3) throws DataLengthException {
        return super.processBytes(bArr, i, i2, bArr2, i3);
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine
    protected void processFinalAAD() {
        AbsorbAny(this.m_aad, 0, this.m_aadPos, this.aadcd);
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine
    protected void processFinalBlock(byte[] bArr, int i) {
        if (this.m_bufPos != 0 || !this.encrypted) {
            up(this.mode, this.state, this.encrypted ? 0 : 128);
            Bytes.xor(this.m_bufPos, this.state, this.m_buf, 0, bArr, i);
            if (this.forEncryption) {
                down(this.mode, this.state, this.m_buf, 0, this.m_bufPos, 0);
            } else {
                down(this.mode, this.state, bArr, i, this.m_bufPos, 0);
            }
            this.phase = 1;
        }
        up(this.mode, this.state, 64);
        System.arraycopy(this.state, 0, this.mac, 0, this.MAC_SIZE);
        this.phase = 2;
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine, org.bouncycastle.crypto.modes.AEADCipher
    public /* bridge */ /* synthetic */ void reset() {
        super.reset();
    }

    @Override // org.bouncycastle.crypto.engines.AEADBaseEngine
    protected void reset(boolean z) {
        super.reset(z);
        Arrays.fill(this.state, (byte) 0);
        this.encrypted = false;
        this.phase = 2;
        this.aadcd = (byte) 3;
        int length = this.K.length;
        int length2 = this.iv.length;
        byte[] bArr = new byte[this.AADBufferSize];
        this.mode = 0;
        System.arraycopy(this.K, 0, bArr, 0, length);
        System.arraycopy(this.iv, 0, bArr, length, length2);
        int i = length + length2;
        bArr[i] = (byte) length2;
        AbsorbAny(bArr, 0, i + 1, 2);
    }
}
