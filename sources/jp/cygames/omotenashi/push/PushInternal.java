package jp.cygames.omotenashi.push;

import android.app.AlarmManager;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import androidx.core.app.NotificationCompat;
import com.google.android.gms.drive.DriveFile;
import com.google.android.gms.tasks.OnCompleteListener;
import com.google.android.gms.tasks.Task;
import com.google.firebase.FirebaseApp;
import com.google.firebase.FirebaseOptions;
import com.google.firebase.messaging.FirebaseMessaging;
import java.text.ParseException;
import java.util.Calendar;
import java.util.Iterator;
import jp.cygames.omotenashi.core.EventApiListener;
import jp.cygames.omotenashi.core.OmoteLog;
import jp.cygames.omotenashi.core.Omotenashi;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes5.dex */
class PushInternal {
    private static final String FIREBASE_INSTANCE_NAME = "omo-fcm";
    private static final String KEY_RESCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED = "OMOTENASHI_RESCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED";
    private PushCallback _callback;
    private String _country;
    private String _token;
    private FirebaseApp firebaseApp;
    private final PushApiQueue pushApiQueue;

    /* synthetic */ PushInternal(AnonymousClass1 anonymousClass1) {
        this();
    }

    private static class PushHolder {
        private static final PushInternal instance = new PushInternal(null);

        private PushHolder() {
        }
    }

    private PushInternal() {
        this.pushApiQueue = new PushApiQueue();
    }

    public static PushInternal getInstance() {
        return PushHolder.instance;
    }

    public PushCallback getCallback() {
        return this._callback;
    }

    public void initialize(Context context, FirebaseOptions firebaseOptions, PushCallback pushCallback, Omotenashi omotenashi) {
        this._callback = pushCallback;
        if (this.firebaseApp == null) {
            try {
                if (firebaseOptions != null) {
                    this.firebaseApp = FirebaseApp.initializeApp(context, firebaseOptions, FIREBASE_INSTANCE_NAME);
                } else {
                    this.firebaseApp = FirebaseApp.getInstance();
                }
            } catch (IllegalStateException e) {
                String message = e.getMessage();
                if (message == null) {
                    message = "no message";
                }
                OmoteLog.e("Firebase initialize error: %s", message);
            }
        }
        updateNotificationChannel(context);
        registerOrignalBroadcastReceiver(context);
        this.pushApiQueue.dequeAll(omotenashi);
    }

    public boolean isInitialized() {
        return this.firebaseApp != null;
    }

    public InitializedStatus getInitializedStatus() {
        FirebaseApp firebaseApp = this.firebaseApp;
        if (firebaseApp == null) {
            return InitializedStatus.NOT_INITIALIZED;
        }
        if (FIREBASE_INSTANCE_NAME.equals(firebaseApp.getName())) {
            return InitializedStatus.USER_INIT;
        }
        return InitializedStatus.AUTO_INIT;
    }

    public static boolean canScheduleExactAlarms(Context context) {
        try {
            if (getTargetSdkVersion(context) >= 31 && Build.VERSION.SDK_INT >= 31) {
                return ((AlarmManager) context.getSystemService(NotificationCompat.CATEGORY_ALARM)).canScheduleExactAlarms();
            }
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    private void registerOrignalBroadcastReceiver(Context context) {
        NotificationResetReceiver notificationResetReceiver = new NotificationResetReceiver();
        IntentFilter intentFilter = new IntentFilter();
        if (Build.VERSION.SDK_INT >= 31 && doRescheduleOnExactAlarmPermissionStateChanged(context)) {
            intentFilter.addAction("android.app.action.SCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED");
        }
        intentFilter.addAction(NotificationResetReceiver.REREGISTER_NOTIFICATION_INTENT);
        context.registerReceiver(notificationResetReceiver, intentFilter);
    }

    public static boolean doRescheduleOnExactAlarmPermissionStateChanged(Context context) {
        try {
            return context.getPackageManager().getApplicationInfo(context.getPackageName(), 128).metaData.getBoolean(KEY_RESCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED);
        } catch (PackageManager.NameNotFoundException e) {
            OmoteLog.printStackTrace(e);
            return false;
        } catch (Exception e2) {
            OmoteLog.printStackTrace(e2);
            return false;
        }
    }

    public static void updateNotificationChannel(Context context) {
        if (Build.VERSION.SDK_INT >= 26) {
            createNotificationChannel(context);
        }
    }

    public void setNotificationsEnabled(Context context, final boolean z) {
        PushPreference.setNotificationsEnabled(context, z);
        this.pushApiQueue.append(new PendingPushApi() { // from class: jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda3
            @Override // jp.cygames.omotenashi.push.PendingPushApi
            public final void call(Omotenashi omotenashi) {
                this.f$0.m549lambda$setNotificationsEnabled$2$jpcygamesomotenashipushPushInternal(z, omotenashi);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$setNotificationsEnabled$2$jp-cygames-omotenashi-push-PushInternal, reason: not valid java name */
    /* synthetic */ void m549lambda$setNotificationsEnabled$2$jpcygamesomotenashipushPushInternal(boolean z, Omotenashi omotenashi) {
        omotenashi.sendIsEnablePush(z, new EventApiListener() { // from class: jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda11
            @Override // jp.cygames.omotenashi.core.EventApiListener
            public final void onRequestResult(boolean z2) {
                this.f$0.m548lambda$setNotificationsEnabled$1$jpcygamesomotenashipushPushInternal(z2);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$setNotificationsEnabled$1$jp-cygames-omotenashi-push-PushInternal, reason: not valid java name */
    /* synthetic */ void m548lambda$setNotificationsEnabled$1$jpcygamesomotenashipushPushInternal(final boolean z) {
        if (this._callback != null) {
            new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda7
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m547lambda$setNotificationsEnabled$0$jpcygamesomotenashipushPushInternal(z);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$setNotificationsEnabled$0$jp-cygames-omotenashi-push-PushInternal, reason: not valid java name */
    /* synthetic */ void m547lambda$setNotificationsEnabled$0$jpcygamesomotenashipushPushInternal(boolean z) {
        this._callback.onNotificationEnableChanged(PushCallback.Result.getResult(z));
    }

    public boolean isRemoteNotificationEnabled(Context context) {
        return PushPreference.isNotificationsEnabled(context);
    }

    static abstract class OnCompleteInstallListener implements OnCompleteListener<String> {
        protected abstract void onTokenReceived(String str);

        OnCompleteInstallListener() {
        }

        @Override // com.google.android.gms.tasks.OnCompleteListener
        public void onComplete(final Task<String> task) {
            if (task.isSuccessful()) {
                new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: jp.cygames.omotenashi.push.PushInternal$OnCompleteInstallListener$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m555lambda$onComplete$0$jpcygamesomotenashipushPushInternal$OnCompleteInstallListener(task);
                    }
                });
                return;
            }
            Exception exception = task.getException();
            if (exception == null) {
                OmoteLog.e("FCM token is not registered.");
                return;
            }
            String message = exception.getMessage();
            if (message == null) {
                message = "no message";
            }
            OmoteLog.e("FCM token is not registered. (%s)", message);
        }

        /* JADX INFO: renamed from: lambda$onComplete$0$jp-cygames-omotenashi-push-PushInternal$OnCompleteInstallListener, reason: not valid java name */
        /* synthetic */ void m555lambda$onComplete$0$jpcygamesomotenashipushPushInternal$OnCompleteInstallListener(Task task) {
            String str = (String) task.getResult();
            if (str == null || str.isEmpty()) {
                return;
            }
            onTokenReceived(str);
        }
    }

    void registerTokenToOmotenashi(final String str) {
        if (isNewToken(str) && this._callback != null) {
            new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m543lambda$registerTokenToOmotenashi$3$jpcygamesomotenashipushPushInternal(str);
                }
            });
        }
        if (TextUtils.isEmpty(this._country)) {
            OmoteLog.e("国を登録する前にトークンを登録しようとしています。キャンセルしました。");
        } else {
            sendUidAndToken(str, this._country);
        }
    }

    /* JADX INFO: renamed from: lambda$registerTokenToOmotenashi$3$jp-cygames-omotenashi-push-PushInternal, reason: not valid java name */
    /* synthetic */ void m543lambda$registerTokenToOmotenashi$3$jpcygamesomotenashipushPushInternal(String str) {
        this._callback.onRegistrationTokenReceived(str);
    }

    public void sendIsEnablePush(final boolean z) {
        this.pushApiQueue.append(new PendingPushApi() { // from class: jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda8
            @Override // jp.cygames.omotenashi.push.PendingPushApi
            public final void call(Omotenashi omotenashi) {
                this.f$0.m546lambda$sendIsEnablePush$6$jpcygamesomotenashipushPushInternal(z, omotenashi);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$sendIsEnablePush$6$jp-cygames-omotenashi-push-PushInternal, reason: not valid java name */
    /* synthetic */ void m546lambda$sendIsEnablePush$6$jpcygamesomotenashipushPushInternal(final boolean z, Omotenashi omotenashi) {
        omotenashi.sendIsEnablePush(z, new EventApiListener() { // from class: jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda10
            @Override // jp.cygames.omotenashi.core.EventApiListener
            public final void onRequestResult(boolean z2) {
                this.f$0.m545lambda$sendIsEnablePush$5$jpcygamesomotenashipushPushInternal(z, z2);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$sendIsEnablePush$5$jp-cygames-omotenashi-push-PushInternal, reason: not valid java name */
    /* synthetic */ void m545lambda$sendIsEnablePush$5$jpcygamesomotenashipushPushInternal(final boolean z, boolean z2) {
        if (this._callback != null) {
            new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda12
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m544lambda$sendIsEnablePush$4$jpcygamesomotenashipushPushInternal(z);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$sendIsEnablePush$4$jp-cygames-omotenashi-push-PushInternal, reason: not valid java name */
    /* synthetic */ void m544lambda$sendIsEnablePush$4$jpcygamesomotenashipushPushInternal(boolean z) {
        this._callback.onNotificationEnableChanged(PushCallback.Result.getResult(z));
    }

    public void sendUidAndToken(String str, String str2) {
        sendUidAndTokenWithListener(str, str2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sendUidAndTokenWithListener(final String str, final String str2, final EventApiListener eventApiListener) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            OmoteLog.w("Invalid parameter: token = %s, country = %s (empty string)", str, str2);
            return;
        }
        this._token = str;
        this._country = str2;
        this.pushApiQueue.append(new PendingPushApi() { // from class: jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda9
            @Override // jp.cygames.omotenashi.push.PendingPushApi
            public final void call(Omotenashi omotenashi) {
                new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda4
                    @Override // java.lang.Runnable
                    public final void run() {
                        omotenashi.sendUidAndToken(str, str, eventApiListener);
                    }
                });
            }
        });
    }

    void startPush(final String str) {
        new Handler(Looper.getMainLooper()).postDelayed(new Runnable() { // from class: jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m550lambda$startPush$9$jpcygamesomotenashipushPushInternal(str);
            }
        }, 1000L);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* JADX INFO: renamed from: updateCountry, reason: merged with bridge method [inline-methods] */
    public void m550lambda$startPush$9$jpcygamesomotenashipushPushInternal(final String str) {
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m551lambda$updateCountry$10$jpcygamesomotenashipushPushInternal(str);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$updateCountry$10$jp-cygames-omotenashi-push-PushInternal, reason: not valid java name */
    /* synthetic */ void m551lambda$updateCountry$10$jpcygamesomotenashipushPushInternal(String str) {
        FirebaseApp firebaseApp = this.firebaseApp;
        if (firebaseApp == null) {
            OmoteLog.e("Firebase is not initialized.");
            return;
        }
        FirebaseMessaging firebaseMessaging = (FirebaseMessaging) firebaseApp.get(FirebaseMessaging.class);
        if (firebaseMessaging == null) {
            OmoteLog.e("FirebaseMessaging is not initialized.");
        } else {
            firebaseMessaging.getToken().addOnCompleteListener(new AnonymousClass1(str));
        }
    }

    /* JADX INFO: renamed from: jp.cygames.omotenashi.push.PushInternal$1, reason: invalid class name */
    class AnonymousClass1 extends OnCompleteInstallListener {
        final /* synthetic */ String val$country;

        AnonymousClass1(String str) {
            this.val$country = str;
        }

        @Override // jp.cygames.omotenashi.push.PushInternal.OnCompleteInstallListener
        protected void onTokenReceived(final String str) {
            if (PushInternal.this.isNewToken(str) && PushInternal.this._callback != null) {
                new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: jp.cygames.omotenashi.push.PushInternal$1$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m552lambda$onTokenReceived$0$jpcygamesomotenashipushPushInternal$1(str);
                    }
                });
            }
            PushInternal.this.sendUidAndTokenWithListener(str, this.val$country, new EventApiListener() { // from class: jp.cygames.omotenashi.push.PushInternal$1$$ExternalSyntheticLambda1
                @Override // jp.cygames.omotenashi.core.EventApiListener
                public final void onRequestResult(boolean z) {
                    this.f$0.m554lambda$onTokenReceived$2$jpcygamesomotenashipushPushInternal$1(z);
                }
            });
        }

        /* JADX INFO: renamed from: lambda$onTokenReceived$0$jp-cygames-omotenashi-push-PushInternal$1, reason: not valid java name */
        /* synthetic */ void m552lambda$onTokenReceived$0$jpcygamesomotenashipushPushInternal$1(String str) {
            PushInternal.this._callback.onRegistrationTokenReceived(str);
        }

        /* JADX INFO: renamed from: lambda$onTokenReceived$2$jp-cygames-omotenashi-push-PushInternal$1, reason: not valid java name */
        /* synthetic */ void m554lambda$onTokenReceived$2$jpcygamesomotenashipushPushInternal$1(final boolean z) {
            if (PushInternal.this._callback != null) {
                new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: jp.cygames.omotenashi.push.PushInternal$1$$ExternalSyntheticLambda2
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m553lambda$onTokenReceived$1$jpcygamesomotenashipushPushInternal$1(z);
                    }
                });
            }
        }

        /* JADX INFO: renamed from: lambda$onTokenReceived$1$jp-cygames-omotenashi-push-PushInternal$1, reason: not valid java name */
        /* synthetic */ void m553lambda$onTokenReceived$1$jpcygamesomotenashipushPushInternal$1(boolean z) {
            PushInternal.this._callback.onNotificationCountryChanged(PushCallback.Result.getResult(z));
        }
    }

    public static void rescheduleLocalNotification(Context context) {
        if (Build.VERSION.SDK_INT >= 31) {
            PushPreference.setLastCanExactAlarm(context);
        }
        NotificationPool notificationPool = new NotificationPool(context);
        notificationPool.printAllDB();
        Iterator<PushLocalDataModel> notificationObjectListIterator = notificationPool.getNotificationObjectListIterator();
        while (notificationObjectListIterator.hasNext()) {
            PushLocalDataModel next = notificationObjectListIterator.next();
            if (next == null) {
                OmoteLog.e("cursor may be broken.");
                notificationPool.recreateDB();
                return;
            }
            scheduleLocalNotification(context, next);
        }
        removePassedAndSameNotification(context, null);
    }

    public static String getLocalNotificationDescription(Context context) {
        return new NotificationPool(context).getAllDBDescription();
    }

    static void removePassedAndSameNotification(Context context, PushLocalDataModel pushLocalDataModel) {
        new NotificationPool(context).removePassedAndSameNotificationFromDB(pushLocalDataModel);
        PushPreference.deleteLastCanExactAlarm(context);
    }

    public static void scheduleLocalNotification(Context context, String str, String str2, Calendar calendar, String str3, LocalNotificationPriority localNotificationPriority, int i, String str4, String str5) {
        PushLocalDataModel pushLocalDataModelAdd = new NotificationPool(context).add(str, str2, calendar, str3, localNotificationPriority, i, str4, str5);
        if (pushLocalDataModelAdd == null) {
            OmoteLog.e("Invalid Parameter");
        } else {
            scheduleLocalNotification(context, pushLocalDataModelAdd);
        }
    }

    private static int getIntentFlags(int i) {
        return Build.VERSION.SDK_INT >= 31 ? i | 67108864 : i;
    }

    private static void scheduleLocalNotification(Context context, PushLocalDataModel pushLocalDataModel) {
        String id = pushLocalDataModel.getId();
        LocalNotificationPriority localNotificationPriority = pushLocalDataModel.getLocalNotificationPriority();
        String localNotificationActionWithLabel = NotificationAction.getLocalNotificationActionWithLabel(id);
        Intent intent = new Intent(context, (Class<?>) PushLocalNotificationReceiver.class);
        String string = pushLocalDataModel.getJsonData().toString();
        intent.setAction(localNotificationActionWithLabel);
        intent.putExtra(PushLocalDataModel.LOCAL_DATA_KEY, string);
        PendingIntent broadcast = PendingIntent.getBroadcast(context, 1, intent, getIntentFlags(DriveFile.MODE_READ_ONLY));
        AlarmManager alarmManager = (AlarmManager) context.getSystemService(NotificationCompat.CATEGORY_ALARM);
        try {
            int targetSdkVersion = getTargetSdkVersion(context);
            if (Build.VERSION.SDK_INT >= 31) {
                PushPreference.setLastCanExactAlarm(context);
            }
            if (Build.VERSION.SDK_INT >= 31 && targetSdkVersion >= 31) {
                if (canScheduleExactAlarms(context)) {
                    if (localNotificationPriority.equals(LocalNotificationPriority.PRIORITY_HIGH)) {
                        alarmManager.setExactAndAllowWhileIdle(0, pushLocalDataModel.getTimeInMillis(), broadcast);
                        return;
                    } else {
                        alarmManager.setExact(0, pushLocalDataModel.getTimeInMillis(), broadcast);
                        return;
                    }
                }
                OmoteLog.i("Local Notification don't have SCHEDULE_EXACT_ALARM permission");
                if (localNotificationPriority.equals(LocalNotificationPriority.PRIORITY_HIGH)) {
                    alarmManager.setAndAllowWhileIdle(0, pushLocalDataModel.getTimeInMillis(), broadcast);
                    return;
                } else {
                    alarmManager.set(0, pushLocalDataModel.getTimeInMillis(), broadcast);
                    return;
                }
            }
            if (localNotificationPriority.equals(LocalNotificationPriority.PRIORITY_HIGH)) {
                OmoteLog.i("Local Notification HIGH");
                alarmManager.setExactAndAllowWhileIdle(0, pushLocalDataModel.getTimeInMillis(), broadcast);
            } else {
                OmoteLog.i("Local Notification NORMAL");
                alarmManager.setExact(0, pushLocalDataModel.getTimeInMillis(), broadcast);
            }
        } catch (Exception unused) {
        }
    }

    public static void completeLocalNotification(Context context, String str) {
        Intent intent = new Intent(context, (Class<?>) PushLocalNotificationReceiver.class);
        intent.setAction(str);
        PendingIntent broadcast = PendingIntent.getBroadcast(context, 1, intent, getIntentFlags(DriveFile.MODE_WRITE_ONLY));
        if (broadcast != null) {
            broadcast.cancel();
        }
        new NotificationPool(context).removeNotificationFromDB(NotificationAction.getLocalNotificationLabelFromAction(str));
    }

    public static boolean cancelLocalNotification(Context context, String str) {
        AlarmManager alarmManager = (AlarmManager) context.getSystemService(NotificationCompat.CATEGORY_ALARM);
        String localNotificationActionWithLabel = NotificationAction.getLocalNotificationActionWithLabel(str);
        Intent intent = new Intent(context, (Class<?>) PushLocalNotificationReceiver.class);
        intent.setAction(localNotificationActionWithLabel);
        new NotificationPool(context).removeNotificationFromDB(str);
        PendingIntent broadcast = PendingIntent.getBroadcast(context, 1, intent, getIntentFlags(DriveFile.MODE_WRITE_ONLY));
        if (broadcast == null) {
            return false;
        }
        broadcast.cancel();
        alarmManager.cancel(broadcast);
        return true;
    }

    public static void cancelAllLocalNotification(Context context) {
        NotificationPool notificationPool = new NotificationPool(context);
        Iterator<PushLocalDataModel> notificationObjectListIterator = notificationPool.getNotificationObjectListIterator();
        while (notificationObjectListIterator.hasNext()) {
            PushLocalDataModel next = notificationObjectListIterator.next();
            if (next == null) {
                OmoteLog.e("cursor may be broken.");
                notificationPool.recreateDB();
                return;
            }
            cancelLocalNotification(context, next.getId());
        }
        notificationPool.removeAllNotification();
    }

    void processIntent(Context context) {
        if (this._callback == null) {
            OmoteLog.w("PushInternal is not initialized.");
            return;
        }
        if (doRescheduleOnExactAlarmPermissionStateChanged(context) && PushPreference.isNeedToReScheduleLocalNotification(context)) {
            rescheduleLocalNotification(context);
        }
        Intent intentPopIntent = AppLauncherActivity.IntentHolder.getInstance().popIntent();
        if (intentPopIntent == null) {
            OmoteLog.v("Application is not launched by notification.");
            return;
        }
        NotificationType.Type notificationTypeFromAction = NotificationType.getNotificationTypeFromAction(intentPopIntent.getStringExtra("action"));
        if (notificationTypeFromAction == NotificationType.Type.Remote) {
            OmoteLog.v("Application is launched by remote notification: %s", intentPopIntent.toString());
            try {
                if (intentPopIntent.hasExtra(PushRemoteDataModel.EXTRA_KEY)) {
                    final JSONObject jSONObject = new JSONObject(intentPopIntent.getStringExtra(PushRemoteDataModel.EXTRA_KEY));
                    final PushRemoteDataModel pushRemoteDataModel = new PushRemoteDataModel(jSONObject);
                    new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda13
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m541lambda$processIntent$11$jpcygamesomotenashipushPushInternal(pushRemoteDataModel, jSONObject);
                        }
                    });
                    try {
                        removeNotification(context, Integer.parseInt(pushRemoteDataModel.getNotificationId()));
                    } catch (NumberFormatException unused) {
                        OmoteLog.e("Notification ID (%s) should be an integer.", pushRemoteDataModel.getNotificationId());
                    }
                    this.pushApiQueue.append(new PendingPushApi() { // from class: jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda1
                        @Override // jp.cygames.omotenashi.push.PendingPushApi
                        public final void call(Omotenashi omotenashi) {
                            PushRemoteDataModel pushRemoteDataModel2 = pushRemoteDataModel;
                            omotenashi.sendLaunchFromNotification(pushRemoteDataModel2.getMessageId(), pushRemoteDataModel2.getMessage(), pushRemoteDataModel2.getExtra());
                        }
                    });
                    return;
                }
                return;
            } catch (ParseException | JSONException e) {
                OmoteLog.printStackTrace(e);
                return;
            }
        }
        if (notificationTypeFromAction == NotificationType.Type.Local) {
            OmoteLog.v("Application is launched by local notification: %s", intentPopIntent.toString());
            try {
                final PushLocalDataModel pushLocalDataModel = new PushLocalDataModel(new JSONObject(intentPopIntent.getStringExtra(PushLocalDataModel.EXTRA_KEY)));
                new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda2
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m542lambda$processIntent$13$jpcygamesomotenashipushPushInternal(pushLocalDataModel);
                    }
                });
                try {
                    removeNotification(context, Integer.parseInt(pushLocalDataModel.getNotificationId()));
                    return;
                } catch (NumberFormatException unused2) {
                    OmoteLog.e("Notification ID (%s) should be an integer.", pushLocalDataModel.getNotificationId());
                    return;
                }
            } catch (JSONException e2) {
                OmoteLog.printStackTrace(e2);
                return;
            }
        }
        OmoteLog.e("PushInternal Invalid NotificationType");
    }

    /* JADX INFO: renamed from: lambda$processIntent$11$jp-cygames-omotenashi-push-PushInternal, reason: not valid java name */
    /* synthetic */ void m541lambda$processIntent$11$jpcygamesomotenashipushPushInternal(PushRemoteDataModel pushRemoteDataModel, JSONObject jSONObject) {
        this._callback.onLaunchFromRemotePushNotification(pushRemoteDataModel, jSONObject);
    }

    /* JADX INFO: renamed from: lambda$processIntent$13$jp-cygames-omotenashi-push-PushInternal, reason: not valid java name */
    /* synthetic */ void m542lambda$processIntent$13$jpcygamesomotenashipushPushInternal(PushLocalDataModel pushLocalDataModel) {
        this._callback.onLaunchFromLocalNotification(pushLocalDataModel);
    }

    private void removeNotification(Context context, int i) {
        ((NotificationManager) context.getSystemService("notification")).cancel(i);
    }

    public static NotificationManager getManager(Context context) {
        return (NotificationManager) context.getSystemService("notification");
    }

    private static void createNotificationChannel(Context context) {
        createNotificationChannel(context, new ConfigModel(context).getNotificationChannelName());
    }

    static int getTargetSdkVersion(Context context) throws IllegalStateException {
        try {
            ApplicationInfo applicationInfo = context.getPackageManager().getApplicationInfo(context.getPackageName(), 0);
            if (applicationInfo == null) {
                throw new IllegalStateException("can not get PackageManager");
            }
            return applicationInfo.targetSdkVersion;
        } catch (PackageManager.NameNotFoundException e) {
            OmoteLog.printStackTrace(e);
            throw new IllegalStateException("there is no Package");
        } catch (Exception e2) {
            OmoteLog.printStackTrace(e2);
            throw new IllegalStateException("there is no PackageManager");
        }
    }

    private static void createNotificationChannel(Context context, String str) {
        if (Build.VERSION.SDK_INT < 26) {
            return;
        }
        try {
            if (getTargetSdkVersion(context) < 26) {
                return;
            }
            NotificationChannel notificationChannel = new NotificationChannel("default", str, 3);
            notificationChannel.setLockscreenVisibility(1);
            NotificationManager manager = getManager(context);
            if (manager == null) {
                OmoteLog.e("notificationManager is null");
            } else {
                manager.createNotificationChannel(notificationChannel);
            }
        } catch (Exception unused) {
        }
    }

    public boolean isNewToken(String str) {
        return !TextUtils.equals(this._token, str);
    }
}
