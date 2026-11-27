package com.unity3d.player;

import android.util.Log;

/* JADX INFO: renamed from: com.unity3d.player.z, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes5.dex */
abstract class AbstractC0123z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected static boolean f286a = false;

    protected static void Log(int i, String str) {
        if (f286a) {
            return;
        }
        if (i == 6) {
            Log.e("Unity", str);
        }
        if (i == 5) {
            Log.w("Unity", str);
        }
    }
}
