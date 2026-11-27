package jp.co.qtop.unity.fcm;

import android.app.Notification;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Bundle;
import com.facebook.gamingservices.cloudgaming.internal.SDKConstants;
import java.util.HashMap;

/* JADX INFO: loaded from: classes5.dex */
public class LocalNotificationReceiver extends BroadcastReceiver {
    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        HashMap<String, Object> map = new HashMap<>();
        LocalNotificationLabelHolder.remove(context, intent.getAction());
        NotificationUtility.putMetadataProperty(context, map);
        if (getNotificationParameterFromIntent(map, intent)) {
            if (Config.focus) {
                Log.i("skip push notification. Application is foreground.");
            } else {
                notify(context, map);
            }
        }
    }

    public boolean getNotificationParameterFromIntent(HashMap<String, Object> map, Intent intent) {
        boolean z;
        Bundle extras = intent.getExtras();
        boolean z2 = false;
        if (extras == null) {
            return false;
        }
        String string = extras.getString("title", null);
        String string2 = extras.getString("message", null);
        int i = extras.getInt("priority", -1);
        int i2 = extras.getInt("notificationId", -1);
        String string3 = extras.getString("imagePath", null);
        if (string != null) {
            map.put("title", string);
            z = true;
        } else {
            Log.e("notification param: title is nothing!!!");
            z = false;
        }
        if (string2 != null) {
            map.put(SDKConstants.PARAM_A2U_BODY, string2);
        } else {
            Log.e("notification param: message is nothing!!!");
            z = false;
        }
        if (i != -1) {
            map.put("priority", Integer.valueOf(i));
        } else {
            Log.e("notification param: priority is nothing!!!");
            z = false;
        }
        if (i2 != -1) {
            map.put("notificationId", Integer.valueOf(i2));
            z2 = z;
        } else {
            Log.e("notification param: notificationId is nothing!!!");
        }
        if (string3 != null) {
            Bitmap bitmapDecodeFile = BitmapFactory.decodeFile(string3);
            if (bitmapDecodeFile != null) {
                map.put("largeIconBitmap", bitmapDecodeFile);
            }
        } else {
            Log.e("notification param: imagePath is nothing!!!");
        }
        return z2;
    }

    public void notify(Context context, HashMap<String, Object> map) {
        Log.d("local noticfication fire!");
        int iIntValue = ((Integer) map.get("notificationId")).intValue();
        Notification.Builder notificationProperty = NotificationUtility.setNotificationProperty(context, map);
        notificationProperty.setContentIntent(NotificationUtility.createPendingIntentForNotification(context, iIntValue));
        NotificationUtility.fire(context, notificationProperty, iIntValue);
    }
}
