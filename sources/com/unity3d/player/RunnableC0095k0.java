package com.unity3d.player;

/* JADX INFO: renamed from: com.unity3d.player.k0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes5.dex */
final class RunnableC0095k0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ UnityPlayer f263a;

    RunnableC0095k0(UnityPlayer unityPlayer) {
        this.f263a = unityPlayer;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f263a.nativeResume();
    }
}
