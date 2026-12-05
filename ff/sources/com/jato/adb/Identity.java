package com.jato.adb;

import android.content.Context;
import android.util.AtomicFile;
import java.io.ByteArrayInputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.math.BigInteger;
import java.security.KeyFactory;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.PrivateKey;
import java.security.SecureRandom;
import java.security.Signature;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.security.spec.PKCS8EncodedKeySpec;
import java.util.Date;
import javax.security.auth.x500.X500Principal;
import org.bouncycastle.x509.X509V3CertificateGenerator;

/* JADX INFO: loaded from: classes84.dex */
final class Identity {
    final X509Certificate certificate;
    private final byte[] encodedKey;

    private Identity(byte[] bArr, X509Certificate x509Certificate) {
        this.encodedKey = bArr;
        this.certificate = x509Certificate;
    }

    /* JADX WARN: Code duplicated, block: B:20:0x007b A[Catch: all -> 0x00e7, TRY_LEAVE, TryCatch #1 {all -> 0x00e7, blocks: (B:18:0x0075, B:20:0x007b, B:25:0x00d7, B:26:0x00de, B:27:0x00df, B:28:0x00e6), top: B:46:0x0075, outer: #4 }] */
    /* JADX WARN: Code duplicated, block: B:22:0x00d2 A[Catch: all -> 0x00ed, TRY_ENTER, TRY_LEAVE, TryCatch #4 {all -> 0x00ed, blocks: (B:17:0x006c, B:22:0x00d2, B:31:0x00e9, B:32:0x00ec, B:18:0x0075, B:20:0x007b, B:25:0x00d7, B:26:0x00de, B:27:0x00df, B:28:0x00e6), top: B:51:0x006c, outer: #0, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:25:0x00d7 A[Catch: all -> 0x00e7, TRY_ENTER, TryCatch #1 {all -> 0x00e7, blocks: (B:18:0x0075, B:20:0x007b, B:25:0x00d7, B:26:0x00de, B:27:0x00df, B:28:0x00e6), top: B:46:0x0075, outer: #4 }] */
    /* JADX WARN: Code duplicated, block: B:27:0x00df A[Catch: all -> 0x00e7, TryCatch #1 {all -> 0x00e7, blocks: (B:18:0x0075, B:20:0x007b, B:25:0x00d7, B:26:0x00de, B:27:0x00df, B:28:0x00e6), top: B:46:0x0075, outer: #4 }] */
    static synchronized Identity load(Context context) throws Exception {
        DataInputStream dataInputStream;
        Identity identity;
        Signature signature;
        byte[] bArrSign;
        File file = new File(context.getNoBackupFilesDir(), "jato-adb-identity-v1.bin");
        AtomicFile atomicFile = new AtomicFile(file);
        Throwable th = null;
        FileOutputStream fileOutputStreamStartWrite = null;
        if (file.exists()) {
            dataInputStream = new DataInputStream(atomicFile.openRead());
            if (dataInputStream.readInt() == 1245791281) {
                throw new IOException("Formato inválido");
            }
            byte[] bytes = readBytes(dataInputStream);
            X509Certificate x509Certificate = (X509Certificate) CertificateFactory.getInstance("X.509").generateCertificate(new ByteArrayInputStream(readBytes(dataInputStream)));
            x509Certificate.checkValidity();
            x509Certificate.verify(x509Certificate.getPublicKey());
            identity = new Identity(bytes, x509Certificate);
            signature = Signature.getInstance("SHA256withRSA");
            signature.initSign(identity.privateKey());
            signature.update(new byte[]{1, 2, 3});
            bArrSign = signature.sign();
            signature.initVerify(x509Certificate.getPublicKey());
            signature.update(new byte[]{1, 2, 3});
            if (signature.verify(bArrSign)) {
                throw new IOException("Chave e certificado diferentes");
            }
            dataInputStream.close();
            return identity;
        }
        if (new File(String.valueOf(file.getPath()) + ".bak").exists()) {
            try {
                dataInputStream = new DataInputStream(atomicFile.openRead());
                try {
                    if (dataInputStream.readInt() == 1245791281) {
                        throw new IOException("Formato inválido");
                    }
                    byte[] bytes2 = readBytes(dataInputStream);
                    X509Certificate x509Certificate2 = (X509Certificate) CertificateFactory.getInstance("X.509").generateCertificate(new ByteArrayInputStream(readBytes(dataInputStream)));
                    x509Certificate2.checkValidity();
                    x509Certificate2.verify(x509Certificate2.getPublicKey());
                    identity = new Identity(bytes2, x509Certificate2);
                    signature = Signature.getInstance("SHA256withRSA");
                    signature.initSign(identity.privateKey());
                    signature.update(new byte[]{1, 2, 3});
                    bArrSign = signature.sign();
                    signature.initVerify(x509Certificate2.getPublicKey());
                    signature.update(new byte[]{1, 2, 3});
                    if (signature.verify(bArrSign)) {
                        throw new IOException("Chave e certificado diferentes");
                    }
                    dataInputStream.close();
                    return identity;
                } catch (Throwable th2) {
                    dataInputStream.close();
                    throw th2;
                }
            } catch (Throwable th3) {
                if (0 == 0) {
                    throw th3;
                }
                if (null == th3) {
                    throw null;
                }
                try {
                    th.addSuppressed(th3);
                    throw null;
                } catch (Exception e) {
                    throw new IOException("Identidade local inválida. Limpe os dados deste app e pareie novamente.", e);
                }
            }
        }
        Identity identityGenerate = generate();
        try {
            fileOutputStreamStartWrite = atomicFile.startWrite();
            DataOutputStream dataOutputStream = new DataOutputStream(fileOutputStreamStartWrite);
            dataOutputStream.writeInt(1245791281);
            writeBytes(dataOutputStream, identityGenerate.encodedKey);
            writeBytes(dataOutputStream, identityGenerate.certificate.getEncoded());
            dataOutputStream.flush();
            atomicFile.finishWrite(fileOutputStreamStartWrite);
            return identityGenerate;
        } catch (Exception e2) {
            if (fileOutputStreamStartWrite != null) {
                atomicFile.failWrite(fileOutputStreamStartWrite);
            }
            throw e2;
        }
        throw th;
    }

    static Identity generate() throws Exception {
        SecureRandom secureRandom = new SecureRandom();
        KeyPairGenerator keyPairGenerator = KeyPairGenerator.getInstance("RSA");
        keyPairGenerator.initialize(2048, secureRandom);
        KeyPair keyPairGenerateKeyPair = keyPairGenerator.generateKeyPair();
        X509V3CertificateGenerator x509V3CertificateGenerator = new X509V3CertificateGenerator();
        X500Principal x500Principal = new X500Principal("CN=Jato ADB");
        x509V3CertificateGenerator.setSerialNumber(new BigInteger(128, secureRandom).setBit(0));
        x509V3CertificateGenerator.setIssuerDN(x500Principal);
        x509V3CertificateGenerator.setSubjectDN(x500Principal);
        x509V3CertificateGenerator.setNotBefore(new Date(System.currentTimeMillis() - 86400000));
        x509V3CertificateGenerator.setNotAfter(new Date(System.currentTimeMillis() + 630720000000L));
        x509V3CertificateGenerator.setPublicKey(keyPairGenerateKeyPair.getPublic());
        x509V3CertificateGenerator.setSignatureAlgorithm("SHA256withRSA");
        X509Certificate x509CertificateGenerate = x509V3CertificateGenerator.generate(keyPairGenerateKeyPair.getPrivate(), secureRandom);
        x509CertificateGenerate.verify(keyPairGenerateKeyPair.getPublic());
        return new Identity(keyPairGenerateKeyPair.getPrivate().getEncoded(), x509CertificateGenerate);
    }

    PrivateKey privateKey() throws Exception {
        return KeyFactory.getInstance("RSA").generatePrivate(new PKCS8EncodedKeySpec(this.encodedKey));
    }

    private static byte[] readBytes(DataInputStream dataInputStream) throws IOException {
        int i = dataInputStream.readInt();
        if (i < 1 || i > 65536) {
            throw new IOException("Tamanho de chave inválido");
        }
        byte[] bArr = new byte[i];
        dataInputStream.readFully(bArr);
        return bArr;
    }

    private static void writeBytes(DataOutputStream dataOutputStream, byte[] bArr) throws IOException {
        dataOutputStream.writeInt(bArr.length);
        dataOutputStream.write(bArr);
    }
}
