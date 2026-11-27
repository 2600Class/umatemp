package com.unity3d.player;

/* JADX INFO: renamed from: com.unity3d.player.p0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes5.dex */
final class C0105p0 implements G {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ RunnableC0107q0 f272a;

    C0105p0(RunnableC0107q0 runnableC0107q0) {
        this.f272a = runnableC0107q0;
    }

    public final void a() {
        RunnableC0107q0 runnableC0107q0 = this.f272a;
        runnableC0107q0.f274a = true;
        if (runnableC0107q0.b) {
            runnableC0107q0.c.release();
        }
    }
}
