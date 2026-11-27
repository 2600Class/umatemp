package com.unity3d.player;

import android.content.Context;
import android.graphics.Rect;
import android.view.Surface;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes5.dex */
public class Camera2Wrapper implements com.unity3d.player.a.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Context f193a;
    private C0117w b = null;

    public Camera2Wrapper(Context context) {
        this.f193a = context;
        initCamera2Jni();
    }

    private final native void deinitCamera2Jni();

    private final native void initCamera2Jni();

    private final native void nativeFrameReady(Object obj, Object obj2, Object obj3, int i, int i2, int i3);

    private final native void nativeSurfaceTextureReady(Object obj);

    public final void a() {
        deinitCamera2Jni();
        closeCamera2();
    }

    public final void a(Object obj) {
        nativeSurfaceTextureReady(obj);
    }

    public final void a(ByteBuffer byteBuffer, ByteBuffer byteBuffer2, ByteBuffer byteBuffer3, int i, int i2, int i3) {
        nativeFrameReady(byteBuffer, byteBuffer2, byteBuffer3, i, i2, i3);
    }

    protected void closeCamera2() {
        C0117w c0117w = this.b;
        if (c0117w != null) {
            c0117w.a();
        }
        this.b = null;
    }

    protected int getCamera2Count() {
        return C0117w.a(this.f193a);
    }

    protected int getCamera2FocalLengthEquivalent(int i) {
        return C0117w.a(this.f193a, i);
    }

    protected int[] getCamera2Resolutions(int i) {
        return C0117w.b(this.f193a, i);
    }

    protected int getCamera2SensorOrientation(int i) {
        return C0117w.c(this.f193a, i);
    }

    protected Rect getFrameSizeCamera2() {
        C0117w c0117w = this.b;
        return c0117w != null ? c0117w.c() : new Rect();
    }

    protected boolean initializeCamera2(int i, int i2, int i3, int i4, int i5, Surface surface) {
        if (this.b != null || UnityPlayer.currentActivity == null) {
            return false;
        }
        C0117w c0117w = new C0117w(this);
        this.b = c0117w;
        return c0117w.a(this.f193a, i, i2, i3, i4, i5, surface);
    }

    protected boolean isCamera2AutoFocusPointSupported(int i) {
        return C0117w.d(this.f193a, i);
    }

    protected boolean isCamera2FrontFacing(int i) {
        return C0117w.e(this.f193a, i);
    }

    protected void pauseCamera2() {
        C0117w c0117w = this.b;
        if (c0117w != null) {
            c0117w.d();
        }
    }

    protected boolean setAutoFocusPoint(float f, float f2) {
        C0117w c0117w = this.b;
        if (c0117w != null) {
            return c0117w.a(f, f2);
        }
        return false;
    }

    protected void startCamera2() {
        C0117w c0117w = this.b;
        if (c0117w != null) {
            c0117w.h();
        }
    }

    protected void stopCamera2() {
        C0117w c0117w = this.b;
        if (c0117w != null) {
            c0117w.i();
        }
    }
}
