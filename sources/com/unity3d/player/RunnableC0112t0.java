package com.unity3d.player;

/* JADX INFO: renamed from: com.unity3d.player.t0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes5.dex */
final class RunnableC0112t0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ boolean f280a;
    final /* synthetic */ UnityPlayer b;

    RunnableC0112t0(UnityPlayer unityPlayer, boolean z) {
        this.b = unityPlayer;
        this.f280a = z;
    }

    @Override // java.lang.Runnable
    public final void run() {
        S s = this.b.mSoftInput;
        if (s != null) {
            s.a(this.f280a);
        }
    }
}
