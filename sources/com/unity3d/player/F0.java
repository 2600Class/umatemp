package com.unity3d.player;

import android.view.WindowManager;

/* JADX INFO: loaded from: classes5.dex */
final class F0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ float f196a;
    final /* synthetic */ UnityPlayer b;

    F0(UnityPlayer unityPlayer, float f) {
        this.b = unityPlayer;
        this.f196a = f;
    }

    @Override // java.lang.Runnable
    public final void run() {
        WindowManager.LayoutParams attributes = this.b.m_Window.getAttributes();
        attributes.screenBrightness = this.f196a;
        this.b.m_Window.setAttributes(attributes);
    }
}
