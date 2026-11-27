package jp.co.qtop.unity.fcm;

import android.app.Activity;
import android.app.AlarmManager;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.net.Uri;
import android.os.Build;
import androidx.core.app.NotificationCompat;
import com.google.android.gms.drive.DriveFile;
import com.google.android.gms.tasks.OnFailureListener;
import com.google.android.gms.tasks.OnSuccessListener;
import com.google.firebase.FirebaseApp;
import com.google.firebase.FirebaseOptions;
import com.google.firebase.messaging.FirebaseMessaging;
import com.unity3d.player.UnityPlayer;
import java.util.List;
import jp.cygames.omotenashi.unity.OmotenashiPush;

/* JADX INFO: loaded from: classes5.dex */
public class NotificationPlugin {
    private static final String FIREBASE_APP_NAME = "[DEFAULT]";
    private static NotificationPlugin sInstance;
    private Activity mActivity;
    private String mGameObjectName;
    private boolean mIsInitialized;
    public String mToken;

    private NotificationPlugin() {
    }

    public static NotificationPlugin getInstance(Activity activity, String str) {
        Log.d("called getInstance()." + str);
        if (sInstance == null) {
            NotificationPlugin notificationPlugin = new NotificationPlugin();
            sInstance = notificationPlugin;
            notificationPlugin.mActivity = activity;
            notificationPlugin.mGameObjectName = str;
        }
        return sInstance;
    }

    public void initialize() {
        Log.d("called initialize().");
        if (this.mIsInitialized) {
            return;
        }
        List<FirebaseApp> apps = FirebaseApp.getApps(this.mActivity);
        FirebaseApp firebaseApp = null;
        if (apps != null) {
            for (FirebaseApp firebaseApp2 : apps) {
                if (firebaseApp2.equals("[DEFAULT]")) {
                    firebaseApp = firebaseApp2;
                }
            }
        }
        if (firebaseApp == null) {
            try {
                FirebaseOptions firebaseOptionsCreateFirebaseOptions = sInstance.createFirebaseOptions(this.mActivity.getPackageManager().getApplicationInfo(this.mActivity.getApplicationContext().getPackageName(), 128));
                if (firebaseOptionsCreateFirebaseOptions != null) {
                    FirebaseApp.initializeApp(this.mActivity.getApplicationContext(), firebaseOptionsCreateFirebaseOptions, "[DEFAULT]");
                }
            } catch (Exception e) {
                Log.e("FirebasePluginインスタンス初期化時にエラーが発生しました。", e);
                return;
            }
        } else {
            Log.d("FirebaseApp is already initialized.");
            this.mIsInitialized = true;
        }
        getToken();
    }

    private FirebaseOptions createFirebaseOptions(ApplicationInfo applicationInfo) {
        boolean z;
        Log.d("called createFirebaseOptions().");
        FirebaseOptions.Builder builder = new FirebaseOptions.Builder();
        String string = applicationInfo.metaData.getString("jp.co.qtop.unity.fcm.google_app_id", null);
        String string2 = applicationInfo.metaData.getString("jp.co.qtop.unity.fcm.google_api_key", null);
        boolean z2 = true;
        if (string == null) {
            Log.e("meta-data 'jp.co.qtop.unity.fcm.google_app_id' is Not found!!");
            z = true;
        } else {
            z = false;
        }
        if (string2 == null) {
            Log.e("meta-data 'jp.co.qtop.unity.fcm.google_api_key' is Not found!!");
        } else {
            z2 = z;
        }
        if (!z2) {
            builder.setApplicationId(string).setApiKey(string2);
        }
        String string3 = applicationInfo.metaData.getString("jp.co.qtop.unity.fcm.firebase_database_url", null);
        if (string3 != null) {
            builder.setDatabaseUrl(string3);
        } else {
            Log.w("meta-data 'jp.co.qtop.unity.fcm.firebase_database_url' is Not found!!");
        }
        String string4 = applicationInfo.metaData.getString("jp.co.qtop.unity.fcm.gcm_defaultSenderId", null);
        if (string4 != null) {
            builder.setGcmSenderId(string4);
        } else {
            Log.w("meta-data 'jp.co.qtop.unity.fcm.gcm_defaultSenderId' is Not found!!");
        }
        String string5 = applicationInfo.metaData.getString("jp.co.qtop.unity.fcm.project_id", null);
        if (string5 != null) {
            builder.setProjectId(string5);
        } else {
            Log.w("meta-data 'jp.co.qtop.unity.fcm.project_id' is Not found!!");
        }
        String string6 = applicationInfo.metaData.getString("jp.co.qtop.unity.fcm.google_storage_bucket", null);
        if (string6 != null) {
            builder.setStorageBucket(string6);
        } else {
            Log.w("meta-data 'jp.co.qtop.unity.fcm.google_storage_bucket' is Not found!!");
        }
        if (z2) {
            Log.e("failed createFirebaseOptions().");
            return null;
        }
        Log.d("complete createFirebaseOptions().");
        return builder.build();
    }

    public void getToken() {
        Log.d("getToken");
        FirebaseMessaging.getInstance().getToken().addOnSuccessListener(new OnSuccessListener<String>() { // from class: jp.co.qtop.unity.fcm.NotificationPlugin.2
            @Override // com.google.android.gms.tasks.OnSuccessListener
            public void onSuccess(String str) {
                NotificationPlugin.this.mToken = str;
                Log.d(str);
                NotificationPlugin notificationPlugin = NotificationPlugin.this;
                notificationPlugin.SendMessage("OnSuccessGetToken", notificationPlugin.mToken);
            }
        }).addOnFailureListener(new OnFailureListener() { // from class: jp.co.qtop.unity.fcm.NotificationPlugin.1
            @Override // com.google.android.gms.tasks.OnFailureListener
            public void onFailure(Exception exc) {
                NotificationPlugin.this.SendMessage("OnFailureGetToken", exc.toString());
            }
        });
    }

    public static void focus(boolean z) {
        Config.focus = z;
    }

    public void scheduleLocalNotification(String str, String str2, long j, String str3, int i, int i2, String str4) {
        Log.d("NotificationPlugin.scheduleLocalNotification");
        LocalNotificationScheduler.scheduleLocalNotification(this.mActivity, str, str2, j, str3, i, i2, str4);
    }

    public boolean canScheduleExactAlarms() {
        AlarmManager alarmManager = (AlarmManager) this.mActivity.getSystemService(NotificationCompat.CATEGORY_ALARM);
        if (Build.VERSION.SDK_INT >= 31) {
            return alarmManager.canScheduleExactAlarms();
        }
        return true;
    }

    public void requestPermission() {
        if (this.mActivity.shouldShowRequestPermissionRationale("android.permission.POST_NOTIFICATIONS")) {
            return;
        }
        this.mActivity.requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, OmotenashiPush.PERMISSIONS_REQUEST_CODE_POST_NOTIFICATION);
    }

    public boolean isNotificationAuthorized() {
        return NotificationStatus.getCurrentStatus(this.mActivity.getApplicationContext()) == NotificationStatus.AUTHORIZED;
    }

    public void openExactAlarmSettings() {
        if (Build.VERSION.SDK_INT >= 31) {
            Context applicationContext = this.mActivity.getApplicationContext();
            Uri uriFromParts = Uri.fromParts("package", applicationContext.getPackageName(), null);
            Intent intent = new Intent();
            intent.setAction("android.settings.REQUEST_SCHEDULE_EXACT_ALARM");
            intent.addFlags(DriveFile.MODE_READ_ONLY);
            intent.setData(uriFromParts);
            applicationContext.startActivity(intent);
        }
    }

    public void cancelLocalNotification(String str) {
        Log.d("NotificationPlugin.cancelLocalNotification");
        LocalNotificationScheduler.cancelNotification(this.mActivity, str);
    }

    public void cancelAllLocalNotification() {
        Log.d("NotificationPlugin.cancelAllLocalNotification");
        LocalNotificationScheduler.cancelAllNotification(this.mActivity);
    }

    public void setEnableLog(boolean z) {
        Config.enableLog = z;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void SendMessage(String str, String str2) {
        if (this.mGameObjectName == null || str == null || str.isEmpty()) {
            return;
        }
        UnityPlayer.UnitySendMessage(this.mGameObjectName, str, str2);
    }
}
