###### Class jp.co.qtop.unity.fcm.NotificationPlugin (jp.co.qtop.unity.fcm.NotificationPlugin)
.class public Ljp/co/qtop/unity/fcm/NotificationPlugin;
.super Ljava/lang/Object;
.source "NotificationPlugin.java"


# static fields
.field private static final FIREBASE_APP_NAME:Ljava/lang/String; = "[DEFAULT]"

.field private static sInstance:Ljp/co/qtop/unity/fcm/NotificationPlugin;


# instance fields
.field private mActivity:Landroid/app/Activity;

.field private mGameObjectName:Ljava/lang/String;

.field private mIsInitialized:Z

.field public mToken:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private SendMessage(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 265
    iget-object v0, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mGameObjectName:Ljava/lang/String;

    if-eqz v0, :cond_12

    if-eqz p1, :cond_12

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_12

    .line 266
    :cond_d
    iget-object v0, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mGameObjectName:Ljava/lang/String;

    invoke-static {v0, p1, p2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    :goto_12
    return-void
.end method

.method static synthetic access$000(Ljp/co/qtop/unity/fcm/NotificationPlugin;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 30
    invoke-direct {p0, p1, p2}, Ljp/co/qtop/unity/fcm/NotificationPlugin;->SendMessage(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private createFirebaseOptions(Landroid/content/pm/ApplicationInfo;)Lcom/google/firebase/FirebaseOptions;
    .registers 8

    .line 104
    const-string v0, "called createFirebaseOptions()."

    invoke-static {v0}, Ljp/co/qtop/unity/fcm/Log;->d(Ljava/lang/Object;)V

    .line 106
    new-instance v0, Lcom/google/firebase/FirebaseOptions$Builder;

    invoke-direct {v0}, Lcom/google/firebase/FirebaseOptions$Builder;-><init>()V

    .line 107
    iget-object v1, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v2, "jp.co.qtop.unity.fcm.google_app_id"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 108
    iget-object v2, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v4, "jp.co.qtop.unity.fcm.google_api_key"

    invoke-virtual {v2, v4, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    if-nez v1, :cond_25

    .line 110
    const-string v5, "meta-data \'jp.co.qtop.unity.fcm.google_app_id\' is Not found!!"

    invoke-static {v5}, Ljp/co/qtop/unity/fcm/Log;->e(Ljava/lang/Object;)V

    move v5, v4

    goto :goto_26

    :cond_25
    const/4 v5, 0x0

    :goto_26
    if-nez v2, :cond_2e

    .line 114
    const-string v5, "meta-data \'jp.co.qtop.unity.fcm.google_api_key\' is Not found!!"

    invoke-static {v5}, Ljp/co/qtop/unity/fcm/Log;->e(Ljava/lang/Object;)V

    goto :goto_2f

    :cond_2e
    move v4, v5

    :goto_2f
    if-nez v4, :cond_38

    .line 118
    invoke-virtual {v0, v1}, Lcom/google/firebase/FirebaseOptions$Builder;->setApplicationId(Ljava/lang/String;)Lcom/google/firebase/FirebaseOptions$Builder;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/google/firebase/FirebaseOptions$Builder;->setApiKey(Ljava/lang/String;)Lcom/google/firebase/FirebaseOptions$Builder;

    .line 121
    :cond_38
    iget-object v1, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v2, "jp.co.qtop.unity.fcm.firebase_database_url"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_46

    .line 123
    invoke-virtual {v0, v1}, Lcom/google/firebase/FirebaseOptions$Builder;->setDatabaseUrl(Ljava/lang/String;)Lcom/google/firebase/FirebaseOptions$Builder;

    goto :goto_4b

    .line 125
    :cond_46
    const-string v1, "meta-data \'jp.co.qtop.unity.fcm.firebase_database_url\' is Not found!!"

    invoke-static {v1}, Ljp/co/qtop/unity/fcm/Log;->w(Ljava/lang/Object;)V

    .line 128
    :goto_4b
    iget-object v1, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v2, "jp.co.qtop.unity.fcm.gcm_defaultSenderId"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_59

    .line 130
    invoke-virtual {v0, v1}, Lcom/google/firebase/FirebaseOptions$Builder;->setGcmSenderId(Ljava/lang/String;)Lcom/google/firebase/FirebaseOptions$Builder;

    goto :goto_5e

    .line 132
    :cond_59
    const-string v1, "meta-data \'jp.co.qtop.unity.fcm.gcm_defaultSenderId\' is Not found!!"

    invoke-static {v1}, Ljp/co/qtop/unity/fcm/Log;->w(Ljava/lang/Object;)V

    .line 135
    :goto_5e
    iget-object v1, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v2, "jp.co.qtop.unity.fcm.project_id"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6c

    .line 137
    invoke-virtual {v0, v1}, Lcom/google/firebase/FirebaseOptions$Builder;->setProjectId(Ljava/lang/String;)Lcom/google/firebase/FirebaseOptions$Builder;

    goto :goto_71

    .line 139
    :cond_6c
    const-string v1, "meta-data \'jp.co.qtop.unity.fcm.project_id\' is Not found!!"

    invoke-static {v1}, Ljp/co/qtop/unity/fcm/Log;->w(Ljava/lang/Object;)V

    .line 142
    :goto_71
    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v1, "jp.co.qtop.unity.fcm.google_storage_bucket"

    invoke-virtual {p1, v1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_7f

    .line 144
    invoke-virtual {v0, p1}, Lcom/google/firebase/FirebaseOptions$Builder;->setStorageBucket(Ljava/lang/String;)Lcom/google/firebase/FirebaseOptions$Builder;

    goto :goto_84

    .line 146
    :cond_7f
    const-string p1, "meta-data \'jp.co.qtop.unity.fcm.google_storage_bucket\' is Not found!!"

    invoke-static {p1}, Ljp/co/qtop/unity/fcm/Log;->w(Ljava/lang/Object;)V

    :goto_84
    if-eqz v4, :cond_8c

    .line 149
    const-string p1, "failed createFirebaseOptions()."

    invoke-static {p1}, Ljp/co/qtop/unity/fcm/Log;->e(Ljava/lang/Object;)V

    return-object v3

    .line 152
    :cond_8c
    const-string p1, "complete createFirebaseOptions()."

    invoke-static {p1}, Ljp/co/qtop/unity/fcm/Log;->d(Ljava/lang/Object;)V

    .line 153
    invoke-virtual {v0}, Lcom/google/firebase/FirebaseOptions$Builder;->build()Lcom/google/firebase/FirebaseOptions;

    move-result-object p1

    return-object p1
.end method

.method public static focus(Z)V
    .registers 1

    .line 184
    sput-boolean p0, Ljp/co/qtop/unity/fcm/Config;->focus:Z

    return-void
.end method

.method public static getInstance(Landroid/app/Activity;Ljava/lang/String;)Ljp/co/qtop/unity/fcm/NotificationPlugin;
    .registers 4

    .line 52
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "called getInstance()."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljp/co/qtop/unity/fcm/Log;->d(Ljava/lang/Object;)V

    .line 53
    sget-object v0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->sInstance:Ljp/co/qtop/unity/fcm/NotificationPlugin;

    if-nez v0, :cond_21

    .line 54
    new-instance v0, Ljp/co/qtop/unity/fcm/NotificationPlugin;

    invoke-direct {v0}, Ljp/co/qtop/unity/fcm/NotificationPlugin;-><init>()V

    sput-object v0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->sInstance:Ljp/co/qtop/unity/fcm/NotificationPlugin;

    .line 55
    iput-object p0, v0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mActivity:Landroid/app/Activity;

    .line 56
    iput-object p1, v0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mGameObjectName:Ljava/lang/String;

    .line 58
    :cond_21
    sget-object p0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->sInstance:Ljp/co/qtop/unity/fcm/NotificationPlugin;

    return-object p0
.end method


# virtual methods
.method public canScheduleExactAlarms()Z
    .registers 4

    .line 204
    iget-object v0, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mActivity:Landroid/app/Activity;

    const-string v1, "alarm"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 206
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_15

    .line 207
    invoke-virtual {v0}, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z

    move-result v0

    return v0

    :cond_15
    const/4 v0, 0x1

    return v0
.end method

.method public cancelAllLocalNotification()V
    .registers 2

    .line 252
    const-string v0, "NotificationPlugin.cancelAllLocalNotification"

    invoke-static {v0}, Ljp/co/qtop/unity/fcm/Log;->d(Ljava/lang/Object;)V

    .line 253
    iget-object v0, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mActivity:Landroid/app/Activity;

    invoke-static {v0}, Ljp/co/qtop/unity/fcm/LocalNotificationScheduler;->cancelAllNotification(Landroid/app/Activity;)V

    return-void
.end method

.method public cancelLocalNotification(Ljava/lang/String;)V
    .registers 3

    .line 244
    const-string v0, "NotificationPlugin.cancelLocalNotification"

    invoke-static {v0}, Ljp/co/qtop/unity/fcm/Log;->d(Ljava/lang/Object;)V

    .line 245
    iget-object v0, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mActivity:Landroid/app/Activity;

    invoke-static {v0, p1}, Ljp/co/qtop/unity/fcm/LocalNotificationScheduler;->cancelNotification(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public getToken()V
    .registers 3

    .line 161
    const-string v0, "getToken"

    invoke-static {v0}, Ljp/co/qtop/unity/fcm/Log;->d(Ljava/lang/Object;)V

    .line 162
    invoke-static {}, Lcom/google/firebase/messaging/FirebaseMessaging;->getInstance()Lcom/google/firebase/messaging/FirebaseMessaging;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/firebase/messaging/FirebaseMessaging;->getToken()Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v1, Ljp/co/qtop/unity/fcm/NotificationPlugin$2;

    invoke-direct {v1, p0}, Ljp/co/qtop/unity/fcm/NotificationPlugin$2;-><init>(Ljp/co/qtop/unity/fcm/NotificationPlugin;)V

    .line 163
    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v1, Ljp/co/qtop/unity/fcm/NotificationPlugin$1;

    invoke-direct {v1, p0}, Ljp/co/qtop/unity/fcm/NotificationPlugin$1;-><init>(Ljp/co/qtop/unity/fcm/NotificationPlugin;)V

    .line 172
    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method public initialize()V
    .registers 6

    .line 66
    const-string v0, "called initialize()."

    invoke-static {v0}, Ljp/co/qtop/unity/fcm/Log;->d(Ljava/lang/Object;)V

    .line 67
    iget-boolean v0, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mIsInitialized:Z

    if-eqz v0, :cond_a

    return-void

    .line 70
    :cond_a
    iget-object v0, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mActivity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/google/firebase/FirebaseApp;->getApps(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 71
    iget-object v1, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mActivity:Landroid/app/Activity;

    const-string v2, "alarm"

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AlarmManager;

    .line 72
    const-string v1, "[DEFAULT]"

    const/4 v2, 0x0

    if-eqz v0, :cond_37

    .line 73
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_23
    :goto_23
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_37

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/firebase/FirebaseApp;

    .line 74
    invoke-virtual {v3, v1}, Lcom/google/firebase/FirebaseApp;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_23

    move-object v2, v3

    goto :goto_23

    :cond_37
    if-nez v2, :cond_68

    .line 82
    :try_start_39
    iget-object v0, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v2, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x80

    invoke-virtual {v0, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_4f} :catch_61

    .line 88
    sget-object v2, Ljp/co/qtop/unity/fcm/NotificationPlugin;->sInstance:Ljp/co/qtop/unity/fcm/NotificationPlugin;

    invoke-direct {v2, v0}, Ljp/co/qtop/unity/fcm/NotificationPlugin;->createFirebaseOptions(Landroid/content/pm/ApplicationInfo;)Lcom/google/firebase/FirebaseOptions;

    move-result-object v0

    if-eqz v0, :cond_70

    .line 90
    iget-object v2, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0, v1}, Lcom/google/firebase/FirebaseApp;->initializeApp(Landroid/content/Context;Lcom/google/firebase/FirebaseOptions;Ljava/lang/String;)Lcom/google/firebase/FirebaseApp;

    goto :goto_70

    :catch_61
    move-exception v0

    .line 84
    const-string v1, "FirebasePlugin\u30a4\u30f3\u30b9\u30bf\u30f3\u30b9\u521d\u671f\u5316\u6642\u306b\u30a8\u30e9\u30fc\u304c\u767a\u751f\u3057\u307e\u3057\u305f\u3002"

    invoke-static {v1, v0}, Ljp/co/qtop/unity/fcm/Log;->e(Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void

    .line 93
    :cond_68
    const-string v0, "FirebaseApp is already initialized."

    invoke-static {v0}, Ljp/co/qtop/unity/fcm/Log;->d(Ljava/lang/Object;)V

    const/4 v0, 0x1

    .line 94
    iput-boolean v0, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mIsInitialized:Z

    .line 96
    :cond_70
    :goto_70
    invoke-virtual {p0}, Ljp/co/qtop/unity/fcm/NotificationPlugin;->getToken()V

    return-void
.end method

.method public isNotificationAuthorized()Z
    .registers 3

    .line 223
    iget-object v0, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ljp/co/qtop/unity/fcm/NotificationStatus;->getCurrentStatus(Landroid/content/Context;)Ljp/co/qtop/unity/fcm/NotificationStatus;

    move-result-object v0

    sget-object v1, Ljp/co/qtop/unity/fcm/NotificationStatus;->AUTHORIZED:Ljp/co/qtop/unity/fcm/NotificationStatus;

    if-ne v0, v1, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public openExactAlarmSettings()V
    .registers 5

    .line 228
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_2f

    .line 229
    iget-object v0, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 230
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move-object v3, v2

    check-cast v3, Ljava/lang/String;

    const-string v3, "package"

    invoke-static {v3, v1, v2}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 231
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 232
    const-string v3, "android.settings.REQUEST_SCHEDULE_EXACT_ALARM"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v3, 0x10000000

    .line 233
    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 234
    invoke-virtual {v2, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 235
    invoke-virtual {v0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_2f
    return-void
.end method

.method public requestPermission()V
    .registers 4

    .line 214
    iget-object v0, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mActivity:Landroid/app/Activity;

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_17

    const/4 v0, 0x1

    .line 216
    new-array v0, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 217
    iget-object v1, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mActivity:Landroid/app/Activity;

    const/16 v2, 0x65

    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    :cond_17
    return-void
.end method

.method public scheduleLocalNotification(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;IILjava/lang/String;)V
    .registers 19

    .line 198
    const-string v0, "NotificationPlugin.scheduleLocalNotification"

    invoke-static {v0}, Ljp/co/qtop/unity/fcm/Log;->d(Ljava/lang/Object;)V

    move-object v0, p0

    .line 199
    iget-object v1, v0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mActivity:Landroid/app/Activity;

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-object v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    invoke-static/range {v1 .. v9}, Ljp/co/qtop/unity/fcm/LocalNotificationScheduler;->scheduleLocalNotification(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;IILjava/lang/String;)V

    return-void
.end method

.method public setEnableLog(Z)V
    .registers 2

    .line 261
    sput-boolean p1, Ljp/co/qtop/unity/fcm/Config;->enableLog:Z

    return-void
.end method

###### Class jp.co.qtop.unity.fcm.NotificationPlugin.AnonymousClass1 (jp.co.qtop.unity.fcm.NotificationPlugin$1)
.class Ljp/co/qtop/unity/fcm/NotificationPlugin$1;
.super Ljava/lang/Object;
.source "NotificationPlugin.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnFailureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/co/qtop/unity/fcm/NotificationPlugin;->getToken()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ljp/co/qtop/unity/fcm/NotificationPlugin;


# direct methods
.method constructor <init>(Ljp/co/qtop/unity/fcm/NotificationPlugin;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 172
    iput-object p1, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin$1;->this$0:Ljp/co/qtop/unity/fcm/NotificationPlugin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Exception;)V
    .registers 4

    .line 175
    iget-object v0, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin$1;->this$0:Ljp/co/qtop/unity/fcm/NotificationPlugin;

    const-string v1, "OnFailureGetToken"

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Ljp/co/qtop/unity/fcm/NotificationPlugin;->access$000(Ljp/co/qtop/unity/fcm/NotificationPlugin;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class jp.co.qtop.unity.fcm.NotificationPlugin.AnonymousClass2 (jp.co.qtop.unity.fcm.NotificationPlugin$2)
.class Ljp/co/qtop/unity/fcm/NotificationPlugin$2;
.super Ljava/lang/Object;
.source "NotificationPlugin.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/co/qtop/unity/fcm/NotificationPlugin;->getToken()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/tasks/OnSuccessListener<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Ljp/co/qtop/unity/fcm/NotificationPlugin;


# direct methods
.method constructor <init>(Ljp/co/qtop/unity/fcm/NotificationPlugin;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 163
    iput-object p1, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin$2;->this$0:Ljp/co/qtop/unity/fcm/NotificationPlugin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 163
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljp/co/qtop/unity/fcm/NotificationPlugin$2;->onSuccess(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .registers 4

    .line 167
    iget-object v0, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin$2;->this$0:Ljp/co/qtop/unity/fcm/NotificationPlugin;

    iput-object p1, v0, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mToken:Ljava/lang/String;

    .line 168
    invoke-static {p1}, Ljp/co/qtop/unity/fcm/Log;->d(Ljava/lang/Object;)V

    .line 169
    iget-object p1, p0, Ljp/co/qtop/unity/fcm/NotificationPlugin$2;->this$0:Ljp/co/qtop/unity/fcm/NotificationPlugin;

    const-string v0, "OnSuccessGetToken"

    iget-object v1, p1, Ljp/co/qtop/unity/fcm/NotificationPlugin;->mToken:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Ljp/co/qtop/unity/fcm/NotificationPlugin;->access$000(Ljp/co/qtop/unity/fcm/NotificationPlugin;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
