package com.sdsmdg.tastytoast;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.View;
import android.view.animation.LinearInterpolator;

/* JADX INFO: loaded from: classes81.dex */
public class SuccessToastView extends View {
    private float endAngle;
    private boolean isSmileLeft;
    private boolean isSmileRight;
    float mAnimatedValue;
    private float mEyeWidth;
    private float mPadding;
    private Paint mPaint;
    private float mWidth;
    RectF rectF;
    ValueAnimator valueAnimator;

    public SuccessToastView(Context context) {
        super(context);
        this.rectF = new RectF();
        this.mAnimatedValue = 0.0f;
        this.mWidth = 0.0f;
        this.mEyeWidth = 0.0f;
        this.mPadding = 0.0f;
        this.endAngle = 0.0f;
        this.isSmileLeft = false;
        this.isSmileRight = false;
    }

    public SuccessToastView(Context context, AttributeSet attrs) {
        super(context, attrs);
        this.rectF = new RectF();
        this.mAnimatedValue = 0.0f;
        this.mWidth = 0.0f;
        this.mEyeWidth = 0.0f;
        this.mPadding = 0.0f;
        this.endAngle = 0.0f;
        this.isSmileLeft = false;
        this.isSmileRight = false;
    }

    public SuccessToastView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        this.rectF = new RectF();
        this.mAnimatedValue = 0.0f;
        this.mWidth = 0.0f;
        this.mEyeWidth = 0.0f;
        this.mPadding = 0.0f;
        this.endAngle = 0.0f;
        this.isSmileLeft = false;
        this.isSmileRight = false;
    }

    @Override // android.view.View
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        super.onMeasure(widthMeasureSpec, heightMeasureSpec);
        initPaint();
        initRect();
        this.mWidth = getMeasuredWidth();
        this.mPadding = dip2px(10.0f);
        this.mEyeWidth = dip2px(3.0f);
    }

    private void initPaint() {
        this.mPaint = new Paint();
        this.mPaint.setAntiAlias(true);
        this.mPaint.setStyle(Paint.Style.STROKE);
        this.mPaint.setColor(Color.parseColor("#5cb85c"));
        this.mPaint.setStrokeWidth(dip2px(2.0f));
    }

    private void initRect() {
        this.rectF = new RectF(this.mPadding, this.mPadding, this.mWidth - this.mPadding, this.mWidth - this.mPadding);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        this.mPaint.setStyle(Paint.Style.STROKE);
        canvas.drawArc(this.rectF, 180.0f, this.endAngle, false, this.mPaint);
        this.mPaint.setStyle(Paint.Style.FILL);
        if (this.isSmileLeft) {
            canvas.drawCircle(this.mPadding + this.mEyeWidth + (this.mEyeWidth / 2.0f), this.mWidth / 3.0f, this.mEyeWidth, this.mPaint);
        }
        if (this.isSmileRight) {
            canvas.drawCircle(((this.mWidth - this.mPadding) - this.mEyeWidth) - (this.mEyeWidth / 2.0f), this.mWidth / 3.0f, this.mEyeWidth, this.mPaint);
        }
    }

    public int dip2px(float dpValue) {
        float scale = getContext().getResources().getDisplayMetrics().density;
        return (int) ((dpValue * scale) + 0.5f);
    }

    public void startAnim() {
        stopAnim();
        startViewAnim(0.0f, 1.0f, 2000L);
    }

    public void stopAnim() {
        if (this.valueAnimator != null) {
            clearAnimation();
            this.isSmileLeft = false;
            this.isSmileRight = false;
            this.mAnimatedValue = 0.0f;
            this.valueAnimator.end();
        }
    }

    private ValueAnimator startViewAnim(float startF, float endF, long time) {
        this.valueAnimator = ValueAnimator.ofFloat(startF, endF);
        this.valueAnimator.setDuration(time);
        this.valueAnimator.setInterpolator(new LinearInterpolator());
        this.valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.sdsmdg.tastytoast.SuccessToastView.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                SuccessToastView.this.mAnimatedValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                if (SuccessToastView.this.mAnimatedValue < 0.5d) {
                    SuccessToastView.this.isSmileLeft = false;
                    SuccessToastView.this.isSmileRight = false;
                    SuccessToastView.this.endAngle = (-360.0f) * SuccessToastView.this.mAnimatedValue;
                } else if (SuccessToastView.this.mAnimatedValue <= 0.55d || SuccessToastView.this.mAnimatedValue >= 0.7d) {
                    SuccessToastView.this.endAngle = -180.0f;
                    SuccessToastView.this.isSmileLeft = true;
                    SuccessToastView.this.isSmileRight = true;
                } else {
                    SuccessToastView.this.endAngle = -180.0f;
                    SuccessToastView.this.isSmileLeft = true;
                    SuccessToastView.this.isSmileRight = false;
                }
                SuccessToastView.this.postInvalidate();
            }
        });
        if (!this.valueAnimator.isRunning()) {
            this.valueAnimator.start();
        }
        return this.valueAnimator;
    }
}
