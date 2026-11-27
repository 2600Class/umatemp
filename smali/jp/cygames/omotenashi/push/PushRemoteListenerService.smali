###### Class jp.cygames.omotenashi.push.PushRemoteListenerService (jp.cygames.omotenashi.push.PushRemoteListenerService)
.class public Ljp/cygames/omotenashi/push/PushRemoteListenerService;
.super Lcom/google/firebase/messaging/FirebaseMessagingService;
.source "PushRemoteListenerService.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Lcom/google/firebase/messaging/FirebaseMessagingService;-><init>()V

    return-void
.end method

.method private getPriorityString(I)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_c

    const/4 v0, 0x2

    if-eq p1, v0, :cond_9

    .line 56
    const-string p1, "PRIORITY_UNKNOWN"

    return-object p1

    .line 54
    :cond_9
    const-string p1, "PRIORITY_NORMAL"

    return-object p1

    .line 52
    :cond_c
    const-string p1, "PRIORITY_HIGH"

    return-object p1
.end method

.method static synthetic lambda$onMessageReceived$0(ZLjp/cygames/omotenashi/push/PushCallback;Ljp/cygames/omotenashi/push/PushRemoteDataModel;)V
    .registers 3

    if-eqz p0, :cond_6

    .line 114
    invoke-interface {p1, p2}, Ljp/cygames/omotenashi/push/PushCallback;->onRemoteNotificationReceivedInForeground(Ljp/cygames/omotenashi/push/PushRemoteDataModel;)V

    goto :goto_9

    .line 116
    :cond_6
    invoke-interface {p1, p2}, Ljp/cygames/omotenashi/push/PushCallback;->onRemoteNotificationReceivedInBackground(Ljp/cygames/omotenashi/push/PushRemoteDataModel;)V

    :goto_9
    return-void
.end method


# virtual methods
.method public onMessageReceived(Lcom/google/firebase/messaging/RemoteMessage;)V
    .registers 11

    .line 65
    const-string v0, "extra"

    const-string v1, "v2"

    const-string v2, "message"

    invoke-super {p0, p1}, Lcom/google/firebase/messaging/FirebaseMessagingService;->onMessageReceived(Lcom/google/firebase/messaging/RemoteMessage;)V

    .line 67
    invoke-virtual {p1}, Lcom/google/firebase/messaging/RemoteMessage;->getData()Ljava/util/Map;

    move-result-object v3

    .line 68
    invoke-virtual {p1}, Lcom/google/firebase/messaging/RemoteMessage;->getOriginalPriority()I

    move-result v4

    .line 69
    invoke-virtual {p1}, Lcom/google/firebase/messaging/RemoteMessage;->getPriority()I

    move-result p1

    .line 70
    new-instance v5, Ljp/cygames/omotenashi/push/ConfigModel;

    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/PushRemoteListenerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Ljp/cygames/omotenashi/push/ConfigModel;-><init>(Landroid/content/Context;)V

    .line 72
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const-string v7, "Remote Notification Received: %s"

    invoke-static {v7, v6}, Ljp/cygames/omotenashi/core/OmoteLog;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 73
    invoke-direct {p0, v4}, Ljp/cygames/omotenashi/push/PushRemoteListenerService;->getPriorityString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, p1}, Ljp/cygames/omotenashi/push/PushRemoteListenerService;->getPriorityString(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v4, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v4, "OrigianlPriority: %s  Priority: %s"

    invoke-static {v4, p1}, Ljp/cygames/omotenashi/core/OmoteLog;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 75
    :try_start_3c
    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 87
    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 88
    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-nez p1, :cond_56

    .line 90
    const-string p1, "Remote Notification contains no data."

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    return-void

    .line 94
    :cond_56
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 95
    new-instance v7, Lorg/json/JSONObject;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-direct {v7, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 96
    invoke-virtual {p1, v2, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v4, :cond_79

    .line 98
    new-instance v4, Lorg/json/JSONObject;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-direct {v4, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_79
    if-eqz v6, :cond_89

    .line 103
    new-instance v1, Lorg/json/JSONObject;

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-direct {v1, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 106
    :cond_89
    new-instance v0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;

    invoke-direct {v0, p1}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;-><init>(Lorg/json/JSONObject;)V

    .line 107
    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/PushRemoteListenerService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ljp/cygames/omotenashi/push/AppForegroundDetector;->isAppForeground(Landroid/content/Context;)Z

    move-result p1

    .line 110
    invoke-static {}, Ljp/cygames/omotenashi/push/PushInternal;->getInstance()Ljp/cygames/omotenashi/push/PushInternal;

    move-result-object v1

    invoke-virtual {v1}, Ljp/cygames/omotenashi/push/PushInternal;->getCallback()Ljp/cygames/omotenashi/push/PushCallback;

    move-result-object v1

    if-eqz v1, :cond_b2

    .line 112
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v4, Ljp/cygames/omotenashi/push/PushRemoteListenerService$$ExternalSyntheticLambda0;

    invoke-direct {v4, p1, v1, v0}, Ljp/cygames/omotenashi/push/PushRemoteListenerService$$ExternalSyntheticLambda0;-><init>(ZLjp/cygames/omotenashi/push/PushCallback;Ljp/cygames/omotenashi/push/PushRemoteDataModel;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_b7

    .line 120
    :cond_b2
    const-string v1, "PushInternal is not initialized."

    invoke-static {v1}, Ljp/cygames/omotenashi/core/OmoteLog;->v(Ljava/lang/String;)V

    .line 125
    :goto_b7
    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c7

    .line 126
    const-string p1, "type of this Remote Notification is silent."

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->v(Ljava/lang/String;)V

    return-void

    :cond_c7
    if-eqz p1, :cond_ca

    return-void

    .line 135
    :cond_ca
    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/PushRemoteListenerService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 138
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 139
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-class v3, Ljp/cygames/omotenashi/push/AppLauncherActivity;

    invoke-virtual {v3}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 140
    const-string v2, "jp.co.cygames.sdk.launch_from_remote_notification"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 141
    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v2, 0x34000000

    .line 144
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 148
    invoke-static {v0}, Ljp/cygames/omotenashi/push/AppLaunchIntentFactory;->createBundleExtra(Ljp/cygames/omotenashi/push/PushRemoteDataModel;)Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 150
    new-instance v2, Ljp/cygames/omotenashi/push/PushRemoteNotifier;

    invoke-direct {v2, p1, v0, v1}, Ljp/cygames/omotenashi/push/PushRemoteNotifier;-><init>(Landroid/content/Context;Ljp/cygames/omotenashi/push/PushRemoteDataModel;Landroid/content/Intent;)V

    .line 151
    invoke-virtual {v2, v5}, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->show(Ljp/cygames/omotenashi/push/ConfigModel;)V
    :try_end_fe
    .catch Lorg/json/JSONException; {:try_start_3c .. :try_end_fe} :catch_101
    .catch Ljava/text/ParseException; {:try_start_3c .. :try_end_fe} :catch_ff

    goto :goto_105

    :catch_ff
    move-exception p1

    goto :goto_102

    :catch_101
    move-exception p1

    .line 155
    :goto_102
    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->printStackTrace(Ljava/lang/Throwable;)V

    :goto_105
    return-void
.end method

.method public onNewToken(Ljava/lang/String;)V
    .registers 4

    .line 34
    invoke-super {p0, p1}, Lcom/google/firebase/messaging/FirebaseMessagingService;->onNewToken(Ljava/lang/String;)V

    .line 35
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 36
    const-string v0, "onNewToken received null string"

    invoke-static {v0}, Ljp/cygames/omotenashi/core/OmoteLog;->i(Ljava/lang/String;)V

    goto :goto_18

    .line 38
    :cond_f
    const-string v0, "onNewToken received token : %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Ljp/cygames/omotenashi/core/OmoteLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 40
    :goto_18
    invoke-static {}, Ljp/cygames/omotenashi/push/PushInternal;->getInstance()Ljp/cygames/omotenashi/push/PushInternal;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljp/cygames/omotenashi/push/PushInternal;->registerTokenToOmotenashi(Ljava/lang/String;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushRemoteListenerService$$ExternalSyntheticLambda0 (jp.cygames.omotenashi.push.PushRemoteListenerService$$ExternalSyntheticLambda0)
.class public final synthetic Ljp/cygames/omotenashi/push/PushRemoteListenerService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Ljp/cygames/omotenashi/push/PushCallback;

.field public final synthetic f$2:Ljp/cygames/omotenashi/push/PushRemoteDataModel;


# direct methods
.method public synthetic constructor <init>(ZLjp/cygames/omotenashi/push/PushCallback;Ljp/cygames/omotenashi/push/PushRemoteDataModel;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Ljp/cygames/omotenashi/push/PushRemoteListenerService$$ExternalSyntheticLambda0;->f$0:Z

    iput-object p2, p0, Ljp/cygames/omotenashi/push/PushRemoteListenerService$$ExternalSyntheticLambda0;->f$1:Ljp/cygames/omotenashi/push/PushCallback;

    iput-object p3, p0, Ljp/cygames/omotenashi/push/PushRemoteListenerService$$ExternalSyntheticLambda0;->f$2:Ljp/cygames/omotenashi/push/PushRemoteDataModel;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-boolean v0, p0, Ljp/cygames/omotenashi/push/PushRemoteListenerService$$ExternalSyntheticLambda0;->f$0:Z

    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushRemoteListenerService$$ExternalSyntheticLambda0;->f$1:Ljp/cygames/omotenashi/push/PushCallback;

    iget-object v2, p0, Ljp/cygames/omotenashi/push/PushRemoteListenerService$$ExternalSyntheticLambda0;->f$2:Ljp/cygames/omotenashi/push/PushRemoteDataModel;

    invoke-static {v0, v1, v2}, Ljp/cygames/omotenashi/push/PushRemoteListenerService;->lambda$onMessageReceived$0(ZLjp/cygames/omotenashi/push/PushCallback;Ljp/cygames/omotenashi/push/PushRemoteDataModel;)V

    return-void
.end method
