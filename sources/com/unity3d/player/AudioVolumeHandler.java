package com.unity3d.player;

import android.content.Context;

/* JADX INFO: loaded from: classes5.dex */
public class AudioVolumeHandler implements InterfaceC0104p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private C0106q f188a;

    AudioVolumeHandler(Context context) {
        C0106q c0106q = new C0106q(context);
        this.f188a = c0106q;
        c0106q.a(this);
    }

    public final void a() {
        this.f188a.a();
        this.f188a = null;
    }

    @Override // com.unity3d.player.InterfaceC0104p
    public final native void onAudioVolumeChanged(int i);
}
