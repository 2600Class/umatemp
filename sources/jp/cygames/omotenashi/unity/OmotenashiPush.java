package jp.cygames.omotenashi.unity;

import android.app.Activity;
import android.text.format.DateFormat;
import com.google.firebase.FirebaseOptions;
import com.unity3d.player.UnityPlayer;
import java.util.Calendar;
import java.util.HashMap;
import java.util.Map;
import jp.cygames.omotenashi.core.OmoteLog;
import jp.cygames.omotenashi.core.Omotenashi;
import jp.cygames.omotenashi.push.InitializedStatus;
import jp.cygames.omotenashi.push.LocalNotificationPriority;
import jp.cygames.omotenashi.push.Push;
import jp.cygames.omotenashi.push.PushCallback;
import jp.cygames.omotenashi.push.PushLocalDataModel;
import jp.cygames.omotenashi.push.PushRemoteDataModel;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes5.dex */
public class OmotenashiPush implements PushCallback {
    private static final String CALLBACK_METHOD_LAUNCH_LOCAL = "CallbackOnLaunchFromLocalNotification";
    private static final String CALLBACK_METHOD_LAUNCH_PUSH = "CallbackOnLaunchFromPushNotification";
    private static final String CALLBACK_METHOD_NOTIFICATION_COUNTRY_CHANGED = "CallbackOnNotificationCountryChanged";
    private static final String CALLBACK_METHOD_NOTIFICATION_ENABLE_CHANGED = "CallbackOnNotificationEnableChanged";
    private static final String CALLBACK_METHOD_RECEIVED_LOCAL_RECEIVED_FOREGROUND = "CallbackOnReceivedLocalNotificationInForeground";
    private static final String CALLBACK_METHOD_RECEIVED_PUSH_RECEIVED_FOREGROUND = "CallbackOnReceivedPushNotificationInForeground";
    private static final String CALLBACK_METHOD_TOKEN_RECEIVED = "CallbackOnTokenReceived";
    private static final String MAPDATA_EXTRA = "extra";
    private static final String MAPDATA_ID = "id";
    private static final String MAPDATA_IMAGE = "image";
    private static final String MAPDATA_LABEL = "label";
    private static final String MAPDATA_MESSAGE = "message";
    private static final String MAPDATA_SCHEDULED = "scheduled";
    private static final String MAPDATA_SCHEDULE_ID = "scheduleId";
    private static final String MAPDATA_TITLE = "title";
    public static final int PERMISSIONS_REQUEST_CODE_POST_NOTIFICATION = 101;
    private static final String SEND_GAME_OBJECT = "OmotePlugin";
    private final OmotenashiBase base;

    @Override // jp.cygames.omotenashi.push.PushCallback
    public void onLocalNotificationReceivedInBackground(PushLocalDataModel pushLocalDataModel) {
    }

    @Override // jp.cygames.omotenashi.push.PushCallback
    public void onRemoteNotificationReceivedInBackground(PushRemoteDataModel pushRemoteDataModel) {
    }

    public OmotenashiPush(OmotenashiBase omotenashiBase) {
        this.base = omotenashiBase;
    }

    public void initializeByDefaultFirebase() {
        final Activity activity = UnityPlayer.currentActivity;
        activity.runOnUiThread(new Runnable() { // from class: jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m562lambda$initializeByDefaultFirebase$0$jpcygamesomotenashiunityOmotenashiPush(activity);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$initializeByDefaultFirebase$0$jp-cygames-omotenashi-unity-OmotenashiPush, reason: not valid java name */
    /* synthetic */ void m562lambda$initializeByDefaultFirebase$0$jpcygamesomotenashiunityOmotenashiPush(Activity activity) {
        Omotenashi core = this.base.getCore();
        if (core == null) {
            throw new IllegalStateException("OmotenashiBase should be initialized before OmotenashiPush.");
        }
        Push.initialize(activity.getApplicationContext(), null, this, core);
        Push.processIntent(activity.getApplicationContext());
    }

    public void initialize(final String str, final String str2, final String str3, final String str4) {
        final Activity activity = UnityPlayer.currentActivity;
        activity.runOnUiThread(new Runnable() { // from class: jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m561lambda$initialize$1$jpcygamesomotenashiunityOmotenashiPush(str, str2, str3, str4, activity);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$initialize$1$jp-cygames-omotenashi-unity-OmotenashiPush, reason: not valid java name */
    /* synthetic */ void m561lambda$initialize$1$jpcygamesomotenashiunityOmotenashiPush(String str, String str2, String str3, String str4, Activity activity) {
        Omotenashi core = this.base.getCore();
        if (core == null) {
            throw new IllegalStateException("OmotenashiBase should be initialized before OmotenashiPush.");
        }
        Push.initialize(activity.getApplicationContext(), new FirebaseOptions.Builder().setApiKey(str).setProjectId(str2).setApplicationId(str3).setGcmSenderId(str4).build(), this, core);
        Push.processIntent(activity.getApplicationContext());
    }

    /* JADX INFO: renamed from: jp.cygames.omotenashi.unity.OmotenashiPush$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$jp$cygames$omotenashi$push$InitializedStatus;

        static {
            int[] iArr = new int[InitializedStatus.values().length];
            $SwitchMap$jp$cygames$omotenashi$push$InitializedStatus = iArr;
            try {
                iArr[InitializedStatus.AUTO_INIT.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$jp$cygames$omotenashi$push$InitializedStatus[InitializedStatus.USER_INIT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    public int getInitializedStatus() {
        int i = AnonymousClass1.$SwitchMap$jp$cygames$omotenashi$push$InitializedStatus[Push.getInitializedStatus().ordinal()];
        int i2 = 1;
        if (i != 1) {
            i2 = 2;
            if (i != 2) {
                return 0;
            }
        }
        return i2;
    }

    public boolean canScheduleExactAlarms() {
        return Push.canScheduleExactAlarms(UnityPlayer.currentActivity.getApplicationContext());
    }

    public void startPush(final String str) {
        if (str == null) {
            return;
        }
        UnityPlayer.currentActivity.runOnUiThread(new Runnable() { // from class: jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                Push.startPush(str);
            }
        });
    }

    public void scheduleLocalNotification(final String str, final String str2, final long j, final String str3, final int i, final int i2, final String str4, final String str5) {
        if (str2 == null || str3 == null || str5 == null) {
            OmoteLog.e("ローカル通知登録時の引数が不正であるため登録をキャンセルします");
        } else {
            final Activity activity = UnityPlayer.currentActivity;
            activity.runOnUiThread(new Runnable() { // from class: jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    OmotenashiPush.lambda$scheduleLocalNotification$3(j, activity, str, str2, str3, i, i2, str4, str5);
                }
            });
        }
    }

    static /* synthetic */ void lambda$scheduleLocalNotification$3(long j, Activity activity, String str, String str2, String str3, int i, int i2, String str4, String str5) {
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(1000 * j);
        Push.scheduleLocalNotification(activity.getApplicationContext(), str, str2, calendar, str3, LocalNotificationPriority.PRIORITY_FROM_VALUE(i), i2, str4, str5);
    }

    public void cancelLocalNotification(final String str) {
        if (str == null) {
            OmoteLog.e("ローカル通知キャンセルのラベルが不正であるためキャンセルしません");
        } else {
            final Activity activity = UnityPlayer.currentActivity;
            activity.runOnUiThread(new Runnable() { // from class: jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    Push.cancelLocalNotification(activity.getApplicationContext(), str);
                }
            });
        }
    }

    public void cancelAllLocalNotification() {
        final Activity activity = UnityPlayer.currentActivity;
        activity.runOnUiThread(new Runnable() { // from class: jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                Push.cancelAllLocalNotification(activity.getApplicationContext());
            }
        });
    }

    public void rescheduleLocalNotification() {
        final Activity activity = UnityPlayer.currentActivity;
        activity.runOnUiThread(new Runnable() { // from class: jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                Push.rescheduleLocalNotification(activity.getApplicationContext());
            }
        });
    }

    public void setNotificationsEnabled(final boolean z) {
        final Activity activity = UnityPlayer.currentActivity;
        activity.runOnUiThread(new Runnable() { // from class: jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                Push.setNotificationsEnabled(activity.getApplicationContext(), z);
            }
        });
    }

    public boolean isNotificationsEnabled() {
        return Push.isRemoteNotificationEnabled(UnityPlayer.currentActivity.getApplicationContext());
    }

    public void focus() {
        final Activity activity = UnityPlayer.currentActivity;
        activity.runOnUiThread(new Runnable() { // from class: jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                Push.processIntent(activity.getApplicationContext());
            }
        });
    }

    @Override // jp.cygames.omotenashi.push.PushCallback
    public void onRegistrationTokenReceived(final String str) {
        UnityPlayer.currentActivity.runOnUiThread(new Runnable() { // from class: jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                UnityPlayer.UnitySendMessage(OmotenashiPush.SEND_GAME_OBJECT, OmotenashiPush.CALLBACK_METHOD_TOKEN_RECEIVED, str);
            }
        });
    }

    @Override // jp.cygames.omotenashi.push.PushCallback
    public void onLaunchFromRemotePushNotification(PushRemoteDataModel pushRemoteDataModel, JSONObject jSONObject) {
        HashMap map = new HashMap();
        map.put("id", pushRemoteDataModel.getNotificationId());
        map.put("message", pushRemoteDataModel.getMessage());
        if (pushRemoteDataModel.getExtra() != null) {
            map.put("extra", pushRemoteDataModel.getExtra().toString());
        }
        UnityPlayer.UnitySendMessage(SEND_GAME_OBJECT, CALLBACK_METHOD_LAUNCH_PUSH, createJson(map));
    }

    @Override // jp.cygames.omotenashi.push.PushCallback
    public void onLaunchFromLocalNotification(PushLocalDataModel pushLocalDataModel) {
        String string = DateFormat.format("yyyy-MM-dd'T'kk:mm:ss", pushLocalDataModel.getScheduledAt()).toString();
        HashMap map = new HashMap();
        map.put(MAPDATA_SCHEDULE_ID, pushLocalDataModel.getScheduledId());
        map.put("label", pushLocalDataModel.getId());
        map.put(MAPDATA_SCHEDULED, string);
        map.put("title", pushLocalDataModel.getTitle());
        map.put("message", pushLocalDataModel.getMessage());
        map.put("image", pushLocalDataModel.getImagePath());
        map.put("extra", pushLocalDataModel.getExtraString());
        UnityPlayer.UnitySendMessage(SEND_GAME_OBJECT, CALLBACK_METHOD_LAUNCH_LOCAL, createJson(map));
    }

    @Override // jp.cygames.omotenashi.push.PushCallback
    public void onRemoteNotificationReceivedInForeground(PushRemoteDataModel pushRemoteDataModel) {
        HashMap map = new HashMap();
        map.put("id", pushRemoteDataModel.getNotificationId());
        map.put("message", pushRemoteDataModel.getMessage());
        if (pushRemoteDataModel.getExtra() != null) {
            map.put("extra", pushRemoteDataModel.getExtra().toString());
        }
        UnityPlayer.UnitySendMessage(SEND_GAME_OBJECT, CALLBACK_METHOD_RECEIVED_PUSH_RECEIVED_FOREGROUND, createJson(map));
    }

    @Override // jp.cygames.omotenashi.push.PushCallback
    public void onLocalNotificationReceivedInForeground(PushLocalDataModel pushLocalDataModel) {
        String string = DateFormat.format("yyyy-MM-dd'T'kk:mm:ss", pushLocalDataModel.getScheduledAt()).toString();
        HashMap map = new HashMap();
        map.put(MAPDATA_SCHEDULE_ID, pushLocalDataModel.getScheduledId());
        map.put("label", pushLocalDataModel.getId());
        map.put(MAPDATA_SCHEDULED, string);
        map.put("message", pushLocalDataModel.getMessage());
        map.put("extra", pushLocalDataModel.getExtraString());
        UnityPlayer.UnitySendMessage(SEND_GAME_OBJECT, CALLBACK_METHOD_RECEIVED_LOCAL_RECEIVED_FOREGROUND, createJson(map));
    }

    @Override // jp.cygames.omotenashi.push.PushCallback
    public void onNotificationEnableChanged(PushCallback.Result result) {
        HashMap map = new HashMap();
        map.put("result", String.valueOf(result.getResultValue()));
        UnityPlayer.UnitySendMessage(SEND_GAME_OBJECT, CALLBACK_METHOD_NOTIFICATION_ENABLE_CHANGED, createJson(map));
    }

    @Override // jp.cygames.omotenashi.push.PushCallback
    public void onNotificationCountryChanged(PushCallback.Result result) {
        HashMap map = new HashMap();
        map.put("result", String.valueOf(result.getResultValue()));
        UnityPlayer.UnitySendMessage(SEND_GAME_OBJECT, CALLBACK_METHOD_NOTIFICATION_COUNTRY_CHANGED, createJson(map));
    }

    public void updateCountry(final String str) {
        if (str == null) {
            return;
        }
        UnityPlayer.currentActivity.runOnUiThread(new Runnable() { // from class: jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                Push.updateCountry(str);
            }
        });
    }

    public void openExactAlarmSettings() {
        final Activity activity = UnityPlayer.currentActivity;
        activity.runOnUiThread(new Runnable() { // from class: jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                Push.openExactAlarmSettings(activity.getApplicationContext());
            }
        });
    }

    private String createJson(Map<String, String> map) {
        JSONObject jSONObject = new JSONObject();
        for (Map.Entry<String, String> entry : map.entrySet()) {
            try {
                jSONObject.put(entry.getKey(), entry.getValue());
            } catch (JSONException unused) {
                OmoteLog.e("Cannot append JSON element: %s = %s", entry.getKey(), entry.getValue());
            }
        }
        return jSONObject.toString();
    }

    public static int getTargetSdkVersion() {
        try {
            return Push.getTargetSdkVersion(UnityPlayer.currentActivity.getApplicationContext());
        } catch (IllegalStateException unused) {
            return 0;
        }
    }

    public static boolean isNotificationAuthorized() {
        return Push.isNotificationAuthorized(UnityPlayer.currentActivity.getApplicationContext());
    }

    public static boolean isNotificationPermissionRequiredForBuild() {
        return Push.isNotificationPermissionRequiredForBuild(UnityPlayer.currentActivity.getApplicationContext());
    }

    public static void requestPermission() {
        UnityPlayer.currentActivity.requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, PERMISSIONS_REQUEST_CODE_POST_NOTIFICATION);
    }
}
