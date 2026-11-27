package com.unity3d.player;

import android.R;
import android.app.Activity;
import android.content.Context;
import android.content.res.TypedArray;
import android.widget.FrameLayout;
import androidx.core.view.ViewCompat;

/* JADX INFO: renamed from: com.unity3d.player.i0, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes5.dex */
final class C0091i0 extends FrameLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private C0084f f258a;
    private UnityPlayer b;
    private K c;

    public C0091i0(Context context, UnityPlayer unityPlayer) {
        int i;
        super(context);
        this.c = new K(context);
        this.b = unityPlayer;
        C0084f c0084f = new C0084f(context, unityPlayer);
        this.f258a = c0084f;
        c0084f.setId(context.getResources().getIdentifier("unitySurfaceView", "id", context.getPackageName()));
        if (a()) {
            this.f258a.getHolder().setFormat(-3);
            this.f258a.setZOrderOnTop(true);
            i = 0;
        } else {
            this.f258a.getHolder().setFormat(-1);
            i = ViewCompat.MEASURED_STATE_MASK;
        }
        setBackgroundColor(i);
        this.f258a.getHolder().addCallback(new SurfaceHolderCallbackC0089h0(this));
        this.f258a.setFocusable(true);
        this.f258a.setFocusableInTouchMode(true);
        this.f258a.setContentDescription(a(context));
        addView(this.f258a, new FrameLayout.LayoutParams(-1, -1, 17));
    }

    private static String a(Context context) {
        return context.getResources().getString(context.getResources().getIdentifier("game_view_content_description", "string", context.getPackageName()));
    }

    private static boolean a() {
        Activity activity = UnityPlayer.currentActivity;
        if (activity == null) {
            return false;
        }
        TypedArray typedArrayObtainStyledAttributes = activity.getTheme().obtainStyledAttributes(new int[]{R.attr.windowIsTranslucent});
        boolean z = typedArrayObtainStyledAttributes.getBoolean(0, false);
        typedArrayObtainStyledAttributes.recycle();
        return z;
    }

    final void a(float f) {
        this.f258a.a(f);
    }

    public final void b() {
        K k = this.c;
        UnityPlayer unityPlayer = this.b;
        J j = k.b;
        if (j != null && j.getParent() != null) {
            unityPlayer.removeView(k.b);
        }
        this.c.b = null;
    }

    public final boolean c() {
        C0084f c0084f = this.f258a;
        return c0084f != null && c0084f.a();
    }
}
