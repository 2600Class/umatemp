package com.unity3d.player;

import android.content.Context;
import android.media.AudioManager;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;

/* JADX INFO: renamed from: com.unity3d.player.q, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes5.dex */
final class C0106q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f273a;
    private final AudioManager b;
    private C0102o c;

    public C0106q(Context context) {
        this.f273a = context;
        this.b = (AudioManager) context.getSystemService("audio");
    }

    public final void a() {
        if (this.c != null) {
            this.f273a.getContentResolver().unregisterContentObserver(this.c);
            this.c = null;
        }
    }

    public final void a(InterfaceC0104p interfaceC0104p) {
        this.c = new C0102o(new Handler(Looper.getMainLooper()), this.b, interfaceC0104p);
        this.f273a.getContentResolver().registerContentObserver(Settings.System.CONTENT_URI, true, this.c);
    }
}
