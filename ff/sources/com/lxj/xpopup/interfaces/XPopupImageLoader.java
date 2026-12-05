package com.lxj.xpopup.interfaces;

import android.content.Context;
import android.widget.ImageView;
import androidx.annotation.NonNull;
import java.io.File;

/* JADX INFO: loaded from: classes82.dex */
public interface XPopupImageLoader {
    File getImageFile(@NonNull Context context, @NonNull Object obj);

    void loadImage(int i, @NonNull Object obj, @NonNull ImageView imageView);
}
