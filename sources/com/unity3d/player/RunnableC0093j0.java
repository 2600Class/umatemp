package com.unity3d.player;

/* JADX INFO: renamed from: com.unity3d.player.j0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes5.dex */
final class RunnableC0093j0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ UnityPlayer f261a;

    RunnableC0093j0(UnityPlayer unityPlayer) {
        this.f261a = unityPlayer;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f261a.nativeLowMemory();
    }
}
