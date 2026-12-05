package io.github.muntashirakon.adb;

import io.github.muntashirakon.crypto.spake2.Spake2Context;
import io.github.muntashirakon.crypto.spake2.Spake2Role;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.Arrays;
import javax.security.auth.Destroyable;
import org.bouncycastle.crypto.InvalidCipherTextException;
import org.bouncycastle.crypto.digests.SHA256Digest;
import org.bouncycastle.crypto.engines.AESEngine;
import org.bouncycastle.crypto.generators.HKDFBytesGenerator;
import org.bouncycastle.crypto.modes.GCMBlockCipher;
import org.bouncycastle.crypto.modes.GCMModeCipher;
import org.bouncycastle.crypto.params.AEADParameters;
import org.bouncycastle.crypto.params.HKDFParameters;
import org.bouncycastle.crypto.params.KeyParameter;

/* JADX INFO: loaded from: classes84.dex */
class PairingAuthCtx implements Destroyable {
    public static final int GCM_IV_LENGTH = 12;
    private static final int HKDF_KEY_LENGTH = 16;
    private final byte[] mMsg;
    private final Spake2Context mSpake2Ctx;
    private static final byte[] CLIENT_NAME = StringCompat.getBytes("adb pair client\u0000", "UTF-8");
    private static final byte[] SERVER_NAME = StringCompat.getBytes("adb pair server\u0000", "UTF-8");
    private static final byte[] INFO = StringCompat.getBytes("adb pairing_auth aes-128-gcm key", "UTF-8");
    private final byte[] mSecretKey = new byte[16];
    private long mDecIv = 0;
    private long mEncIv = 0;
    private boolean mIsDestroyed = false;

    public static PairingAuthCtx createAlice(byte[] bArr) {
        try {
            return new PairingAuthCtx(new Spake2Context(Spake2Role.Alice, CLIENT_NAME, SERVER_NAME), bArr);
        } catch (IllegalArgumentException | IllegalStateException unused) {
            return null;
        }
    }

    public static PairingAuthCtx createBob(byte[] bArr) {
        try {
            return new PairingAuthCtx(new Spake2Context(Spake2Role.Bob, SERVER_NAME, CLIENT_NAME), bArr);
        } catch (IllegalArgumentException | IllegalStateException unused) {
            return null;
        }
    }

    private PairingAuthCtx(Spake2Context spake2Context, byte[] bArr) throws IllegalStateException, IllegalArgumentException {
        this.mSpake2Ctx = spake2Context;
        this.mMsg = spake2Context.generateMessage(bArr);
    }

    public byte[] getMsg() {
        return this.mMsg;
    }

    public boolean initCipher(byte[] bArr) throws IllegalStateException, IllegalArgumentException {
        byte[] bArrProcessMessage;
        if (this.mIsDestroyed || (bArrProcessMessage = this.mSpake2Ctx.processMessage(bArr)) == null) {
            return false;
        }
        HKDFBytesGenerator hKDFBytesGenerator = new HKDFBytesGenerator(new SHA256Digest());
        hKDFBytesGenerator.init(new HKDFParameters(bArrProcessMessage, null, INFO));
        byte[] bArr2 = this.mSecretKey;
        hKDFBytesGenerator.generateBytes(bArr2, 0, bArr2.length);
        return true;
    }

    public byte[] encrypt(byte[] bArr) {
        ByteBuffer byteBufferOrder = ByteBuffer.allocate(12).order(ByteOrder.LITTLE_ENDIAN);
        long j = this.mEncIv;
        this.mEncIv = 1 + j;
        return encryptDecrypt(true, bArr, byteBufferOrder.putLong(j).array());
    }

    public byte[] decrypt(byte[] bArr) {
        ByteBuffer byteBufferOrder = ByteBuffer.allocate(12).order(ByteOrder.LITTLE_ENDIAN);
        long j = this.mDecIv;
        this.mDecIv = 1 + j;
        return encryptDecrypt(false, bArr, byteBufferOrder.putLong(j).array());
    }

    @Override // javax.security.auth.Destroyable
    public boolean isDestroyed() {
        return this.mIsDestroyed;
    }

    @Override // javax.security.auth.Destroyable
    public void destroy() {
        this.mIsDestroyed = true;
        Arrays.fill(this.mSecretKey, (byte) 0);
        this.mSpake2Ctx.destroy();
    }

    private byte[] encryptDecrypt(boolean z, byte[] bArr, byte[] bArr2) {
        if (this.mIsDestroyed) {
            return null;
        }
        AEADParameters aEADParameters = new AEADParameters(new KeyParameter(this.mSecretKey), this.mSecretKey.length * 8, bArr2);
        GCMModeCipher gCMModeCipherNewInstance = GCMBlockCipher.newInstance(AESEngine.newInstance());
        gCMModeCipherNewInstance.init(z, aEADParameters);
        byte[] bArr3 = new byte[gCMModeCipherNewInstance.getOutputSize(bArr.length)];
        try {
            gCMModeCipherNewInstance.doFinal(bArr3, gCMModeCipherNewInstance.processBytes(bArr, 0, bArr.length, bArr3, 0));
            return bArr3;
        } catch (InvalidCipherTextException unused) {
            return null;
        }
    }
}
