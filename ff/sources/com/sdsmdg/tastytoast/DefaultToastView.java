package com.sdsmdg.tastytoast;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.view.View;
import android.view.animation.LinearInterpolator;

/* JADX INFO: loaded from: classes81.dex */
public class DefaultToastView extends View {
    float mAnimatedValue;
    private float mPadding;
    private Paint mPaint;
    private float mSpikeLength;
    private Paint mSpikePaint;
    private float mWidth;
    ValueAnimator valueAnimator;

    public DefaultToastView(Context context) {
        super(context);
        this.mAnimatedValue = 0.0f;
        this.mWidth = 0.0f;
        this.mPadding = 0.0f;
    }

    public DefaultToastView(Context context, AttributeSet attrs) {
        super(context, attrs);
        this.mAnimatedValue = 0.0f;
        this.mWidth = 0.0f;
        this.mPadding = 0.0f;
    }

    public DefaultToastView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        this.mAnimatedValue = 0.0f;
        this.mWidth = 0.0f;
        this.mPadding = 0.0f;
    }

    @Override // android.view.View
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        super.onMeasure(widthMeasureSpec, heightMeasureSpec);
        initPaint();
        this.mWidth = getMeasuredWidth();
        this.mPadding = dip2px(5.0f);
    }

    private void initPaint() {
        this.mPaint = new Paint();
        this.mPaint.setAntiAlias(true);
        this.mPaint.setStyle(Paint.Style.STROKE);
        this.mPaint.setColor(Color.parseColor("#222222"));
        this.mPaint.setStrokeWidth(dip2px(2.0f));
        this.mSpikePaint = new Paint();
        this.mSpikePaint.setAntiAlias(true);
        this.mSpikePaint.setStyle(Paint.Style.STROKE);
        this.mSpikePaint.setColor(Color.parseColor("#222222"));
        this.mSpikePaint.setStrokeWidth(dip2px(4.0f));
        this.mSpikeLength = dip2px(4.0f);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        canvas.save();
        canvas.drawCircle(this.mWidth / 2.0f, this.mWidth / 2.0f, this.mWidth / 4.0f, this.mPaint);
        for (int i = 0; i < 360; i += 40) {
            int angle = (int) ((this.mAnimatedValue * 40.0f) + i);
            float initialX = (float) (((double) (this.mWidth / 4.0f)) * Math.cos((((double) angle) * 3.141592653589793d) / 180.0d));
            float initialY = (float) (((double) (this.mWidth / 4.0f)) * Math.sin((((double) angle) * 3.141592653589793d) / 180.0d));
            float finalX = (float) (((double) ((this.mWidth / 4.0f) + this.mSpikeLength)) * Math.cos((((double) angle) * 3.141592653589793d) / 180.0d));
            float finalY = (float) (((double) ((this.mWidth / 4.0f) + this.mSpikeLength)) * Math.sin((((double) angle) * 3.141592653589793d) / 180.0d));
            canvas.drawLine((this.mWidth / 2.0f) - initialX, (this.mWidth / 2.0f) - initialY, (this.mWidth / 2.0f) - finalX, (this.mWidth / 2.0f) - finalY, this.mSpikePaint);
        }
        canvas.restore();
    }

    public void startAnim() {
        stopAnim();
        startViewAnim(0.0f, 1.0f, 2000L);
    }

    public void stopAnim() {
        if (this.valueAnimator != null) {
            clearAnimation();
            this.valueAnimator.end();
            postInvalidate();
        }
    }

    private ValueAnimator startViewAnim(float startF, float endF, long time) {
        this.valueAnimator = ValueAnimator.ofFloat(startF, endF);
        this.valueAnimator.setDuration(time);
        this.valueAnimator.setInterpolator(new LinearInterpolator());
        this.valueAnimator.setRepeatCount(-1);
        this.valueAnimator.setRepeatMode(1);
        this.valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.sdsmdg.tastytoast.DefaultToastView.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                DefaultToastView.this.mAnimatedValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                DefaultToastView.this.postInvalidate();
            }
        });
        if (!this.valueAnimator.isRunning()) {
            this.valueAnimator.start();
        }
        return this.valueAnimator;
    }

    public int dip2px(float dpValue) {
        float scale = getContext().getResources().getDisplayMetrics().density;
        return (int) (dpValue * scale);
    }
}
