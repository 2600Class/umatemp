###### Class jp.cygames.omotenashi.core.Omotenashi (jp.cygames.omotenashi.core.Omotenashi)
.class public final Ljp/cygames/omotenashi/core/Omotenashi;
.super Ljava/lang/Object;
.source "Omotenashi.java"


# instance fields
.field private final component:Ljp/cygames/omotenashi/core/Component;


# direct methods
.method public static synthetic $r8$lambda$D-VYSXJD2IjqOl85yHw4LsMJZS8(Ljp/cygames/omotenashi/core/Omotenashi;Ljp/cygames/omotenashi/core/ApiResponse;)V
    .registers 2

    invoke-direct {p0, p1}, Ljp/cygames/omotenashi/core/Omotenashi;->onRequestResponse(Ljp/cygames/omotenashi/core/ApiResponse;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljp/cygames/omotenashi/core/PlatformInfoProvider;)V
    .registers 5

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const-string v0, "4.32.0"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Omotenashi SDK version: %s"

    invoke-static {v1, v0}, Ljp/cygames/omotenashi/core/OmoteLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 34
    new-instance v0, Ljp/cygames/omotenashi/core/Component;

    invoke-direct {v0, p1, p2}, Ljp/cygames/omotenashi/core/Component;-><init>(Landroid/content/Context;Ljp/cygames/omotenashi/core/PlatformInfoProvider;)V

    iput-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    return-void
.end method

.method public static getAppViewerId()Ljava/lang/String;
    .registers 1

    .line 229
    invoke-static {}, Ljp/cygames/omotenashi/core/ApiClient;->getInstance()Ljp/cygames/omotenashi/core/ApiClient;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/ApiClient;->getAppViewerId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_c

    .line 230
    const-string v0, ""

    :cond_c
    return-object v0
.end method

.method public static getSdkVersion()Ljava/lang/String;
    .registers 1

    .line 293
    const-string v0, "4.32.0"

    return-object v0
.end method

.method private onRequestResponse(Ljp/cygames/omotenashi/core/ApiResponse;)V
    .registers 3

    .line 327
    new-instance v0, Ljp/cygames/omotenashi/core/RequestResponse;

    invoke-direct {v0, p1}, Ljp/cygames/omotenashi/core/RequestResponse;-><init>(Ljp/cygames/omotenashi/core/ApiResponse;)V

    .line 328
    iget-object p1, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/Component;->getCallbackBlock()Ljp/cygames/omotenashi/core/CallbackBlock;

    move-result-object p1

    if-eqz p1, :cond_10

    .line 330
    invoke-interface {p1, v0}, Ljp/cygames/omotenashi/core/CallbackBlock;->onRequestResult(Ljp/cygames/omotenashi/core/RequestResponse;)V

    :cond_10
    return-void
.end method

.method public static setDebugLogEnabled(Z)V
    .registers 1

    .line 217
    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->setDebugLogEnabled(Z)V

    return-void
.end method


# virtual methods
.method public getFcmVersion()Ljava/lang/String;
    .registers 3

    .line 321
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPlatformInfoProvider()Ljp/cygames/omotenashi/core/PlatformInfoProvider;

    move-result-object v0

    iget-object v1, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    invoke-virtual {v1}, Ljp/cygames/omotenashi/core/Component;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-interface {v0, v1}, Ljp/cygames/omotenashi/core/PlatformInfoProvider;->getFcmVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getServerUrl()Ljava/lang/String;
    .registers 2

    .line 281
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getConfig()Ljp/cygames/omotenashi/core/Config;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Config;->getServerUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isRequestEnabled()Z
    .registers 2

    .line 206
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPreference()Ljp/cygames/omotenashi/core/Preference;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Preference;->isRequestEnabled()Z

    move-result v0

    return v0
.end method

.method public isSandbox()Z
    .registers 2

    .line 312
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPreference()Ljp/cygames/omotenashi/core/Preference;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Preference;->isSandbox()Z

    move-result v0

    return v0
.end method

.method synthetic lambda$sendIsEnablePush$1$jp-cygames-omotenashi-core-Omotenashi(Ljp/cygames/omotenashi/core/EventApiListener;Ljp/cygames/omotenashi/core/ApiResponse;)V
    .registers 3

    .line 174
    invoke-direct {p0, p2}, Ljp/cygames/omotenashi/core/Omotenashi;->onRequestResponse(Ljp/cygames/omotenashi/core/ApiResponse;)V

    if-eqz p1, :cond_c

    .line 176
    invoke-virtual {p2}, Ljp/cygames/omotenashi/core/ApiResponse;->isSuccess()Z

    move-result p2

    invoke-interface {p1, p2}, Ljp/cygames/omotenashi/core/EventApiListener;->onRequestResult(Z)V

    :cond_c
    return-void
.end method

.method synthetic lambda$sendUidAndToken$0$jp-cygames-omotenashi-core-Omotenashi(Ljp/cygames/omotenashi/core/EventApiListener;Ljp/cygames/omotenashi/core/ApiResponse;)V
    .registers 3

    .line 144
    invoke-direct {p0, p2}, Ljp/cygames/omotenashi/core/Omotenashi;->onRequestResponse(Ljp/cygames/omotenashi/core/ApiResponse;)V

    if-eqz p1, :cond_c

    .line 146
    invoke-virtual {p2}, Ljp/cygames/omotenashi/core/ApiResponse;->isSuccess()Z

    move-result p2

    invoke-interface {p1, p2}, Ljp/cygames/omotenashi/core/EventApiListener;->onRequestResult(Z)V

    :cond_c
    return-void
.end method

.method synthetic lambda$unregister$2$jp-cygames-omotenashi-core-Omotenashi(Ljp/cygames/omotenashi/core/UnregisterApiListener;Ljp/cygames/omotenashi/core/ApiResponse;)V
    .registers 4

    .line 259
    invoke-virtual {p2}, Ljp/cygames/omotenashi/core/ApiResponse;->isSuccess()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 260
    invoke-static {}, Ljp/cygames/omotenashi/core/ApiClient;->getInstance()Ljp/cygames/omotenashi/core/ApiClient;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/ApiClient;->notifyUninstall()V

    :cond_d
    if-eqz p1, :cond_16

    .line 263
    invoke-virtual {p2}, Ljp/cygames/omotenashi/core/ApiResponse;->isSuccess()Z

    move-result v0

    invoke-interface {p1, v0}, Ljp/cygames/omotenashi/core/UnregisterApiListener;->onUnregistered(Z)V

    .line 265
    :cond_16
    invoke-direct {p0, p2}, Ljp/cygames/omotenashi/core/Omotenashi;->onRequestResponse(Ljp/cygames/omotenashi/core/ApiResponse;)V

    return-void
.end method

.method public sendConversion(Ljava/lang/String;)V
    .registers 4

    .line 47
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPreference()Ljp/cygames/omotenashi/core/Preference;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Preference;->isRequestEnabled()Z

    move-result v0

    if-nez v0, :cond_12

    .line 48
    const-string p1, "API \u901a\u4fe1\u30e2\u30fc\u30c9\u304c\u505c\u6b62\u3055\u308c\u3066\u3044\u308b\u305f\u3081\u3001\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u8a08\u6e2c\u3092\u884c\u3044\u307e\u305b\u3093\u3002"

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->i(Ljava/lang/String;)V

    return-void

    .line 53
    :cond_12
    invoke-static {}, Ljp/cygames/omotenashi/core/ApiClient;->getInstance()Ljp/cygames/omotenashi/core/ApiClient;

    move-result-object v0

    iget-object v1, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 54
    invoke-virtual {v1}, Ljp/cygames/omotenashi/core/Component;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 53
    invoke-virtual {v0, v1, p1}, Ljp/cygames/omotenashi/core/ApiClient;->notifyConversion(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public sendIsEnablePush(ZLjp/cygames/omotenashi/core/EventApiListener;)V
    .registers 12

    .line 166
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 167
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getConfig()Ljp/cygames/omotenashi/core/Config;

    move-result-object v1

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 168
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPreference()Ljp/cygames/omotenashi/core/Preference;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Preference;->isSandbox()Z

    move-result v2

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 170
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPreference()Ljp/cygames/omotenashi/core/Preference;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Preference;->getOmotenashiId()Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 171
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPersistentId()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda0;

    invoke-direct {v7, p0, p2}, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda0;-><init>(Ljp/cygames/omotenashi/core/Omotenashi;Ljp/cygames/omotenashi/core/EventApiListener;)V

    iget-object p2, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 179
    invoke-virtual {p2}, Ljp/cygames/omotenashi/core/Component;->getPlatformInfoProvider()Ljp/cygames/omotenashi/core/PlatformInfoProvider;

    move-result-object v8

    move v6, p1

    .line 166
    invoke-static/range {v1 .. v8}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->createSetEnableApiPendingRequest(Ljp/cygames/omotenashi/core/Config;ZLjava/util/Date;Ljava/lang/String;Ljava/lang/String;ZLjp/cygames/omotenashi/core/ApiRequestCallback;Ljp/cygames/omotenashi/core/PlatformInfoProvider;)Ljp/cygames/omotenashi/core/ApiPendingRequest;

    move-result-object p1

    .line 181
    invoke-static {}, Ljp/cygames/omotenashi/core/ApiClient;->getInstance()Ljp/cygames/omotenashi/core/ApiClient;

    move-result-object p2

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 182
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "IsEnablePush"

    .line 181
    invoke-virtual {p2, v0, v1, p1}, Ljp/cygames/omotenashi/core/ApiClient;->enqueueWaitConversion(Landroid/content/Context;Ljava/lang/String;Ljp/cygames/omotenashi/core/ApiPendingRequest;)V

    return-void
.end method

.method public sendLaunchFromNotification(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .registers 15

    .line 103
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 104
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getConfig()Ljp/cygames/omotenashi/core/Config;

    move-result-object v1

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 105
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPreference()Ljp/cygames/omotenashi/core/Preference;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Preference;->isSandbox()Z

    move-result v2

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 107
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPreference()Ljp/cygames/omotenashi/core/Preference;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Preference;->getOmotenashiId()Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 108
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPersistentId()Ljava/lang/String;

    move-result-object v5

    if-nez p3, :cond_2a

    .line 111
    const-string p3, ""

    goto :goto_2e

    :cond_2a
    invoke-virtual {p3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    :goto_2e
    move-object v8, p3

    new-instance v9, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda1;

    invoke-direct {v9, p0}, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda1;-><init>(Ljp/cygames/omotenashi/core/Omotenashi;)V

    iget-object p3, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 113
    invoke-virtual {p3}, Ljp/cygames/omotenashi/core/Component;->getPlatformInfoProvider()Ljp/cygames/omotenashi/core/PlatformInfoProvider;

    move-result-object v10

    move-object v6, p1

    move-object v7, p2

    .line 103
    invoke-static/range {v1 .. v10}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->createLaunchFromNotificationApiPendingRequest(Ljp/cygames/omotenashi/core/Config;ZLjava/util/Date;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/ApiRequestCallback;Ljp/cygames/omotenashi/core/PlatformInfoProvider;)Ljp/cygames/omotenashi/core/ApiPendingRequest;

    move-result-object p1

    .line 115
    invoke-static {}, Ljp/cygames/omotenashi/core/ApiClient;->getInstance()Ljp/cygames/omotenashi/core/ApiClient;

    move-result-object p2

    iget-object p3, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 116
    invoke-virtual {p3}, Ljp/cygames/omotenashi/core/Component;->getContext()Landroid/content/Context;

    move-result-object p3

    const-string v0, "LaunchFromNotification"

    .line 115
    invoke-virtual {p2, p3, v0, p1}, Ljp/cygames/omotenashi/core/ApiClient;->enqueueWaitConversion(Landroid/content/Context;Ljava/lang/String;Ljp/cygames/omotenashi/core/ApiPendingRequest;)V

    return-void
.end method

.method public sendSession(Ljava/lang/String;Ljava/lang/String;)V
    .registers 16

    .line 70
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPreference()Ljp/cygames/omotenashi/core/Preference;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Preference;->isRequestEnabled()Z

    move-result v0

    if-nez v0, :cond_12

    .line 71
    const-string p1, "API \u901a\u4fe1\u30e2\u30fc\u30c9\u304c\u505c\u6b62\u3055\u308c\u3066\u3044\u308b\u305f\u3081\u3001\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u8a08\u6e2c\u3092\u884c\u3044\u307e\u305b\u3093\u3002"

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->i(Ljava/lang/String;)V

    return-void

    .line 75
    :cond_12
    new-instance v12, Ljp/cygames/omotenashi/core/SessionApiRequest;

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 76
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 77
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getConfig()Ljp/cygames/omotenashi/core/Config;

    move-result-object v2

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 78
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPreference()Ljp/cygames/omotenashi/core/Preference;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Preference;->isSandbox()Z

    move-result v3

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 82
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPreference()Ljp/cygames/omotenashi/core/Preference;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Preference;->getOmotenashiId()Ljava/lang/String;

    move-result-object v7

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 83
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPersistentId()Ljava/lang/String;

    move-result-object v8

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 84
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ljp/cygames/omotenashi/core/NotificationStatus;->getCurrentStatus(Landroid/content/Context;)Ljp/cygames/omotenashi/core/NotificationStatus;

    move-result-object v9

    new-instance v10, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda1;

    invoke-direct {v10, p0}, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda1;-><init>(Ljp/cygames/omotenashi/core/Omotenashi;)V

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 86
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPlatformInfoProvider()Ljp/cygames/omotenashi/core/PlatformInfoProvider;

    move-result-object v11

    move-object v0, v12

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v11}, Ljp/cygames/omotenashi/core/SessionApiRequest;-><init>(Landroid/content/Context;Ljp/cygames/omotenashi/core/Config;ZLjava/util/Date;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/NotificationStatus;Ljp/cygames/omotenashi/core/ApiRequestCallback;Ljp/cygames/omotenashi/core/PlatformInfoProvider;)V

    .line 88
    invoke-static {}, Ljp/cygames/omotenashi/core/ApiClient;->getInstance()Ljp/cygames/omotenashi/core/ApiClient;

    move-result-object p1

    invoke-virtual {p1, v12}, Ljp/cygames/omotenashi/core/ApiClient;->send(Ljp/cygames/omotenashi/core/ApiRequest;)V

    return-void
.end method

.method public sendUidAndToken(Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/EventApiListener;)V
    .registers 14

    .line 131
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_53

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_53

    .line 135
    :cond_d
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 136
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getConfig()Ljp/cygames/omotenashi/core/Config;

    move-result-object v1

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 137
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPreference()Ljp/cygames/omotenashi/core/Preference;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Preference;->isSandbox()Z

    move-result v2

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 139
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPreference()Ljp/cygames/omotenashi/core/Preference;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Preference;->getOmotenashiId()Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 140
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPersistentId()Ljava/lang/String;

    move-result-object v5

    new-instance v8, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda2;

    invoke-direct {v8, p0, p3}, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda2;-><init>(Ljp/cygames/omotenashi/core/Omotenashi;Ljp/cygames/omotenashi/core/EventApiListener;)V

    iget-object p3, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 149
    invoke-virtual {p3}, Ljp/cygames/omotenashi/core/Component;->getPlatformInfoProvider()Ljp/cygames/omotenashi/core/PlatformInfoProvider;

    move-result-object v9

    move-object v6, p1

    move-object v7, p2

    .line 135
    invoke-static/range {v1 .. v9}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->createRegisterTokenApiPendingRequest(Ljp/cygames/omotenashi/core/Config;ZLjava/util/Date;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/ApiRequestCallback;Ljp/cygames/omotenashi/core/PlatformInfoProvider;)Ljp/cygames/omotenashi/core/ApiPendingRequest;

    move-result-object p1

    .line 151
    invoke-static {}, Ljp/cygames/omotenashi/core/ApiClient;->getInstance()Ljp/cygames/omotenashi/core/ApiClient;

    move-result-object p2

    iget-object p3, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 152
    invoke-virtual {p3}, Ljp/cygames/omotenashi/core/Component;->getContext()Landroid/content/Context;

    move-result-object p3

    const-string v0, "RegisterToken"

    .line 151
    invoke-virtual {p2, p3, v0, p1}, Ljp/cygames/omotenashi/core/ApiClient;->enqueueWaitConversion(Landroid/content/Context;Ljava/lang/String;Ljp/cygames/omotenashi/core/ApiPendingRequest;)V

    return-void

    .line 132
    :cond_53
    :goto_53
    const-string p1, "\u56fd\u3082\u3057\u304f\u306f\u30c8\u30fc\u30af\u30f3\u304c\u7a7a\u3067\u3059\u3002\u30ad\u30e3\u30f3\u30bb\u30eb\u3057\u307e\u3057\u305f\u3002"

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    return-void
.end method

.method public setCallbackBlock(Ljp/cygames/omotenashi/core/CallbackBlock;)V
    .registers 3

    .line 303
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    invoke-virtual {v0, p1}, Ljp/cygames/omotenashi/core/Component;->setCallbackBlock(Ljp/cygames/omotenashi/core/CallbackBlock;)V

    return-void
.end method

.method public setRequestEnabled(Z)V
    .registers 3

    .line 196
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPreference()Ljp/cygames/omotenashi/core/Preference;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljp/cygames/omotenashi/core/Preference;->setRequestEnabled(Z)V

    return-void
.end method

.method public setSandbox(Z)V
    .registers 3

    .line 316
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPreference()Ljp/cygames/omotenashi/core/Preference;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljp/cygames/omotenashi/core/Preference;->setSandbox(Z)V

    return-void
.end method

.method public unregister(ZLjp/cygames/omotenashi/core/UnregisterApiListener;)V
    .registers 14

    .line 239
    invoke-static {}, Ljp/cygames/omotenashi/core/ApiClient;->getInstance()Ljp/cygames/omotenashi/core/ApiClient;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/ApiClient;->getAppViewerId()Ljava/lang/String;

    move-result-object v6

    if-nez p1, :cond_57

    if-eqz v6, :cond_57

    .line 242
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_13

    goto :goto_57

    .line 250
    :cond_13
    new-instance p1, Ljp/cygames/omotenashi/core/UnregisterApiRequest;

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 251
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 252
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getConfig()Ljp/cygames/omotenashi/core/Config;

    move-result-object v3

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 253
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPreference()Ljp/cygames/omotenashi/core/Preference;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Preference;->isSandbox()Z

    move-result v4

    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 256
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPreference()Ljp/cygames/omotenashi/core/Preference;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Preference;->getOmotenashiId()Ljava/lang/String;

    move-result-object v7

    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 257
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Component;->getPersistentId()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda3;

    invoke-direct {v9, p0, p2}, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda3;-><init>(Ljp/cygames/omotenashi/core/Omotenashi;Ljp/cygames/omotenashi/core/UnregisterApiListener;)V

    iget-object p2, p0, Ljp/cygames/omotenashi/core/Omotenashi;->component:Ljp/cygames/omotenashi/core/Component;

    .line 267
    invoke-virtual {p2}, Ljp/cygames/omotenashi/core/Component;->getPlatformInfoProvider()Ljp/cygames/omotenashi/core/PlatformInfoProvider;

    move-result-object v10

    move-object v1, p1

    invoke-direct/range {v1 .. v10}, Ljp/cygames/omotenashi/core/UnregisterApiRequest;-><init>(Landroid/content/Context;Ljp/cygames/omotenashi/core/Config;ZLjava/util/Date;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/ApiRequestCallback;Ljp/cygames/omotenashi/core/PlatformInfoProvider;)V

    .line 269
    invoke-static {}, Ljp/cygames/omotenashi/core/ApiClient;->getInstance()Ljp/cygames/omotenashi/core/ApiClient;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljp/cygames/omotenashi/core/ApiClient;->send(Ljp/cygames/omotenashi/core/ApiRequest;)V

    return-void

    .line 243
    :cond_57
    :goto_57
    invoke-static {}, Ljp/cygames/omotenashi/core/ApiClient;->getInstance()Ljp/cygames/omotenashi/core/ApiClient;

    move-result-object p1

    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiClient;->notifyUninstall()V

    if-eqz p2, :cond_64

    const/4 p1, 0x1

    .line 245
    invoke-interface {p2, p1}, Ljp/cygames/omotenashi/core/UnregisterApiListener;->onUnregistered(Z)V

    :cond_64
    return-void
.end method

###### Class jp.cygames.omotenashi.core.Omotenashi$$ExternalSyntheticLambda0 (jp.cygames.omotenashi.core.Omotenashi$$ExternalSyntheticLambda0)
.class public final synthetic Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljp/cygames/omotenashi/core/ApiRequestCallback;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/core/Omotenashi;

.field public final synthetic f$1:Ljp/cygames/omotenashi/core/EventApiListener;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/core/Omotenashi;Ljp/cygames/omotenashi/core/EventApiListener;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda0;->f$0:Ljp/cygames/omotenashi/core/Omotenashi;

    iput-object p2, p0, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda0;->f$1:Ljp/cygames/omotenashi/core/EventApiListener;

    return-void
.end method


# virtual methods
.method public final onResponse(Ljp/cygames/omotenashi/core/ApiResponse;)V
    .registers 4

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda0;->f$0:Ljp/cygames/omotenashi/core/Omotenashi;

    iget-object v1, p0, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda0;->f$1:Ljp/cygames/omotenashi/core/EventApiListener;

    invoke-virtual {v0, v1, p1}, Ljp/cygames/omotenashi/core/Omotenashi;->lambda$sendIsEnablePush$1$jp-cygames-omotenashi-core-Omotenashi(Ljp/cygames/omotenashi/core/EventApiListener;Ljp/cygames/omotenashi/core/ApiResponse;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.core.Omotenashi$$ExternalSyntheticLambda2 (jp.cygames.omotenashi.core.Omotenashi$$ExternalSyntheticLambda2)
.class public final synthetic Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljp/cygames/omotenashi/core/ApiRequestCallback;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/core/Omotenashi;

.field public final synthetic f$1:Ljp/cygames/omotenashi/core/EventApiListener;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/core/Omotenashi;Ljp/cygames/omotenashi/core/EventApiListener;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda2;->f$0:Ljp/cygames/omotenashi/core/Omotenashi;

    iput-object p2, p0, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda2;->f$1:Ljp/cygames/omotenashi/core/EventApiListener;

    return-void
.end method


# virtual methods
.method public final onResponse(Ljp/cygames/omotenashi/core/ApiResponse;)V
    .registers 4

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda2;->f$0:Ljp/cygames/omotenashi/core/Omotenashi;

    iget-object v1, p0, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda2;->f$1:Ljp/cygames/omotenashi/core/EventApiListener;

    invoke-virtual {v0, v1, p1}, Ljp/cygames/omotenashi/core/Omotenashi;->lambda$sendUidAndToken$0$jp-cygames-omotenashi-core-Omotenashi(Ljp/cygames/omotenashi/core/EventApiListener;Ljp/cygames/omotenashi/core/ApiResponse;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.core.Omotenashi$$ExternalSyntheticLambda3 (jp.cygames.omotenashi.core.Omotenashi$$ExternalSyntheticLambda3)
.class public final synthetic Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljp/cygames/omotenashi/core/ApiRequestCallback;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/core/Omotenashi;

.field public final synthetic f$1:Ljp/cygames/omotenashi/core/UnregisterApiListener;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/core/Omotenashi;Ljp/cygames/omotenashi/core/UnregisterApiListener;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda3;->f$0:Ljp/cygames/omotenashi/core/Omotenashi;

    iput-object p2, p0, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda3;->f$1:Ljp/cygames/omotenashi/core/UnregisterApiListener;

    return-void
.end method


# virtual methods
.method public final onResponse(Ljp/cygames/omotenashi/core/ApiResponse;)V
    .registers 4

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda3;->f$0:Ljp/cygames/omotenashi/core/Omotenashi;

    iget-object v1, p0, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda3;->f$1:Ljp/cygames/omotenashi/core/UnregisterApiListener;

    invoke-virtual {v0, v1, p1}, Ljp/cygames/omotenashi/core/Omotenashi;->lambda$unregister$2$jp-cygames-omotenashi-core-Omotenashi(Ljp/cygames/omotenashi/core/UnregisterApiListener;Ljp/cygames/omotenashi/core/ApiResponse;)V

    return-void
.end method
