package org.bouncycastle.pqc.crypto.lms;

/* JADX INFO: loaded from: classes84.dex */
public interface LMSContextBasedSigner {
    LMSContext generateLMSContext();

    byte[] generateSignature(LMSContext lMSContext);

    long getUsagesRemaining();
}
