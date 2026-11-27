package com.unity3d.player;

import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCaptureSession;
import android.hardware.camera2.CaptureRequest;

/* JADX INFO: renamed from: com.unity3d.player.s, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes5.dex */
final class C0109s extends CameraCaptureSession.StateCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ C0117w f277a;

    C0109s(C0117w c0117w) {
        this.f277a = c0117w;
    }

    @Override // android.hardware.camera2.CameraCaptureSession.StateCallback
    public final void onConfigureFailed(CameraCaptureSession cameraCaptureSession) {
        AbstractC0123z.Log(6, "Camera2: CaptureSession configuration failed.");
    }

    @Override // android.hardware.camera2.CameraCaptureSession.StateCallback
    public void onConfigured(CameraCaptureSession cameraCaptureSession) {
        StringBuilder sbAppend;
        C0117w c0117w = this.f277a;
        if (c0117w.b == null) {
            return;
        }
        synchronized (c0117w.s) {
            C0117w c0117w2 = this.f277a;
            c0117w2.r = cameraCaptureSession;
            try {
                try {
                    c0117w2.q = c0117w2.b.createCaptureRequest(1);
                    C0117w c0117w3 = this.f277a;
                    c0117w3.q.addTarget(c0117w3.v);
                    C0117w c0117w4 = this.f277a;
                    c0117w4.q.set(CaptureRequest.CONTROL_AE_TARGET_FPS_RANGE, c0117w4.n);
                    this.f277a.g();
                } catch (IllegalStateException e) {
                    sbAppend = new StringBuilder("Camera2: IllegalStateException ").append(e);
                    AbstractC0123z.Log(6, sbAppend.toString());
                }
            } catch (CameraAccessException e2) {
                sbAppend = new StringBuilder("Camera2: CameraAccessException ").append(e2);
                AbstractC0123z.Log(6, sbAppend.toString());
            }
        }
    }
}
