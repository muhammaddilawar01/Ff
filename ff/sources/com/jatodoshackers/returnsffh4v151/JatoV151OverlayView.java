package com.jatodoshackers.returnsffh4v151;

import android.content.Context;
import android.graphics.Point;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.CompoundButton;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.Switch;
import android.widget.TextView;
import androidx.core.internal.view.SupportMenu;

/* JADX INFO: loaded from: classes88.dex */
public final class JatoV151OverlayView {
    private final Switch aimShot;
    private final Switch aimbot;
    private WindowManager.LayoutParams draggedParams;
    private View draggedWindow;
    private final TextView expiry;
    private final TextView footerUser;
    private final SeekBar fov;
    private final TextView fovLabel;
    private final Host host;
    private int initialX;
    private int initialY;
    private final View root;
    private final Switch showFov;
    private float startRawX;
    private float startRawY;
    private final TextView status;
    private final int touchSlop;
    private long touchedAt;
    private final TextView user;
    private final WindowManager windowManager;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private boolean syncing = false;
    private boolean fovDragging = false;
    private boolean menuDragging = false;
    private final Runnable timer = new Runnable() { // from class: com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.1
        @Override // java.lang.Runnable
        public void run() {
            JatoV151OverlayView.this.refresh();
            if (JatoV151OverlayView.this.root.isAttachedToWindow()) {
                JatoV151OverlayView.this.handler.postDelayed(this, 650L);
            }
        }
    };

    public interface Host {
        boolean canRemoveFiles();

        String currentKey();

        String currentStatus();

        int fovRadius();

        boolean isControlEnabled(String str);

        boolean isGameOpen();

        void onCloseRequested();

        void onFlyAction();

        void onFlyHeightChanged(int i);

        void onFlySpeedChanged(int i);

        void onFovChanged(int i);

        void onOpenGame();

        void onRemoveRequested();

        void onSwitch(String str, boolean z);

        void onV152Unavailable(String str);

        String remainingExpiry();

        boolean switchState(String str);
    }

    private interface IntConsumer {
        void accept(int i);
    }

    public JatoV151OverlayView(Context context, final Host host) {
        this.host = host;
        this.windowManager = (WindowManager) context.getSystemService("window");
        this.touchSlop = ViewConfiguration.get(context).getScaledTouchSlop();
        this.root = LayoutInflater.from(context).inflate(R.layout.jato_v151_overlay, (ViewGroup) null, false);
        this.user = (TextView) this.root.findViewById(R.id.jv_user);
        this.footerUser = (TextView) this.root.findViewById(R.id.jv_footer_user);
        this.expiry = (TextView) this.root.findViewById(R.id.jv_expiry);
        this.status = (TextView) this.root.findViewById(R.id.jv_status);
        this.fovLabel = (TextView) this.root.findViewById(R.id.jv_fov_label);
        this.fov = (SeekBar) this.root.findViewById(R.id.jv_fov);
        this.aimbot = (Switch) this.root.findViewById(R.id.jv_aimbot);
        this.aimShot = (Switch) this.root.findViewById(R.id.jv_aimshot);
        this.showFov = (Switch) this.root.findViewById(R.id.jv_fov_show);
        ((TextView) this.root.findViewById(R.id.jv_abi)).setText((Build.SUPPORTED_ABIS == null || Build.SUPPORTED_ABIS.length <= 0) ? Build.CPU_ABI : Build.SUPPORTED_ABIS[0]);
        ((TextView) this.root.findViewById(R.id.jv_model)).setText(String.valueOf(Build.MANUFACTURER) + " " + Build.MODEL);
        bind(R.id.jv_aimbot, "aimbot");
        bind(R.id.jv_aimshot, "aim_shot");
        bind(R.id.jv_fov_show, "show_fov");
        bind(R.id.jv_esp_line, "esp_line");
        bind(R.id.jv_esp_box, "esp_box");
        bind(R.id.jv_esp_hp, "esp_hp");
        bind(R.id.jv_fly, "fly");
        bindUnavailable(R.id.jv_wall_v2, "WallHack V2 (Pedras)");
        bindUnavailable(R.id.jv_wall_v3, "WallHack V3");
        bindUnavailable(R.id.jv_ghost, "GhostHack");
        bindUnavailable(R.id.jv_speedhack, "SpeedHack");
        bindUnavailable(R.id.jv_nofog, "Sem Neblina");
        bindUnavailable(R.id.jv_antitelamento, "Antitelamento");
        bind(R.id.jv_invisible, "invisible_icon");
        bindSlider(R.id.jv_fov, R.id.jv_fov_label, "Aim - FOV: ", 50, new IntConsumer() { // from class: com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.2
            @Override // com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.IntConsumer
            public void accept(int i) {
                host.onFovChanged(i);
            }
        });
        bindSlider(R.id.jv_height, R.id.jv_height_label, "Altura: ", 0, new IntConsumer() { // from class: com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.3
            @Override // com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.IntConsumer
            public void accept(int i) {
                host.onFlyHeightChanged(i);
            }
        });
        bindSlider(R.id.jv_speed, R.id.jv_speed_label, "Velocidade: ", 0, new IntConsumer() { // from class: com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.4
            @Override // com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.IntConsumer
            public void accept(int i) {
                host.onFlySpeedChanged(i);
            }
        });
        for (int i : new int[]{R.id.jv_height, R.id.jv_speed}) {
            SeekBar seekBar = (SeekBar) this.root.findViewById(i);
            seekBar.setProgress(0);
            seekBar.setOnTouchListener(new View.OnTouchListener() { // from class: com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.5
                @Override // android.view.View.OnTouchListener
                public boolean onTouch(View view, MotionEvent motionEvent) {
                    if (motionEvent.getActionMasked() == 0) {
                        host.onV152Unavailable("Fly Mod");
                        return true;
                    }
                    return true;
                }
            });
        }
        this.root.findViewById(R.id.jv_open_game).setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.6
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                host.onOpenGame();
            }
        });
        this.root.findViewById(R.id.jv_close).setOnClickListener(new View.OnClickListener() { // from class: com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                host.onCloseRequested();
            }
        });
        this.root.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.8
            @Override // android.view.View.OnAttachStateChangeListener
            public void onViewAttachedToWindow(View view) {
                JatoV151OverlayView.this.handler.removeCallbacks(JatoV151OverlayView.this.timer);
                JatoV151OverlayView.this.handler.post(JatoV151OverlayView.this.timer);
            }

            @Override // android.view.View.OnAttachStateChangeListener
            public void onViewDetachedFromWindow(View view) {
                JatoV151OverlayView.this.handler.removeCallbacks(JatoV151OverlayView.this.timer);
            }
        });
        refresh();
    }

    private void installDragHandles() {
        int[] iArr = {R.id.jv_creator, R.id.jv_user, R.id.jv_expiry, R.id.jv_abi, R.id.jv_model, R.id.jv_inject, R.id.jv_footer_user, R.id.jv_footer_caption};
        View.OnTouchListener onTouchListener = new View.OnTouchListener() { // from class: com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.9
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                int actionMasked = motionEvent.getActionMasked();
                if (actionMasked == 0) {
                    JatoV151OverlayView.this.touchedAt = SystemClock.uptimeMillis();
                    JatoV151OverlayView.this.startRawX = motionEvent.getRawX();
                    JatoV151OverlayView.this.startRawY = motionEvent.getRawY();
                    JatoV151OverlayView.this.menuDragging = false;
                    return true;
                }
                if (actionMasked == 2) {
                    float rawX = motionEvent.getRawX() - JatoV151OverlayView.this.startRawX;
                    float rawY = motionEvent.getRawY() - JatoV151OverlayView.this.startRawY;
                    if (!JatoV151OverlayView.this.menuDragging) {
                        if (Math.hypot(rawX, rawY) < JatoV151OverlayView.this.touchSlop) {
                            return true;
                        }
                        if (!JatoV151OverlayView.this.captureCurrentPosition()) {
                            return false;
                        }
                        JatoV151OverlayView.this.menuDragging = true;
                    }
                    JatoV151OverlayView.this.movePanel(Math.round(rawX + JatoV151OverlayView.this.initialX), Math.round(rawY + JatoV151OverlayView.this.initialY));
                    return true;
                }
                if (actionMasked != 1 && actionMasked != 3) {
                    return true;
                }
                JatoV151OverlayView.this.menuDragging = false;
                return true;
            }
        };
        for (int i : iArr) {
            View viewFindViewById = this.root.findViewById(i);
            if (viewFindViewById != null) {
                viewFindViewById.setOnTouchListener(onTouchListener);
            }
        }
        this.root.setOnTouchListener(onTouchListener);
        View viewFindViewById2 = this.root.findViewById(R.id.jv_footer);
        if (viewFindViewById2 != null) {
            viewFindViewById2.setOnTouchListener(onTouchListener);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean captureCurrentPosition() {
        View view;
        if (this.windowManager == null) {
            return false;
        }
        View view2 = this.root;
        while (true) {
            view = view2;
            if (!(view.getParent() instanceof View) || (view.getLayoutParams() instanceof WindowManager.LayoutParams)) {
                break;
            }
            view2 = (View) view.getParent();
        }
        if (!(view.getLayoutParams() instanceof WindowManager.LayoutParams)) {
            return false;
        }
        this.draggedWindow = view;
        this.draggedParams = (WindowManager.LayoutParams) view.getLayoutParams();
        view.getLocationOnScreen(new int[2]);
        this.initialX = this.draggedParams.x;
        this.initialY = this.draggedParams.y;
        this.draggedParams.gravity = 51;
        this.draggedParams.x = this.initialX;
        this.draggedParams.y = this.initialY;
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void movePanel(int i, int i2) {
        if (this.draggedWindow != null && this.draggedParams != null) {
            Point point = new Point();
            this.windowManager.getDefaultDisplay().getSize(point);
            int iMax = Math.max(1, this.draggedWindow.getWidth());
            int iMax2 = Math.max(1, this.draggedWindow.getHeight());
            this.draggedParams.x = Math.max(0, Math.min(i, Math.max(0, point.x - iMax)));
            this.draggedParams.y = Math.max(0, Math.min(i2, Math.max(0, point.y - iMax2)));
            try {
                this.windowManager.updateViewLayout(this.draggedWindow, this.draggedParams);
            } catch (IllegalArgumentException e) {
            } catch (SecurityException e2) {
            }
        }
    }

    public View getView() {
        return this.root;
    }

    public void resizeScroll(int i) {
        ScrollView scrollView = (ScrollView) this.root.findViewById(R.id.jv_scroll);
        ViewGroup.LayoutParams layoutParams = scrollView.getLayoutParams();
        layoutParams.height = Math.max(100, i);
        scrollView.setLayoutParams(layoutParams);
    }

    private void bind(int i, final String str) {
        final Switch r0 = (Switch) this.root.findViewById(i);
        r0.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.10
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (!JatoV151OverlayView.this.syncing) {
                    if ("aim_shot".equals(str) && z && !JatoV151OverlayView.this.aimbot.isChecked()) {
                        JatoV151OverlayView.this.syncing = true;
                        r0.setChecked(false);
                        JatoV151OverlayView.this.syncing = false;
                    } else if (!"fly".equals(str)) {
                        JatoV151OverlayView.this.host.onSwitch(str, z);
                    } else if (z) {
                        JatoV151OverlayView.this.syncing = true;
                        r0.setChecked(false);
                        JatoV151OverlayView.this.syncing = false;
                        JatoV151OverlayView.this.host.onV152Unavailable("Fly Mod");
                    }
                }
            }
        });
    }

    private void bindUnavailable(int i, final String str) {
        Switch r0 = (Switch) this.root.findViewById(i);
        r0.setChecked(false);
        r0.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.11
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                if (z) {
                    compoundButton.setChecked(false);
                    JatoV151OverlayView.this.host.onV152Unavailable(str);
                }
            }
        });
    }

    private void bindSlider(final int i, int i2, final String str, final int i3, final IntConsumer intConsumer) {
        SeekBar seekBar = (SeekBar) this.root.findViewById(i);
        final TextView textView = (TextView) this.root.findViewById(i2);
        textView.setText(String.valueOf(str) + (seekBar.getProgress() + i3));
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.jatodoshackers.returnsffh4v151.JatoV151OverlayView.12
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar2, int i4, boolean z) {
                textView.setText(String.valueOf(str) + (i3 + i4));
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar2) {
                if (i == R.id.jv_fov) {
                    JatoV151OverlayView.this.fovDragging = true;
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar2) {
                if (i != R.id.jv_fov) {
                    seekBar2.setProgress(0);
                    JatoV151OverlayView.this.host.onV152Unavailable("Fly Mod");
                } else {
                    intConsumer.accept(seekBar2.getProgress() + i3);
                    JatoV151OverlayView.this.fovDragging = false;
                }
            }
        });
    }

    public void refresh() {
        try {
            String strCurrentKey = this.host.currentKey();
            String strTrim = (strCurrentKey == null || strCurrentKey.trim().isEmpty()) ? "—" : strCurrentKey.trim();
            this.user.setText("Usuário: " + strTrim);
            this.footerUser.setText("USUÁRIO: " + strTrim);
            String strRemainingExpiry = this.host.remainingExpiry();
            TextView textView = this.expiry;
            StringBuilder sb = new StringBuilder("Vencimento: ");
            if (strRemainingExpiry == null) {
                strRemainingExpiry = "—";
            }
            textView.setText(sb.append(strRemainingExpiry).toString());
            String strCurrentStatus = this.host.currentStatus();
            if ("ONLINE".equalsIgnoreCase(strCurrentStatus)) {
                this.status.setText("ONLINE");
                this.status.setTextColor(-16711936);
            } else if ("MODULE_WAITING".equals(strCurrentStatus)) {
                this.status.setText("AGUARDANDO MÓDULO");
                this.status.setTextColor(SupportMenu.CATEGORY_MASK);
            } else {
                this.status.setText("AGUARDANDO JOGO");
                this.status.setTextColor(SupportMenu.CATEGORY_MASK);
            }
            this.root.findViewById(R.id.jv_open_game).setVisibility(this.host.isGameOpen() ? 8 : 0);
            this.syncing = true;
            syncSwitch(R.id.jv_aimbot, "aimbot");
            syncSwitch(R.id.jv_aimshot, "aim_shot");
            syncSwitch(R.id.jv_fov_show, "show_fov");
            syncSwitch(R.id.jv_esp_line, "esp_line");
            syncSwitch(R.id.jv_esp_box, "esp_box");
            syncSwitch(R.id.jv_esp_hp, "esp_hp");
            if (((Switch) this.root.findViewById(R.id.jv_fly)).isChecked()) {
                ((Switch) this.root.findViewById(R.id.jv_fly)).setChecked(false);
            }
            syncSwitch(R.id.jv_invisible, "invisible_icon");
            this.aimShot.setEnabled(this.host.switchState("aimbot") && this.host.isControlEnabled("aim_shot"));
            if (!this.fovDragging) {
                this.fov.setProgress(Math.max(0, Math.min(310, this.host.fovRadius() - 50)));
            }
        } catch (Throwable th) {
            Log.w("FFH4X/V151_UI", "Atualização visual", th);
        } finally {
            this.syncing = false;
        }
    }

    private void syncSwitch(int i, String str) {
        Switch r0 = (Switch) this.root.findViewById(i);
        boolean zSwitchState = this.host.switchState(str);
        if (r0.isChecked() != zSwitchState) {
            r0.setChecked(zSwitchState);
        }
        if (!"aim_shot".equals(str)) {
            r0.setEnabled(this.host.isControlEnabled(str));
        }
    }
}
