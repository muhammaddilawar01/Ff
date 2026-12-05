package org.conscrypt;

import javax.net.ssl.SSLSession;

/* JADX INFO: loaded from: classes84.dex */
interface SSLServerSessionCache {
    byte[] getSessionData(byte[] bArr);

    void putSessionData(SSLSession sSLSession, byte[] bArr);
}
