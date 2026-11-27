package com.unity3d.player;

import android.content.Context;
import android.provider.Settings;

/* JADX INFO: loaded from: classes5.dex */
public class OrientationLockListener implements InterfaceC0081d0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private C0085f0 f216a;
    private Context b;

    OrientationLockListener(Context context) {
        this.b = context;
        this.f216a = new C0085f0(context);
        nativeUpdateOrientationLockState(Settings.System.getInt(context.getContentResolver(), "accelerometer_rotation", 0));
        this.f216a.a(this);
    }

    public final void a() {
        this.f216a.a();
        this.f216a = null;
    }

    public final void b() {
        nativeUpdateOrientationLockState(Settings.System.getInt(this.b.getContentResolver(), "accelerometer_rotation", 0));
    }

    public final native void nativeUpdateOrientationLockState(int i);
}
