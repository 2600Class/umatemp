###### Class jp.cygames.omotenashi.push.PushLocalNotificationReceiver (jp.cygames.omotenashi.push.PushLocalNotificationReceiver)
.class public Ljp/cygames/omotenashi/push/PushLocalNotificationReceiver;
.super Landroid/content/BroadcastReceiver;
.source "PushLocalNotificationReceiver.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    .line 25
    const-string v0, "Local Notification Received."

    invoke-static {v0}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;)V

    if-eqz p1, :cond_91

    if-eqz p2, :cond_91

    .line 26
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_11

    goto/16 :goto_91

    .line 32
    :cond_11
    const-string v0, "LOCAL_DATA_KEY"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1a

    return-void

    .line 37
    :cond_1a
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ljp/cygames/omotenashi/push/PushInternal;->completeLocalNotification(Landroid/content/Context;Ljava/lang/String;)V

    .line 38
    invoke-static {v0}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;)V

    .line 42
    :try_start_24
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 43
    new-instance v0, Ljp/cygames/omotenashi/push/PushLocalDataModel;

    invoke-direct {v0, v1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;-><init>(Lorg/json/JSONObject;)V

    .line 44
    invoke-static {p1, v0}, Ljp/cygames/omotenashi/push/PushInternal;->removePassedAndSameNotification(Landroid/content/Context;Ljp/cygames/omotenashi/push/PushLocalDataModel;)V

    .line 46
    invoke-static {p1}, Ljp/cygames/omotenashi/push/AppForegroundDetector;->isAppForeground(Landroid/content/Context;)Z

    move-result v1

    .line 49
    invoke-static {}, Ljp/cygames/omotenashi/push/PushInternal;->getInstance()Ljp/cygames/omotenashi/push/PushInternal;

    move-result-object v2

    invoke-virtual {v2}, Ljp/cygames/omotenashi/push/PushInternal;->getCallback()Ljp/cygames/omotenashi/push/PushCallback;

    move-result-object v2

    if-eqz v2, :cond_49

    if-eqz v1, :cond_45

    .line 52
    invoke-interface {v2, v0}, Ljp/cygames/omotenashi/push/PushCallback;->onLocalNotificationReceivedInForeground(Ljp/cygames/omotenashi/push/PushLocalDataModel;)V

    goto :goto_4e

    .line 54
    :cond_45
    invoke-interface {v2, v0}, Ljp/cygames/omotenashi/push/PushCallback;->onLocalNotificationReceivedInBackground(Ljp/cygames/omotenashi/push/PushLocalDataModel;)V

    goto :goto_4e

    .line 57
    :cond_49
    const-string v2, "PushInternal is not initialized."

    invoke-static {v2}, Ljp/cygames/omotenashi/core/OmoteLog;->v(Ljava/lang/String;)V

    :goto_4e
    if-nez v1, :cond_90

    .line 62
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 63
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-class v3, Ljp/cygames/omotenashi/push/AppLauncherActivity;

    invoke-virtual {v3}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 64
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 65
    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v2, 0x34000000

    .line 68
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 72
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v0}, Ljp/cygames/omotenashi/push/AppLaunchIntentFactory;->createBundleExtra(Ljava/lang/String;Ljp/cygames/omotenashi/push/PushLocalDataModel;)Landroid/os/Bundle;

    move-result-object p2

    .line 73
    invoke-virtual {v1, p2}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 75
    new-instance p2, Ljp/cygames/omotenashi/push/PushLocalNotifier;

    invoke-direct {p2, p1, v0, v1}, Ljp/cygames/omotenashi/push/PushLocalNotifier;-><init>(Landroid/content/Context;Ljp/cygames/omotenashi/push/PushLocalDataModel;Landroid/content/Intent;)V

    .line 76
    new-instance v0, Ljp/cygames/omotenashi/push/ConfigModel;

    invoke-direct {v0, p1}, Ljp/cygames/omotenashi/push/ConfigModel;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, v0}, Ljp/cygames/omotenashi/push/PushLocalNotifier;->show(Ljp/cygames/omotenashi/push/ConfigModel;)V
    :try_end_8b
    .catch Lorg/json/JSONException; {:try_start_24 .. :try_end_8b} :catch_8c

    goto :goto_90

    :catch_8c
    move-exception p1

    .line 79
    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->printStackTrace(Ljava/lang/Throwable;)V

    :cond_90
    :goto_90
    return-void

    .line 27
    :cond_91
    :goto_91
    const-string p1, "Received null context or intent."

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;)V

    return-void
.end method
