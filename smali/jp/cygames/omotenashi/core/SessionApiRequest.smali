###### Class jp.cygames.omotenashi.core.SessionApiRequest (jp.cygames.omotenashi.core.SessionApiRequest)
.class Ljp/cygames/omotenashi/core/SessionApiRequest;
.super Ljava/lang/Object;
.source "SessionApiRequest.java"

# interfaces
.implements Ljp/cygames/omotenashi/core/ApiRequest;


# static fields
.field private static final URI_RELATIVE_PATH:Ljava/lang/String; = "v2/session"


# instance fields
.field private final callback:Ljp/cygames/omotenashi/core/ApiRequestCallback;

.field private final config:Ljp/cygames/omotenashi/core/Config;

.field private final context:Landroid/content/Context;

.field private final deviceId:Ljava/lang/String;

.field private final eventDate:Ljava/util/Date;

.field private final isSandbox:Z

.field private final notificationStatus:Ljp/cygames/omotenashi/core/NotificationStatus;

.field private final persistentId:Ljava/lang/String;

.field private final platformInfoProvider:Ljp/cygames/omotenashi/core/PlatformInfoProvider;

.field private final uniqueId:Ljava/lang/String;

.field private final userId:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljp/cygames/omotenashi/core/Config;ZLjava/util/Date;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/NotificationStatus;Ljp/cygames/omotenashi/core/ApiRequestCallback;Ljp/cygames/omotenashi/core/PlatformInfoProvider;)V
    .registers 12

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->context:Landroid/content/Context;

    .line 56
    iput-object p2, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->config:Ljp/cygames/omotenashi/core/Config;

    .line 57
    iput-boolean p3, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->isSandbox:Z

    .line 58
    iput-object p4, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->eventDate:Ljava/util/Date;

    .line 59
    iput-object p5, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->userId:Ljava/lang/String;

    .line 60
    iput-object p6, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->deviceId:Ljava/lang/String;

    .line 61
    iput-object p7, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->uniqueId:Ljava/lang/String;

    .line 62
    iput-object p8, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->persistentId:Ljava/lang/String;

    .line 63
    iput-object p9, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->notificationStatus:Ljp/cygames/omotenashi/core/NotificationStatus;

    .line 64
    iput-object p10, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->callback:Ljp/cygames/omotenashi/core/ApiRequestCallback;

    .line 65
    iput-object p11, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->platformInfoProvider:Ljp/cygames/omotenashi/core/PlatformInfoProvider;

    return-void
.end method


# virtual methods
.method public getBody()[B
    .registers 4

    .line 106
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 107
    iget-object v1, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->notificationStatus:Ljp/cygames/omotenashi/core/NotificationStatus;

    invoke-virtual {v1}, Ljp/cygames/omotenashi/core/NotificationStatus;->getRawValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "notificationStatus"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    iget-boolean v1, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->isSandbox:Z

    invoke-static {v0, v1}, Ljp/cygames/omotenashi/core/ApiRequestHelper;->createBody(Ljava/util/Map;Z)[B

    move-result-object v0

    return-object v0
.end method

.method public getCallback()Ljp/cygames/omotenashi/core/ApiRequestCallback;
    .registers 2

    .line 77
    iget-object v0, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->callback:Ljp/cygames/omotenashi/core/ApiRequestCallback;

    return-object v0
.end method

.method public getHeaders(I)Ljava/util/Map;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 89
    iget-object v0, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->context:Landroid/content/Context;

    iget-object v1, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->config:Ljp/cygames/omotenashi/core/Config;

    iget-boolean v2, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->isSandbox:Z

    iget-object v3, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->eventDate:Ljava/util/Date;

    iget-object v4, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->userId:Ljava/lang/String;

    iget-object v5, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->deviceId:Ljava/lang/String;

    iget-object v6, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->uniqueId:Ljava/lang/String;

    iget-object v7, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->persistentId:Ljava/lang/String;

    iget-object v9, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->platformInfoProvider:Ljp/cygames/omotenashi/core/PlatformInfoProvider;

    move v8, p1

    invoke-static/range {v0 .. v9}, Ljp/cygames/omotenashi/core/ApiRequestHelper;->createV2Headers(Landroid/content/Context;Ljp/cygames/omotenashi/core/Config;ZLjava/util/Date;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjp/cygames/omotenashi/core/PlatformInfoProvider;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method public getType()Ljp/cygames/omotenashi/core/ApiRequestType;
    .registers 2

    .line 71
    sget-object v0, Ljp/cygames/omotenashi/core/ApiRequestType;->SESSION:Ljp/cygames/omotenashi/core/ApiRequestType;

    return-object v0
.end method

.method public getUri()Landroid/net/Uri;
    .registers 3

    .line 83
    iget-object v0, p0, Ljp/cygames/omotenashi/core/SessionApiRequest;->config:Ljp/cygames/omotenashi/core/Config;

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Config;->getServerUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "v2/session"

    invoke-static {v0, v1}, Ljp/cygames/omotenashi/core/ApiRequestHelper;->getUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public shouldSkip(Ljp/cygames/omotenashi/core/ApiContext;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public updateContext(Ljp/cygames/omotenashi/core/ApiContext$Editor;)Ljp/cygames/omotenashi/core/ApiContext;
    .registers 2

    .line 119
    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiContext$Editor;->build()Ljp/cygames/omotenashi/core/ApiContext;

    move-result-object p1

    return-object p1
.end method
