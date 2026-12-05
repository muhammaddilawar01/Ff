package io.github.muntashirakon.adb;

import java.math.BigInteger;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.security.GeneralSecurityException;
import java.security.InvalidKeyException;
import java.security.KeyFactory;
import java.security.NoSuchAlgorithmException;
import java.security.PrivateKey;
import java.security.interfaces.RSAPublicKey;
import java.security.spec.InvalidKeySpecException;
import java.security.spec.RSAPublicKeySpec;
import java.util.Objects;
import javax.crypto.Cipher;
import org.bouncycastle.util.encoders.Base64;

/* JADX INFO: loaded from: classes84.dex */
final class AndroidPubkey {
    public static final int ANDROID_PUBKEY_ENCODED_SIZE = 524;
    public static final int ANDROID_PUBKEY_MODULUS_SIZE = 256;
    public static final int ANDROID_PUBKEY_MODULUS_SIZE_WORDS = 64;
    private static final byte[] RSA_SHA_PKCS1_SIGNATURE_PADDING;
    private static final int[] SIGNATURE_PADDING_AS_INT;

    AndroidPubkey() {
    }

    static {
        int[] iArr = {0, 1, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 0, 48, 33, 48, 9, 6, 5, 43, 14, 3, 2, 26, 5, 0, 4, 20};
        SIGNATURE_PADDING_AS_INT = iArr;
        RSA_SHA_PKCS1_SIGNATURE_PADDING = new byte[iArr.length];
        int i = 0;
        while (true) {
            byte[] bArr = RSA_SHA_PKCS1_SIGNATURE_PADDING;
            if (i >= bArr.length) {
                return;
            }
            bArr[i] = (byte) SIGNATURE_PADDING_AS_INT[i];
            i++;
        }
    }

    public static byte[] adbAuthSign(PrivateKey privateKey, byte[] bArr) throws GeneralSecurityException {
        Cipher cipher = Cipher.getInstance("RSA/ECB/NoPadding");
        cipher.init(1, privateKey);
        cipher.update(RSA_SHA_PKCS1_SIGNATURE_PADDING);
        return cipher.doFinal(bArr);
    }

    public static byte[] encodeWithName(RSAPublicKey rSAPublicKey, String str) throws InvalidKeyException {
        Throwable th = null;
        try {
            ByteArrayNoThrowOutputStream byteArrayNoThrowOutputStream = new ByteArrayNoThrowOutputStream((((int) Math.ceil(174.66666666666666d)) * 4) + str.length() + 2);
            try {
                byteArrayNoThrowOutputStream.write(Base64.encode(encode(rSAPublicKey)));
                byteArrayNoThrowOutputStream.write(getUserInfo(str));
                return byteArrayNoThrowOutputStream.toByteArray();
            } finally {
                byteArrayNoThrowOutputStream.close();
            }
        } catch (Throwable th2) {
            if (0 == 0) {
                throw th2;
            }
            if (null != th2) {
                th.addSuppressed(th2);
            }
            throw null;
        }
    }

    static byte[] getUserInfo(String str) {
        return StringCompat.getBytes(String.format(" %s\u0000", str), "UTF-8");
    }

    public static RSAPublicKey decode(byte[] bArr) throws InvalidKeySpecException, NoSuchAlgorithmException, InvalidKeyException {
        if (bArr.length < 524) {
            throw new InvalidKeyException("Invalid key length");
        }
        ByteBuffer byteBufferOrder = ByteBuffer.wrap(bArr).order(ByteOrder.LITTLE_ENDIAN);
        if (byteBufferOrder.getInt() != 64) {
            throw new InvalidKeyException("Invalid modulus length.");
        }
        byte[] bArr2 = new byte[256];
        byteBufferOrder.position(8);
        byteBufferOrder.get(bArr2);
        BigInteger bigInteger = new BigInteger(1, swapEndianness(bArr2));
        byteBufferOrder.position(520);
        return (RSAPublicKey) KeyFactory.getInstance("RSA").generatePublic(new RSAPublicKeySpec(bigInteger, BigInteger.valueOf(byteBufferOrder.getInt())));
    }

    public static byte[] encode(RSAPublicKey rSAPublicKey) throws InvalidKeyException {
        if (rSAPublicKey.getModulus().toByteArray().length < 256) {
            throw new InvalidKeyException("Invalid key length " + rSAPublicKey.getModulus().toByteArray().length);
        }
        ByteBuffer byteBufferOrder = ByteBuffer.allocate(ANDROID_PUBKEY_ENCODED_SIZE).order(ByteOrder.LITTLE_ENDIAN);
        byteBufferOrder.putInt(64);
        BigInteger bit = BigInteger.ZERO.setBit(32);
        byteBufferOrder.putInt(bit.subtract(rSAPublicKey.getModulus().mod(bit).modInverse(bit)).intValue());
        byteBufferOrder.put((byte[]) Objects.requireNonNull(BigEndianToLittleEndianPadded(256, rSAPublicKey.getModulus())));
        byteBufferOrder.put((byte[]) Objects.requireNonNull(BigEndianToLittleEndianPadded(256, BigInteger.ZERO.setBit(2048).modPow(BigInteger.valueOf(2L), rSAPublicKey.getModulus()))));
        byteBufferOrder.putInt(rSAPublicKey.getPublicExponent().intValue());
        return byteBufferOrder.array();
    }

    private static byte[] BigEndianToLittleEndianPadded(int i, BigInteger bigInteger) {
        byte[] bArr = new byte[i];
        byte[] bArrSwapEndianness = swapEndianness(bigInteger.toByteArray());
        int length = bArrSwapEndianness.length;
        if (i >= length) {
            i = length;
        } else if (!fitsInBytes(bArrSwapEndianness, length, i)) {
            return null;
        }
        System.arraycopy(bArrSwapEndianness, 0, bArr, 0, i);
        return bArr;
    }

    static boolean fitsInBytes(byte[] bArr, int i, int i2) {
        byte b = 0;
        while (i2 < i) {
            b = (byte) (b | bArr[i2]);
            i2++;
        }
        return b == 0;
    }

    private static byte[] swapEndianness(byte[] bArr) {
        int length = bArr.length;
        byte[] bArr2 = new byte[length];
        for (int i = 0; i < length; i++) {
            bArr2[i] = bArr[(length - i) - 1];
        }
        return bArr2;
    }
}
