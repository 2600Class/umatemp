package com.unity3d.player;

/* JADX INFO: loaded from: classes5.dex */
final class J0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ UnityPlayer f204a;

    J0(UnityPlayer unityPlayer) {
        this.f204a = unityPlayer;
    }

    @Override // java.lang.Runnable
    public final void run() {
        UnityPlayer unityPlayer = this.f204a;
        unityPlayer.removeView(unityPlayer.m_SplashScreen);
        this.f204a.m_SplashScreen = null;
    }
}
