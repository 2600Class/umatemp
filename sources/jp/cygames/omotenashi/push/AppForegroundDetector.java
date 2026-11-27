package jp.cygames.omotenashi.push;

import android.app.ActivityManager;
import android.app.KeyguardManager;
import android.content.Context;
import android.os.PowerManager;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes5.dex */
final class AppForegroundDetector {
    private AppForegroundDetector() {
    }

    static boolean isAppForeground(Context context) {
        return (((KeyguardManager) context.getSystemService("keyguard")).inKeyguardRestrictedInputMode() || isScreenOff(context) || !isAppForegroundByProcess(context)) ? false : true;
    }

    private static boolean isScreenOff(Context context) {
        return !((PowerManager) context.getSystemService("power")).isInteractive();
    }

    private static boolean isAppForegroundBeforeKitkat(Context context) {
        try {
            List<ActivityManager.RunningTaskInfo> runningTasks = ((ActivityManager) context.getSystemService("activity")).getRunningTasks(1);
            if (runningTasks.size() == 0) {
                return false;
            }
            return runningTasks.get(0).topActivity.getPackageName().equals(context.getPackageName());
        } catch (SecurityException unused) {
            return false;
        }
    }

    private static boolean isAppForegroundByProcess(Context context) {
        Iterator<ActivityManager.RunningAppProcessInfo> it = ((ActivityManager) context.getSystemService("activity")).getRunningAppProcesses().iterator();
        while (true) {
            if (!it.hasNext()) {
                return false;
            }
            ActivityManager.RunningAppProcessInfo next = it.next();
            if (next.importance == 100) {
                for (String str : next.pkgList) {
                    if (str.equals(context.getPackageName())) {
                        return true;
                    }
                }
            }
        }
    }
}
