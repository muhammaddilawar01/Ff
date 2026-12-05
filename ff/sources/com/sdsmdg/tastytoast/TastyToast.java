package com.sdsmdg.tastytoast;

import android.content.Context;
import android.graphics.Color;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import android.widget.Toast;
import com.facebook.rebound.SimpleSpringListener;
import com.facebook.rebound.Spring;
import com.facebook.rebound.SpringConfig;
import com.facebook.rebound.SpringSystem;

/* JADX INFO: loaded from: classes81.dex */
public class TastyToast {
    public static final int CONFUSING = 6;
    public static final int DEFAULT = 5;
    public static final int ERROR = 3;
    public static final int INFO = 4;
    public static final int LENGTH_LONG = 1;
    public static final int LENGTH_SHORT = 0;
    public static final int SUCCESS = 1;
    public static final int WARNING = 2;
    static ConfusingToastView confusingToastView;
    static DefaultToastView defaultToastView;
    static ErrorToastView errorToastView;
    static InfoToastView infoToastView;
    static SuccessToastView successToastView;
    static WarningToastView warningToastView;

    public static Toast makeText(Context context, String msg, int length, int type) {
        Toast toast = new Toast(context);
        switch (type) {
            case 1:
                View layout = LayoutInflater.from(context).inflate(R.layout.success_toast_layout, (ViewGroup) null, false);
                TextView text = (TextView) layout.findViewById(R.id.toastMessage);
                text.setText(msg);
                successToastView = (SuccessToastView) layout.findViewById(R.id.successView);
                successToastView.startAnim();
                text.setBackgroundResource(R.drawable.success_toast);
                text.setTextColor(Color.parseColor("#FFFFFF"));
                toast.setView(layout);
                break;
            case 2:
                View layout2 = LayoutInflater.from(context).inflate(R.layout.warning_toast_layout, (ViewGroup) null, false);
                TextView text2 = (TextView) layout2.findViewById(R.id.toastMessage);
                text2.setText(msg);
                warningToastView = (WarningToastView) layout2.findViewById(R.id.warningView);
                SpringSystem springSystem = SpringSystem.create();
                final Spring spring = springSystem.createSpring();
                spring.setCurrentValue(1.8d);
                SpringConfig config = new SpringConfig(40.0d, 5.0d);
                spring.setSpringConfig(config);
                spring.addListener(new SimpleSpringListener() { // from class: com.sdsmdg.tastytoast.TastyToast.1
                    public void onSpringUpdate(Spring spring2) {
                        float value = (float) spring2.getCurrentValue();
                        float scale = 0.9f - (0.5f * value);
                        TastyToast.warningToastView.setScaleX(scale);
                        TastyToast.warningToastView.setScaleY(scale);
                    }
                });
                Thread t = new Thread(new Runnable() { // from class: com.sdsmdg.tastytoast.TastyToast.2
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            Thread.sleep(500L);
                        } catch (InterruptedException e) {
                        }
                        spring.setEndValue(0.4000000059604645d);
                    }
                });
                t.start();
                text2.setBackgroundResource(R.drawable.warning_toast);
                text2.setTextColor(Color.parseColor("#FFFFFF"));
                toast.setView(layout2);
                break;
            case 3:
                View layout3 = LayoutInflater.from(context).inflate(R.layout.error_toast_layout, (ViewGroup) null, false);
                TextView text3 = (TextView) layout3.findViewById(R.id.toastMessage);
                text3.setText(msg);
                errorToastView = (ErrorToastView) layout3.findViewById(R.id.errorView);
                errorToastView.startAnim();
                text3.setBackgroundResource(R.drawable.error_toast);
                text3.setTextColor(Color.parseColor("#FFFFFF"));
                toast.setView(layout3);
                break;
            case 4:
                View layout4 = LayoutInflater.from(context).inflate(R.layout.info_toast_layout, (ViewGroup) null, false);
                TextView text4 = (TextView) layout4.findViewById(R.id.toastMessage);
                text4.setText(msg);
                infoToastView = (InfoToastView) layout4.findViewById(R.id.infoView);
                infoToastView.startAnim();
                text4.setBackgroundResource(R.drawable.info_toast);
                text4.setTextColor(Color.parseColor("#FFFFFF"));
                toast.setView(layout4);
                break;
            case 5:
                View layout5 = LayoutInflater.from(context).inflate(R.layout.default_toast_layout, (ViewGroup) null, false);
                TextView text5 = (TextView) layout5.findViewById(R.id.toastMessage);
                text5.setText(msg);
                defaultToastView = (DefaultToastView) layout5.findViewById(R.id.defaultView);
                defaultToastView.startAnim();
                text5.setBackgroundResource(R.drawable.default_toast);
                text5.setTextColor(Color.parseColor("#FFFFFF"));
                toast.setView(layout5);
                break;
            case 6:
                View layout6 = LayoutInflater.from(context).inflate(R.layout.confusing_toast_layout, (ViewGroup) null, false);
                TextView text6 = (TextView) layout6.findViewById(R.id.toastMessage);
                text6.setText(msg);
                confusingToastView = (ConfusingToastView) layout6.findViewById(R.id.confusingView);
                confusingToastView.startAnim();
                text6.setBackgroundResource(R.drawable.confusing_toast);
                text6.setTextColor(Color.parseColor("#FFFFFF"));
                toast.setView(layout6);
                break;
        }
        toast.setDuration(length);
        toast.show();
        return toast;
    }
}
