package com.jato.adb;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import androidx.core.view.accessibility.AccessibilityEventCompat;

/* JADX INFO: loaded from: classes84.dex */
public final class JatoPairingActivity extends Activity {
    private boolean completed;

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) throws Throwable {
        setTheme(android.R.style.Theme.Material.NoActionBar);
        super.onCreate(bundle);
        JatoBlocks.rememberTarget(getIntent().getStringExtra("com.jato.adb.MENU_TARGET"));
        JatoAdbScreen.open(this);
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        JatoAdbScreen.onRequestPermissionsResult(this, i);
    }

    @Override // android.app.Activity
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        JatoBlocks.rememberTarget(intent.getStringExtra("com.jato.adb.MENU_TARGET"));
        if (JatoAdb.isConnected(this)) {
            complete();
        }
    }

    void complete() {
        if (this.completed || isFinishing() || isDestroyed()) {
            return;
        }
        this.completed = true;
        String stringExtra = getIntent().getStringExtra("com.jato.adb.MENU_TARGET");
        if (stringExtra != null) {
            try {
                startActivity(new Intent().setClassName(this, JatoBlocks.resolveTarget(this, stringExtra)).addFlags(AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL));
            } catch (Exception e) {
                this.completed = false;
                JatoBlocks.message(this, "Conectado, mas a tela não abriu: " + e.getMessage());
                return;
            }
        }
        finish();
    }
}
