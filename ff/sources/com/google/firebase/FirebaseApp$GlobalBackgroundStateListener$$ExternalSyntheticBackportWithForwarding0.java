package com.google.firebase;

import com.android.tools.r8.annotations.SynthesizedClassV2;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: compiled from: D8$$SyntheticClass */
/* JADX INFO: loaded from: classes54.dex */
@SynthesizedClassV2(apiLevel = -2, kind = 31, versionHash = "a094cd79adefa6fbf3669589d7b19cca3f0130aceb9197528bed23802e4572c4")
public final /* synthetic */ class FirebaseApp$GlobalBackgroundStateListener$$ExternalSyntheticBackportWithForwarding0 {
    public static /* synthetic */ boolean m(AtomicReference atomicReference, Object obj, Object obj2) {
        while (!atomicReference.compareAndSet(obj, obj2)) {
            if (atomicReference.get() != obj) {
                return false;
            }
        }
        return true;
    }
}
