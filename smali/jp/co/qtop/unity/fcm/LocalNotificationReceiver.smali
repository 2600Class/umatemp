###### Class jp.co.qtop.unity.fcm.LocalNotificationReceiver (jp.co.qtop.unity.fcm.LocalNotificationReceiver)
.class public Ljp/co/qtop/unity/fcm/LocalNotificationReceiver;
.super Landroid/content/BroadcastReceiver;
.source "LocalNotificationReceiver.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public getNotificationParameterFromIntent(Ljava/util/HashMap;Landroid/content/Intent;)Z
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Landroid/content/Intent;",
            ")Z"
        }
    .end annotation

    .line 47
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p2

    const/4 v0, 0x0

    if-nez p2, :cond_8

    return v0

    .line 49
    :cond_8
    const-string v1, "title"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 50
    const-string v4, "message"

    invoke-virtual {p2, v4, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 51
    const-string v5, "priority"

    const/4 v6, -0x1

    invoke-virtual {p2, v5, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 52
    const-string v8, "notificationId"

    invoke-virtual {p2, v8, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 53
    const-string v10, "imagePath"

    invoke-virtual {p2, v10, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz v3, :cond_2f

    .line 57
    invoke-virtual {p1, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    goto :goto_35

    .line 59
    :cond_2f
    const-string v1, "notification param: title is nothing!!!"

    invoke-static {v1}, Ljp/co/qtop/unity/fcm/Log;->e(Ljava/lang/Object;)V

    move v1, v0

    :goto_35
    if-eqz v4, :cond_3d

    .line 63
    const-string v2, "body"

    invoke-virtual {p1, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_43

    .line 65
    :cond_3d
    const-string v1, "notification param: message is nothing!!!"

    invoke-static {v1}, Ljp/co/qtop/unity/fcm/Log;->e(Ljava/lang/Object;)V

    move v1, v0

    :goto_43
    if-eq v7, v6, :cond_4d

    .line 69
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_53

    .line 71
    :cond_4d
    const-string v1, "notification param: priority is nothing!!!"

    invoke-static {v1}, Ljp/co/qtop/unity/fcm/Log;->e(Ljava/lang/Object;)V

    move v1, v0

    :goto_53
    if-eq v9, v6, :cond_5e

    .line 75
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v0, v1

    goto :goto_63

    .line 77
    :cond_5e
    const-string v1, "notification param: notificationId is nothing!!!"

    invoke-static {v1}, Ljp/co/qtop/unity/fcm/Log;->e(Ljava/lang/Object;)V

    :goto_63
    if-eqz p2, :cond_71

    .line 81
    invoke-static {p2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_76

    .line 83
    const-string v1, "largeIconBitmap"

    invoke-virtual {p1, v1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_76

    .line 86
    :cond_71
    const-string p1, "notification param: imagePath is nothing!!!"

    invoke-static {p1}, Ljp/co/qtop/unity/fcm/Log;->e(Ljava/lang/Object;)V

    :cond_76
    :goto_76
    return v0
.end method

.method public notify(Landroid/content/Context;Ljava/util/HashMap;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 96
    const-string v0, "local noticfication fire!"

    invoke-static {v0}, Ljp/co/qtop/unity/fcm/Log;->d(Ljava/lang/Object;)V

    .line 97
    const-string v0, "notificationId"

    invoke-virtual {p2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 98
    invoke-static {p1, p2}, Ljp/co/qtop/unity/fcm/NotificationUtility;->setNotificationProperty(Landroid/content/Context;Ljava/util/Map;)Landroid/app/Notification$Builder;

    move-result-object p2

    .line 99
    invoke-static {p1, v0}, Ljp/co/qtop/unity/fcm/NotificationUtility;->createPendingIntentForNotification(Landroid/content/Context;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 100
    invoke-static {p1, p2, v0}, Ljp/co/qtop/unity/fcm/NotificationUtility;->fire(Landroid/content/Context;Landroid/app/Notification$Builder;I)V

    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 19
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 21
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ljp/co/qtop/unity/fcm/LocalNotificationLabelHolder;->remove(Landroid/content/Context;Ljava/lang/String;)V

    .line 22
    invoke-static {p1, v0}, Ljp/co/qtop/unity/fcm/NotificationUtility;->putMetadataProperty(Landroid/content/Context;Ljava/util/HashMap;)V

    .line 23
    invoke-virtual {p0, v0, p2}, Ljp/co/qtop/unity/fcm/LocalNotificationReceiver;->getNotificationParameterFromIntent(Ljava/util/HashMap;Landroid/content/Intent;)Z

    move-result p2

    if-nez p2, :cond_16

    return-void

    .line 33
    :cond_16
    sget-boolean p2, Ljp/co/qtop/unity/fcm/Config;->focus:Z

    if-eqz p2, :cond_20

    .line 34
    const-string p1, "skip push notification. Application is foreground."

    invoke-static {p1}, Ljp/co/qtop/unity/fcm/Log;->i(Ljava/lang/Object;)V

    return-void

    .line 37
    :cond_20
    invoke-virtual {p0, p1, v0}, Ljp/co/qtop/unity/fcm/LocalNotificationReceiver;->notify(Landroid/content/Context;Ljava/util/HashMap;)V

    return-void
.end method
