###### Class jp.cygames.omotenashi.push.PushInternal (jp.cygames.omotenashi.push.PushInternal)
.class Ljp/cygames/omotenashi/push/PushInternal;
.super Ljava/lang/Object;
.source "PushInternal.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/cygames/omotenashi/push/PushInternal$OnCompleteInstallListener;,
        Ljp/cygames/omotenashi/push/PushInternal$PushHolder;
    }
.end annotation


# static fields
.field private static final FIREBASE_INSTANCE_NAME:Ljava/lang/String; = "omo-fcm"

.field private static final KEY_RESCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED:Ljava/lang/String; = "OMOTENASHI_RESCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED"


# instance fields
.field private _callback:Ljp/cygames/omotenashi/push/PushCallback;

.field private _country:Ljava/lang/String;

.field private _token:Ljava/lang/String;

.field private firebaseApp:Lcom/google/firebase/FirebaseApp;

.field private final pushApiQueue:Ljp/cygames/omotenashi/push/PushApiQueue;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    new-instance v0, Ljp/cygames/omotenashi/push/PushApiQueue;

    invoke-direct {v0}, Ljp/cygames/omotenashi/push/PushApiQueue;-><init>()V

    iput-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal;->pushApiQueue:Ljp/cygames/omotenashi/push/PushApiQueue;

    return-void
.end method

.method synthetic constructor <init>(Ljp/cygames/omotenashi/push/PushInternal$1;)V
    .registers 2

    .line 46
    invoke-direct {p0}, Ljp/cygames/omotenashi/push/PushInternal;-><init>()V

    return-void
.end method

.method static synthetic access$200(Ljp/cygames/omotenashi/push/PushInternal;)Ljp/cygames/omotenashi/push/PushCallback;
    .registers 1

    .line 46
    iget-object p0, p0, Ljp/cygames/omotenashi/push/PushInternal;->_callback:Ljp/cygames/omotenashi/push/PushCallback;

    return-object p0
.end method

.method static synthetic access$300(Ljp/cygames/omotenashi/push/PushInternal;Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/EventApiListener;)V
    .registers 4

    .line 46
    invoke-direct {p0, p1, p2, p3}, Ljp/cygames/omotenashi/push/PushInternal;->sendUidAndTokenWithListener(Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/EventApiListener;)V

    return-void
.end method

.method public static canScheduleExactAlarms(Landroid/content/Context;)Z
    .registers 4

    .line 160
    :try_start_0
    invoke-static {p0}, Ljp/cygames/omotenashi/push/PushInternal;->getTargetSdkVersion(Landroid/content/Context;)I

    move-result v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_1c

    const/4 v1, 0x1

    const/16 v2, 0x1f

    if-ge v0, v2, :cond_a

    return v1

    .line 166
    :cond_a
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v0, v2, :cond_f

    return v1

    .line 169
    :cond_f
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/AlarmManager;

    .line 170
    invoke-virtual {p0}, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z

    move-result p0

    return p0

    :catch_1c
    const/4 p0, 0x0

    return p0
.end method

.method public static cancelAllLocalNotification(Landroid/content/Context;)V
    .registers 4

    .line 571
    new-instance v0, Ljp/cygames/omotenashi/push/NotificationPool;

    invoke-direct {v0, p0}, Ljp/cygames/omotenashi/push/NotificationPool;-><init>(Landroid/content/Context;)V

    .line 572
    invoke-virtual {v0}, Ljp/cygames/omotenashi/push/NotificationPool;->getNotificationObjectListIterator()Ljava/util/Iterator;

    move-result-object v1

    .line 573
    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_28

    .line 574
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljp/cygames/omotenashi/push/PushLocalDataModel;

    if-nez v2, :cond_20

    .line 577
    const-string p0, "cursor may be broken."

    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    .line 578
    invoke-virtual {v0}, Ljp/cygames/omotenashi/push/NotificationPool;->recreateDB()V

    return-void

    .line 581
    :cond_20
    invoke-virtual {v2}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Ljp/cygames/omotenashi/push/PushInternal;->cancelLocalNotification(Landroid/content/Context;Ljava/lang/String;)Z

    goto :goto_9

    .line 583
    :cond_28
    invoke-virtual {v0}, Ljp/cygames/omotenashi/push/NotificationPool;->removeAllNotification()V

    return-void
.end method

.method public static cancelLocalNotification(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 6

    .line 550
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 552
    invoke-static {p1}, Ljp/cygames/omotenashi/push/NotificationAction;->getLocalNotificationActionWithLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 553
    new-instance v2, Landroid/content/Intent;

    const-class v3, Ljp/cygames/omotenashi/push/PushLocalNotificationReceiver;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 554
    invoke-virtual {v2, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 557
    new-instance v1, Ljp/cygames/omotenashi/push/NotificationPool;

    invoke-direct {v1, p0}, Ljp/cygames/omotenashi/push/NotificationPool;-><init>(Landroid/content/Context;)V

    .line 558
    invoke-virtual {v1, p1}, Ljp/cygames/omotenashi/push/NotificationPool;->removeNotificationFromDB(Ljava/lang/String;)V

    const/high16 p1, 0x20000000

    .line 560
    invoke-static {p1}, Ljp/cygames/omotenashi/push/PushInternal;->getIntentFlags(I)I

    move-result p1

    const/4 v1, 0x1

    .line 561
    invoke-static {p0, v1, v2, p1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    if-eqz p0, :cond_32

    .line 563
    invoke-virtual {p0}, Landroid/app/PendingIntent;->cancel()V

    .line 564
    invoke-virtual {v0, p0}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    return v1

    :cond_32
    const/4 p0, 0x0

    return p0
.end method

.method public static completeLocalNotification(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    .line 535
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ljp/cygames/omotenashi/push/PushLocalNotificationReceiver;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 536
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x20000000

    .line 537
    invoke-static {v1}, Ljp/cygames/omotenashi/push/PushInternal;->getIntentFlags(I)I

    move-result v1

    const/4 v2, 0x1

    .line 538
    invoke-static {p0, v2, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    if-eqz v0, :cond_1a

    .line 540
    invoke-virtual {v0}, Landroid/app/PendingIntent;->cancel()V

    .line 544
    :cond_1a
    new-instance v0, Ljp/cygames/omotenashi/push/NotificationPool;

    invoke-direct {v0, p0}, Ljp/cygames/omotenashi/push/NotificationPool;-><init>(Landroid/content/Context;)V

    .line 545
    invoke-static {p1}, Ljp/cygames/omotenashi/push/NotificationAction;->getLocalNotificationLabelFromAction(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 546
    invoke-virtual {v0, p0}, Ljp/cygames/omotenashi/push/NotificationPool;->removeNotificationFromDB(Ljava/lang/String;)V

    return-void
.end method

.method private static createNotificationChannel(Landroid/content/Context;)V
    .registers 2

    .line 682
    new-instance v0, Ljp/cygames/omotenashi/push/ConfigModel;

    invoke-direct {v0, p0}, Ljp/cygames/omotenashi/push/ConfigModel;-><init>(Landroid/content/Context;)V

    .line 683
    invoke-virtual {v0}, Ljp/cygames/omotenashi/push/ConfigModel;->getNotificationChannelName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ljp/cygames/omotenashi/push/PushInternal;->createNotificationChannel(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private static createNotificationChannel(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    .line 721
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_7

    return-void

    .line 727
    :cond_7
    :try_start_7
    invoke-static {p0}, Ljp/cygames/omotenashi/push/PushInternal;->getTargetSdkVersion(Landroid/content/Context;)I

    move-result v0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_b} :catch_29

    if-ge v0, v1, :cond_e

    return-void

    .line 737
    :cond_e
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "default"

    const/4 v2, 0x3

    invoke-direct {v0, v1, p1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 p1, 0x1

    .line 741
    invoke-virtual {v0, p1}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    .line 744
    invoke-static {p0}, Ljp/cygames/omotenashi/push/PushInternal;->getManager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object p0

    if-nez p0, :cond_26

    .line 746
    const-string p0, "notificationManager is null"

    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    goto :goto_29

    .line 748
    :cond_26
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :catch_29
    :goto_29
    return-void
.end method

.method public static doRescheduleOnExactAlarmPermissionStateChanged(Landroid/content/Context;)Z
    .registers 4

    const/4 v0, 0x0

    .line 193
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/16 v2, 0x80

    invoke-virtual {v1, p0, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    .line 194
    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v1, "OMOTENASHI_RESCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0
    :try_end_17
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_17} :catch_1d
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_17} :catch_18

    return p0

    :catch_18
    move-exception p0

    .line 200
    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->printStackTrace(Ljava/lang/Throwable;)V

    return v0

    :catch_1d
    move-exception p0

    .line 196
    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->printStackTrace(Ljava/lang/Throwable;)V

    return v0
.end method

.method public static getInstance()Ljp/cygames/omotenashi/push/PushInternal;
    .registers 1

    .line 88
    invoke-static {}, Ljp/cygames/omotenashi/push/PushInternal$PushHolder;->access$100()Ljp/cygames/omotenashi/push/PushInternal;

    move-result-object v0

    return-object v0
.end method

.method private static getIntentFlags(I)I
    .registers 3

    .line 450
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_9

    const/high16 v0, 0x4000000

    or-int/2addr p0, v0

    :cond_9
    return p0
.end method

.method public static getLocalNotificationDescription(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .line 399
    new-instance v0, Ljp/cygames/omotenashi/push/NotificationPool;

    invoke-direct {v0, p0}, Ljp/cygames/omotenashi/push/NotificationPool;-><init>(Landroid/content/Context;)V

    .line 400
    invoke-virtual {v0}, Ljp/cygames/omotenashi/push/NotificationPool;->getAllDBDescription()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getManager(Landroid/content/Context;)Landroid/app/NotificationManager;
    .registers 2

    .line 672
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    return-object p0
.end method

.method static getTargetSdkVersion(Landroid/content/Context;)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 696
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 697
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    if-eqz p0, :cond_12

    .line 701
    iget p0, p0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    return p0

    .line 699
    :cond_12
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "can not get PackageManager"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_1a} :catch_26
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1a} :catch_1a

    :catch_1a
    move-exception p0

    .line 707
    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->printStackTrace(Ljava/lang/Throwable;)V

    .line 708
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "there is no PackageManager"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_26
    move-exception p0

    .line 703
    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->printStackTrace(Ljava/lang/Throwable;)V

    .line 704
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "there is no Package"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$processIntent$12(Ljp/cygames/omotenashi/push/PushRemoteDataModel;Ljp/cygames/omotenashi/core/Omotenashi;)V
    .registers 4

    .line 628
    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getMessageId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getExtra()Lorg/json/JSONObject;

    move-result-object p0

    .line 627
    invoke-virtual {p1, v0, v1, p0}, Ljp/cygames/omotenashi/core/Omotenashi;->sendLaunchFromNotification(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic lambda$sendUidAndTokenWithListener$7(Ljp/cygames/omotenashi/core/Omotenashi;Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/EventApiListener;)V
    .registers 4

    .line 312
    invoke-virtual {p0, p1, p2, p3}, Ljp/cygames/omotenashi/core/Omotenashi;->sendUidAndToken(Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/EventApiListener;)V

    return-void
.end method

.method static synthetic lambda$sendUidAndTokenWithListener$8(Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/EventApiListener;Ljp/cygames/omotenashi/core/Omotenashi;)V
    .registers 6

    .line 310
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 311
    new-instance v1, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda4;

    invoke-direct {v1, p3, p0, p1, p2}, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda4;-><init>(Ljp/cygames/omotenashi/core/Omotenashi;Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/EventApiListener;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private registerOrignalBroadcastReceiver(Landroid/content/Context;)V
    .registers 6

    .line 174
    new-instance v0, Ljp/cygames/omotenashi/push/NotificationResetReceiver;

    invoke-direct {v0}, Ljp/cygames/omotenashi/push/NotificationResetReceiver;-><init>()V

    .line 175
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 176
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v2, v3, :cond_1b

    .line 177
    invoke-static {p1}, Ljp/cygames/omotenashi/push/PushInternal;->doRescheduleOnExactAlarmPermissionStateChanged(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 179
    const-string v2, "android.app.action.SCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 181
    :cond_1b
    const-string v2, "jp.co.cygames.omotenashi.ResetNotification"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 182
    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private removeNotification(Landroid/content/Context;I)V
    .registers 4

    .line 660
    const-string v0, "notification"

    .line 661
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    .line 662
    invoke-virtual {p1, p2}, Landroid/app/NotificationManager;->cancel(I)V

    return-void
.end method

.method static removePassedAndSameNotification(Landroid/content/Context;Ljp/cygames/omotenashi/push/PushLocalDataModel;)V
    .registers 3

    .line 410
    new-instance v0, Ljp/cygames/omotenashi/push/NotificationPool;

    invoke-direct {v0, p0}, Ljp/cygames/omotenashi/push/NotificationPool;-><init>(Landroid/content/Context;)V

    .line 411
    invoke-virtual {v0, p1}, Ljp/cygames/omotenashi/push/NotificationPool;->removePassedAndSameNotificationFromDB(Ljp/cygames/omotenashi/push/PushLocalDataModel;)V

    .line 412
    invoke-static {p0}, Ljp/cygames/omotenashi/push/PushPreference;->deleteLastCanExactAlarm(Landroid/content/Context;)V

    return-void
.end method

.method public static rescheduleLocalNotification(Landroid/content/Context;)V
    .registers 4

    .line 374
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_9

    .line 375
    invoke-static {p0}, Ljp/cygames/omotenashi/push/PushPreference;->setLastCanExactAlarm(Landroid/content/Context;)V

    .line 378
    :cond_9
    new-instance v0, Ljp/cygames/omotenashi/push/NotificationPool;

    invoke-direct {v0, p0}, Ljp/cygames/omotenashi/push/NotificationPool;-><init>(Landroid/content/Context;)V

    .line 379
    invoke-virtual {v0}, Ljp/cygames/omotenashi/push/NotificationPool;->printAllDB()V

    .line 380
    invoke-virtual {v0}, Ljp/cygames/omotenashi/push/NotificationPool;->getNotificationObjectListIterator()Ljava/util/Iterator;

    move-result-object v1

    .line 381
    :goto_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_30

    .line 382
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljp/cygames/omotenashi/push/PushLocalDataModel;

    if-nez v2, :cond_2c

    .line 385
    const-string p0, "cursor may be broken."

    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    .line 386
    invoke-virtual {v0}, Ljp/cygames/omotenashi/push/NotificationPool;->recreateDB()V

    return-void

    .line 390
    :cond_2c
    invoke-static {p0, v2}, Ljp/cygames/omotenashi/push/PushInternal;->scheduleLocalNotification(Landroid/content/Context;Ljp/cygames/omotenashi/push/PushLocalDataModel;)V

    goto :goto_15

    :cond_30
    const/4 v0, 0x0

    .line 393
    invoke-static {p0, v0}, Ljp/cygames/omotenashi/push/PushInternal;->removePassedAndSameNotification(Landroid/content/Context;Ljp/cygames/omotenashi/push/PushLocalDataModel;)V

    return-void
.end method

.method public static scheduleLocalNotification(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Calendar;Ljava/lang/String;Ljp/cygames/omotenashi/push/LocalNotificationPriority;ILjava/lang/String;Ljava/lang/String;)V
    .registers 19

    move-object v0, p0

    .line 439
    new-instance v1, Ljp/cygames/omotenashi/push/NotificationPool;

    invoke-direct {v1, p0}, Ljp/cygames/omotenashi/push/NotificationPool;-><init>(Landroid/content/Context;)V

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    .line 441
    invoke-virtual/range {v1 .. v9}, Ljp/cygames/omotenashi/push/NotificationPool;->add(Ljava/lang/String;Ljava/lang/String;Ljava/util/Calendar;Ljava/lang/String;Ljp/cygames/omotenashi/push/LocalNotificationPriority;ILjava/lang/String;Ljava/lang/String;)Ljp/cygames/omotenashi/push/PushLocalDataModel;

    move-result-object v1

    if-nez v1, :cond_1d

    .line 443
    const-string v0, "Invalid Parameter"

    invoke-static {v0}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    return-void

    .line 446
    :cond_1d
    invoke-static {p0, v1}, Ljp/cygames/omotenashi/push/PushInternal;->scheduleLocalNotification(Landroid/content/Context;Ljp/cygames/omotenashi/push/PushLocalDataModel;)V

    return-void
.end method

.method private static scheduleLocalNotification(Landroid/content/Context;Ljp/cygames/omotenashi/push/PushLocalDataModel;)V
    .registers 9

    .line 468
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getId()Ljava/lang/String;

    move-result-object v0

    .line 469
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getLocalNotificationPriority()Ljp/cygames/omotenashi/push/LocalNotificationPriority;

    move-result-object v1

    .line 471
    invoke-static {v0}, Ljp/cygames/omotenashi/push/NotificationAction;->getLocalNotificationActionWithLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 472
    new-instance v2, Landroid/content/Intent;

    const-class v3, Ljp/cygames/omotenashi/push/PushLocalNotificationReceiver;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 473
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getJsonData()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    .line 474
    invoke-virtual {v2, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 475
    const-string v0, "LOCAL_DATA_KEY"

    invoke-virtual {v2, v0, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v0, 0x10000000

    .line 477
    invoke-static {v0}, Ljp/cygames/omotenashi/push/PushInternal;->getIntentFlags(I)I

    move-result v0

    const/4 v3, 0x1

    .line 478
    invoke-static {p0, v3, v2, v0}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 479
    const-string v2, "alarm"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/AlarmManager;

    .line 483
    :try_start_36
    invoke-static {p0}, Ljp/cygames/omotenashi/push/PushInternal;->getTargetSdkVersion(Landroid/content/Context;)I

    move-result v3
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_3a} :catch_a6

    .line 491
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1f

    if-lt v4, v5, :cond_43

    .line 492
    invoke-static {p0}, Ljp/cygames/omotenashi/push/PushPreference;->setLastCanExactAlarm(Landroid/content/Context;)V

    .line 495
    :cond_43
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v6, 0x0

    if-lt v4, v5, :cond_85

    if-lt v3, v5, :cond_85

    .line 499
    invoke-static {p0}, Ljp/cygames/omotenashi/push/PushInternal;->canScheduleExactAlarms(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_68

    .line 501
    sget-object p0, Ljp/cygames/omotenashi/push/LocalNotificationPriority;->PRIORITY_HIGH:Ljp/cygames/omotenashi/push/LocalNotificationPriority;

    invoke-virtual {v1, p0}, Ljp/cygames/omotenashi/push/LocalNotificationPriority;->equals(Ljp/cygames/omotenashi/push/LocalNotificationPriority;)Z

    move-result p0

    if-eqz p0, :cond_60

    .line 502
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getTimeInMillis()J

    move-result-wide p0

    invoke-virtual {v2, v6, p0, p1, v0}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    goto :goto_84

    .line 504
    :cond_60
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getTimeInMillis()J

    move-result-wide p0

    invoke-virtual {v2, v6, p0, p1, v0}, Landroid/app/AlarmManager;->setExact(IJLandroid/app/PendingIntent;)V

    goto :goto_84

    .line 508
    :cond_68
    const-string p0, "Local Notification don\'t have SCHEDULE_EXACT_ALARM permission"

    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->i(Ljava/lang/String;)V

    .line 509
    sget-object p0, Ljp/cygames/omotenashi/push/LocalNotificationPriority;->PRIORITY_HIGH:Ljp/cygames/omotenashi/push/LocalNotificationPriority;

    invoke-virtual {v1, p0}, Ljp/cygames/omotenashi/push/LocalNotificationPriority;->equals(Ljp/cygames/omotenashi/push/LocalNotificationPriority;)Z

    move-result p0

    if-eqz p0, :cond_7d

    .line 510
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getTimeInMillis()J

    move-result-wide p0

    invoke-virtual {v2, v6, p0, p1, v0}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    goto :goto_84

    .line 512
    :cond_7d
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getTimeInMillis()J

    move-result-wide p0

    invoke-virtual {v2, v6, p0, p1, v0}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    :goto_84
    return-void

    .line 518
    :cond_85
    sget-object p0, Ljp/cygames/omotenashi/push/LocalNotificationPriority;->PRIORITY_HIGH:Ljp/cygames/omotenashi/push/LocalNotificationPriority;

    invoke-virtual {v1, p0}, Ljp/cygames/omotenashi/push/LocalNotificationPriority;->equals(Ljp/cygames/omotenashi/push/LocalNotificationPriority;)Z

    move-result p0

    if-eqz p0, :cond_9a

    .line 519
    const-string p0, "Local Notification HIGH"

    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->i(Ljava/lang/String;)V

    .line 520
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getTimeInMillis()J

    move-result-wide p0

    invoke-virtual {v2, v6, p0, p1, v0}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    goto :goto_a6

    .line 522
    :cond_9a
    const-string p0, "Local Notification NORMAL"

    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->i(Ljava/lang/String;)V

    .line 523
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getTimeInMillis()J

    move-result-wide p0

    invoke-virtual {v2, v6, p0, p1, v0}, Landroid/app/AlarmManager;->setExact(IJLandroid/app/PendingIntent;)V

    :catch_a6
    :goto_a6
    return-void
.end method

.method private sendUidAndTokenWithListener(Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/EventApiListener;)V
    .registers 6

    .line 302
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_1c

    .line 306
    :cond_d
    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal;->_token:Ljava/lang/String;

    .line 307
    iput-object p2, p0, Ljp/cygames/omotenashi/push/PushInternal;->_country:Ljava/lang/String;

    .line 309
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal;->pushApiQueue:Ljp/cygames/omotenashi/push/PushApiQueue;

    new-instance v1, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda9;

    invoke-direct {v1, p1, p2, p3}, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda9;-><init>(Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/EventApiListener;)V

    invoke-virtual {v0, v1}, Ljp/cygames/omotenashi/push/PushApiQueue;->append(Ljp/cygames/omotenashi/push/PendingPushApi;)V

    return-void

    .line 303
    :cond_1c
    :goto_1c
    const-string p3, "Invalid parameter: token = %s, country = %s (empty string)"

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p3, p1}, Ljp/cygames/omotenashi/core/OmoteLog;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static updateNotificationChannel(Landroid/content/Context;)V
    .registers 3

    .line 209
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_9

    .line 210
    invoke-static {p0}, Ljp/cygames/omotenashi/push/PushInternal;->createNotificationChannel(Landroid/content/Context;)V

    :cond_9
    return-void
.end method


# virtual methods
.method public getCallback()Ljp/cygames/omotenashi/push/PushCallback;
    .registers 2

    .line 98
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal;->_callback:Ljp/cygames/omotenashi/push/PushCallback;

    return-object v0
.end method

.method public getInitializedStatus()Ljp/cygames/omotenashi/push/InitializedStatus;
    .registers 3

    .line 142
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal;->firebaseApp:Lcom/google/firebase/FirebaseApp;

    if-nez v0, :cond_7

    .line 143
    sget-object v0, Ljp/cygames/omotenashi/push/InitializedStatus;->NOT_INITIALIZED:Ljp/cygames/omotenashi/push/InitializedStatus;

    return-object v0

    .line 145
    :cond_7
    const-string v1, "omo-fcm"

    invoke-virtual {v0}, Lcom/google/firebase/FirebaseApp;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 146
    sget-object v0, Ljp/cygames/omotenashi/push/InitializedStatus;->USER_INIT:Ljp/cygames/omotenashi/push/InitializedStatus;

    return-object v0

    .line 148
    :cond_16
    sget-object v0, Ljp/cygames/omotenashi/push/InitializedStatus;->AUTO_INIT:Ljp/cygames/omotenashi/push/InitializedStatus;

    return-object v0
.end method

.method public initialize(Landroid/content/Context;Lcom/google/firebase/FirebaseOptions;Ljp/cygames/omotenashi/push/PushCallback;Ljp/cygames/omotenashi/core/Omotenashi;)V
    .registers 5

    .line 107
    iput-object p3, p0, Ljp/cygames/omotenashi/push/PushInternal;->_callback:Ljp/cygames/omotenashi/push/PushCallback;

    .line 108
    iget-object p3, p0, Ljp/cygames/omotenashi/push/PushInternal;->firebaseApp:Lcom/google/firebase/FirebaseApp;

    if-nez p3, :cond_2a

    if-eqz p2, :cond_11

    .line 112
    :try_start_8
    const-string p3, "omo-fcm"

    invoke-static {p1, p2, p3}, Lcom/google/firebase/FirebaseApp;->initializeApp(Landroid/content/Context;Lcom/google/firebase/FirebaseOptions;Ljava/lang/String;)Lcom/google/firebase/FirebaseApp;

    move-result-object p2

    iput-object p2, p0, Ljp/cygames/omotenashi/push/PushInternal;->firebaseApp:Lcom/google/firebase/FirebaseApp;

    goto :goto_2a

    .line 115
    :cond_11
    invoke-static {}, Lcom/google/firebase/FirebaseApp;->getInstance()Lcom/google/firebase/FirebaseApp;

    move-result-object p2

    iput-object p2, p0, Ljp/cygames/omotenashi/push/PushInternal;->firebaseApp:Lcom/google/firebase/FirebaseApp;
    :try_end_17
    .catch Ljava/lang/IllegalStateException; {:try_start_8 .. :try_end_17} :catch_18

    goto :goto_2a

    :catch_18
    move-exception p2

    .line 120
    invoke-virtual {p2}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_21

    .line 121
    const-string p2, "no message"

    :cond_21
    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "Firebase initialize error: %s"

    invoke-static {p3, p2}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 124
    :cond_2a
    :goto_2a
    invoke-static {p1}, Ljp/cygames/omotenashi/push/PushInternal;->updateNotificationChannel(Landroid/content/Context;)V

    .line 127
    invoke-direct {p0, p1}, Ljp/cygames/omotenashi/push/PushInternal;->registerOrignalBroadcastReceiver(Landroid/content/Context;)V

    .line 130
    iget-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal;->pushApiQueue:Ljp/cygames/omotenashi/push/PushApiQueue;

    invoke-virtual {p1, p4}, Ljp/cygames/omotenashi/push/PushApiQueue;->dequeAll(Ljp/cygames/omotenashi/core/Omotenashi;)V

    return-void
.end method

.method public isInitialized()Z
    .registers 2

    .line 137
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal;->firebaseApp:Lcom/google/firebase/FirebaseApp;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public isNewToken(Ljava/lang/String;)Z
    .registers 3

    .line 753
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal;->_token:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public isRemoteNotificationEnabled(Landroid/content/Context;)Z
    .registers 2

    .line 227
    invoke-static {p1}, Ljp/cygames/omotenashi/push/PushPreference;->isNotificationsEnabled(Landroid/content/Context;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$processIntent$11$jp-cygames-omotenashi-push-PushInternal(Ljp/cygames/omotenashi/push/PushRemoteDataModel;Lorg/json/JSONObject;)V
    .registers 4

    .line 617
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal;->_callback:Ljp/cygames/omotenashi/push/PushCallback;

    invoke-interface {v0, p1, p2}, Ljp/cygames/omotenashi/push/PushCallback;->onLaunchFromRemotePushNotification(Ljp/cygames/omotenashi/push/PushRemoteDataModel;Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$processIntent$13$jp-cygames-omotenashi-push-PushInternal(Ljp/cygames/omotenashi/push/PushLocalDataModel;)V
    .registers 3

    .line 641
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal;->_callback:Ljp/cygames/omotenashi/push/PushCallback;

    invoke-interface {v0, p1}, Ljp/cygames/omotenashi/push/PushCallback;->onLaunchFromLocalNotification(Ljp/cygames/omotenashi/push/PushLocalDataModel;)V

    return-void
.end method

.method synthetic lambda$registerTokenToOmotenashi$3$jp-cygames-omotenashi-push-PushInternal(Ljava/lang/String;)V
    .registers 3

    .line 267
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal;->_callback:Ljp/cygames/omotenashi/push/PushCallback;

    invoke-interface {v0, p1}, Ljp/cygames/omotenashi/push/PushCallback;->onRegistrationTokenReceived(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$sendIsEnablePush$4$jp-cygames-omotenashi-push-PushInternal(Z)V
    .registers 3

    .line 289
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal;->_callback:Ljp/cygames/omotenashi/push/PushCallback;

    invoke-static {p1}, Ljp/cygames/omotenashi/push/PushCallback$Result;->getResult(Z)Ljp/cygames/omotenashi/push/PushCallback$Result;

    move-result-object p1

    invoke-interface {v0, p1}, Ljp/cygames/omotenashi/push/PushCallback;->onNotificationEnableChanged(Ljp/cygames/omotenashi/push/PushCallback$Result;)V

    return-void
.end method

.method synthetic lambda$sendIsEnablePush$5$jp-cygames-omotenashi-push-PushInternal(ZZ)V
    .registers 4

    .line 287
    iget-object p2, p0, Ljp/cygames/omotenashi/push/PushInternal;->_callback:Ljp/cygames/omotenashi/push/PushCallback;

    if-eqz p2, :cond_15

    .line 288
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 289
    new-instance v0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p1}, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda12;-><init>(Ljp/cygames/omotenashi/push/PushInternal;Z)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_15
    return-void
.end method

.method synthetic lambda$sendIsEnablePush$6$jp-cygames-omotenashi-push-PushInternal(ZLjp/cygames/omotenashi/core/Omotenashi;)V
    .registers 4

    .line 286
    new-instance v0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1}, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda10;-><init>(Ljp/cygames/omotenashi/push/PushInternal;Z)V

    invoke-virtual {p2, p1, v0}, Ljp/cygames/omotenashi/core/Omotenashi;->sendIsEnablePush(ZLjp/cygames/omotenashi/core/EventApiListener;)V

    return-void
.end method

.method synthetic lambda$setNotificationsEnabled$0$jp-cygames-omotenashi-push-PushInternal(Z)V
    .registers 3

    .line 221
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal;->_callback:Ljp/cygames/omotenashi/push/PushCallback;

    invoke-static {p1}, Ljp/cygames/omotenashi/push/PushCallback$Result;->getResult(Z)Ljp/cygames/omotenashi/push/PushCallback$Result;

    move-result-object p1

    invoke-interface {v0, p1}, Ljp/cygames/omotenashi/push/PushCallback;->onNotificationEnableChanged(Ljp/cygames/omotenashi/push/PushCallback$Result;)V

    return-void
.end method

.method synthetic lambda$setNotificationsEnabled$1$jp-cygames-omotenashi-push-PushInternal(Z)V
    .registers 4

    .line 219
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal;->_callback:Ljp/cygames/omotenashi/push/PushCallback;

    if-eqz v0, :cond_15

    .line 220
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 221
    new-instance v1, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda7;-><init>(Ljp/cygames/omotenashi/push/PushInternal;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_15
    return-void
.end method

.method synthetic lambda$setNotificationsEnabled$2$jp-cygames-omotenashi-push-PushInternal(ZLjp/cygames/omotenashi/core/Omotenashi;)V
    .registers 4

    .line 218
    new-instance v0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda11;-><init>(Ljp/cygames/omotenashi/push/PushInternal;)V

    invoke-virtual {p2, p1, v0}, Ljp/cygames/omotenashi/core/Omotenashi;->sendIsEnablePush(ZLjp/cygames/omotenashi/core/EventApiListener;)V

    return-void
.end method

.method synthetic lambda$startPush$9$jp-cygames-omotenashi-push-PushInternal(Ljava/lang/String;)V
    .registers 2

    .line 326
    invoke-virtual {p0, p1}, Ljp/cygames/omotenashi/push/PushInternal;->updateCountry(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$updateCountry$10$jp-cygames-omotenashi-push-PushInternal(Ljava/lang/String;)V
    .registers 4

    .line 337
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal;->firebaseApp:Lcom/google/firebase/FirebaseApp;

    if-nez v0, :cond_a

    .line 339
    const-string p1, "Firebase is not initialized."

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    return-void

    .line 342
    :cond_a
    const-class v1, Lcom/google/firebase/messaging/FirebaseMessaging;

    invoke-virtual {v0, v1}, Lcom/google/firebase/FirebaseApp;->get(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/firebase/messaging/FirebaseMessaging;

    if-nez v0, :cond_1a

    .line 344
    const-string p1, "FirebaseMessaging is not initialized."

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    return-void

    .line 347
    :cond_1a
    invoke-virtual {v0}, Lcom/google/firebase/messaging/FirebaseMessaging;->getToken()Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v1, Ljp/cygames/omotenashi/push/PushInternal$1;

    invoke-direct {v1, p0, p1}, Ljp/cygames/omotenashi/push/PushInternal$1;-><init>(Ljp/cygames/omotenashi/push/PushInternal;Ljava/lang/String;)V

    .line 348
    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method processIntent(Landroid/content/Context;)V
    .registers 7

    .line 591
    const-string v0, "extra"

    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushInternal;->_callback:Ljp/cygames/omotenashi/push/PushCallback;

    if-nez v1, :cond_c

    .line 592
    const-string p1, "PushInternal is not initialized."

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->w(Ljava/lang/String;)V

    return-void

    .line 597
    :cond_c
    invoke-static {p1}, Ljp/cygames/omotenashi/push/PushInternal;->doRescheduleOnExactAlarmPermissionStateChanged(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-static {p1}, Ljp/cygames/omotenashi/push/PushPreference;->isNeedToReScheduleLocalNotification(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 598
    invoke-static {p1}, Ljp/cygames/omotenashi/push/PushInternal;->rescheduleLocalNotification(Landroid/content/Context;)V

    .line 602
    :cond_1b
    invoke-static {}, Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;->getInstance()Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;

    move-result-object v1

    invoke-virtual {v1}, Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;->popIntent()Landroid/content/Intent;

    move-result-object v1

    if-nez v1, :cond_2b

    .line 604
    const-string p1, "Application is not launched by notification."

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->v(Ljava/lang/String;)V

    return-void

    .line 608
    :cond_2b
    const-string v2, "action"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 609
    invoke-static {v2}, Ljp/cygames/omotenashi/push/NotificationType;->getNotificationTypeFromAction(Ljava/lang/String;)Ljp/cygames/omotenashi/push/NotificationType$Type;

    move-result-object v2

    .line 610
    sget-object v3, Ljp/cygames/omotenashi/push/NotificationType$Type;->Remote:Ljp/cygames/omotenashi/push/NotificationType$Type;

    const-string v4, "Notification ID (%s) should be an integer."

    if-ne v2, v3, :cond_96

    .line 611
    invoke-virtual {v1}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Application is launched by remote notification: %s"

    invoke-static {v3, v2}, Ljp/cygames/omotenashi/core/OmoteLog;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 613
    :try_start_48
    invoke-virtual {v1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_ea

    .line 614
    new-instance v2, Lorg/json/JSONObject;

    invoke-virtual {v1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 615
    new-instance v0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;

    invoke-direct {v0, v2}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;-><init>(Lorg/json/JSONObject;)V

    .line 616
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 617
    new-instance v3, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda13;

    invoke-direct {v3, p0, v0, v2}, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda13;-><init>(Ljp/cygames/omotenashi/push/PushInternal;Ljp/cygames/omotenashi/push/PushRemoteDataModel;Lorg/json/JSONObject;)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_6d
    .catch Lorg/json/JSONException; {:try_start_48 .. :try_end_6d} :catch_91
    .catch Ljava/text/ParseException; {:try_start_48 .. :try_end_6d} :catch_8f

    .line 619
    :try_start_6d
    invoke-virtual {v0}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getNotificationId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-direct {p0, p1, v1}, Ljp/cygames/omotenashi/push/PushInternal;->removeNotification(Landroid/content/Context;I)V
    :try_end_78
    .catch Ljava/lang/NumberFormatException; {:try_start_6d .. :try_end_78} :catch_79
    .catch Lorg/json/JSONException; {:try_start_6d .. :try_end_78} :catch_91
    .catch Ljava/text/ParseException; {:try_start_6d .. :try_end_78} :catch_8f

    goto :goto_84

    .line 622
    :catch_79
    :try_start_79
    invoke-virtual {v0}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getNotificationId()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v4, p1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 626
    :goto_84
    iget-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal;->pushApiQueue:Ljp/cygames/omotenashi/push/PushApiQueue;

    new-instance v1, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda1;-><init>(Ljp/cygames/omotenashi/push/PushRemoteDataModel;)V

    invoke-virtual {p1, v1}, Ljp/cygames/omotenashi/push/PushApiQueue;->append(Ljp/cygames/omotenashi/push/PendingPushApi;)V
    :try_end_8e
    .catch Lorg/json/JSONException; {:try_start_79 .. :try_end_8e} :catch_91
    .catch Ljava/text/ParseException; {:try_start_79 .. :try_end_8e} :catch_8f

    goto :goto_ea

    :catch_8f
    move-exception p1

    goto :goto_92

    :catch_91
    move-exception p1

    .line 633
    :goto_92
    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->printStackTrace(Ljava/lang/Throwable;)V

    goto :goto_ea

    .line 635
    :cond_96
    sget-object v0, Ljp/cygames/omotenashi/push/NotificationType$Type;->Local:Ljp/cygames/omotenashi/push/NotificationType$Type;

    if-ne v2, v0, :cond_e5

    .line 636
    invoke-virtual {v1}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "Application is launched by local notification: %s"

    invoke-static {v2, v0}, Ljp/cygames/omotenashi/core/OmoteLog;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 638
    :try_start_a7
    new-instance v0, Lorg/json/JSONObject;

    const-string v2, "envelop"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 639
    new-instance v1, Ljp/cygames/omotenashi/push/PushLocalDataModel;

    invoke-direct {v1, v0}, Ljp/cygames/omotenashi/push/PushLocalDataModel;-><init>(Lorg/json/JSONObject;)V

    .line 640
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 641
    new-instance v2, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v1}, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda2;-><init>(Ljp/cygames/omotenashi/push/PushInternal;Ljp/cygames/omotenashi/push/PushLocalDataModel;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_c8
    .catch Lorg/json/JSONException; {:try_start_a7 .. :try_end_c8} :catch_e0

    .line 643
    :try_start_c8
    invoke-virtual {v1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getNotificationId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, p1, v0}, Ljp/cygames/omotenashi/push/PushInternal;->removeNotification(Landroid/content/Context;I)V
    :try_end_d3
    .catch Ljava/lang/NumberFormatException; {:try_start_c8 .. :try_end_d3} :catch_d4
    .catch Lorg/json/JSONException; {:try_start_c8 .. :try_end_d3} :catch_e0

    goto :goto_ea

    .line 646
    :catch_d4
    :try_start_d4
    invoke-virtual {v1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getNotificationId()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v4, p1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_df
    .catch Lorg/json/JSONException; {:try_start_d4 .. :try_end_df} :catch_e0

    goto :goto_ea

    :catch_e0
    move-exception p1

    .line 649
    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->printStackTrace(Ljava/lang/Throwable;)V

    goto :goto_ea

    .line 652
    :cond_e5
    const-string p1, "PushInternal Invalid NotificationType"

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    :cond_ea
    :goto_ea
    return-void
.end method

.method registerTokenToOmotenashi(Ljava/lang/String;)V
    .registers 4

    .line 265
    invoke-virtual {p0, p1}, Ljp/cygames/omotenashi/push/PushInternal;->isNewToken(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal;->_callback:Ljp/cygames/omotenashi/push/PushCallback;

    if-eqz v0, :cond_1b

    .line 266
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 267
    new-instance v1, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda6;-><init>(Ljp/cygames/omotenashi/push/PushInternal;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 270
    :cond_1b
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal;->_country:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 271
    const-string p1, "\u56fd\u3092\u767b\u9332\u3059\u308b\u524d\u306b\u30c8\u30fc\u30af\u30f3\u3092\u767b\u9332\u3057\u3088\u3046\u3068\u3057\u3066\u3044\u307e\u3059\u3002\u30ad\u30e3\u30f3\u30bb\u30eb\u3057\u307e\u3057\u305f\u3002"

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    return-void

    .line 276
    :cond_29
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal;->_country:Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Ljp/cygames/omotenashi/push/PushInternal;->sendUidAndToken(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public sendIsEnablePush(Z)V
    .registers 4

    .line 285
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal;->pushApiQueue:Ljp/cygames/omotenashi/push/PushApiQueue;

    new-instance v1, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda8;-><init>(Ljp/cygames/omotenashi/push/PushInternal;Z)V

    invoke-virtual {v0, v1}, Ljp/cygames/omotenashi/push/PushApiQueue;->append(Ljp/cygames/omotenashi/push/PendingPushApi;)V

    return-void
.end method

.method public sendUidAndToken(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    .line 296
    invoke-direct {p0, p1, p2, v0}, Ljp/cygames/omotenashi/push/PushInternal;->sendUidAndTokenWithListener(Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/EventApiListener;)V

    return-void
.end method

.method public setNotificationsEnabled(Landroid/content/Context;Z)V
    .registers 4

    .line 215
    invoke-static {p1, p2}, Ljp/cygames/omotenashi/push/PushPreference;->setNotificationsEnabled(Landroid/content/Context;Z)V

    .line 218
    iget-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal;->pushApiQueue:Ljp/cygames/omotenashi/push/PushApiQueue;

    new-instance v0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p2}, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda3;-><init>(Ljp/cygames/omotenashi/push/PushInternal;Z)V

    invoke-virtual {p1, v0}, Ljp/cygames/omotenashi/push/PushApiQueue;->append(Ljp/cygames/omotenashi/push/PendingPushApi;)V

    return-void
.end method

.method startPush(Ljava/lang/String;)V
    .registers 6

    .line 325
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 326
    new-instance v1, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda5;-><init>(Ljp/cygames/omotenashi/push/PushInternal;Ljava/lang/String;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method updateCountry(Ljava/lang/String;)V
    .registers 4

    .line 335
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 336
    new-instance v1, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda0;-><init>(Ljp/cygames/omotenashi/push/PushInternal;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushInternal.AnonymousClass1 (jp.cygames.omotenashi.push.PushInternal$1)
.class Ljp/cygames/omotenashi/push/PushInternal$1;
.super Ljp/cygames/omotenashi/push/PushInternal$OnCompleteInstallListener;
.source "PushInternal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/cygames/omotenashi/push/PushInternal;->lambda$updateCountry$10$jp-cygames-omotenashi-push-PushInternal(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ljp/cygames/omotenashi/push/PushInternal;

.field final synthetic val$country:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljp/cygames/omotenashi/push/PushInternal;Ljava/lang/String;)V
    .registers 3

    .line 348
    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal$1;->this$0:Ljp/cygames/omotenashi/push/PushInternal;

    iput-object p2, p0, Ljp/cygames/omotenashi/push/PushInternal$1;->val$country:Ljava/lang/String;

    invoke-direct {p0}, Ljp/cygames/omotenashi/push/PushInternal$OnCompleteInstallListener;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onTokenReceived$0$jp-cygames-omotenashi-push-PushInternal$1(Ljava/lang/String;)V
    .registers 3

    .line 354
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$1;->this$0:Ljp/cygames/omotenashi/push/PushInternal;

    invoke-static {v0}, Ljp/cygames/omotenashi/push/PushInternal;->access$200(Ljp/cygames/omotenashi/push/PushInternal;)Ljp/cygames/omotenashi/push/PushCallback;

    move-result-object v0

    invoke-interface {v0, p1}, Ljp/cygames/omotenashi/push/PushCallback;->onRegistrationTokenReceived(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onTokenReceived$1$jp-cygames-omotenashi-push-PushInternal$1(Z)V
    .registers 3

    .line 359
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$1;->this$0:Ljp/cygames/omotenashi/push/PushInternal;

    invoke-static {v0}, Ljp/cygames/omotenashi/push/PushInternal;->access$200(Ljp/cygames/omotenashi/push/PushInternal;)Ljp/cygames/omotenashi/push/PushCallback;

    move-result-object v0

    invoke-static {p1}, Ljp/cygames/omotenashi/push/PushCallback$Result;->getResult(Z)Ljp/cygames/omotenashi/push/PushCallback$Result;

    move-result-object p1

    invoke-interface {v0, p1}, Ljp/cygames/omotenashi/push/PushCallback;->onNotificationCountryChanged(Ljp/cygames/omotenashi/push/PushCallback$Result;)V

    return-void
.end method

.method synthetic lambda$onTokenReceived$2$jp-cygames-omotenashi-push-PushInternal$1(Z)V
    .registers 4

    .line 357
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$1;->this$0:Ljp/cygames/omotenashi/push/PushInternal;

    invoke-static {v0}, Ljp/cygames/omotenashi/push/PushInternal;->access$200(Ljp/cygames/omotenashi/push/PushInternal;)Ljp/cygames/omotenashi/push/PushCallback;

    move-result-object v0

    if-eqz v0, :cond_19

    .line 358
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 359
    new-instance v1, Ljp/cygames/omotenashi/push/PushInternal$1$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Ljp/cygames/omotenashi/push/PushInternal$1$$ExternalSyntheticLambda2;-><init>(Ljp/cygames/omotenashi/push/PushInternal$1;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_19
    return-void
.end method

.method protected onTokenReceived(Ljava/lang/String;)V
    .registers 5

    .line 352
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$1;->this$0:Ljp/cygames/omotenashi/push/PushInternal;

    invoke-virtual {v0, p1}, Ljp/cygames/omotenashi/push/PushInternal;->isNewToken(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$1;->this$0:Ljp/cygames/omotenashi/push/PushInternal;

    invoke-static {v0}, Ljp/cygames/omotenashi/push/PushInternal;->access$200(Ljp/cygames/omotenashi/push/PushInternal;)Ljp/cygames/omotenashi/push/PushCallback;

    move-result-object v0

    if-eqz v0, :cond_21

    .line 353
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 354
    new-instance v1, Ljp/cygames/omotenashi/push/PushInternal$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Ljp/cygames/omotenashi/push/PushInternal$1$$ExternalSyntheticLambda0;-><init>(Ljp/cygames/omotenashi/push/PushInternal$1;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 356
    :cond_21
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$1;->this$0:Ljp/cygames/omotenashi/push/PushInternal;

    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushInternal$1;->val$country:Ljava/lang/String;

    new-instance v2, Ljp/cygames/omotenashi/push/PushInternal$1$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Ljp/cygames/omotenashi/push/PushInternal$1$$ExternalSyntheticLambda1;-><init>(Ljp/cygames/omotenashi/push/PushInternal$1;)V

    invoke-static {v0, p1, v1, v2}, Ljp/cygames/omotenashi/push/PushInternal;->access$300(Ljp/cygames/omotenashi/push/PushInternal;Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/EventApiListener;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushInternal$1$$ExternalSyntheticLambda0 (jp.cygames.omotenashi.push.PushInternal$1$$ExternalSyntheticLambda0)
.class public final synthetic Ljp/cygames/omotenashi/push/PushInternal$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/push/PushInternal$1;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/push/PushInternal$1;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal$1$$ExternalSyntheticLambda0;->f$0:Ljp/cygames/omotenashi/push/PushInternal$1;

    iput-object p2, p0, Ljp/cygames/omotenashi/push/PushInternal$1$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$1$$ExternalSyntheticLambda0;->f$0:Ljp/cygames/omotenashi/push/PushInternal$1;

    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushInternal$1$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljp/cygames/omotenashi/push/PushInternal$1;->lambda$onTokenReceived$0$jp-cygames-omotenashi-push-PushInternal$1(Ljava/lang/String;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushInternal$1$$ExternalSyntheticLambda1 (jp.cygames.omotenashi.push.PushInternal$1$$ExternalSyntheticLambda1)
.class public final synthetic Ljp/cygames/omotenashi/push/PushInternal$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljp/cygames/omotenashi/core/EventApiListener;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/push/PushInternal$1;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/push/PushInternal$1;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal$1$$ExternalSyntheticLambda1;->f$0:Ljp/cygames/omotenashi/push/PushInternal$1;

    return-void
.end method


# virtual methods
.method public final onRequestResult(Z)V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$1$$ExternalSyntheticLambda1;->f$0:Ljp/cygames/omotenashi/push/PushInternal$1;

    invoke-virtual {v0, p1}, Ljp/cygames/omotenashi/push/PushInternal$1;->lambda$onTokenReceived$2$jp-cygames-omotenashi-push-PushInternal$1(Z)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushInternal$1$$ExternalSyntheticLambda2 (jp.cygames.omotenashi.push.PushInternal$1$$ExternalSyntheticLambda2)
.class public final synthetic Ljp/cygames/omotenashi/push/PushInternal$1$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/push/PushInternal$1;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/push/PushInternal$1;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal$1$$ExternalSyntheticLambda2;->f$0:Ljp/cygames/omotenashi/push/PushInternal$1;

    iput-boolean p2, p0, Ljp/cygames/omotenashi/push/PushInternal$1$$ExternalSyntheticLambda2;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$1$$ExternalSyntheticLambda2;->f$0:Ljp/cygames/omotenashi/push/PushInternal$1;

    iget-boolean v1, p0, Ljp/cygames/omotenashi/push/PushInternal$1$$ExternalSyntheticLambda2;->f$1:Z

    invoke-virtual {v0, v1}, Ljp/cygames/omotenashi/push/PushInternal$1;->lambda$onTokenReceived$1$jp-cygames-omotenashi-push-PushInternal$1(Z)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushInternal.OnCompleteInstallListener (jp.cygames.omotenashi.push.PushInternal$OnCompleteInstallListener)
.class abstract Ljp/cygames/omotenashi/push/PushInternal$OnCompleteInstallListener;
.super Ljava/lang/Object;
.source "PushInternal.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/push/PushInternal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "OnCompleteInstallListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/tasks/OnCompleteListener<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 233
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onComplete$0$jp-cygames-omotenashi-push-PushInternal$OnCompleteInstallListener(Lcom/google/android/gms/tasks/Task;)V
    .registers 3

    .line 239
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_11

    .line 240
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    .line 241
    invoke-virtual {p0, p1}, Ljp/cygames/omotenashi/push/PushInternal$OnCompleteInstallListener;->onTokenReceived(Ljava/lang/String;)V

    :cond_11
    return-void
.end method

.method public onComplete(Lcom/google/android/gms/tasks/Task;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/tasks/Task<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 236
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 237
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 238
    new-instance v1, Ljp/cygames/omotenashi/push/PushInternal$OnCompleteInstallListener$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Ljp/cygames/omotenashi/push/PushInternal$OnCompleteInstallListener$$ExternalSyntheticLambda0;-><init>(Ljp/cygames/omotenashi/push/PushInternal$OnCompleteInstallListener;Lcom/google/android/gms/tasks/Task;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_35

    .line 245
    :cond_18
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getException()Ljava/lang/Exception;

    move-result-object p1

    if-nez p1, :cond_24

    .line 247
    const-string p1, "FCM token is not registered."

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    goto :goto_35

    .line 249
    :cond_24
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2c

    .line 250
    const-string p1, "no message"

    :cond_2c
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "FCM token is not registered. (%s)"

    invoke-static {v0, p1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_35
    return-void
.end method

.method protected abstract onTokenReceived(Ljava/lang/String;)V
.end method

###### Class jp.cygames.omotenashi.push.PushInternal$OnCompleteInstallListener$$ExternalSyntheticLambda0 (jp.cygames.omotenashi.push.PushInternal$OnCompleteInstallListener$$ExternalSyntheticLambda0)
.class public final synthetic Ljp/cygames/omotenashi/push/PushInternal$OnCompleteInstallListener$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/push/PushInternal$OnCompleteInstallListener;

.field public final synthetic f$1:Lcom/google/android/gms/tasks/Task;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/push/PushInternal$OnCompleteInstallListener;Lcom/google/android/gms/tasks/Task;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal$OnCompleteInstallListener$$ExternalSyntheticLambda0;->f$0:Ljp/cygames/omotenashi/push/PushInternal$OnCompleteInstallListener;

    iput-object p2, p0, Ljp/cygames/omotenashi/push/PushInternal$OnCompleteInstallListener$$ExternalSyntheticLambda0;->f$1:Lcom/google/android/gms/tasks/Task;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$OnCompleteInstallListener$$ExternalSyntheticLambda0;->f$0:Ljp/cygames/omotenashi/push/PushInternal$OnCompleteInstallListener;

    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushInternal$OnCompleteInstallListener$$ExternalSyntheticLambda0;->f$1:Lcom/google/android/gms/tasks/Task;

    invoke-virtual {v0, v1}, Ljp/cygames/omotenashi/push/PushInternal$OnCompleteInstallListener;->lambda$onComplete$0$jp-cygames-omotenashi-push-PushInternal$OnCompleteInstallListener(Lcom/google/android/gms/tasks/Task;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushInternal.PushHolder (jp.cygames.omotenashi.push.PushInternal$PushHolder)
.class Ljp/cygames/omotenashi/push/PushInternal$PushHolder;
.super Ljava/lang/Object;
.source "PushInternal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/push/PushInternal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PushHolder"
.end annotation


# static fields
.field private static final instance:Ljp/cygames/omotenashi/push/PushInternal;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 71
    new-instance v0, Ljp/cygames/omotenashi/push/PushInternal;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljp/cygames/omotenashi/push/PushInternal;-><init>(Ljp/cygames/omotenashi/push/PushInternal$1;)V

    sput-object v0, Ljp/cygames/omotenashi/push/PushInternal$PushHolder;->instance:Ljp/cygames/omotenashi/push/PushInternal;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Ljp/cygames/omotenashi/push/PushInternal;
    .registers 1

    .line 70
    sget-object v0, Ljp/cygames/omotenashi/push/PushInternal$PushHolder;->instance:Ljp/cygames/omotenashi/push/PushInternal;

    return-object v0
.end method

###### Class jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda0 (jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda0)
.class public final synthetic Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/push/PushInternal;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/push/PushInternal;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda0;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    iput-object p2, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda0;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljp/cygames/omotenashi/push/PushInternal;->lambda$updateCountry$10$jp-cygames-omotenashi-push-PushInternal(Ljava/lang/String;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda1 (jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda1)
.class public final synthetic Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljp/cygames/omotenashi/push/PendingPushApi;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/push/PushRemoteDataModel;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/push/PushRemoteDataModel;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda1;->f$0:Ljp/cygames/omotenashi/push/PushRemoteDataModel;

    return-void
.end method


# virtual methods
.method public final call(Ljp/cygames/omotenashi/core/Omotenashi;)V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda1;->f$0:Ljp/cygames/omotenashi/push/PushRemoteDataModel;

    invoke-static {v0, p1}, Ljp/cygames/omotenashi/push/PushInternal;->lambda$processIntent$12(Ljp/cygames/omotenashi/push/PushRemoteDataModel;Ljp/cygames/omotenashi/core/Omotenashi;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda10 (jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda10)
.class public final synthetic Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljp/cygames/omotenashi/core/EventApiListener;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/push/PushInternal;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/push/PushInternal;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda10;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    iput-boolean p2, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda10;->f$1:Z

    return-void
.end method


# virtual methods
.method public final onRequestResult(Z)V
    .registers 4

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda10;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    iget-boolean v1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda10;->f$1:Z

    invoke-virtual {v0, v1, p1}, Ljp/cygames/omotenashi/push/PushInternal;->lambda$sendIsEnablePush$5$jp-cygames-omotenashi-push-PushInternal(ZZ)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda11 (jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda11)
.class public final synthetic Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljp/cygames/omotenashi/core/EventApiListener;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/push/PushInternal;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/push/PushInternal;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda11;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    return-void
.end method


# virtual methods
.method public final onRequestResult(Z)V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda11;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    invoke-virtual {v0, p1}, Ljp/cygames/omotenashi/push/PushInternal;->lambda$setNotificationsEnabled$1$jp-cygames-omotenashi-push-PushInternal(Z)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda12 (jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda12)
.class public final synthetic Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/push/PushInternal;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/push/PushInternal;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda12;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    iput-boolean p2, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda12;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda12;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    iget-boolean v1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda12;->f$1:Z

    invoke-virtual {v0, v1}, Ljp/cygames/omotenashi/push/PushInternal;->lambda$sendIsEnablePush$4$jp-cygames-omotenashi-push-PushInternal(Z)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda13 (jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda13)
.class public final synthetic Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/push/PushInternal;

.field public final synthetic f$1:Ljp/cygames/omotenashi/push/PushRemoteDataModel;

.field public final synthetic f$2:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/push/PushInternal;Ljp/cygames/omotenashi/push/PushRemoteDataModel;Lorg/json/JSONObject;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda13;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    iput-object p2, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda13;->f$1:Ljp/cygames/omotenashi/push/PushRemoteDataModel;

    iput-object p3, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda13;->f$2:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda13;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda13;->f$1:Ljp/cygames/omotenashi/push/PushRemoteDataModel;

    iget-object v2, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda13;->f$2:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2}, Ljp/cygames/omotenashi/push/PushInternal;->lambda$processIntent$11$jp-cygames-omotenashi-push-PushInternal(Ljp/cygames/omotenashi/push/PushRemoteDataModel;Lorg/json/JSONObject;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda2 (jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda2)
.class public final synthetic Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/push/PushInternal;

.field public final synthetic f$1:Ljp/cygames/omotenashi/push/PushLocalDataModel;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/push/PushInternal;Ljp/cygames/omotenashi/push/PushLocalDataModel;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda2;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    iput-object p2, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda2;->f$1:Ljp/cygames/omotenashi/push/PushLocalDataModel;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda2;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda2;->f$1:Ljp/cygames/omotenashi/push/PushLocalDataModel;

    invoke-virtual {v0, v1}, Ljp/cygames/omotenashi/push/PushInternal;->lambda$processIntent$13$jp-cygames-omotenashi-push-PushInternal(Ljp/cygames/omotenashi/push/PushLocalDataModel;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda3 (jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda3)
.class public final synthetic Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljp/cygames/omotenashi/push/PendingPushApi;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/push/PushInternal;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/push/PushInternal;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda3;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    iput-boolean p2, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda3;->f$1:Z

    return-void
.end method


# virtual methods
.method public final call(Ljp/cygames/omotenashi/core/Omotenashi;)V
    .registers 4

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda3;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    iget-boolean v1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda3;->f$1:Z

    invoke-virtual {v0, v1, p1}, Ljp/cygames/omotenashi/push/PushInternal;->lambda$setNotificationsEnabled$2$jp-cygames-omotenashi-push-PushInternal(ZLjp/cygames/omotenashi/core/Omotenashi;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda4 (jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda4)
.class public final synthetic Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/core/Omotenashi;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljp/cygames/omotenashi/core/EventApiListener;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/core/Omotenashi;Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/EventApiListener;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda4;->f$0:Ljp/cygames/omotenashi/core/Omotenashi;

    iput-object p2, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    iput-object p3, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    iput-object p4, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda4;->f$3:Ljp/cygames/omotenashi/core/EventApiListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda4;->f$0:Ljp/cygames/omotenashi/core/Omotenashi;

    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    iget-object v2, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    iget-object v3, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda4;->f$3:Ljp/cygames/omotenashi/core/EventApiListener;

    invoke-static {v0, v1, v2, v3}, Ljp/cygames/omotenashi/push/PushInternal;->lambda$sendUidAndTokenWithListener$7(Ljp/cygames/omotenashi/core/Omotenashi;Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/EventApiListener;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda5 (jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda5)
.class public final synthetic Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/push/PushInternal;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/push/PushInternal;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda5;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    iput-object p2, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda5;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljp/cygames/omotenashi/push/PushInternal;->lambda$startPush$9$jp-cygames-omotenashi-push-PushInternal(Ljava/lang/String;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda6 (jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda6)
.class public final synthetic Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/push/PushInternal;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/push/PushInternal;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda6;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    iput-object p2, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda6;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda6;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda6;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljp/cygames/omotenashi/push/PushInternal;->lambda$registerTokenToOmotenashi$3$jp-cygames-omotenashi-push-PushInternal(Ljava/lang/String;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda7 (jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda7)
.class public final synthetic Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/push/PushInternal;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/push/PushInternal;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda7;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    iput-boolean p2, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda7;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda7;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    iget-boolean v1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda7;->f$1:Z

    invoke-virtual {v0, v1}, Ljp/cygames/omotenashi/push/PushInternal;->lambda$setNotificationsEnabled$0$jp-cygames-omotenashi-push-PushInternal(Z)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda8 (jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda8)
.class public final synthetic Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljp/cygames/omotenashi/push/PendingPushApi;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/push/PushInternal;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/push/PushInternal;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda8;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    iput-boolean p2, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda8;->f$1:Z

    return-void
.end method


# virtual methods
.method public final call(Ljp/cygames/omotenashi/core/Omotenashi;)V
    .registers 4

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda8;->f$0:Ljp/cygames/omotenashi/push/PushInternal;

    iget-boolean v1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda8;->f$1:Z

    invoke-virtual {v0, v1, p1}, Ljp/cygames/omotenashi/push/PushInternal;->lambda$sendIsEnablePush$6$jp-cygames-omotenashi-push-PushInternal(ZLjp/cygames/omotenashi/core/Omotenashi;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda9 (jp.cygames.omotenashi.push.PushInternal$$ExternalSyntheticLambda9)
.class public final synthetic Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljp/cygames/omotenashi/push/PendingPushApi;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljp/cygames/omotenashi/core/EventApiListener;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/EventApiListener;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda9;->f$0:Ljava/lang/String;

    iput-object p2, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda9;->f$1:Ljava/lang/String;

    iput-object p3, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda9;->f$2:Ljp/cygames/omotenashi/core/EventApiListener;

    return-void
.end method


# virtual methods
.method public final call(Ljp/cygames/omotenashi/core/Omotenashi;)V
    .registers 5

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda9;->f$0:Ljava/lang/String;

    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda9;->f$1:Ljava/lang/String;

    iget-object v2, p0, Ljp/cygames/omotenashi/push/PushInternal$$ExternalSyntheticLambda9;->f$2:Ljp/cygames/omotenashi/core/EventApiListener;

    invoke-static {v0, v1, v2, p1}, Ljp/cygames/omotenashi/push/PushInternal;->lambda$sendUidAndTokenWithListener$8(Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/EventApiListener;Ljp/cygames/omotenashi/core/Omotenashi;)V

    return-void
.end method
