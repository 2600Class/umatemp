package com.unity3d.player;

/* JADX INFO: loaded from: classes5.dex */
abstract class V0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ UnityPlayer f230a;

    private V0(UnityPlayer unityPlayer) {
        this.f230a = unityPlayer;
    }

    public abstract void a();

    @Override // java.lang.Runnable
    public final void run() {
        if (this.f230a.isFinishing()) {
            return;
        }
        a();
    }
}
