package jp.co.qtop.unity.fcm;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Build;
import com.facebook.gamingservices.cloudgaming.internal.SDKConstants;
import com.google.android.gms.drive.DriveFile;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes5.dex */
public class NotificationUtility {
    private static boolean mIsReadMetadata = false;
    private static int sCachedLargeIconId = 0;
    private static int sCachedSmallIconId = 0;
    private static boolean sSoundEnabled = true;
    private static boolean sVibrateEnabled = true;

    public static PendingIntent createPendingIntentForNotification(Context context, int i) {
        Context applicationContext = context.getApplicationContext();
        Intent launchIntentForPackage = applicationContext.getPackageManager().getLaunchIntentForPackage(applicationContext.getPackageName());
        if (Build.VERSION.SDK_INT >= 31) {
            return PendingIntent.getActivity(context, i, launchIntentForPackage, 335544320);
        }
        return PendingIntent.getActivity(context, i, launchIntentForPackage, DriveFile.MODE_READ_ONLY);
    }

    public static PendingIntent createPendingIntentForBroadcast(Context context, int i, Intent intent) {
        return PendingIntent.getBroadcast(context, i, intent, 201326592);
    }

    public static void putMetadataProperty(Context context, HashMap<String, Object> map) {
        if (!mIsReadMetadata) {
            try {
                ApplicationInfo applicationInfo = context.getPackageManager().getApplicationInfo(context.getApplicationContext().getPackageName(), 128);
                if (applicationInfo.metaData.containsKey("jp.co.qtop.unity.fcm.smallIcon")) {
                    sCachedSmallIconId = applicationInfo.metaData.getInt("jp.co.qtop.unity.fcm.smallIcon");
                }
                if (applicationInfo.metaData.containsKey("jp.co.qtop.unity.fcm.largeIcon")) {
                    sCachedLargeIconId = applicationInfo.metaData.getInt("jp.co.qtop.unity.fcm.largeIcon");
                }
                if (applicationInfo.metaData.containsKey("jp.co.qtop.unity.fcm.vibration")) {
                    sVibrateEnabled = applicationInfo.metaData.getBoolean("jp.co.qtop.unity.fcm.vibration");
                }
                if (applicationInfo.metaData.containsKey("jp.co.qtop.unity.fcm.sound")) {
                    sSoundEnabled = applicationInfo.metaData.getBoolean("jp.co.qtop.unity.fcm.sound");
                }
                mIsReadMetadata = true;
            } catch (Exception unused) {
                return;
            }
        }
        if (sCachedSmallIconId == 0) {
            sCachedSmallIconId = context.getApplicationContext().getApplicationInfo().icon;
        }
        map.put("smallIconId", Integer.valueOf(sCachedSmallIconId));
        if (sCachedLargeIconId == 0) {
            sCachedLargeIconId = context.getApplicationContext().getApplicationInfo().icon;
        }
        map.put("largeIconBitmap", BitmapFactory.decodeResource(context.getResources(), sCachedLargeIconId));
    }

    protected static Notification.Builder setNotificationProperty(Context context, Map<String, Object> map) {
        String str = map.containsKey("title") ? (String) map.get("title") : null;
        String str2 = map.containsKey(SDKConstants.PARAM_A2U_BODY) ? (String) map.get(SDKConstants.PARAM_A2U_BODY) : null;
        int iIntValue = ((Integer) map.get("smallIconId")).intValue();
        Bitmap bitmap = (Bitmap) map.get("largeIconBitmap");
        Notification.Builder builder = new Notification.Builder(context);
        if (sSoundEnabled) {
            builder.setSound(null);
        }
        return builder.setSmallIcon(iIntValue).setLargeIcon(bitmap).setContentTitle(str).setContentText(str2).setStyle(new Notification.BigTextStyle().bigText(str2)).setAutoCancel(true);
    }

    public static void fire(Context context, Notification.Builder builder, int i) {
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        if (Build.VERSION.SDK_INT >= 26) {
            NotificationChannel notificationChannel = new NotificationChannel("notify", "notify", 4);
            notificationChannel.enableVibration(sVibrateEnabled);
            notificationChannel.setLockscreenVisibility(1);
            if (!sSoundEnabled) {
                notificationChannel.setSound(null, null);
            }
            notificationManager.createNotificationChannel(notificationChannel);
            builder.setChannelId(notificationChannel.getId());
        }
        notificationManager.notify(i, builder.build());
    }
}
