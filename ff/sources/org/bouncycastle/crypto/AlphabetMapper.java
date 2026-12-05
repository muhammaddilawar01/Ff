package org.bouncycastle.crypto;

/* JADX INFO: loaded from: classes84.dex */
public interface AlphabetMapper {
    char[] convertToChars(byte[] bArr);

    byte[] convertToIndexes(char[] cArr);

    int getRadix();
}
