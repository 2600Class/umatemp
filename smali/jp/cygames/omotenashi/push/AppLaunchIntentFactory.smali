###### Class jp.cygames.omotenashi.push.AppLaunchIntentFactory (jp.cygames.omotenashi.push.AppLaunchIntentFactory)
.class final Ljp/cygames/omotenashi/push/AppLaunchIntentFactory;
.super Ljava/lang/Object;
.source "AppLaunchIntentFactory.java"


# static fields
.field private static final EXTRA_KEY_ACTION:Ljava/lang/String; = "action"

.field private static final EXTRA_KEY_ENVELOP:Ljava/lang/String; = "envelop"

.field private static final EXTRA_KEY_EXTRA:Ljava/lang/String; = "extra"

.field private static final EXTRA_KEY_ID:Ljava/lang/String; = "id"

.field private static final EXTRA_KEY_MESSAGE:Ljava/lang/String; = "message"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createBundleExtra(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Landroid/os/Bundle;
    .registers 7

    .line 75
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 76
    const-string v1, "action"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    const-string p0, "id"

    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    const-string p0, "message"

    invoke-virtual {v0, p0, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    const-string p0, "extra"

    invoke-virtual {v0, p0, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    const-string p0, "envelop"

    invoke-virtual {p4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static createBundleExtra(Ljava/lang/String;Ljp/cygames/omotenashi/push/PushLocalDataModel;)Landroid/os/Bundle;
    .registers 5

    .line 53
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getId()Ljava/lang/String;

    move-result-object v0

    .line 54
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getMessage()Ljava/lang/String;

    move-result-object v1

    .line 55
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getExtraString()Ljava/lang/String;

    move-result-object v2

    .line 56
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getJsonData()Lorg/json/JSONObject;

    move-result-object p1

    .line 51
    invoke-static {p0, v0, v1, v2, p1}, Ljp/cygames/omotenashi/push/AppLaunchIntentFactory;->createBundleExtra(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public static createBundleExtra(Ljp/cygames/omotenashi/push/PushRemoteDataModel;)Landroid/os/Bundle;
    .registers 5

    .line 36
    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getMessageId()Ljava/lang/String;

    move-result-object v0

    .line 37
    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getMessage()Ljava/lang/String;

    move-result-object v1

    .line 38
    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getJsonData()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    .line 39
    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getJsonData()Lorg/json/JSONObject;

    move-result-object p0

    .line 34
    const-string v3, "jp.co.cygames.sdk.launch_from_remote_notification"

    invoke-static {v3, v0, v1, v2, p0}, Ljp/cygames/omotenashi/push/AppLaunchIntentFactory;->createBundleExtra(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method
