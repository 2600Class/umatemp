package com.unity3d.player;

import android.app.Activity;
import android.content.Context;
import android.os.Looper;
import com.google.android.play.core.assetpacks.AssetPackLocation;
import com.google.android.play.core.assetpacks.AssetPackManager;
import com.google.android.play.core.assetpacks.AssetPackManagerFactory;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;

/* JADX INFO: renamed from: com.unity3d.player.n, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes5.dex */
final class C0100n {
    private static C0100n d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private AssetPackManager f268a;
    private HashSet b;
    private Object c;

    private C0100n(Context context) {
        if (d != null) {
            throw new RuntimeException("AssetPackManagerWrapper should be created only once. Use getInstance() instead.");
        }
        this.f268a = AssetPackManagerFactory.getInstance(context);
        this.b = new HashSet();
    }

    public static C0100n a(Context context) {
        if (d == null) {
            d = new C0100n(context);
        }
        return d;
    }

    public final Object a(IAssetPackManagerDownloadStatusCallback iAssetPackManagerDownloadStatusCallback) {
        C0088h c0088h = new C0088h(this, iAssetPackManagerDownloadStatusCallback, Looper.myLooper());
        this.f268a.registerListener(c0088h);
        return c0088h;
    }

    public final String a(String str) {
        AssetPackLocation packLocation = this.f268a.getPackLocation(str);
        return packLocation == null ? "" : packLocation.assetsPath();
    }

    public final void a(Activity activity, IAssetPackManagerMobileDataConfirmationCallback iAssetPackManagerMobileDataConfirmationCallback) {
        this.f268a.showCellularDataConfirmation(activity).addOnSuccessListener(new C0092j(iAssetPackManagerMobileDataConfirmationCallback));
    }

    public final void a(Object obj) {
        if (obj instanceof C0088h) {
            this.f268a.unregisterListener((C0088h) obj);
        }
    }

    public final void a(String[] strArr) {
        this.f268a.cancel(Arrays.asList(strArr));
    }

    public final void a(String[] strArr, IAssetPackManagerDownloadStatusCallback iAssetPackManagerDownloadStatusCallback) {
        for (String str : strArr) {
            this.f268a.getPackStates(Collections.singletonList(str)).addOnCompleteListener(new C0094k(str, iAssetPackManagerDownloadStatusCallback));
        }
    }

    public final void a(String[] strArr, IAssetPackManagerStatusQueryCallback iAssetPackManagerStatusQueryCallback) {
        this.f268a.getPackStates(Arrays.asList(strArr)).addOnCompleteListener(new C0098m(strArr, iAssetPackManagerStatusQueryCallback));
    }

    public final void b(String str) {
        this.f268a.removePack(str);
    }
}
