package com.unity3d.player;

/* JADX INFO: loaded from: classes5.dex */
final class V implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ X f229a;

    V(X x) {
        this.f229a = x;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f229a.c.requestFocus();
        this.f229a.f();
    }
}
