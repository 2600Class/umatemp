package jp.co.cygames.androidroot;

import android.app.Activity;
import android.content.pm.PackageManager;
import android.util.Log;
import com.unity3d.player.UnityPlayer;
import java.io.IOException;

/* JADX INFO: loaded from: classes5.dex */
public class CheckApp {
    public static boolean isRootUser() {
        Activity activity = UnityPlayer.currentActivity;
        if (activity == null) {
            return false;
        }
        Log.d("DEBUG===CheckApp", " activity");
        if (activity.getPackageManager() == null) {
            return false;
        }
        Log.d("DEBUG===CheckApp", " PackageManager");
        try {
            Runtime.getRuntime().exec("su").destroy();
            Log.d("DEBUG===CheckApp", "rootUser");
            return true;
        } catch (IOException unused) {
            Log.d("DEBUG===CheckApp", "NameNotFoundException");
            return false;
        }
    }

    public static String checkSignatures() {
        PackageManager packageManager;
        Activity activity = UnityPlayer.currentActivity;
        if (activity == null || (packageManager = activity.getPackageManager()) == null) {
            return "";
        }
        try {
            return packageManager.getPackageInfo(activity.getPackageName(), 64).signatures[0].toCharsString();
        } catch (PackageManager.NameNotFoundException unused) {
            return "";
        }
    }
}
