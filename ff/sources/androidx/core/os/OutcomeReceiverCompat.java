package androidx.core.os;

import com.android.tools.r8.annotations.SynthesizedClassV2;
import java.lang.Throwable;

/* JADX INFO: loaded from: classes8.dex */
public interface OutcomeReceiverCompat<R, E extends Throwable> {

    /* JADX INFO: renamed from: androidx.core.os.OutcomeReceiverCompat$-CC, reason: invalid class name */
    @SynthesizedClassV2(apiLevel = -2, kind = 10, versionHash = "a094cd79adefa6fbf3669589d7b19cca3f0130aceb9197528bed23802e4572c4")
    public final /* synthetic */ class CC {
        public static void $default$onError(OutcomeReceiverCompat _this, Throwable th) {
        }
    }

    void onError(E e);

    void onResult(R r);
}
