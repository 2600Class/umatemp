package com.unity3d.player;

/* JADX INFO: loaded from: classes5.dex */
final class T implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ U f225a;

    T(U u) {
        this.f225a = u;
    }

    @Override // java.lang.Runnable
    public final void run() {
        S s = this.f225a.d;
        s.a(s.b(), true);
    }
}
