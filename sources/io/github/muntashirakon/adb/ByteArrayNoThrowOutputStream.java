package io.github.muntashirakon.adb;

import java.io.ByteArrayOutputStream;

/* JADX INFO: loaded from: classes84.dex */
class ByteArrayNoThrowOutputStream extends ByteArrayOutputStream {
    @Override // java.io.ByteArrayOutputStream, java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
    public void close() {
    }

    public ByteArrayNoThrowOutputStream() {
    }

    public ByteArrayNoThrowOutputStream(int i) {
        super(i);
    }

    @Override // java.io.OutputStream
    public void write(byte[] bArr) {
        write(bArr, 0, bArr.length);
    }
}
