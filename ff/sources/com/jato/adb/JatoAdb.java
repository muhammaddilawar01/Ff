package com.jato.adb;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;

/* JADX INFO: loaded from: classes84.dex */
public final class JatoAdb {

    public interface AssetCallback {
        void onError(String str);

        void onSuccess(String str, long j, String str2);
    }

    private JatoAdb() {
    }

    public static boolean isConnected(Context context) {
        return AdbSession.get(context).connected();
    }

    public static void applyAsset(Activity activity, String str, String str2) {
        final Context applicationContext = activity.getApplicationContext();
        applyAsset(applicationContext, str, str2, new AssetCallback() { // from class: com.jato.adb.JatoAdb.1
            @Override // com.jato.adb.JatoAdb.AssetCallback
            public void onSuccess(String str3, long j, String str4) {
                Toast.makeText(applicationContext, "Arquivo aplicado e conferido: " + str3, 1).show();
            }

            @Override // com.jato.adb.JatoAdb.AssetCallback
            public void onError(String str3) {
                Toast.makeText(applicationContext, str3, 1).show();
            }
        });
    }

    public static void applyAsset(Context context, final String str, final String str2, final AssetCallback assetCallback) {
        if (assetCallback == null) {
            throw new IllegalArgumentException("Callback ausente");
        }
        final Context applicationContext = context.getApplicationContext();
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.jato.adb.JatoAdb$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                AdbSession.get(applicationContext).applyAsset(str, str2, assetCallback);
            }
        });
    }

    public static void disconnect(Context context) {
        final Context applicationContext = context.getApplicationContext();
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.jato.adb.JatoAdb$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                JatoAdb.lambda$1(applicationContext);
            }
        });
    }

    static /* synthetic */ void lambda$1(Context context) {
        AdbSession.get(context).disconnect();
        context.stopService(new Intent(context, (Class<?>) PairingService.class));
    }

    public static boolean requireConnection(Activity activity) {
        if (isConnected(activity)) {
            new MenuGuard(activity);
            return true;
        }
        openProxy(activity);
        return false;
    }

    static void openMenu(Activity activity) {
        if (activity instanceof JatoPairingActivity) {
            ((JatoPairingActivity) activity).complete();
        } else {
            navigate(activity, ".MenuActivity");
        }
    }

    static void openProxy(Activity activity) {
        navigate(activity, ".MainActivity");
    }

    private static void navigate(Activity activity, String str) {
        if (activity.isFinishing() || activity.isDestroyed()) {
            return;
        }
        Intent className = new Intent().setClassName(activity, String.valueOf(activity.getPackageName()) + str);
        className.addFlags(603979776);
        activity.startActivity(className);
        activity.finish();
    }

    private static final class MenuGuard implements Application.ActivityLifecycleCallbacks, AdbSession.Listener {
        private boolean active;
        private final Activity activity;
        private final AdbSession session;

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityCreated(Activity activity, Bundle bundle) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStarted(Activity activity) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStopped(Activity activity) {
        }

        MenuGuard(Activity activity) {
            this.activity = activity;
            AdbSession adbSession = AdbSession.get(activity);
            this.session = adbSession;
            activity.getApplication().registerActivityLifecycleCallbacks(this);
            adbSession.addListener(this);
        }

        @Override // com.jato.adb.AdbSession.Listener
        public void changed(AdbSession adbSession) {
            if (!this.active || adbSession.connected()) {
                return;
            }
            JatoAdb.openProxy(this.activity);
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityResumed(Activity activity) {
            if (activity != this.activity) {
                return;
            }
            this.active = true;
            if (this.session.connected()) {
                this.session.verify();
            } else {
                JatoAdb.openProxy(this.activity);
            }
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPaused(Activity activity) {
            if (activity == this.activity) {
                this.active = false;
            }
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityDestroyed(Activity activity) {
            if (activity != this.activity) {
                return;
            }
            this.session.removeListener(this);
            this.activity.getApplication().unregisterActivityLifecycleCallbacks(this);
        }
    }
}
