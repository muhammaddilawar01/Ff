package org.bouncycastle.crypto;

/* JADX INFO: loaded from: classes84.dex */
public interface EncapsulatedSecretExtractor {
    byte[] extractSecret(byte[] bArr);

    int getEncapsulationLength();
}
