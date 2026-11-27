package jp.cygames.omotenashi.push;

import android.app.Notification;
import android.app.NotificationManager;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import jp.cygames.omotenashi.core.OmoteLog;

/* JADX INFO: loaded from: classes5.dex */
class PushLocalNotifier {
    private NotifierUtility _notifierUtility;

    public PushLocalNotifier(Context context, PushLocalDataModel pushLocalDataModel, Intent intent) {
        try {
            this._notifierUtility = new NotifierUtility(context, pushLocalDataModel.getTitle(), pushLocalDataModel.getMessage(), Integer.parseInt(pushLocalDataModel.getNotificationId()), pushLocalDataModel.getImagePath(), intent);
        } catch (NumberFormatException unused) {
            OmoteLog.e("Notification ID should be an integer: %s", pushLocalDataModel.getNotificationId());
        }
    }

    public void show(ConfigModel configModel) {
        NotifierUtility notifierUtility = this._notifierUtility;
        if (notifierUtility == null) {
            OmoteLog.e("_notifierUtility is null");
            return;
        }
        Notification.Builder builderCreateBuilder = notifierUtility.createBuilder();
        builderCreateBuilder.setSmallIcon(configModel.getNotificationSmallIcon());
        builderCreateBuilder.setTicker(configModel.getNotificationTitle());
        this._notifierUtility.setLargeIcon(configModel, builderCreateBuilder);
        this._notifierUtility.setMessageTitle(configModel, builderCreateBuilder);
        builderCreateBuilder.setContentText(this._notifierUtility.getMessageText());
        this._notifierUtility.setDefaults(configModel, builderCreateBuilder);
        builderCreateBuilder.setAutoCancel(true);
        this._notifierUtility.setContentIntent(builderCreateBuilder);
        this._notifierUtility.setBigTextStyle(builderCreateBuilder);
        if (Build.VERSION.SDK_INT >= 26) {
            builderCreateBuilder.setChannelId("default");
        }
        builderCreateBuilder.setWhen(System.currentTimeMillis());
        builderCreateBuilder.setShowWhen(true);
        notify(builderCreateBuilder);
    }

    private void notify(Notification.Builder builder) {
        NotificationManager manager = this._notifierUtility.getManager();
        if (manager == null) {
            OmoteLog.e("notificationManager is null");
        } else {
            manager.notify(this._notifierUtility.getNotificationId(), builder.build());
        }
    }
}
