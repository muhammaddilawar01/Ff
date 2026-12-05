package com.sdsmdg.tastytoast;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.View;
import android.view.animation.LinearInterpolator;

/* JADX INFO: loaded from: classes81.dex */
public class ConfusingToastView extends View {
    float angle;
    Bitmap eye;
    private float mHeight;
    private Paint mPaint;
    private float mWidth;
    ValueAnimator valueAnimator;

    public ConfusingToastView(Context context) {
        super(context);
        this.angle = 0.0f;
        this.mWidth = 0.0f;
        this.mHeight = 0.0f;
    }

    public ConfusingToastView(Context context, AttributeSet attrs) {
        super(context, attrs);
        this.angle = 0.0f;
        this.mWidth = 0.0f;
        this.mHeight = 0.0f;
    }

    public ConfusingToastView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        this.angle = 0.0f;
        this.mWidth = 0.0f;
        this.mHeight = 0.0f;
    }

    @Override // android.view.View
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        super.onMeasure(widthMeasureSpec, heightMeasureSpec);
        this.mWidth = getMeasuredWidth();
        this.mHeight = getMeasuredHeight();
        initPaint();
        initPath();
    }

    private void initPaint() {
        this.mPaint = new Paint();
        this.mPaint.setAntiAlias(true);
        this.mPaint.setStyle(Paint.Style.STROKE);
        this.mPaint.setColor(Color.parseColor("#FE9D4D"));
    }

    private void initPath() {
        Path mPath = new Path();
        RectF rectF = new RectF((this.mWidth / 2.0f) - dip2px(1.5f), (this.mHeight / 2.0f) - dip2px(1.5f), (this.mWidth / 2.0f) + dip2px(1.5f), (this.mHeight / 2.0f) + dip2px(1.5f));
        mPath.addArc(rectF, 180.0f, 180.0f);
        rectF.set(rectF.left - dip2px(3.0f), rectF.top - dip2px(1.5f), rectF.right, rectF.bottom + dip2px(1.5f));
        mPath.addArc(rectF, 0.0f, 180.0f);
        rectF.set(rectF.left, rectF.top - dip2px(1.5f), rectF.right + dip2px(3.0f), rectF.bottom + dip2px(1.5f));
        mPath.addArc(rectF, 180.0f, 180.0f);
        rectF.set(rectF.left - dip2px(3.0f), rectF.top - dip2px(1.5f), rectF.right, rectF.bottom + dip2px(1.5f));
        mPath.addArc(rectF, 0.0f, 180.0f);
        this.eye = Bitmap.createBitmap((int) this.mWidth, (int) this.mHeight, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(this.eye);
        this.mPaint.setStrokeWidth(dip2px(1.7f));
        c.drawPath(mPath, this.mPaint);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        canvas.save();
        canvas.rotate(this.angle, this.mWidth / 4.0f, (this.mHeight * 2.0f) / 5.0f);
        canvas.drawBitmap(this.eye, (this.mWidth / 4.0f) - (this.eye.getWidth() / 2.0f), ((this.mHeight * 2.0f) / 5.0f) - (this.eye.getHeight() / 2.0f), this.mPaint);
        canvas.restore();
        canvas.save();
        canvas.rotate(this.angle, (this.mWidth * 3.0f) / 4.0f, (this.mHeight * 2.0f) / 5.0f);
        canvas.drawBitmap(this.eye, ((this.mWidth * 3.0f) / 4.0f) - (this.eye.getWidth() / 2.0f), ((this.mHeight * 2.0f) / 5.0f) - (this.eye.getHeight() / 2.0f), this.mPaint);
        canvas.restore();
        this.mPaint.setStrokeWidth(dip2px(2.0f));
        canvas.drawLine(this.mWidth / 4.0f, (this.mHeight * 3.0f) / 4.0f, (this.mWidth * 3.0f) / 4.0f, (this.mHeight * 3.0f) / 4.0f, this.mPaint);
    }

    public float dip2px(float dpValue) {
        float scale = getContext().getResources().getDisplayMetrics().density;
        return dpValue * scale;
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
        this.valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.sdsmdg.tastytoast.ConfusingToastView.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                ConfusingToastView.this.angle += 4.0f;
                ConfusingToastView.this.postInvalidate();
            }
        });
        if (!this.valueAnimator.isRunning()) {
            this.valueAnimator.start();
        }
        return this.valueAnimator;
    }
}
