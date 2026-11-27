package jp.co.qtop.unity.fcm;

import android.app.NotificationManager;
import android.content.Context;
import com.google.firebase.messaging.Constants;

/* JADX INFO: loaded from: classes5.dex */
public enum NotificationStatus {
    UNKNOWN(-2),
    DENIED(0),
    AUTHORIZED(8);

    private final int value;

    NotificationStatus(int i) {
        this.value = i;
    }

    public int getRawValue() {
        return this.value;
    }

    public static NotificationStatus getCurrentStatus(Context context) {
        NotificationStatus currentStatusByAndroidX = getCurrentStatusByAndroidX(context);
        if (currentStatusByAndroidX != null) {
            return currentStatusByAndroidX;
        }
        Log.d("use NotificationManager");
        NotificationStatus currentStatusWithoutAndroidX = getCurrentStatusWithoutAndroidX(context);
        return currentStatusWithoutAndroidX == null ? UNKNOWN : currentStatusWithoutAndroidX;
    }

    private static NotificationStatus getCurrentStatusByAndroidX(Context context) {
        try {
            Class<?> cls = Class.forName("androidx.core.app.NotificationManagerCompat");
            Object objInvoke = cls.getMethod("areNotificationsEnabled", new Class[0]).invoke(cls.getMethod(Constants.MessagePayloadKeys.FROM, Context.class).invoke(null, context), new Object[0]);
            if (objInvoke == null) {
                return null;
            }
            Log.d("use AndroidX NotificationManagerCompat");
            if (((Boolean) objInvoke).booleanValue()) {
                Log.d("Notification Authorized");
                return AUTHORIZED;
            }
            Log.d("Notification Denied");
            return DENIED;
        } catch (Exception unused) {
            Log.e("can not use NotificationManagerCompat");
            return null;
        }
    }

    private static NotificationStatus getCurrentStatusWithoutAndroidX(Context context) {
        if (((NotificationManager) context.getSystemService("notification")).areNotificationsEnabled()) {
            Log.d("Notification Authorized");
            return AUTHORIZED;
        }
        Log.d("Notification Denied");
        return DENIED;
    }
}
