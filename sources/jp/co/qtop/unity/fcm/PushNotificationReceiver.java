package jp.co.qtop.unity.fcm;

import android.app.Notification;
import com.adjust.sdk.Adjust;
import com.adjust.sdk.Util;
import com.facebook.gamingservices.cloudgaming.internal.SDKConstants;
import com.google.android.gms.tasks.OnCompleteListener;
import com.google.android.gms.tasks.Task;
import com.google.firebase.messaging.FirebaseMessaging;
import com.google.firebase.messaging.FirebaseMessagingService;
import com.google.firebase.messaging.RemoteMessage;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes5.dex */
public class PushNotificationReceiver extends FirebaseMessagingService {
    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        FirebaseMessaging.getInstance().getToken().addOnCompleteListener(new OnCompleteListener() { // from class: jp.co.qtop.unity.fcm.PushNotificationReceiver$$ExternalSyntheticLambda0
            @Override // com.google.android.gms.tasks.OnCompleteListener
            public final void onComplete(Task task) {
                this.f$0.m534lambda$onCreate$0$jpcoqtopunityfcmPushNotificationReceiver(task);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$onCreate$0$jp-co-qtop-unity-fcm-PushNotificationReceiver, reason: not valid java name */
    /* synthetic */ void m534lambda$onCreate$0$jpcoqtopunityfcmPushNotificationReceiver(Task task) {
        if (!task.isSuccessful() || task.getResult() == null) {
            return;
        }
        Adjust.setPushToken((String) task.getResult(), getApplicationContext());
    }

    @Override // com.google.firebase.messaging.FirebaseMessagingService
    public void onNewToken(String str) {
        super.onNewToken(str);
        Adjust.setPushToken(str, getApplicationContext());
    }

    @Override // com.google.firebase.messaging.FirebaseMessagingService
    public void onMessageReceived(RemoteMessage remoteMessage) {
        if (Config.focus) {
            Log.i("skip push notification. Application is foreground.");
            return;
        }
        if (remoteMessage.getData().isEmpty() || !Util.isAdjustUninstallDetectionPayload(remoteMessage.getData())) {
            RemoteMessage.Notification notification = remoteMessage.getNotification();
            HashMap<String, Object> map = new HashMap<>();
            if (notification != null) {
                putNotificationProperties(map, notification);
            } else if (remoteMessage.getData().size() > 0) {
                putDataObjectProperties(map, remoteMessage.getData());
            }
            NotificationUtility.putMetadataProperty(this, map);
            notify(map);
        }
    }

    public void notify(HashMap<String, Object> map) {
        Notification.Builder notificationProperty = NotificationUtility.setNotificationProperty(this, map);
        notificationProperty.setContentIntent(NotificationUtility.createPendingIntentForNotification(getApplicationContext(), 0));
        NotificationUtility.fire(this, notificationProperty, 0);
    }

    protected void putNotificationProperties(HashMap<String, Object> map, RemoteMessage.Notification notification) {
        map.put("title", notification.getTitle());
        map.put(SDKConstants.PARAM_A2U_BODY, notification.getBody());
    }

    protected void putDataObjectProperties(HashMap<String, Object> map, Map<String, String> map2) {
        for (String str : map2.keySet()) {
            map.put(str, map2.get(str));
        }
    }
}
