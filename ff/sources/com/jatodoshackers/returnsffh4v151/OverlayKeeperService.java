package com.jatodoshackers.returnsffh4v151;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Intent;
import android.os.Build;
import android.os.IBinder;
import android.util.Log;
import androidx.core.app.NotificationCompat;

/* JADX INFO: loaded from: classes88.dex */
public final class OverlayKeeperService extends Service {
    private static final String CHANNEL_ID = "ffh4x_overlay_v15";
    private static final int NOTIFICATION_ID = 1515;
    private static volatile boolean running;

    public static boolean isRunning() {
        return running;
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        running = true;
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        Notification.Builder builder;
        try {
            NotificationManager notificationManager = (NotificationManager) getSystemService("notification");
            if (notificationManager != null && Build.VERSION.SDK_INT >= 26) {
                NotificationChannel notificationChannel = new NotificationChannel(CHANNEL_ID, "FFH4X • Menu flutuante", 2);
                notificationChannel.setDescription("Menu flutuante mantido ativo enquanto o aplicativo está em segundo plano");
                notificationManager.createNotificationChannel(notificationChannel);
            }
            Intent intent2 = new Intent(this, (Class<?>) JatoAdbActivity.class);
            intent2.addFlags(805306368);
            PendingIntent activity = PendingIntent.getActivity(this, 0, intent2, Build.VERSION.SDK_INT >= 23 ? 201326592 : 134217728);
            if (Build.VERSION.SDK_INT >= 26) {
                builder = new Notification.Builder(this, CHANNEL_ID);
            } else {
                builder = new Notification.Builder(this);
            }
            startForeground(NOTIFICATION_ID, builder.setSmallIcon(android.R.drawable.ic_dialog_info).setContentTitle("FFH4X PRO • Menu ativo").setContentText("O menu flutuante continua ativo em segundo plano").setContentIntent(activity).setOngoing(true).setCategory(NotificationCompat.CATEGORY_SERVICE).build());
            running = true;
            return 1;
        } catch (Throwable th) {
            Log.e("FFH4X/OverlayService", "Não foi possível manter o serviço", th);
            running = false;
            stopSelf();
            return 2;
        }
    }

    @Override // android.app.Service
    public void onTaskRemoved(Intent intent) {
        Log.i("FFH4X/OverlayService", "Activity removida dos recentes; mantendo o overlay ativo");
        super.onTaskRemoved(intent);
    }

    @Override // android.app.Service
    public void onDestroy() {
        running = false;
        super.onDestroy();
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }
}
