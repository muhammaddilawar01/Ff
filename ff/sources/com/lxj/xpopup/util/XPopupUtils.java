package com.lxj.xpopup.util;

import android.R;
import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.media.MediaScannerConnection;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.renderscript.Allocation;
import android.renderscript.Element;
import android.renderscript.RenderScript;
import android.renderscript.ScriptIntrinsicBlur;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.view.animation.OvershootInterpolator;
import android.widget.EditText;
import android.widget.Toast;
import androidx.annotation.FloatRange;
import com.lxj.xpopup.core.AttachPopupView;
import com.lxj.xpopup.core.BasePopupView;
import com.lxj.xpopup.core.BottomPopupView;
import com.lxj.xpopup.core.CenterPopupView;
import com.lxj.xpopup.core.DrawerPopupView;
import com.lxj.xpopup.core.PositionPopupView;
import com.lxj.xpopup.enums.ImageType;
import com.lxj.xpopup.impl.FullScreenPopupView;
import com.lxj.xpopup.impl.PartShadowPopupView;
import com.lxj.xpopup.interfaces.XPopupImageLoader;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Locale;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes82.dex */
public class XPopupUtils {
    private static int correctKeyboardHeight;
    private static int sDecorViewDelta;

    public static void setCursorDrawableColor(EditText editText, int i) {
    }

    public static int getWindowWidth(Context context) {
        return ((WindowManager) context.getSystemService("window")).getDefaultDisplay().getWidth();
    }

    public static int getAppHeight(Context context) {
        WindowManager windowManager = (WindowManager) context.getSystemService("window");
        if (windowManager == null) {
            return -1;
        }
        Point point = new Point();
        windowManager.getDefaultDisplay().getSize(point);
        return point.y;
    }

    public static int getScreenHeight(Context context) {
        WindowManager windowManager = (WindowManager) context.getSystemService("window");
        if (windowManager == null) {
            return -1;
        }
        Point point = new Point();
        if (Build.VERSION.SDK_INT >= 17) {
            windowManager.getDefaultDisplay().getRealSize(point);
        } else {
            windowManager.getDefaultDisplay().getSize(point);
        }
        return point.y;
    }

    public static int dp2px(Context context, float f) {
        return (int) ((f * context.getResources().getDisplayMetrics().density) + 0.5f);
    }

    public static int getStatusBarHeight() {
        Resources system = Resources.getSystem();
        return system.getDimensionPixelSize(system.getIdentifier("status_bar_height", "dimen", "android"));
    }

    public static int getNavBarHeight() {
        Resources system = Resources.getSystem();
        int identifier = system.getIdentifier("navigation_bar_height", "dimen", "android");
        if (identifier != 0) {
            return system.getDimensionPixelSize(identifier);
        }
        return 0;
    }

    public static void setWidthHeight(View view, int i, int i2) {
        if (i > 0 || i2 > 0) {
            ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
            if (i > 0) {
                layoutParams.width = i;
            }
            if (i2 > 0) {
                layoutParams.height = i2;
            }
            view.setLayoutParams(layoutParams);
        }
    }

    public static void applyPopupSize(final ViewGroup viewGroup, final int i, final int i2, final int i3, final int i4, final Runnable runnable) {
        viewGroup.post(new Runnable() { // from class: com.lxj.xpopup.util.XPopupUtils.1
            @Override // java.lang.Runnable
            public void run() {
                ViewGroup.LayoutParams layoutParams = viewGroup.getLayoutParams();
                View childAt = viewGroup.getChildAt(0);
                ViewGroup.LayoutParams layoutParams2 = childAt.getLayoutParams();
                int measuredWidth = viewGroup.getMeasuredWidth();
                int i5 = i;
                if (i5 > 0) {
                    layoutParams.width = Math.min(measuredWidth, i5);
                    int i6 = i3;
                    if (i6 > 0) {
                        layoutParams.width = Math.min(i6, i);
                        layoutParams2.width = Math.min(i3, i);
                    }
                } else {
                    int i7 = i3;
                    if (i7 > 0) {
                        layoutParams.width = i7;
                        layoutParams2.width = i3;
                    }
                }
                int measuredHeight = viewGroup.getMeasuredHeight();
                int i8 = i2;
                if (i8 > 0) {
                    layoutParams.height = Math.min(measuredHeight, i8);
                    int i9 = i4;
                    if (i9 > 0) {
                        layoutParams.height = Math.min(i9, i2);
                        layoutParams2.height = Math.min(i4, i2);
                    }
                } else {
                    int i10 = i4;
                    if (i10 > 0) {
                        layoutParams.height = i10;
                        layoutParams2.height = i4;
                    }
                }
                childAt.setLayoutParams(layoutParams2);
                viewGroup.setLayoutParams(layoutParams);
                viewGroup.post(new Runnable() { // from class: com.lxj.xpopup.util.XPopupUtils.1.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (runnable != null) {
                            runnable.run();
                        }
                    }
                });
            }
        });
    }

    public static BitmapDrawable createBitmapDrawable(Resources resources, int i, int i2) {
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(i, 20, Bitmap.Config.ARGB_4444);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        Paint paint = new Paint();
        paint.setColor(i2);
        canvas.drawRect(0.0f, 0.0f, bitmapCreateBitmap.getWidth(), 4.0f, paint);
        paint.setColor(0);
        canvas.drawRect(0.0f, 4.0f, bitmapCreateBitmap.getWidth(), 20.0f, paint);
        BitmapDrawable bitmapDrawable = new BitmapDrawable(resources, bitmapCreateBitmap);
        bitmapDrawable.setGravity(80);
        return bitmapDrawable;
    }

    public static StateListDrawable createSelector(Drawable drawable, Drawable drawable2) {
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{R.attr.state_focused}, drawable2);
        stateListDrawable.addState(new int[0], drawable);
        return stateListDrawable;
    }

    public static boolean isInRect(float f, float f2, Rect rect) {
        return f >= ((float) rect.left) && f <= ((float) rect.right) && f2 >= ((float) rect.top) && f2 <= ((float) rect.bottom);
    }

    public static int getDecorViewInvisibleHeight(Window window) {
        View decorView = window.getDecorView();
        Rect rect = new Rect();
        decorView.getWindowVisibleDisplayFrame(rect);
        int iAbs = Math.abs(decorView.getBottom() - rect.bottom);
        if (iAbs <= getNavBarHeight()) {
            sDecorViewDelta = iAbs;
            return 0;
        }
        return iAbs - sDecorViewDelta;
    }

    public static void moveUpToKeyboard(int i, final BasePopupView basePopupView) {
        correctKeyboardHeight = i;
        basePopupView.post(new Runnable() { // from class: com.lxj.xpopup.util.XPopupUtils.2
            @Override // java.lang.Runnable
            public void run() {
                XPopupUtils.moveUpToKeyboardInternal(XPopupUtils.correctKeyboardHeight, basePopupView);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:40:0x00a4 A[PHI: r7
      0x00a4: PHI (r7v6 int) = (r7v3 int), (r7v8 int) binds: [B:72:0x010e, B:39:0x00a2] A[DONT_GENERATE, DONT_INLINE]] */
    public static void moveUpToKeyboardInternal(int i, BasePopupView basePopupView) {
        int i2;
        int measuredHeight;
        int i3;
        int i4;
        int i5;
        if (basePopupView.popupInfo == null || !basePopupView.popupInfo.isMoveUpToKeyboard.booleanValue() || (basePopupView instanceof PositionPopupView)) {
            return;
        }
        if (!(basePopupView instanceof AttachPopupView) || (basePopupView instanceof PartShadowPopupView)) {
            ArrayList<EditText> arrayList = new ArrayList();
            findAllEditText(arrayList, basePopupView);
            EditText editText = null;
            for (EditText editText2 : arrayList) {
                if (editText2.isFocused()) {
                    editText = editText2;
                    break;
                }
            }
            int height = basePopupView.getPopupContentView().getHeight();
            int width = basePopupView.getPopupContentView().getWidth();
            if (basePopupView.getPopupImplView() != null) {
                height = Math.min(height, basePopupView.getPopupImplView().getMeasuredHeight());
                width = Math.min(width, basePopupView.getPopupImplView().getMeasuredWidth());
            }
            int measuredHeight2 = basePopupView.getMeasuredHeight();
            int i6 = 0;
            if (editText != null) {
                int[] iArr = new int[2];
                editText.getLocationInWindow(iArr);
                i2 = iArr[1];
                measuredHeight = editText.getMeasuredHeight() + i2;
            } else {
                i2 = 0;
                measuredHeight = 0;
            }
            boolean z = basePopupView instanceof FullScreenPopupView;
            if ((z || (width == getWindowWidth(basePopupView.getContext()) && height == measuredHeight2)) && measuredHeight + i < measuredHeight2) {
                return;
            }
            if (z) {
                i3 = (measuredHeight + i) - measuredHeight2;
                if (editText == null || i3 <= 0) {
                    i = 0;
                } else {
                    i = i3;
                }
            } else if (basePopupView instanceof CenterPopupView) {
                int statusBarHeight = (((height + measuredHeight2) / 2) + i) - measuredHeight2;
                if (editText != null && (i5 = i2 - statusBarHeight) < 0) {
                    statusBarHeight += i5 - getStatusBarHeight();
                }
                i = Math.max(0, statusBarHeight);
            } else if (!(basePopupView instanceof BottomPopupView)) {
                if (isBottomPartShadow(basePopupView) || (basePopupView instanceof DrawerPopupView)) {
                    i3 = (measuredHeight + i) - measuredHeight2;
                    if (editText != null && i3 > 0) {
                        i = i3;
                    }
                } else if (isTopPartShadow(basePopupView)) {
                    int i7 = (measuredHeight + i) - measuredHeight2;
                    if (editText != null && i7 > 0) {
                        i6 = i7;
                    }
                    if (i6 != 0) {
                        basePopupView.getPopupImplView().animate().translationY(-i6).setDuration(200L).setInterpolator(new OvershootInterpolator(0.0f)).start();
                        return;
                    }
                    return;
                }
                i = 0;
            } else if (editText != null && (i4 = i2 - i) < 0) {
                i += i4 - getStatusBarHeight();
            }
            if (i != 0 || basePopupView.getPopupContentView().getTranslationY() == 0.0f) {
                basePopupView.getPopupContentView().animate().translationY(-i).setDuration(200L).setInterpolator(new OvershootInterpolator(0.0f)).start();
            }
        }
    }

    private static boolean isBottomPartShadow(BasePopupView basePopupView) {
        return (basePopupView instanceof PartShadowPopupView) && ((PartShadowPopupView) basePopupView).isShowUp;
    }

    private static boolean isTopPartShadow(BasePopupView basePopupView) {
        return (basePopupView instanceof PartShadowPopupView) && !((PartShadowPopupView) basePopupView).isShowUp;
    }

    public static void moveDown(BasePopupView basePopupView) {
        if (basePopupView instanceof PositionPopupView) {
            return;
        }
        boolean z = basePopupView instanceof PartShadowPopupView;
        if (z || !(basePopupView instanceof AttachPopupView)) {
            if (z && !isBottomPartShadow(basePopupView)) {
                basePopupView.getPopupImplView().animate().translationY(0.0f).setDuration(100L).start();
            } else {
                basePopupView.getPopupContentView().animate().translationY(0.0f).setDuration(100L).start();
            }
        }
    }

    public static boolean isNavBarVisible(Window window) {
        boolean z;
        ViewGroup viewGroup = (ViewGroup) window.getDecorView();
        int childCount = viewGroup.getChildCount();
        int i = 0;
        while (true) {
            if (i >= childCount) {
                z = false;
                break;
            }
            View childAt = viewGroup.getChildAt(i);
            int id = childAt.getId();
            if (id != -1 && "navigationBarBackground".equals(window.getContext().getResources().getResourceEntryName(id)) && childAt.getVisibility() == 0) {
                z = true;
                break;
            }
            i++;
        }
        if (!z) {
            return z;
        }
        if (FuckRomUtils.isSamsung() && Build.VERSION.SDK_INT >= 17 && Build.VERSION.SDK_INT < 29) {
            try {
                return Settings.Global.getInt(window.getContext().getContentResolver(), "navigationbar_hide_bar_enabled") == 0;
            } catch (Exception unused) {
            }
        }
        return (viewGroup.getSystemUiVisibility() & 2) == 0;
    }

    public static void findAllEditText(ArrayList<EditText> arrayList, ViewGroup viewGroup) {
        for (int i = 0; i < viewGroup.getChildCount(); i++) {
            View childAt = viewGroup.getChildAt(i);
            if ((childAt instanceof EditText) && childAt.getVisibility() == 0) {
                arrayList.add((EditText) childAt);
            } else if (childAt instanceof ViewGroup) {
                findAllEditText(arrayList, (ViewGroup) childAt);
            }
        }
    }

    public static void saveBmpToAlbum(Context context, XPopupImageLoader xPopupImageLoader, Object obj) {
        Executors.newSingleThreadExecutor().execute(new AnonymousClass3(xPopupImageLoader, context, obj, new Handler(Looper.getMainLooper())));
    }

    /* JADX INFO: renamed from: com.lxj.xpopup.util.XPopupUtils$3, reason: invalid class name */
    class AnonymousClass3 implements Runnable {
        final /* synthetic */ Context val$context;
        final /* synthetic */ XPopupImageLoader val$imageLoader;
        final /* synthetic */ Handler val$mainHandler;
        final /* synthetic */ Object val$uri;

        AnonymousClass3(XPopupImageLoader xPopupImageLoader, Context context, Object obj, Handler handler) {
            this.val$imageLoader = xPopupImageLoader;
            this.val$context = context;
            this.val$uri = obj;
            this.val$mainHandler = handler;
        }

        @Override // java.lang.Runnable
        public void run() throws Throwable {
            File imageFile = this.val$imageLoader.getImageFile(this.val$context, this.val$uri);
            if (imageFile == null) {
                this.val$mainHandler.post(new Runnable() { // from class: com.lxj.xpopup.util.XPopupUtils.3.1
                    @Override // java.lang.Runnable
                    public void run() {
                        Toast.makeText(AnonymousClass3.this.val$context, "图片不存在！", 0).show();
                    }
                });
                return;
            }
            String str = Environment.getExternalStorageDirectory().getAbsolutePath() + "/" + Environment.DIRECTORY_PICTURES;
            File file = new File(str);
            if (!file.exists()) {
                file.mkdirs();
            }
            try {
                String fileExt = XPopupUtils.getFileExt(ImageHeaderParser.getImageType(new FileInputStream(imageFile)));
                File file2 = new File(str, System.currentTimeMillis() + "." + fileExt);
                if (file2.exists()) {
                    file2.delete();
                }
                file2.createNewFile();
                XPopupUtils.writeFileFromIS(file2, new FileInputStream(imageFile));
                MediaScannerConnection.scanFile(this.val$context, new String[]{file2.getAbsolutePath()}, new String[]{"image/" + fileExt}, new MediaScannerConnection.OnScanCompletedListener() { // from class: com.lxj.xpopup.util.XPopupUtils.3.2
                    @Override // android.media.MediaScannerConnection.OnScanCompletedListener
                    public void onScanCompleted(String str2, Uri uri) {
                        AnonymousClass3.this.val$mainHandler.post(new Runnable() { // from class: com.lxj.xpopup.util.XPopupUtils.3.2.1
                            @Override // java.lang.Runnable
                            public void run() {
                                if (AnonymousClass3.this.val$context != null) {
                                    Toast.makeText(AnonymousClass3.this.val$context, "已保存到相册！", 0).show();
                                }
                            }
                        });
                    }
                });
            } catch (IOException e) {
                e.printStackTrace();
                this.val$mainHandler.post(new Runnable() { // from class: com.lxj.xpopup.util.XPopupUtils.3.3
                    @Override // java.lang.Runnable
                    public void run() {
                        Toast.makeText(AnonymousClass3.this.val$context, "没有保存权限，保存功能无法使用！", 0).show();
                    }
                });
            }
        }
    }

    /* JADX INFO: renamed from: com.lxj.xpopup.util.XPopupUtils$4, reason: invalid class name */
    static /* synthetic */ class AnonymousClass4 {
        static final /* synthetic */ int[] $SwitchMap$com$lxj$xpopup$enums$ImageType;

        static {
            int[] iArr = new int[ImageType.values().length];
            $SwitchMap$com$lxj$xpopup$enums$ImageType = iArr;
            try {
                iArr[ImageType.GIF.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$lxj$xpopup$enums$ImageType[ImageType.PNG.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$lxj$xpopup$enums$ImageType[ImageType.PNG_A.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$lxj$xpopup$enums$ImageType[ImageType.WEBP.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$com$lxj$xpopup$enums$ImageType[ImageType.WEBP_A.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$com$lxj$xpopup$enums$ImageType[ImageType.JPEG.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String getFileExt(ImageType imageType) {
        int i = AnonymousClass4.$SwitchMap$com$lxj$xpopup$enums$ImageType[imageType.ordinal()];
        if (i == 1) {
            return "gif";
        }
        if (i == 2 || i == 3) {
            return "png";
        }
        return (i == 4 || i == 5) ? "webp" : "jpeg";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean writeFileFromIS(File file, InputStream inputStream) throws Throwable {
        BufferedOutputStream bufferedOutputStream = null;
        try {
            BufferedOutputStream bufferedOutputStream2 = new BufferedOutputStream(new FileOutputStream(file));
            try {
                byte[] bArr = new byte[8192];
                while (true) {
                    int i = inputStream.read(bArr, 0, 8192);
                    if (i == -1) {
                        break;
                    }
                    bufferedOutputStream2.write(bArr, 0, i);
                }
                try {
                    inputStream.close();
                } catch (IOException e) {
                    e.printStackTrace();
                }
                try {
                    bufferedOutputStream2.close();
                } catch (IOException e2) {
                    e2.printStackTrace();
                }
                return true;
            } catch (IOException e3) {
                e = e3;
                bufferedOutputStream = bufferedOutputStream2;
                e.printStackTrace();
                try {
                    inputStream.close();
                } catch (IOException e4) {
                    e4.printStackTrace();
                }
                if (bufferedOutputStream != null) {
                    try {
                        bufferedOutputStream.close();
                    } catch (IOException e5) {
                        e5.printStackTrace();
                    }
                }
                return false;
            } catch (Throwable th) {
                th = th;
                bufferedOutputStream = bufferedOutputStream2;
                try {
                    inputStream.close();
                } catch (IOException e6) {
                    e6.printStackTrace();
                }
                if (bufferedOutputStream == null) {
                    throw th;
                }
                try {
                    bufferedOutputStream.close();
                    throw th;
                } catch (IOException e7) {
                    e7.printStackTrace();
                    throw th;
                }
            }
        } catch (IOException e8) {
            e = e8;
        }
    }

    public static Bitmap renderScriptBlur(Context context, Bitmap bitmap, @FloatRange(from = 0.0d, fromInclusive = false, to = 25.0d) float f, boolean z) throws Throwable {
        RenderScript renderScriptCreate;
        if (!z) {
            bitmap = bitmap.copy(bitmap.getConfig(), true);
        }
        try {
            renderScriptCreate = RenderScript.create(context);
            try {
                renderScriptCreate.setMessageHandler(new RenderScript.RSMessageHandler());
                Allocation allocationCreateFromBitmap = Allocation.createFromBitmap(renderScriptCreate, bitmap, Allocation.MipmapControl.MIPMAP_NONE, 1);
                Allocation allocationCreateTyped = Allocation.createTyped(renderScriptCreate, allocationCreateFromBitmap.getType());
                ScriptIntrinsicBlur scriptIntrinsicBlurCreate = ScriptIntrinsicBlur.create(renderScriptCreate, Element.U8_4(renderScriptCreate));
                scriptIntrinsicBlurCreate.setInput(allocationCreateFromBitmap);
                scriptIntrinsicBlurCreate.setRadius(f);
                scriptIntrinsicBlurCreate.forEach(allocationCreateTyped);
                allocationCreateTyped.copyTo(bitmap);
                if (renderScriptCreate != null) {
                    renderScriptCreate.destroy();
                }
                return bitmap;
            } catch (Throwable th) {
                th = th;
                if (renderScriptCreate != null) {
                    renderScriptCreate.destroy();
                }
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            renderScriptCreate = null;
        }
    }

    public static Bitmap view2Bitmap(View view) {
        Bitmap bitmapCreateBitmap;
        if (view == null) {
            return null;
        }
        boolean zIsDrawingCacheEnabled = view.isDrawingCacheEnabled();
        boolean zWillNotCacheDrawing = view.willNotCacheDrawing();
        view.setDrawingCacheEnabled(true);
        view.setWillNotCacheDrawing(false);
        Bitmap drawingCache = view.getDrawingCache();
        if (drawingCache == null) {
            view.measure(View.MeasureSpec.makeMeasureSpec(0, 0), View.MeasureSpec.makeMeasureSpec(0, 0));
            view.layout(0, 0, view.getMeasuredWidth(), view.getMeasuredHeight());
            view.buildDrawingCache();
            Bitmap drawingCache2 = view.getDrawingCache();
            if (drawingCache2 != null) {
                bitmapCreateBitmap = Bitmap.createBitmap(drawingCache2);
            } else {
                bitmapCreateBitmap = Bitmap.createBitmap(view.getMeasuredWidth(), view.getMeasuredHeight(), Bitmap.Config.ARGB_8888);
                view.draw(new Canvas(bitmapCreateBitmap));
            }
        } else {
            bitmapCreateBitmap = Bitmap.createBitmap(drawingCache);
        }
        view.destroyDrawingCache();
        view.setWillNotCacheDrawing(zWillNotCacheDrawing);
        view.setDrawingCacheEnabled(zIsDrawingCacheEnabled);
        return bitmapCreateBitmap;
    }

    public static boolean isLayoutRtl(Context context) {
        Locale locale;
        if (Build.VERSION.SDK_INT < 17) {
            return false;
        }
        if (Build.VERSION.SDK_INT >= 24) {
            locale = context.getResources().getConfiguration().getLocales().get(0);
        } else {
            locale = context.getResources().getConfiguration().locale;
        }
        return TextUtils.getLayoutDirectionFromLocale(locale) == 1;
    }

    public static Activity context2Activity(View view) {
        for (Context context = view.getContext(); context instanceof ContextWrapper; context = ((ContextWrapper) context).getBaseContext()) {
            if (context instanceof Activity) {
                return (Activity) context;
            }
        }
        return null;
    }

    public static Drawable createDrawable(int i, float f) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(f);
        return gradientDrawable;
    }

    public static Drawable createDrawable(int i, float f, float f2, float f3, float f4) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadii(new float[]{f, f, f2, f2, f3, f3, f4, f4});
        return gradientDrawable;
    }
}
