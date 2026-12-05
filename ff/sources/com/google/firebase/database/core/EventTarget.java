package com.google.firebase.database.core;

/* JADX INFO: loaded from: classes59.dex */
public interface EventTarget {
    void postEvent(Runnable runnable);

    void restart();

    void shutdown();
}
