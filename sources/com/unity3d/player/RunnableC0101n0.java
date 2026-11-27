package com.unity3d.player;

/* JADX INFO: renamed from: com.unity3d.player.n0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes5.dex */
final class RunnableC0101n0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ UnityPlayer f269a;

    RunnableC0101n0(UnityPlayer unityPlayer) {
        this.f269a = unityPlayer;
    }

    @Override // java.lang.Runnable
    public final void run() {
        C0091i0 c0091i0 = this.f269a.mGlView;
        if (c0091i0 != null) {
            c0091i0.b();
        }
    }
}
