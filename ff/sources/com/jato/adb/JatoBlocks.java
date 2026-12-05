package com.jato.adb;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;
import androidx.core.view.accessibility.AccessibilityEventCompat;

/* JADX INFO: loaded from: classes84.dex */
public final class JatoBlocks {
    static final String TARGET = "com.jato.adb.MENU_TARGET";
    private static String menuTarget;

    private JatoBlocks() {
    }

    static void rememberTarget(String str) {
        menuTarget = str;
    }

    public static void openPairing(Context context) {
        final Context applicationContext = context.getApplicationContext();
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.jato.adb.JatoBlocks$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                JatoBlocks.lambda$0(applicationContext);
            }
        });
    }

    static /* synthetic */ void lambda$0(Context context) {
        if (JatoAdb.isConnected(context)) {
            message(context, "ADB já conectado.");
        } else {
            menuTarget = null;
            start(context, new Intent(context, (Class<?>) JatoPairingActivity.class));
        }
    }

    public static void entry(Activity activity, String str) {
        Intent intentPutExtra;
        try {
            String strResolveTarget = resolveTarget(activity, str);
            if (strResolveTarget.equals(activity.getClass().getName())) {
                throw new IllegalArgumentException("Escolha uma tela diferente da tela inicial.");
            }
            menuTarget = strResolveTarget;
            if (JatoAdb.isConnected(activity)) {
                intentPutExtra = new Intent().setClassName(activity, strResolveTarget);
            } else {
                intentPutExtra = new Intent(activity, (Class<?>) JatoPairingActivity.class).putExtra(TARGET, strResolveTarget);
            }
            intentPutExtra.addFlags(AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL);
            activity.startActivity(intentPutExtra);
            activity.finish();
        } catch (Exception e) {
            message(activity, "Não foi possível abrir a tela: " + e.getMessage());
        }
    }

    public static void applyAsset(Context context, final String str, final String str2, final String str3) {
        final Context applicationContext = context.getApplicationContext();
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.jato.adb.JatoBlocks$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                JatoBlocks.lambda$1(str2, str3, applicationContext, str);
            }
        });
    }

    static /* synthetic */ void lambda$1(String str, String str2, final Context context, String str3) {
        try {
            JatoAdb.applyAsset(context, str3, AssetTarget.join(str, str2), new JatoAdb.AssetCallback() { // from class: com.jato.adb.JatoBlocks.1
                @Override // com.jato.adb.JatoAdb.AssetCallback
                public void onSuccess(String str4, long j, String str5) {
                    JatoBlocks.message(context, "Arquivo aplicado e conferido (" + j + " bytes): " + str4);
                }

                @Override // com.jato.adb.JatoAdb.AssetCallback
                public void onError(String str4) {
                    JatoBlocks.message(context, str4);
                }
            });
        } catch (IllegalArgumentException e) {
            message(context, e.getMessage());
        }
    }

    public static String appFolder(Context context) {
        return "/storage/emulated/0/Android/data/" + context.getPackageName();
    }

    static Intent notificationIntent(Context context) {
        if (!JatoAdb.isConnected(context)) {
            Intent intent = new Intent(context, (Class<?>) JatoPairingActivity.class);
            String str = menuTarget;
            if (str != null) {
                intent.putExtra(TARGET, str);
            }
            return intent;
        }
        if (menuTarget != null) {
            return new Intent().setClassName(context, menuTarget);
        }
        Intent launchIntentForPackage = context.getPackageManager().getLaunchIntentForPackage(context.getPackageName());
        return launchIntentForPackage == null ? new Intent(context, (Class<?>) JatoPairingActivity.class) : launchIntentForPackage;
    }

    static String resolveTarget(Context context, String str) throws PackageManager.NameNotFoundException {
        String strTrim = str == null ? "" : str.trim();
        if (strTrim.endsWith(".java")) {
            strTrim = strTrim.substring(0, strTrim.length() - 5);
        }
        if (strTrim.startsWith(".")) {
            strTrim = String.valueOf(context.getPackageName()) + strTrim;
        } else if (strTrim.indexOf(46) < 0) {
            strTrim = String.valueOf(context.getPackageName()) + "." + strTrim;
        }
        if (!strTrim.startsWith(String.valueOf(context.getPackageName()) + ".") || strTrim.equals(JatoPairingActivity.class.getName())) {
            throw new IllegalArgumentException("Informe o nome de uma Activity deste projeto, por exemplo MenuActivity.");
        }
        context.getPackageManager().getActivityInfo(new ComponentName(context, strTrim), 0);
        return strTrim;
    }

    private static void start(Context context, Intent intent) {
        intent.addFlags(335544320);
        try {
            context.startActivity(intent);
        } catch (RuntimeException e) {
            message(context, "Confira a configuração do Manifest: " + e.getMessage());
        }
    }

    static void message(Context context, String str) {
        Toast.makeText(context, str, 1).show();
    }
}
