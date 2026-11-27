package com.unity3d.player;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;

/* JADX INFO: renamed from: com.unity3d.player.f0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes5.dex */
final class C0085f0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Context f250a;
    private C0083e0 b;

    public C0085f0(Context context) {
        this.f250a = context;
    }

    public final void a() {
        if (this.b != null) {
            this.f250a.getContentResolver().unregisterContentObserver(this.b);
            this.b = null;
        }
    }

    public final void a(InterfaceC0081d0 interfaceC0081d0) {
        this.b = new C0083e0(new Handler(Looper.getMainLooper()), interfaceC0081d0);
        this.f250a.getContentResolver().registerContentObserver(Settings.System.getUriFor("accelerometer_rotation"), true, this.b);
    }
}
