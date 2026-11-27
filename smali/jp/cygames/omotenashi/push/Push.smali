###### Class jp.cygames.omotenashi.push.Push (jp.cygames.omotenashi.push.Push)
.class public Ljp/cygames/omotenashi/push/Push;
.super Ljava/lang/Object;
.source "Push.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static canScheduleExactAlarms(Landroid/content/Context;)Z
    .registers 1

    .line 55
    invoke-static {p0}, Ljp/cygames/omotenashi/push/PushInternal;->canScheduleExactAlarms(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static cancelAllLocalNotification(Landroid/content/Context;)V
    .registers 1

    .line 178
    invoke-static {p0}, Ljp/cygames/omotenashi/push/PushInternal;->cancelAllLocalNotification(Landroid/content/Context;)V

    return-void
.end method

.method public static cancelLocalNotification(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 2

    .line 171
    invoke-static {p0, p1}, Ljp/cygames/omotenashi/push/PushInternal;->cancelLocalNotification(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static getInitializedStatus()Ljp/cygames/omotenashi/push/InitializedStatus;
    .registers 1

    .line 44
    invoke-static {}, Ljp/cygames/omotenashi/push/PushInternal;->getInstance()Ljp/cygames/omotenashi/push/PushInternal;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/push/PushInternal;->getInitializedStatus()Ljp/cygames/omotenashi/push/InitializedStatus;

    move-result-object v0

    return-object v0
.end method

.method public static getLocalNotificationDescription(Landroid/content/Context;)Ljava/lang/String;
    .registers 1

    .line 200
    invoke-static {p0}, Ljp/cygames/omotenashi/push/PushInternal;->getLocalNotificationDescription(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getTargetSdkVersion(Landroid/content/Context;)I
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 220
    invoke-static {p0}, Ljp/cygames/omotenashi/push/PushInternal;->getTargetSdkVersion(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method public static initialize(Landroid/content/Context;Lcom/google/firebase/FirebaseOptions;Ljp/cygames/omotenashi/push/PushCallback;Ljp/cygames/omotenashi/core/Omotenashi;)V
    .registers 5

    .line 39
    invoke-static {}, Ljp/cygames/omotenashi/push/PushInternal;->getInstance()Ljp/cygames/omotenashi/push/PushInternal;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2, p3}, Ljp/cygames/omotenashi/push/PushInternal;->initialize(Landroid/content/Context;Lcom/google/firebase/FirebaseOptions;Ljp/cygames/omotenashi/push/PushCallback;Ljp/cygames/omotenashi/core/Omotenashi;)V

    return-void
.end method

.method public static isNotificationAuthorized(Landroid/content/Context;)Z
    .registers 2

    .line 230
    invoke-static {p0}, Ljp/cygames/omotenashi/core/NotificationStatus;->getCurrentStatus(Landroid/content/Context;)Ljp/cygames/omotenashi/core/NotificationStatus;

    move-result-object p0

    sget-object v0, Ljp/cygames/omotenashi/core/NotificationStatus;->AUTHORIZED:Ljp/cygames/omotenashi/core/NotificationStatus;

    if-ne p0, v0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method public static isNotificationPermissionRequiredForBuild(Landroid/content/Context;)Z
    .registers 3

    .line 237
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_e

    .line 238
    invoke-static {p0}, Ljp/cygames/omotenashi/push/Push;->getTargetSdkVersion(Landroid/content/Context;)I

    move-result p0

    if-lt p0, v1, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method public static isRemoteNotificationEnabled(Landroid/content/Context;)Z
    .registers 2

    .line 73
    invoke-static {}, Ljp/cygames/omotenashi/push/PushInternal;->getInstance()Ljp/cygames/omotenashi/push/PushInternal;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljp/cygames/omotenashi/push/PushInternal;->isRemoteNotificationEnabled(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static openExactAlarmSettings(Landroid/content/Context;)V
    .registers 5

    .line 209
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-ge v0, v1, :cond_7

    return-void

    .line 212
    :cond_7
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 213
    const-string v1, "android.settings.REQUEST_SCHEDULE_EXACT_ALARM"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 214
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "package"

    invoke-static {v3, v1, v2}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    .line 215
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 216
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static processIntent(Landroid/content/Context;)V
    .registers 2

    .line 186
    invoke-static {}, Ljp/cygames/omotenashi/push/PushInternal;->getInstance()Ljp/cygames/omotenashi/push/PushInternal;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljp/cygames/omotenashi/push/PushInternal;->processIntent(Landroid/content/Context;)V

    return-void
.end method

.method public static rescheduleLocalNotification(Landroid/content/Context;)V
    .registers 1

    .line 195
    invoke-static {p0}, Ljp/cygames/omotenashi/push/PushInternal;->rescheduleLocalNotification(Landroid/content/Context;)V

    return-void
.end method

.method public static scheduleLocalNotification(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljp/cygames/omotenashi/push/LocalNotificationPriority;ILjava/lang/String;Ljava/lang/String;)V
    .registers 19

    .line 134
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    const-wide/16 v0, 0x3e8

    .line 135
    div-long v0, p3, v0

    long-to-int v0, v0

    const/16 v1, 0xd

    invoke-virtual {v3, v1, v0}, Ljava/util/Calendar;->add(II)V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p5

    move-object v5, p6

    move/from16 v6, p7

    move-object/from16 v7, p8

    move-object/from16 v8, p9

    .line 136
    invoke-static/range {v0 .. v8}, Ljp/cygames/omotenashi/push/PushInternal;->scheduleLocalNotification(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Calendar;Ljava/lang/String;Ljp/cygames/omotenashi/push/LocalNotificationPriority;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static scheduleLocalNotification(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Calendar;Ljava/lang/String;Ljp/cygames/omotenashi/push/LocalNotificationPriority;ILjava/lang/String;Ljava/lang/String;)V
    .registers 9

    .line 161
    invoke-static/range {p0 .. p8}, Ljp/cygames/omotenashi/push/PushInternal;->scheduleLocalNotification(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Calendar;Ljava/lang/String;Ljp/cygames/omotenashi/push/LocalNotificationPriority;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static sendIsEnablePush(Z)V
    .registers 2

    .line 100
    invoke-static {}, Ljp/cygames/omotenashi/push/PushInternal;->getInstance()Ljp/cygames/omotenashi/push/PushInternal;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljp/cygames/omotenashi/push/PushInternal;->sendIsEnablePush(Z)V

    return-void
.end method

.method public static sendUidAndToken(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 108
    invoke-static {}, Ljp/cygames/omotenashi/push/PushInternal;->getInstance()Ljp/cygames/omotenashi/push/PushInternal;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljp/cygames/omotenashi/push/PushInternal;->sendUidAndToken(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setNotificationsEnabled(Landroid/content/Context;Z)V
    .registers 3

    .line 64
    invoke-static {}, Ljp/cygames/omotenashi/push/PushInternal;->getInstance()Ljp/cygames/omotenashi/push/PushInternal;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljp/cygames/omotenashi/push/PushInternal;->setNotificationsEnabled(Landroid/content/Context;Z)V

    return-void
.end method

.method public static startPush(Ljava/lang/String;)V
    .registers 2

    .line 82
    invoke-static {}, Ljp/cygames/omotenashi/push/PushInternal;->getInstance()Ljp/cygames/omotenashi/push/PushInternal;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljp/cygames/omotenashi/push/PushInternal;->startPush(Ljava/lang/String;)V

    return-void
.end method

.method public static updateCountry(Ljava/lang/String;)V
    .registers 2

    .line 91
    invoke-static {}, Ljp/cygames/omotenashi/push/PushInternal;->getInstance()Ljp/cygames/omotenashi/push/PushInternal;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljp/cygames/omotenashi/push/PushInternal;->updateCountry(Ljava/lang/String;)V

    return-void
.end method
