###### Class jp.cygames.omotenashi.unity.OmotenashiPush (jp.cygames.omotenashi.unity.OmotenashiPush)
.class public Ljp/cygames/omotenashi/unity/OmotenashiPush;
.super Ljava/lang/Object;
.source "OmotenashiPush.java"

# interfaces
.implements Ljp/cygames/omotenashi/push/PushCallback;


# static fields
.field private static final CALLBACK_METHOD_LAUNCH_LOCAL:Ljava/lang/String; = "CallbackOnLaunchFromLocalNotification"

.field private static final CALLBACK_METHOD_LAUNCH_PUSH:Ljava/lang/String; = "CallbackOnLaunchFromPushNotification"

.field private static final CALLBACK_METHOD_NOTIFICATION_COUNTRY_CHANGED:Ljava/lang/String; = "CallbackOnNotificationCountryChanged"

.field private static final CALLBACK_METHOD_NOTIFICATION_ENABLE_CHANGED:Ljava/lang/String; = "CallbackOnNotificationEnableChanged"

.field private static final CALLBACK_METHOD_RECEIVED_LOCAL_RECEIVED_FOREGROUND:Ljava/lang/String; = "CallbackOnReceivedLocalNotificationInForeground"

.field private static final CALLBACK_METHOD_RECEIVED_PUSH_RECEIVED_FOREGROUND:Ljava/lang/String; = "CallbackOnReceivedPushNotificationInForeground"

.field private static final CALLBACK_METHOD_TOKEN_RECEIVED:Ljava/lang/String; = "CallbackOnTokenReceived"

.field private static final MAPDATA_EXTRA:Ljava/lang/String; = "extra"

.field private static final MAPDATA_ID:Ljava/lang/String; = "id"

.field private static final MAPDATA_IMAGE:Ljava/lang/String; = "image"

.field private static final MAPDATA_LABEL:Ljava/lang/String; = "label"

.field private static final MAPDATA_MESSAGE:Ljava/lang/String; = "message"

.field private static final MAPDATA_SCHEDULED:Ljava/lang/String; = "scheduled"

.field private static final MAPDATA_SCHEDULE_ID:Ljava/lang/String; = "scheduleId"

.field private static final MAPDATA_TITLE:Ljava/lang/String; = "title"

.field public static final PERMISSIONS_REQUEST_CODE_POST_NOTIFICATION:I = 0x65

.field private static final SEND_GAME_OBJECT:Ljava/lang/String; = "OmotePlugin"


# instance fields
.field private final base:Ljp/cygames/omotenashi/unity/OmotenashiBase;


# direct methods
.method public constructor <init>(Ljp/cygames/omotenashi/unity/OmotenashiBase;)V
    .registers 2

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush;->base:Ljp/cygames/omotenashi/unity/OmotenashiBase;

    return-void
.end method

.method private createJson(Ljava/util/Map;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 420
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 421
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 423
    :try_start_19
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_26
    .catch Lorg/json/JSONException; {:try_start_19 .. :try_end_26} :catch_27

    goto :goto_d

    .line 425
    :catch_27
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    filled-new-array {v2, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Cannot append JSON element: %s = %s"

    invoke-static {v2, v1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_d

    .line 428
    :cond_39
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static getTargetSdkVersion()I
    .registers 1

    .line 437
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 439
    :try_start_2
    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ljp/cygames/omotenashi/push/Push;->getTargetSdkVersion(Landroid/content/Context;)I

    move-result v0
    :try_end_a
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_a} :catch_b

    return v0

    :catch_b
    const/4 v0, 0x0

    return v0
.end method

.method public static isNotificationAuthorized()Z
    .registers 1

    .line 451
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 452
    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ljp/cygames/omotenashi/push/Push;->isNotificationAuthorized(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public static isNotificationPermissionRequiredForBuild()Z
    .registers 1

    .line 459
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 460
    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ljp/cygames/omotenashi/push/Push;->isNotificationPermissionRequiredForBuild(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method static synthetic lambda$cancelAllLocalNotification$5(Landroid/app/Activity;)V
    .registers 1

    .line 198
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Ljp/cygames/omotenashi/push/Push;->cancelAllLocalNotification(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$cancelLocalNotification$4(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 2

    .line 187
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, p1}, Ljp/cygames/omotenashi/push/Push;->cancelLocalNotification(Landroid/content/Context;Ljava/lang/String;)Z

    return-void
.end method

.method static synthetic lambda$focus$8(Landroid/app/Activity;)V
    .registers 1

    .line 241
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Ljp/cygames/omotenashi/push/Push;->processIntent(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$onRegistrationTokenReceived$9(Ljava/lang/String;)V
    .registers 3

    .line 249
    const-string v0, "OmotePlugin"

    const-string v1, "CallbackOnTokenReceived"

    invoke-static {v0, v1, p0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$openExactAlarmSettings$11(Landroid/app/Activity;)V
    .registers 1

    .line 408
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Ljp/cygames/omotenashi/push/Push;->openExactAlarmSettings(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$rescheduleLocalNotification$6(Landroid/app/Activity;)V
    .registers 1

    .line 209
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Ljp/cygames/omotenashi/push/Push;->rescheduleLocalNotification(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$scheduleLocalNotification$3(JLandroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V
    .registers 19

    .line 167
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    const-wide/16 v0, 0x3e8

    mul-long/2addr v0, p0

    .line 168
    invoke-virtual {v3, v0, v1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 169
    invoke-virtual {p2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 170
    invoke-static {p6}, Ljp/cygames/omotenashi/push/LocalNotificationPriority;->PRIORITY_FROM_VALUE(I)Ljp/cygames/omotenashi/push/LocalNotificationPriority;

    move-result-object v5

    move-object v1, p3

    move-object v2, p4

    move-object v4, p5

    move/from16 v6, p7

    move-object/from16 v7, p8

    move-object/from16 v8, p9

    .line 169
    invoke-static/range {v0 .. v8}, Ljp/cygames/omotenashi/push/Push;->scheduleLocalNotification(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Calendar;Ljava/lang/String;Ljp/cygames/omotenashi/push/LocalNotificationPriority;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$setNotificationsEnabled$7(Landroid/app/Activity;Z)V
    .registers 2

    .line 222
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, p1}, Ljp/cygames/omotenashi/push/Push;->setNotificationsEnabled(Landroid/content/Context;Z)V

    return-void
.end method

.method static synthetic lambda$startPush$2(Ljava/lang/String;)V
    .registers 1

    .line 136
    invoke-static {p0}, Ljp/cygames/omotenashi/push/Push;->startPush(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$updateCountry$10(Ljava/lang/String;)V
    .registers 1

    .line 397
    invoke-static {p0}, Ljp/cygames/omotenashi/push/Push;->updateCountry(Ljava/lang/String;)V

    return-void
.end method

.method public static requestPermission()V
    .registers 3

    const/4 v0, 0x1

    .line 468
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.permission.POST_NOTIFICATIONS"

    aput-object v2, v0, v1

    .line 469
    sget-object v1, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    const/16 v2, 0x65

    .line 470
    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public canScheduleExactAlarms()Z
    .registers 2

    .line 120
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 121
    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ljp/cygames/omotenashi/push/Push;->canScheduleExactAlarms(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public cancelAllLocalNotification()V
    .registers 3

    .line 196
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 197
    new-instance v1, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda11;

    invoke-direct {v1, v0}, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda11;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public cancelLocalNotification(Ljava/lang/String;)V
    .registers 4

    if-nez p1, :cond_8

    .line 182
    const-string p1, "\u30ed\u30fc\u30ab\u30eb\u901a\u77e5\u30ad\u30e3\u30f3\u30bb\u30eb\u306e\u30e9\u30d9\u30eb\u304c\u4e0d\u6b63\u3067\u3042\u308b\u305f\u3081\u30ad\u30e3\u30f3\u30bb\u30eb\u3057\u307e\u305b\u3093"

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    return-void

    .line 185
    :cond_8
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 186
    new-instance v1, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda3;

    invoke-direct {v1, v0, p1}, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public focus()V
    .registers 3

    .line 239
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 240
    new-instance v1, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0}, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda4;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public getInitializedStatus()I
    .registers 3

    .line 102
    sget-object v0, Ljp/cygames/omotenashi/unity/OmotenashiPush$1;->$SwitchMap$jp$cygames$omotenashi$push$InitializedStatus:[I

    invoke-static {}, Ljp/cygames/omotenashi/push/Push;->getInitializedStatus()Ljp/cygames/omotenashi/push/InitializedStatus;

    move-result-object v1

    invoke-virtual {v1}, Ljp/cygames/omotenashi/push/InitializedStatus;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_14

    const/4 v1, 0x2

    if-eq v0, v1, :cond_14

    const/4 v0, 0x0

    return v0

    :cond_14
    return v1
.end method

.method public initialize(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 14

    .line 78
    sget-object v7, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 79
    new-instance v8, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda8;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, v7

    invoke-direct/range {v0 .. v6}, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda8;-><init>(Ljp/cygames/omotenashi/unity/OmotenashiPush;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;)V

    invoke-virtual {v7, v8}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public initializeByDefaultFirebase()V
    .registers 3

    .line 65
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 66
    new-instance v1, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda0;-><init>(Ljp/cygames/omotenashi/unity/OmotenashiPush;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public isNotificationsEnabled()Z
    .registers 2

    .line 233
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 234
    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ljp/cygames/omotenashi/push/Push;->isRemoteNotificationEnabled(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method synthetic lambda$initialize$1$jp-cygames-omotenashi-unity-OmotenashiPush(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;)V
    .registers 8

    .line 80
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush;->base:Ljp/cygames/omotenashi/unity/OmotenashiBase;

    invoke-virtual {v0}, Ljp/cygames/omotenashi/unity/OmotenashiBase;->getCore()Ljp/cygames/omotenashi/core/Omotenashi;

    move-result-object v0

    if-eqz v0, :cond_30

    .line 85
    new-instance v1, Lcom/google/firebase/FirebaseOptions$Builder;

    invoke-direct {v1}, Lcom/google/firebase/FirebaseOptions$Builder;-><init>()V

    .line 86
    invoke-virtual {v1, p1}, Lcom/google/firebase/FirebaseOptions$Builder;->setApiKey(Ljava/lang/String;)Lcom/google/firebase/FirebaseOptions$Builder;

    move-result-object p1

    .line 87
    invoke-virtual {p1, p2}, Lcom/google/firebase/FirebaseOptions$Builder;->setProjectId(Ljava/lang/String;)Lcom/google/firebase/FirebaseOptions$Builder;

    move-result-object p1

    .line 88
    invoke-virtual {p1, p3}, Lcom/google/firebase/FirebaseOptions$Builder;->setApplicationId(Ljava/lang/String;)Lcom/google/firebase/FirebaseOptions$Builder;

    move-result-object p1

    .line 89
    invoke-virtual {p1, p4}, Lcom/google/firebase/FirebaseOptions$Builder;->setGcmSenderId(Ljava/lang/String;)Lcom/google/firebase/FirebaseOptions$Builder;

    move-result-object p1

    .line 90
    invoke-virtual {p1}, Lcom/google/firebase/FirebaseOptions$Builder;->build()Lcom/google/firebase/FirebaseOptions;

    move-result-object p1

    .line 91
    invoke-virtual {p5}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, p1, p0, v0}, Ljp/cygames/omotenashi/push/Push;->initialize(Landroid/content/Context;Lcom/google/firebase/FirebaseOptions;Ljp/cygames/omotenashi/push/PushCallback;Ljp/cygames/omotenashi/core/Omotenashi;)V

    .line 92
    invoke-virtual {p5}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ljp/cygames/omotenashi/push/Push;->processIntent(Landroid/content/Context;)V

    return-void

    .line 82
    :cond_30
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "OmotenashiBase should be initialized before OmotenashiPush."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method synthetic lambda$initializeByDefaultFirebase$0$jp-cygames-omotenashi-unity-OmotenashiPush(Landroid/app/Activity;)V
    .registers 5

    .line 67
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush;->base:Ljp/cygames/omotenashi/unity/OmotenashiBase;

    invoke-virtual {v0}, Ljp/cygames/omotenashi/unity/OmotenashiBase;->getCore()Ljp/cygames/omotenashi/core/Omotenashi;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 71
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2, p0, v0}, Ljp/cygames/omotenashi/push/Push;->initialize(Landroid/content/Context;Lcom/google/firebase/FirebaseOptions;Ljp/cygames/omotenashi/push/PushCallback;Ljp/cygames/omotenashi/core/Omotenashi;)V

    .line 72
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ljp/cygames/omotenashi/push/Push;->processIntent(Landroid/content/Context;)V

    return-void

    .line 69
    :cond_18
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "OmotenashiBase should be initialized before OmotenashiPush."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public onLaunchFromLocalNotification(Ljp/cygames/omotenashi/push/PushLocalDataModel;)V
    .registers 6

    .line 279
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getScheduledAt()Ljava/util/Calendar;

    move-result-object v0

    .line 280
    const-string v1, "yyyy-MM-dd\'T\'kk:mm:ss"

    invoke-static {v1, v0}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 282
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 283
    const-string v2, "scheduleId"

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getScheduledId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    const-string v2, "label"

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    const-string v2, "scheduled"

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 286
    const-string v0, "title"

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    const-string v0, "message"

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    const-string v0, "image"

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getImagePath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    const-string v0, "extra"

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getExtraString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    invoke-direct {p0, v1}, Ljp/cygames/omotenashi/unity/OmotenashiPush;->createJson(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    .line 292
    const-string v0, "OmotePlugin"

    const-string v1, "CallbackOnLaunchFromLocalNotification"

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onLaunchFromRemotePushNotification(Ljp/cygames/omotenashi/push/PushRemoteDataModel;Lorg/json/JSONObject;)V
    .registers 5

    .line 261
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    .line 262
    const-string v0, "id"

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getNotificationId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 263
    const-string v0, "message"

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getExtra()Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_2a

    .line 265
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getExtra()Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "extra"

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    :cond_2a
    invoke-direct {p0, p2}, Ljp/cygames/omotenashi/unity/OmotenashiPush;->createJson(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    .line 269
    const-string p2, "OmotePlugin"

    const-string v0, "CallbackOnLaunchFromPushNotification"

    invoke-static {p2, v0, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onLocalNotificationReceivedInBackground(Ljp/cygames/omotenashi/push/PushLocalDataModel;)V
    .registers 2

    return-void
.end method

.method public onLocalNotificationReceivedInForeground(Ljp/cygames/omotenashi/push/PushLocalDataModel;)V
    .registers 6

    .line 320
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getScheduledAt()Ljava/util/Calendar;

    move-result-object v0

    .line 321
    const-string v1, "yyyy-MM-dd\'T\'kk:mm:ss"

    invoke-static {v1, v0}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 323
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 324
    const-string v2, "scheduleId"

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getScheduledId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 325
    const-string v2, "label"

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 326
    const-string v2, "scheduled"

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    const-string v0, "message"

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 328
    const-string v0, "extra"

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getExtraString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 330
    invoke-direct {p0, v1}, Ljp/cygames/omotenashi/unity/OmotenashiPush;->createJson(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    .line 331
    const-string v0, "OmotePlugin"

    const-string v1, "CallbackOnReceivedLocalNotificationInForeground"

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onNotificationCountryChanged(Ljp/cygames/omotenashi/push/PushCallback$Result;)V
    .registers 4

    .line 378
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 379
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushCallback$Result;->getResultValue()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "result"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 381
    invoke-direct {p0, v0}, Ljp/cygames/omotenashi/unity/OmotenashiPush;->createJson(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    .line 382
    const-string v0, "OmotePlugin"

    const-string v1, "CallbackOnNotificationCountryChanged"

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onNotificationEnableChanged(Ljp/cygames/omotenashi/push/PushCallback$Result;)V
    .registers 4

    .line 364
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 365
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushCallback$Result;->getResultValue()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "result"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 367
    invoke-direct {p0, v0}, Ljp/cygames/omotenashi/unity/OmotenashiPush;->createJson(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    .line 368
    const-string v0, "OmotePlugin"

    const-string v1, "CallbackOnNotificationEnableChanged"

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onRegistrationTokenReceived(Ljava/lang/String;)V
    .registers 4

    .line 247
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 248
    new-instance v1, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda9;

    invoke-direct {v1, p1}, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda9;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onRemoteNotificationReceivedInBackground(Ljp/cygames/omotenashi/push/PushRemoteDataModel;)V
    .registers 2

    return-void
.end method

.method public onRemoteNotificationReceivedInForeground(Ljp/cygames/omotenashi/push/PushRemoteDataModel;)V
    .registers 5

    .line 302
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 303
    const-string v1, "id"

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getNotificationId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 304
    const-string v1, "message"

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 305
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getExtra()Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_2a

    .line 306
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getExtra()Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "extra"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 309
    :cond_2a
    invoke-direct {p0, v0}, Ljp/cygames/omotenashi/unity/OmotenashiPush;->createJson(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    .line 310
    const-string v0, "OmotePlugin"

    const-string v1, "CallbackOnReceivedPushNotificationInForeground"

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public openExactAlarmSettings()V
    .registers 3

    .line 406
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 407
    new-instance v1, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public rescheduleLocalNotification()V
    .registers 3

    .line 207
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 208
    new-instance v1, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda6;

    invoke-direct {v1, v0}, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda6;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public scheduleLocalNotification(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;IILjava/lang/String;Ljava/lang/String;)V
    .registers 23

    if-eqz p2, :cond_22

    if-eqz p5, :cond_22

    if-nez p9, :cond_7

    goto :goto_22

    .line 165
    :cond_7
    sget-object v11, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 166
    new-instance v12, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;

    move-object v0, v12

    move-wide/from16 v1, p3

    move-object v3, v11

    move-object v4, p1

    move-object v5, p2

    move-object/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct/range {v0 .. v10}, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;-><init>(JLandroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v11, v12}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 162
    :cond_22
    :goto_22
    const-string v0, "\u30ed\u30fc\u30ab\u30eb\u901a\u77e5\u767b\u9332\u6642\u306e\u5f15\u6570\u304c\u4e0d\u6b63\u3067\u3042\u308b\u305f\u3081\u767b\u9332\u3092\u30ad\u30e3\u30f3\u30bb\u30eb\u3057\u307e\u3059"

    invoke-static {v0}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    return-void
.end method

.method public setNotificationsEnabled(Z)V
    .registers 4

    .line 220
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 221
    new-instance v1, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda10;

    invoke-direct {v1, v0, p1}, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda10;-><init>(Landroid/app/Activity;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public startPush(Ljava/lang/String;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    .line 134
    :cond_3
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 135
    new-instance v1, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda5;

    invoke-direct {v1, p1}, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda5;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public updateCountry(Ljava/lang/String;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    .line 395
    :cond_3
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 396
    new-instance v1, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda7;

    invoke-direct {v1, p1}, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda7;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.unity.OmotenashiPush.AnonymousClass1 (jp.cygames.omotenashi.unity.OmotenashiPush$1)
.class synthetic Ljp/cygames/omotenashi/unity/OmotenashiPush$1;
.super Ljava/lang/Object;
.source "OmotenashiPush.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/unity/OmotenashiPush;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$jp$cygames$omotenashi$push$InitializedStatus:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 102
    invoke-static {}, Ljp/cygames/omotenashi/push/InitializedStatus;->values()[Ljp/cygames/omotenashi/push/InitializedStatus;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Ljp/cygames/omotenashi/unity/OmotenashiPush$1;->$SwitchMap$jp$cygames$omotenashi$push$InitializedStatus:[I

    :try_start_9
    sget-object v1, Ljp/cygames/omotenashi/push/InitializedStatus;->AUTO_INIT:Ljp/cygames/omotenashi/push/InitializedStatus;

    invoke-virtual {v1}, Ljp/cygames/omotenashi/push/InitializedStatus;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Ljp/cygames/omotenashi/unity/OmotenashiPush$1;->$SwitchMap$jp$cygames$omotenashi$push$InitializedStatus:[I

    sget-object v1, Ljp/cygames/omotenashi/push/InitializedStatus;->USER_INIT:Ljp/cygames/omotenashi/push/InitializedStatus;

    invoke-virtual {v1}, Ljp/cygames/omotenashi/push/InitializedStatus;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    return-void
.end method

###### Class jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda0 (jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda0)
.class public final synthetic Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/unity/OmotenashiPush;

.field public final synthetic f$1:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/unity/OmotenashiPush;Landroid/app/Activity;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda0;->f$0:Ljp/cygames/omotenashi/unity/OmotenashiPush;

    iput-object p2, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda0;->f$1:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda0;->f$0:Ljp/cygames/omotenashi/unity/OmotenashiPush;

    iget-object v1, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda0;->f$1:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Ljp/cygames/omotenashi/unity/OmotenashiPush;->lambda$initializeByDefaultFirebase$0$jp-cygames-omotenashi-unity-OmotenashiPush(Landroid/app/Activity;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda1 (jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda1)
.class public final synthetic Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda1;->f$0:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda1;->f$0:Landroid/app/Activity;

    invoke-static {v0}, Ljp/cygames/omotenashi/unity/OmotenashiPush;->lambda$openExactAlarmSettings$11(Landroid/app/Activity;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda10 (jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda10)
.class public final synthetic Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda10;->f$0:Landroid/app/Activity;

    iput-boolean p2, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda10;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda10;->f$0:Landroid/app/Activity;

    iget-boolean v1, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda10;->f$1:Z

    invoke-static {v0, v1}, Ljp/cygames/omotenashi/unity/OmotenashiPush;->lambda$setNotificationsEnabled$7(Landroid/app/Activity;Z)V

    return-void
.end method

###### Class jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda11 (jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda11)
.class public final synthetic Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda11;->f$0:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda11;->f$0:Landroid/app/Activity;

    invoke-static {v0}, Ljp/cygames/omotenashi/unity/OmotenashiPush;->lambda$cancelAllLocalNotification$5(Landroid/app/Activity;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda2 (jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda2)
.class public final synthetic Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:I

.field public final synthetic f$6:I

.field public final synthetic f$7:Ljava/lang/String;

.field public final synthetic f$8:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(JLandroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V
    .registers 11

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;->f$0:J

    iput-object p3, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;->f$1:Landroid/app/Activity;

    iput-object p4, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    iput-object p5, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    iput-object p6, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;->f$4:Ljava/lang/String;

    iput p7, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;->f$5:I

    iput p8, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;->f$6:I

    iput-object p9, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;->f$7:Ljava/lang/String;

    iput-object p10, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;->f$8:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 11

    .line 0
    iget-wide v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;->f$0:J

    iget-object v2, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;->f$1:Landroid/app/Activity;

    iget-object v3, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    iget-object v4, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    iget-object v5, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;->f$4:Ljava/lang/String;

    iget v6, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;->f$5:I

    iget v7, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;->f$6:I

    iget-object v8, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;->f$7:Ljava/lang/String;

    iget-object v9, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda2;->f$8:Ljava/lang/String;

    invoke-static/range {v0 .. v9}, Ljp/cygames/omotenashi/unity/OmotenashiPush;->lambda$scheduleLocalNotification$3(JLandroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda3 (jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda3)
.class public final synthetic Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda3;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda3;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Ljp/cygames/omotenashi/unity/OmotenashiPush;->lambda$cancelLocalNotification$4(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda4 (jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda4)
.class public final synthetic Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda4;->f$0:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda4;->f$0:Landroid/app/Activity;

    invoke-static {v0}, Ljp/cygames/omotenashi/unity/OmotenashiPush;->lambda$focus$8(Landroid/app/Activity;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda5 (jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda5)
.class public final synthetic Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda5;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda5;->f$0:Ljava/lang/String;

    invoke-static {v0}, Ljp/cygames/omotenashi/unity/OmotenashiPush;->lambda$startPush$2(Ljava/lang/String;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda6 (jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda6)
.class public final synthetic Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda6;->f$0:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda6;->f$0:Landroid/app/Activity;

    invoke-static {v0}, Ljp/cygames/omotenashi/unity/OmotenashiPush;->lambda$rescheduleLocalNotification$6(Landroid/app/Activity;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda7 (jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda7)
.class public final synthetic Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda7;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda7;->f$0:Ljava/lang/String;

    invoke-static {v0}, Ljp/cygames/omotenashi/unity/OmotenashiPush;->lambda$updateCountry$10(Ljava/lang/String;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda8 (jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda8)
.class public final synthetic Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/unity/OmotenashiPush;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/unity/OmotenashiPush;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda8;->f$0:Ljp/cygames/omotenashi/unity/OmotenashiPush;

    iput-object p2, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    iput-object p3, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda8;->f$2:Ljava/lang/String;

    iput-object p4, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda8;->f$3:Ljava/lang/String;

    iput-object p5, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda8;->f$4:Ljava/lang/String;

    iput-object p6, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda8;->f$5:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda8;->f$0:Ljp/cygames/omotenashi/unity/OmotenashiPush;

    iget-object v1, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    iget-object v2, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda8;->f$2:Ljava/lang/String;

    iget-object v3, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda8;->f$3:Ljava/lang/String;

    iget-object v4, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda8;->f$4:Ljava/lang/String;

    iget-object v5, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda8;->f$5:Landroid/app/Activity;

    invoke-virtual/range {v0 .. v5}, Ljp/cygames/omotenashi/unity/OmotenashiPush;->lambda$initialize$1$jp-cygames-omotenashi-unity-OmotenashiPush(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda9 (jp.cygames.omotenashi.unity.OmotenashiPush$$ExternalSyntheticLambda9)
.class public final synthetic Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda9;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiPush$$ExternalSyntheticLambda9;->f$0:Ljava/lang/String;

    invoke-static {v0}, Ljp/cygames/omotenashi/unity/OmotenashiPush;->lambda$onRegistrationTokenReceived$9(Ljava/lang/String;)V

    return-void
.end method
