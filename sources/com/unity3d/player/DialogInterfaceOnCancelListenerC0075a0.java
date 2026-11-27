package com.unity3d.player;

import android.content.DialogInterface;

/* JADX INFO: renamed from: com.unity3d.player.a0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes5.dex */
final class DialogInterfaceOnCancelListenerC0075a0 implements DialogInterface.OnCancelListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ C0079c0 f239a;

    DialogInterfaceOnCancelListenerC0075a0(C0079c0 c0079c0) {
        this.f239a = c0079c0;
    }

    @Override // android.content.DialogInterface.OnCancelListener
    public final void onCancel(DialogInterface dialogInterface) {
        F f = this.f239a.f;
        if (f != null) {
            ((C0097l0) f).a();
        }
    }
}
