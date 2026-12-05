package io.github.muntashirakon.crypto.spake2;

import javax.security.auth.Destroyable;

/* JADX INFO: loaded from: classes84.dex */
public class Spake2Context implements Destroyable {
    public static final int MAX_KEY_SIZE = 64;
    public static final int MAX_MSG_SIZE = 32;
    private final long mCtx;
    private boolean mDisablePasswordScalarHack;
    private boolean mIsDestroyed;
    private final byte[] mMyMsg = new byte[32];

    private static native long allocNewContext(int i, byte[] bArr, byte[] bArr2);

    private static native void destroy(long j);

    private static native byte[] generateMessage(long j, byte[] bArr);

    private static native byte[] processMessage(long j, byte[] bArr);

    static {
        System.loadLibrary("spake2");
    }

    public Spake2Context(Spake2Role spake2Role, byte[] bArr, byte[] bArr2) {
        long jAllocNewContext = allocNewContext(spake2Role.ordinal(), bArr, bArr2);
        this.mCtx = jAllocNewContext;
        if (jAllocNewContext == 0) {
            throw new UnsupportedOperationException("Could not allocate native context");
        }
    }

    public byte[] getMyMsg() {
        return this.mMyMsg;
    }

    public boolean isDisablePasswordScalarHack() {
        return this.mDisablePasswordScalarHack;
    }

    public void setDisablePasswordScalarHack(boolean z) {
        this.mDisablePasswordScalarHack = z;
        throw new UnsupportedOperationException("Not implemented yet.");
    }

    public byte[] generateMessage(byte[] bArr) throws IllegalStateException {
        if (this.mIsDestroyed) {
            throw new IllegalStateException("The context was destroyed.");
        }
        byte[] bArrGenerateMessage = generateMessage(this.mCtx, bArr);
        if (bArrGenerateMessage == null) {
            throw new IllegalStateException("Generated empty message");
        }
        System.arraycopy(bArrGenerateMessage, 0, this.mMyMsg, 0, 32);
        return bArrGenerateMessage;
    }

    public byte[] processMessage(byte[] bArr) throws IllegalStateException {
        if (this.mIsDestroyed) {
            throw new IllegalStateException("The context was destroyed.");
        }
        byte[] bArrProcessMessage = processMessage(this.mCtx, bArr);
        if (bArrProcessMessage != null) {
            return bArrProcessMessage;
        }
        throw new IllegalStateException("No key was returned");
    }

    @Override // javax.security.auth.Destroyable
    public boolean isDestroyed() {
        return this.mIsDestroyed;
    }

    @Override // javax.security.auth.Destroyable
    public void destroy() {
        this.mIsDestroyed = true;
        destroy(this.mCtx);
    }
}
