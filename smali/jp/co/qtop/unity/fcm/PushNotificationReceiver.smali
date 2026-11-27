###### Class jp.co.qtop.unity.fcm.PushNotificationReceiver (jp.co.qtop.unity.fcm.PushNotificationReceiver)
.class public Ljp/co/qtop/unity/fcm/PushNotificationReceiver;
.super Lcom/google/firebase/messaging/FirebaseMessagingService;
.source "PushNotificationReceiver.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Lcom/google/firebase/messaging/FirebaseMessagingService;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$jp-co-qtop-unity-fcm-PushNotificationReceiver(Lcom/google/android/gms/tasks/Task;)V
    .registers 3

    .line 28
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_19

    .line 29
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0}, Ljp/co/qtop/unity/fcm/PushNotificationReceiver;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/adjust/sdk/Adjust;->setPushToken(Ljava/lang/String;Landroid/content/Context;)V

    :cond_19
    return-void
.end method

.method public notify(Ljava/util/HashMap;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 75
    invoke-static {p0, p1}, Ljp/co/qtop/unity/fcm/NotificationUtility;->setNotificationProperty(Landroid/content/Context;Ljava/util/Map;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 76
    invoke-virtual {p0}, Ljp/co/qtop/unity/fcm/PushNotificationReceiver;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljp/co/qtop/unity/fcm/NotificationUtility;->createPendingIntentForNotification(Landroid/content/Context;I)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 77
    invoke-static {p0, p1, v1}, Ljp/co/qtop/unity/fcm/NotificationUtility;->fire(Landroid/content/Context;Landroid/app/Notification$Builder;I)V

    return-void
.end method

.method public onCreate()V
    .registers 3

    .line 24
    invoke-super {p0}, Lcom/google/firebase/messaging/FirebaseMessagingService;->onCreate()V

    .line 26
    invoke-static {}, Lcom/google/firebase/messaging/FirebaseMessaging;->getInstance()Lcom/google/firebase/messaging/FirebaseMessaging;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/firebase/messaging/FirebaseMessaging;->getToken()Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v1, Ljp/co/qtop/unity/fcm/PushNotificationReceiver$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Ljp/co/qtop/unity/fcm/PushNotificationReceiver$$ExternalSyntheticLambda0;-><init>(Ljp/co/qtop/unity/fcm/PushNotificationReceiver;)V

    .line 27
    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method public onMessageReceived(Lcom/google/firebase/messaging/RemoteMessage;)V
    .registers 4

    .line 44
    sget-boolean v0, Ljp/co/qtop/unity/fcm/Config;->focus:Z

    if-eqz v0, :cond_a

    .line 45
    const-string p1, "skip push notification. Application is foreground."

    invoke-static {p1}, Ljp/co/qtop/unity/fcm/Log;->i(Ljava/lang/Object;)V

    return-void

    .line 49
    :cond_a
    invoke-virtual {p1}, Lcom/google/firebase/messaging/RemoteMessage;->getData()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1f

    .line 50
    invoke-virtual {p1}, Lcom/google/firebase/messaging/RemoteMessage;->getData()Ljava/util/Map;

    move-result-object v0

    .line 53
    invoke-static {v0}, Lcom/adjust/sdk/Util;->isAdjustUninstallDetectionPayload(Ljava/util/Map;)Z

    move-result v0

    if-eqz v0, :cond_1f

    return-void

    .line 59
    :cond_1f
    invoke-virtual {p1}, Lcom/google/firebase/messaging/RemoteMessage;->getNotification()Lcom/google/firebase/messaging/RemoteMessage$Notification;

    move-result-object v0

    .line 60
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    if-eqz v0, :cond_2e

    .line 62
    invoke-virtual {p0, v1, v0}, Ljp/co/qtop/unity/fcm/PushNotificationReceiver;->putNotificationProperties(Ljava/util/HashMap;Lcom/google/firebase/messaging/RemoteMessage$Notification;)V

    goto :goto_3f

    .line 63
    :cond_2e
    invoke-virtual {p1}, Lcom/google/firebase/messaging/RemoteMessage;->getData()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_3f

    .line 64
    invoke-virtual {p1}, Lcom/google/firebase/messaging/RemoteMessage;->getData()Ljava/util/Map;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Ljp/co/qtop/unity/fcm/PushNotificationReceiver;->putDataObjectProperties(Ljava/util/HashMap;Ljava/util/Map;)V

    .line 66
    :cond_3f
    :goto_3f
    invoke-static {p0, v1}, Ljp/co/qtop/unity/fcm/NotificationUtility;->putMetadataProperty(Landroid/content/Context;Ljava/util/HashMap;)V

    .line 67
    invoke-virtual {p0, v1}, Ljp/co/qtop/unity/fcm/PushNotificationReceiver;->notify(Ljava/util/HashMap;)V

    return-void
.end method

.method public onNewToken(Ljava/lang/String;)V
    .registers 3

    .line 36
    invoke-super {p0, p1}, Lcom/google/firebase/messaging/FirebaseMessagingService;->onNewToken(Ljava/lang/String;)V

    .line 39
    invoke-virtual {p0}, Ljp/co/qtop/unity/fcm/PushNotificationReceiver;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/adjust/sdk/Adjust;->setPushToken(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.method protected putDataObjectProperties(Ljava/util/HashMap;Ljava/util/Map;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 97
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 98
    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    :cond_1c
    return-void
.end method

.method protected putNotificationProperties(Ljava/util/HashMap;Lcom/google/firebase/messaging/RemoteMessage$Notification;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/google/firebase/messaging/RemoteMessage$Notification;",
            ")V"
        }
    .end annotation

    .line 87
    const-string v0, "title"

    invoke-virtual {p2}, Lcom/google/firebase/messaging/RemoteMessage$Notification;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    const-string v0, "body"

    invoke-virtual {p2}, Lcom/google/firebase/messaging/RemoteMessage$Notification;->getBody()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class jp.co.qtop.unity.fcm.PushNotificationReceiver$$ExternalSyntheticLambda0 (jp.co.qtop.unity.fcm.PushNotificationReceiver$$ExternalSyntheticLambda0)
.class public final synthetic Ljp/co/qtop/unity/fcm/PushNotificationReceiver$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


# instance fields
.field public final synthetic f$0:Ljp/co/qtop/unity/fcm/PushNotificationReceiver;


# direct methods
.method public synthetic constructor <init>(Ljp/co/qtop/unity/fcm/PushNotificationReceiver;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/co/qtop/unity/fcm/PushNotificationReceiver$$ExternalSyntheticLambda0;->f$0:Ljp/co/qtop/unity/fcm/PushNotificationReceiver;

    return-void
.end method


# virtual methods
.method public final onComplete(Lcom/google/android/gms/tasks/Task;)V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/co/qtop/unity/fcm/PushNotificationReceiver$$ExternalSyntheticLambda0;->f$0:Ljp/co/qtop/unity/fcm/PushNotificationReceiver;

    invoke-virtual {v0, p1}, Ljp/co/qtop/unity/fcm/PushNotificationReceiver;->lambda$onCreate$0$jp-co-qtop-unity-fcm-PushNotificationReceiver(Lcom/google/android/gms/tasks/Task;)V

    return-void
.end method
