package com.unity3d.player;

import android.view.ViewTreeObserver;

/* JADX INFO: loaded from: classes5.dex */
final class Z implements ViewTreeObserver.OnGlobalLayoutListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ C0079c0 f235a;

    Z(C0079c0 c0079c0) {
        this.f235a = c0079c0;
    }

    @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
    public final void onGlobalLayout() {
        this.f235a.reportSoftInputArea();
        this.f235a.h.b();
    }
}
