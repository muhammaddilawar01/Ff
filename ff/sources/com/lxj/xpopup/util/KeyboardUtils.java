package com.lxj.xpopup.util;

import android.R;
import android.graphics.Rect;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.inputmethod.InputMethodManager;
import android.widget.FrameLayout;
import com.lxj.xpopup.core.BasePopupView;
import java.util.HashMap;
import java.util.Iterator;

/* JADX INFO: loaded from: classes82.dex */
public final class KeyboardUtils {
    private static ViewTreeObserver.OnGlobalLayoutListener onGlobalLayoutListener;
    public static int sDecorViewInvisibleHeightPre;
    private static HashMap<View, OnSoftInputChangedListener> listenerMap = new HashMap<>();
    private static int sDecorViewDelta = 0;

    public interface OnSoftInputChangedListener {
        void onSoftInputChanged(int i);
    }

    private KeyboardUtils() {
        throw new UnsupportedOperationException("u can't instantiate me...");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int getDecorViewInvisibleHeight(Window window) {
        View decorView = window.getDecorView();
        if (decorView == null) {
            return sDecorViewInvisibleHeightPre;
        }
        Rect rect = new Rect();
        decorView.getWindowVisibleDisplayFrame(rect);
        int iAbs = Math.abs(decorView.getBottom() - rect.bottom);
        if (XPopupUtils.isNavBarVisible(window)) {
            iAbs -= XPopupUtils.getNavBarHeight();
        }
        if (iAbs <= XPopupUtils.getNavBarHeight() + XPopupUtils.getStatusBarHeight()) {
            sDecorViewDelta = iAbs;
            return 0;
        }
        return iAbs - sDecorViewDelta;
    }

    public static void registerSoftInputChangedListener(final Window window, BasePopupView basePopupView, OnSoftInputChangedListener onSoftInputChangedListener) {
        if ((window.getAttributes().flags & 512) != 0) {
            window.clearFlags(512);
        }
        FrameLayout frameLayout = (FrameLayout) window.findViewById(R.id.content);
        sDecorViewInvisibleHeightPre = getDecorViewInvisibleHeight(window);
        listenerMap.put(basePopupView, onSoftInputChangedListener);
        frameLayout.getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.lxj.xpopup.util.KeyboardUtils.1
            @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
            public void onGlobalLayout() {
                int decorViewInvisibleHeight = KeyboardUtils.getDecorViewInvisibleHeight(window);
                if (KeyboardUtils.sDecorViewInvisibleHeightPre != decorViewInvisibleHeight) {
                    Iterator it = KeyboardUtils.listenerMap.values().iterator();
                    while (it.hasNext()) {
                        ((OnSoftInputChangedListener) it.next()).onSoftInputChanged(decorViewInvisibleHeight);
                    }
                    KeyboardUtils.sDecorViewInvisibleHeightPre = decorViewInvisibleHeight;
                }
            }
        });
    }

    public static void removeLayoutChangeListener(View view, BasePopupView basePopupView) {
        View viewFindViewById;
        onGlobalLayoutListener = null;
        if (view == null || (viewFindViewById = view.findViewById(R.id.content)) == null) {
            return;
        }
        viewFindViewById.getViewTreeObserver().removeGlobalOnLayoutListener(onGlobalLayoutListener);
        listenerMap.remove(basePopupView);
    }

    public static void showSoftInput(View view) {
        ((InputMethodManager) view.getContext().getSystemService("input_method")).showSoftInput(view, 2);
    }

    public static void hideSoftInput(View view) {
        ((InputMethodManager) view.getContext().getSystemService("input_method")).hideSoftInputFromWindow(view.getWindowToken(), 0);
    }
}
