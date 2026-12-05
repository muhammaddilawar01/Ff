package com.google.firebase.database.connection;

/* JADX INFO: loaded from: classes59.dex */
public interface ConnectionAuthTokenProvider {

    public interface GetTokenCallback {
        void onError(String str);

        void onSuccess(String str);
    }

    void getToken(boolean z, GetTokenCallback getTokenCallback);
}
