package com.unity3d.player;

import android.content.DialogInterface;

/* JADX INFO: loaded from: classes5.dex */
final class Y implements DialogInterface.OnDismissListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ C0079c0 f234a;

    Y(C0079c0 c0079c0) {
        this.f234a = c0079c0;
    }

    @Override // android.content.DialogInterface.OnDismissListener
    public final void onDismiss(DialogInterface dialogInterface) {
        this.f234a.invokeOnClose();
    }
}
