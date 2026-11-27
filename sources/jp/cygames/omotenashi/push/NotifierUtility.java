package jp.cygames.omotenashi.push;

import android.R;
import android.app.Notification;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.Icon;
import android.os.Build;
import android.text.TextUtils;
import com.google.android.gms.drive.DriveFile;

/* JADX INFO: loaded from: classes5.dex */
class NotifierUtility {
    static final String PRIMARY_CHANNEL = "default";
    private final Context mContext;
    private final String mImagePath;
    private PendingIntent mLaunchIntent;
    private final int mNotificationId;
    private final String mText;
    private final String mTitle;

    NotifierUtility(Context context, String str, String str2, int i, String str3, Intent intent) {
        this.mContext = context;
        this.mTitle = str;
        this.mText = str2;
        this.mImagePath = str3;
        this.mNotificationId = i;
        this.mLaunchIntent = PendingIntent.getActivity(context, i, intent, Build.VERSION.SDK_INT >= 31 ? 335544320 : DriveFile.MODE_READ_ONLY);
    }

    Notification.Builder createBuilder() {
        if (Build.VERSION.SDK_INT >= 26) {
            return new Notification.Builder(this.mContext, PRIMARY_CHANNEL);
        }
        return new Notification.Builder(this.mContext);
    }

    void setLargeIcon(ConfigModel configModel, Notification.Builder builder) {
        Bitmap bitmapDecodeFile = BitmapFactory.decodeFile(this.mImagePath);
        if (bitmapDecodeFile != null) {
            builder.setLargeIcon(Bitmap.createScaledBitmap(bitmapDecodeFile, this.mContext.getResources().getDimensionPixelSize(R.dimen.notification_large_icon_width), this.mContext.getResources().getDimensionPixelSize(R.dimen.notification_large_icon_height), true));
        } else {
            builder.setLargeIcon(Icon.createWithResource(this.mContext, configModel.getNotificationLargeIcon()));
        }
    }

    void setDefaults(ConfigModel configModel, Notification.Builder builder) {
        if (Build.VERSION.SDK_INT < 26) {
            builder.setDefaults(configModel.getDefaultNotificationOptions());
        }
    }

    void setContentIntent(Notification.Builder builder) {
        PendingIntent pendingIntent = this.mLaunchIntent;
        if (pendingIntent != null) {
            builder.setContentIntent(pendingIntent);
        }
    }

    void setBigTextStyle(Notification.Builder builder) {
        Notification.BigTextStyle bigTextStyle = new Notification.BigTextStyle();
        bigTextStyle.bigText(this.mText);
        builder.setStyle(bigTextStyle);
    }

    void setBigPictureStyle(Notification.Builder builder, Bitmap bitmap) {
        if (bitmap != null) {
            Notification.BigPictureStyle bigPictureStyle = new Notification.BigPictureStyle();
            bigPictureStyle.bigPicture(bitmap);
            bigPictureStyle.setSummaryText(getMessageText());
            builder.setStyle(bigPictureStyle);
        }
    }

    void setMessageTitle(ConfigModel configModel, Notification.Builder builder) {
        if (TextUtils.isEmpty(this.mTitle)) {
            builder.setContentTitle(configModel.getNotificationTitle());
        } else {
            builder.setContentTitle(this.mTitle);
        }
    }

    NotificationManager getManager() {
        return (NotificationManager) this.mContext.getSystemService("notification");
    }

    String getMessageText() {
        return this.mText;
    }

    int getNotificationId() {
        return this.mNotificationId;
    }
}
