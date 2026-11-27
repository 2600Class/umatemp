package jp.co.qtop.unity.fcm;

import android.app.Activity;
import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.Intent;
import android.os.Build;
import androidx.core.app.NotificationCompat;
import com.google.android.gms.drive.DriveFile;
import java.util.Calendar;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: loaded from: classes5.dex */
class LocalNotificationScheduler {
    LocalNotificationScheduler() {
    }

    static void scheduleLocalNotification(Activity activity, String str, String str2, long j, String str3, int i, int i2, String str4) {
        Intent intent = new Intent(activity.getApplicationContext(), (Class<?>) LocalNotificationReceiver.class);
        String str5 = activity.getPackageName() + str3;
        intent.setAction(str5);
        intent.putExtra("title", str);
        intent.putExtra("message", str2);
        intent.putExtra("priority", i);
        intent.putExtra("notificationId", i2);
        intent.putExtra("imagePath", str4);
        PendingIntent broadcast = PendingIntent.getBroadcast(activity.getApplicationContext(), i2, intent, getIntentFlags(DriveFile.MODE_READ_ONLY));
        AlarmManager alarmManager = (AlarmManager) activity.getSystemService(NotificationCompat.CATEGORY_ALARM);
        if (Build.VERSION.SDK_INT > 31 ? alarmManager.canScheduleExactAlarms() : true) {
            Calendar.getInstance().setTimeInMillis(j);
            alarmManager.setExactAndAllowWhileIdle(0, j, broadcast);
            LocalNotificationLabelHolder.put(activity, str5, i2);
        }
    }

    private static int getIntentFlags(int i) {
        return Build.VERSION.SDK_INT >= 31 ? i | 67108864 : i;
    }

    private static void cancelNotification(AlarmManager alarmManager, Activity activity, String str) {
        int i = LocalNotificationLabelHolder.get(activity, str);
        if (i == -1) {
            Log.i("Label " + str + " is not registerd.");
            return;
        }
        Intent intent = new Intent(activity, (Class<?>) LocalNotificationReceiver.class);
        intent.setAction(str);
        PendingIntent broadcast = PendingIntent.getBroadcast(activity.getApplicationContext(), i, intent, getIntentFlags(DriveFile.MODE_WRITE_ONLY));
        if (broadcast != null) {
            alarmManager.cancel(broadcast);
            broadcast.cancel();
        }
        LocalNotificationLabelHolder.remove(activity, str);
    }

    static void cancelNotification(Activity activity, String str) {
        String packageName = activity.getPackageName();
        if (!str.startsWith(packageName)) {
            str = packageName + str;
        }
        cancelNotification((AlarmManager) activity.getSystemService(NotificationCompat.CATEGORY_ALARM), activity, str);
    }

    static void cancelAllNotification(Activity activity) {
        Set<String> allKeys = LocalNotificationLabelHolder.getAllKeys(activity);
        if (allKeys == null) {
            Log.i("Local Notification is not registered.");
            return;
        }
        AlarmManager alarmManager = (AlarmManager) activity.getSystemService(NotificationCompat.CATEGORY_ALARM);
        Iterator<String> it = allKeys.iterator();
        while (it.hasNext()) {
            cancelNotification(alarmManager, activity, it.next());
        }
    }
}
