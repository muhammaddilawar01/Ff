package com.jato.adb;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.RemoteInput;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import androidx.constraintlayout.core.widgets.analyzer.BasicMeasure;
import androidx.core.app.NotificationCompat;

/* JADX INFO: loaded from: classes84.dex */
public final class PairingService extends Service implements AdbSession.Listener {
    private static final String CHANNEL = "jato_adb_pairing_v3";
    private static final String CODE = "pairing_code";
    private static final int NOTIFICATION = 6102;
    private static final String REPLY = "com.jato.adb.PAIR_CODE";
    private static final String STOP = "com.jato.adb.STOP_SESSION";
    static boolean running;
    private boolean foregroundReady;
    private NotificationManager notifications;
    private AdbSession session;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Runnable timeout = new Runnable() { // from class: com.jato.adb.PairingService.1
        @Override // java.lang.Runnable
        public void run() {
            if (PairingService.this.session.connected() || PairingService.this.session.busy()) {
                if (PairingService.this.session.connected()) {
                    return;
                }
                PairingService.this.main.postDelayed(this, 30000L);
            } else {
                PairingService.this.session.disconnect();
                PairingService.this.stopSelf();
            }
        }
    };

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    static boolean start(Context context) {
        try {
            context.startForegroundService(new Intent(context, (Class<?>) PairingService.class));
            return true;
        } catch (RuntimeException unused) {
            AdbSession.get(context).serviceUnavailable();
            return false;
        }
    }

    static boolean notificationsAllowed(Context context) {
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        if ((Build.VERSION.SDK_INT >= 33 && context.checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0) || notificationManager == null || !notificationManager.areNotificationsEnabled()) {
            return false;
        }
        NotificationChannel notificationChannel = notificationManager.getNotificationChannel(CHANNEL);
        return notificationChannel == null || notificationChannel.getImportance() != 0;
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        this.session = AdbSession.get(this);
        this.notifications = (NotificationManager) getSystemService("notification");
        NotificationChannel notificationChannel = new NotificationChannel(CHANNEL, "Pareamento e conexão", 4);
        notificationChannel.setDescription("Digite o código do Android sem fechar a janela de pareamento.");
        notificationChannel.setSound(null, null);
        notificationChannel.enableVibration(false);
        this.notifications.createNotificationChannel(notificationChannel);
        try {
            Notification notification = notification();
            if (Build.VERSION.SDK_INT >= 34) {
                startForeground(NOTIFICATION, notification, BasicMeasure.EXACTLY);
            } else {
                startForeground(NOTIFICATION, notification);
            }
            this.foregroundReady = true;
            running = true;
            this.session.addListener(this);
        } catch (RuntimeException unused) {
            this.session.serviceUnavailable();
            stopSelf();
        }
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        if (!this.foregroundReady) {
            stopSelf();
            return 2;
        }
        if (intent != null && STOP.equals(intent.getAction())) {
            this.session.disconnect();
            stopSelf();
            return 2;
        }
        if (intent != null && REPLY.equals(intent.getAction())) {
            Bundle resultsFromIntent = RemoteInput.getResultsFromIntent(intent);
            CharSequence charSequence = resultsFromIntent == null ? null : resultsFromIntent.getCharSequence(CODE);
            this.session.submit(charSequence == null ? null : charSequence.toString());
            intent.setClipData(null);
            if (resultsFromIntent != null) {
                resultsFromIntent.clear();
            }
        }
        scheduleTimeout();
        return 2;
    }

    private Notification notification() {
        Intent intentNotificationIntent = JatoBlocks.notificationIntent(this);
        intentNotificationIntent.addFlags(603979776);
        PendingIntent activity = PendingIntent.getActivity(this, 6100, intentNotificationIntent, 201326592);
        PendingIntent service = PendingIntent.getService(this, 6101, new Intent(this, (Class<?>) PairingService.class).setAction(STOP), 201326592);
        String strDetail = this.session.detail();
        if (this.session.acceptsCode() && this.session.state() != AdbSession.State.ERROR) {
            strDetail = "Abra o código no Android e toque em DIGITAR CÓDIGO abaixo.";
        }
        Notification.Builder category = new Notification.Builder(this, CHANNEL).setSmallIcon(android.R.drawable.ic_lock_lock).setContentTitle("JATOADB" + this.session.title()).setContentText(strDetail).setStyle(new Notification.BigTextStyle().bigText(strDetail)).setColor(Color.rgb(234, 42, 63)).setContentIntent(activity).setOnlyAlertOnce(true).setOngoing(true).setShowWhen(false).setVisibility(0).setCategory(NotificationCompat.CATEGORY_SERVICE);
        if (Build.VERSION.SDK_INT >= 31) {
            category.setForegroundServiceBehavior(1);
        }
        if (this.session.acceptsCode()) {
            category.addAction(new Notification.Action.Builder(android.R.drawable.ic_menu_edit, "DIGITAR CÓDIGO", PendingIntent.getForegroundService(this, NOTIFICATION, new Intent(this, (Class<?>) PairingService.class).setAction(REPLY), (Build.VERSION.SDK_INT >= 31 ? 33554432 : 0) | 134217728)).addRemoteInput(new RemoteInput.Builder(CODE).setLabel("Código de 6 dígitos").setAllowFreeFormInput(true).build()).setAllowGeneratedReplies(false).setSemanticAction(1).build());
        }
        category.addAction(new Notification.Action.Builder(android.R.drawable.ic_menu_close_clear_cancel, this.session.connected() ? "DESCONECTAR" : "CANCELAR", service).build());
        return category.build();
    }

    @Override // com.jato.adb.AdbSession.Listener
    public void changed(AdbSession adbSession) {
        if (this.foregroundReady) {
            try {
                this.notifications.notify(NOTIFICATION, notification());
            } catch (RuntimeException unused) {
                adbSession.serviceUnavailable();
            }
            scheduleTimeout();
        }
    }

    private void scheduleTimeout() {
        this.main.removeCallbacks(this.timeout);
        if (this.session.connected()) {
            return;
        }
        this.main.postDelayed(this.timeout, 180000L);
    }

    @Override // android.app.Service
    public void onDestroy() {
        running = false;
        this.foregroundReady = false;
        this.main.removeCallbacksAndMessages(null);
        AdbSession adbSession = this.session;
        if (adbSession != null) {
            adbSession.removeListener(this);
            this.session.disconnect();
        }
        stopForeground(1);
        super.onDestroy();
    }
}
