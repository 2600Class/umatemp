###### Class jp.cygames.omotenashi.push.PushLocalNotifier (jp.cygames.omotenashi.push.PushLocalNotifier)
.class Ljp/cygames/omotenashi/push/PushLocalNotifier;
.super Ljava/lang/Object;
.source "PushLocalNotifier.java"


# instance fields
.field private _notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljp/cygames/omotenashi/push/PushLocalDataModel;Landroid/content/Intent;)V
    .registers 12

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    :try_start_3
    new-instance v7, Ljp/cygames/omotenashi/push/NotifierUtility;

    invoke-virtual {p2}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getNotificationId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p2}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getImagePath()Ljava/lang/String;

    move-result-object v5

    move-object v0, v7

    move-object v1, p1

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Ljp/cygames/omotenashi/push/NotifierUtility;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Landroid/content/Intent;)V

    iput-object v7, p0, Ljp/cygames/omotenashi/push/PushLocalNotifier;->_notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;
    :try_end_21
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_21} :catch_22

    goto :goto_2f

    .line 34
    :catch_22
    invoke-virtual {p2}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getNotificationId()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Notification ID should be an integer: %s"

    invoke-static {p2, p1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_2f
    return-void
.end method

.method private notify(Landroid/app/Notification$Builder;)V
    .registers 4

    .line 96
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalNotifier;->_notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;

    invoke-virtual {v0}, Ljp/cygames/omotenashi/push/NotifierUtility;->getManager()Landroid/app/NotificationManager;

    move-result-object v0

    if-nez v0, :cond_e

    .line 98
    const-string p1, "notificationManager is null"

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    return-void

    .line 101
    :cond_e
    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushLocalNotifier;->_notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;

    invoke-virtual {v1}, Ljp/cygames/omotenashi/push/NotifierUtility;->getNotificationId()I

    move-result v1

    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method


# virtual methods
.method public show(Ljp/cygames/omotenashi/push/ConfigModel;)V
    .registers 5

    .line 42
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalNotifier;->_notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;

    if-nez v0, :cond_a

    .line 43
    const-string p1, "_notifierUtility is null"

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    return-void

    .line 48
    :cond_a
    invoke-virtual {v0}, Ljp/cygames/omotenashi/push/NotifierUtility;->createBuilder()Landroid/app/Notification$Builder;

    move-result-object v0

    .line 51
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/ConfigModel;->getNotificationSmallIcon()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    .line 54
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/ConfigModel;->getNotificationTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setTicker(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 57
    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushLocalNotifier;->_notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;

    invoke-virtual {v1, p1, v0}, Ljp/cygames/omotenashi/push/NotifierUtility;->setLargeIcon(Ljp/cygames/omotenashi/push/ConfigModel;Landroid/app/Notification$Builder;)V

    .line 60
    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushLocalNotifier;->_notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;

    invoke-virtual {v1, p1, v0}, Ljp/cygames/omotenashi/push/NotifierUtility;->setMessageTitle(Ljp/cygames/omotenashi/push/ConfigModel;Landroid/app/Notification$Builder;)V

    .line 63
    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushLocalNotifier;->_notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;

    invoke-virtual {v1}, Ljp/cygames/omotenashi/push/NotifierUtility;->getMessageText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 66
    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushLocalNotifier;->_notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;

    invoke-virtual {v1, p1, v0}, Ljp/cygames/omotenashi/push/NotifierUtility;->setDefaults(Ljp/cygames/omotenashi/push/ConfigModel;Landroid/app/Notification$Builder;)V

    const/4 p1, 0x1

    .line 69
    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 72
    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushLocalNotifier;->_notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;

    invoke-virtual {v1, v0}, Ljp/cygames/omotenashi/push/NotifierUtility;->setContentIntent(Landroid/app/Notification$Builder;)V

    .line 75
    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushLocalNotifier;->_notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;

    invoke-virtual {v1, v0}, Ljp/cygames/omotenashi/push/NotifierUtility;->setBigTextStyle(Landroid/app/Notification$Builder;)V

    .line 77
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_4d

    .line 79
    const-string v1, "default"

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setChannelId(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 83
    :cond_4d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;

    .line 84
    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    .line 87
    invoke-direct {p0, v0}, Ljp/cygames/omotenashi/push/PushLocalNotifier;->notify(Landroid/app/Notification$Builder;)V

    return-void
.end method
