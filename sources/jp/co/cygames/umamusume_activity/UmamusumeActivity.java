package jp.co.cygames.umamusume_activity;

import android.os.Bundle;
import com.unity3d.player.UnityPlayerActivity;

/* JADX INFO: loaded from: classes5.dex */
public class UmamusumeActivity extends UnityPlayerActivity {
    static RequestPermissionListener requestPermissionListener;
    SplashView splashView;

    @Override // com.unity3d.player.UnityPlayerActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        AddSplashView();
        this.mUnityPlayer.setSystemUiVisibility(5894);
    }

    public static void setRequestPermissionListener(RequestPermissionListener requestPermissionListener2) {
        requestPermissionListener = requestPermissionListener2;
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        if (i != 0) {
            return;
        }
        int length = iArr.length;
        boolean z = false;
        int i2 = 0;
        while (true) {
            if (i2 >= length) {
                z = true;
                break;
            } else if (iArr[i2] != 0) {
                break;
            } else {
                i2++;
            }
        }
        RequestPermissionListener requestPermissionListener2 = requestPermissionListener;
        if (requestPermissionListener2 != null) {
            requestPermissionListener2.OnComplete(z);
        }
        super.onRequestPermissionsResult(i, strArr, iArr);
    }

    private void AddSplashView() {
        if (this.splashView == null) {
            this.splashView = new SplashView(this);
            this.mUnityPlayer.addView(this.splashView);
        }
    }

    public void RemoveSplashView() {
        if (this.splashView != null) {
            runOnUiThread(new Runnable() { // from class: jp.co.cygames.umamusume_activity.UmamusumeActivity.1
                @Override // java.lang.Runnable
                public void run() {
                    UmamusumeActivity.this.mUnityPlayer.removeView(UmamusumeActivity.this.splashView);
                    UmamusumeActivity.this.splashView = null;
                }
            });
        }
    }
}
