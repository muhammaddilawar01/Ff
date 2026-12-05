package com.google.android.material.behavior;

import android.view.View;
import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;
import androidx.annotation.NonNull;

/* JADX INFO: loaded from: classes43.dex */
abstract class HideViewOnScrollDelegate {
    abstract <V extends View> int getSize(@NonNull V v, @NonNull ViewGroup.MarginLayoutParams marginLayoutParams);

    abstract int getTargetTranslation();

    abstract int getViewEdge();

    abstract <V extends View> ViewPropertyAnimator getViewTranslationAnimator(@NonNull V v, int i);

    abstract <V extends View> void setAdditionalHiddenOffset(@NonNull V v, int i, int i2);

    abstract <V extends View> void setViewTranslation(@NonNull V v, int i);

    HideViewOnScrollDelegate() {
    }
}
