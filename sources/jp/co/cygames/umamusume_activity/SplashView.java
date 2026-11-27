package jp.co.cygames.umamusume_activity;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.view.View;
import androidx.core.view.ViewCompat;

/* JADX INFO: loaded from: classes5.dex */
public class SplashView extends View {
    private static final int layerDrawableBitmapIndex = 1;
    private static final int unityCanvasHeight = 1920;
    private static final int unityCanvasWidth = 1080;
    private static final int unityImageHeight = 2520;
    private static final int unityImageWidth = 1440;
    Bitmap bitmap1;
    Bitmap bitmap2;
    int imageIdentifier;
    LayerDrawable layerDrawable;

    public SplashView(Context context) {
        super(context);
        int identifier = getResources().getIdentifier("unity_static_splash", "drawable", getContext().getPackageName());
        this.imageIdentifier = identifier;
        if (identifier != 0) {
            forceLayout();
        }
    }

    @Override // android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        int i5;
        int i6;
        super.onLayout(z, i, i2, i3, i4);
        if (this.imageIdentifier == 0) {
            return;
        }
        if (this.bitmap1 == null) {
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inScaled = false;
            this.bitmap1 = BitmapFactory.decodeResource(getResources(), this.imageIdentifier, options);
        }
        int width = this.bitmap1.getWidth();
        int height = this.bitmap1.getHeight();
        int width2 = getWidth();
        int height2 = getHeight();
        if (width2 == 0 || height2 == 0) {
            return;
        }
        float f = width / height;
        if (width2 / height2 <= 0.5625f) {
            i5 = (width2 * unityImageWidth) / unityCanvasWidth;
            i6 = (int) (i5 / f);
        } else {
            int i7 = (height2 * unityImageHeight) / unityCanvasHeight;
            i5 = (int) (i7 * f);
            i6 = i7;
        }
        Bitmap bitmap = this.bitmap2;
        if (bitmap != null) {
            if (bitmap.getWidth() == i5 && this.bitmap2.getHeight() == i6) {
                return;
            }
            Bitmap bitmap2 = this.bitmap2;
            if (bitmap2 != this.bitmap1) {
                bitmap2.recycle();
                this.bitmap2 = null;
            }
        }
        Bitmap bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(this.bitmap1, i5, i6, true);
        this.bitmap2 = bitmapCreateScaledBitmap;
        bitmapCreateScaledBitmap.setDensity(getResources().getDisplayMetrics().densityDpi);
        ColorDrawable colorDrawable = new ColorDrawable(ViewCompat.MEASURED_STATE_MASK);
        BitmapDrawable bitmapDrawable = new BitmapDrawable(getResources(), this.bitmap2);
        bitmapDrawable.setGravity(17);
        LayerDrawable layerDrawable = new LayerDrawable(new Drawable[]{colorDrawable, bitmapDrawable});
        this.layerDrawable = layerDrawable;
        setBackground(layerDrawable);
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        LayerDrawable layerDrawable = this.layerDrawable;
        if (layerDrawable != null) {
            ((BitmapDrawable) layerDrawable.getDrawable(1)).getBitmap().recycle();
        }
        Bitmap bitmap = this.bitmap1;
        if (bitmap != null) {
            bitmap.recycle();
            this.bitmap1 = null;
        }
        Bitmap bitmap2 = this.bitmap2;
        if (bitmap2 != null) {
            bitmap2.recycle();
            this.bitmap2 = null;
        }
    }
}
