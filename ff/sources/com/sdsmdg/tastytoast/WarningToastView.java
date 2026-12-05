package com.sdsmdg.tastytoast;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.view.View;

/* JADX INFO: loaded from: classes81.dex */
public class WarningToastView extends View {
    private float endAngle;
    private float mHeight;
    private float mPadding;
    private float mPaddingBottom;
    private Paint mPaint;
    private float mStrokeWidth;
    private float mWidth;
    RectF rectFOne;
    RectF rectFThree;
    RectF rectFTwo;

    public WarningToastView(Context context) {
        super(context);
        this.rectFOne = new RectF();
        this.rectFTwo = new RectF();
        this.rectFThree = new RectF();
        this.mWidth = 0.0f;
        this.mHeight = 0.0f;
        this.mStrokeWidth = 0.0f;
        this.mPadding = 0.0f;
        this.mPaddingBottom = 0.0f;
        this.endAngle = 0.0f;
    }

    public WarningToastView(Context context, AttributeSet attrs) {
        super(context, attrs);
        this.rectFOne = new RectF();
        this.rectFTwo = new RectF();
        this.rectFThree = new RectF();
        this.mWidth = 0.0f;
        this.mHeight = 0.0f;
        this.mStrokeWidth = 0.0f;
        this.mPadding = 0.0f;
        this.mPaddingBottom = 0.0f;
        this.endAngle = 0.0f;
    }

    public WarningToastView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        this.rectFOne = new RectF();
        this.rectFTwo = new RectF();
        this.rectFThree = new RectF();
        this.mWidth = 0.0f;
        this.mHeight = 0.0f;
        this.mStrokeWidth = 0.0f;
        this.mPadding = 0.0f;
        this.mPaddingBottom = 0.0f;
        this.endAngle = 0.0f;
    }

    @Override // android.view.View
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        super.onMeasure(widthMeasureSpec, heightMeasureSpec);
        initPaint();
        initRect();
        this.mHeight = getMeasuredHeight();
        this.mWidth = getMeasuredWidth();
        this.mPadding = convertDpToPixel(2.0f);
        this.mPaddingBottom = this.mPadding * 2.0f;
        this.mStrokeWidth = convertDpToPixel(2.0f);
    }

    private void initPaint() {
        this.mPaint = new Paint();
        this.mPaint.setAntiAlias(true);
        this.mPaint.setStyle(Paint.Style.STROKE);
        this.mPaint.setColor(Color.parseColor("#f0ad4e"));
        this.mPaint.setStrokeWidth(this.mStrokeWidth);
    }

    private void initRect() {
        this.rectFOne = new RectF(this.mPadding, 0.0f, this.mWidth - this.mPadding, this.mWidth - this.mPaddingBottom);
        this.rectFTwo = new RectF((float) (1.5d * ((double) this.mPadding)), convertDpToPixel(6.0f) + this.mPadding + (this.mHeight / 3.0f), this.mPadding + convertDpToPixel(9.0f), convertDpToPixel(6.0f) + this.mPadding + (this.mHeight / 2.0f));
        this.rectFThree = new RectF(this.mPadding + convertDpToPixel(9.0f), convertDpToPixel(3.0f) + this.mPadding + (this.mHeight / 3.0f), this.mPadding + convertDpToPixel(18.0f), convertDpToPixel(3.0f) + this.mPadding + (this.mHeight / 2.0f));
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        this.mPaint.setStyle(Paint.Style.STROKE);
        canvas.drawArc(this.rectFOne, 170.0f, -144.0f, false, this.mPaint);
        canvas.drawLine((this.mWidth - convertDpToPixel(3.0f)) - this.mStrokeWidth, (this.mHeight / 6.0f) + this.mPadding, (this.mWidth - convertDpToPixel(3.0f)) - this.mStrokeWidth, (this.mHeight - convertDpToPixel(2.0f)) - (this.mHeight / 4.0f), this.mPaint);
        canvas.drawLine(((this.mWidth - convertDpToPixel(3.0f)) - this.mStrokeWidth) - convertDpToPixel(8.0f), (float) (((double) this.mPadding) + (((double) this.mHeight) / 8.5d)), ((this.mWidth - convertDpToPixel(3.0f)) - this.mStrokeWidth) - convertDpToPixel(8.0f), (float) (((double) (this.mHeight - convertDpToPixel(3.0f))) - (((double) this.mHeight) / 2.5d)), this.mPaint);
        canvas.drawLine(((this.mWidth - convertDpToPixel(3.0f)) - this.mStrokeWidth) - convertDpToPixel(17.0f), (this.mHeight / 10.0f) + this.mPadding, ((this.mWidth - convertDpToPixel(3.0f)) - this.mStrokeWidth) - convertDpToPixel(17.0f), (float) (((double) (this.mHeight - convertDpToPixel(3.0f))) - (((double) this.mHeight) / 2.5d)), this.mPaint);
        canvas.drawLine(((this.mWidth - convertDpToPixel(3.0f)) - this.mStrokeWidth) - convertDpToPixel(26.0f), (this.mHeight / 10.0f) + this.mPadding, ((this.mWidth - convertDpToPixel(3.0f)) - this.mStrokeWidth) - convertDpToPixel(26.0f), (float) (((double) (this.mHeight - convertDpToPixel(2.0f))) - (((double) this.mHeight) / 2.5d)), this.mPaint);
        canvas.drawArc(this.rectFTwo, 170.0f, 180.0f, false, this.mPaint);
        canvas.drawArc(this.rectFThree, 175.0f, -150.0f, false, this.mPaint);
    }

    public float convertDpToPixel(float dp) {
        DisplayMetrics metrics = getContext().getResources().getDisplayMetrics();
        float px = dp * (metrics.densityDpi / 160.0f);
        return px;
    }
}
