###### Class jp.cygames.omotenashi.core.UnregisterApiRequest (jp.cygames.omotenashi.core.UnregisterApiRequest)
.class Ljp/cygames/omotenashi/core/UnregisterApiRequest;
.super Ljava/lang/Object;
.source "UnregisterApiRequest.java"

# interfaces
.implements Ljp/cygames/omotenashi/core/ApiRequest;


# static fields
.field private static final URI_RELATIVE_PATH:Ljava/lang/String; = "v1/Unregister"


# instance fields
.field private final appViewerId:Ljava/lang/String;

.field private final callback:Ljp/cygames/omotenashi/core/ApiRequestCallback;

.field private final config:Ljp/cygames/omotenashi/core/Config;

.field private final context:Landroid/content/Context;

.field private final eventDate:Ljava/util/Date;

.field private final isSandbox:Z

.field private final persistentId:Ljava/lang/String;

.field private final platformInfoProvider:Ljp/cygames/omotenashi/core/PlatformInfoProvider;

.field private final uniqueId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljp/cygames/omotenashi/core/Config;ZLjava/util/Date;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/ApiRequestCallback;Ljp/cygames/omotenashi/core/PlatformInfoProvider;)V
    .registers 10

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Ljp/cygames/omotenashi/core/UnregisterApiRequest;->context:Landroid/content/Context;

    .line 46
    iput-object p2, p0, Ljp/cygames/omotenashi/core/UnregisterApiRequest;->config:Ljp/cygames/omotenashi/core/Config;

    .line 47
    iput-boolean p3, p0, Ljp/cygames/omotenashi/core/UnregisterApiRequest;->isSandbox:Z

    .line 48
    iput-object p4, p0, Ljp/cygames/omotenashi/core/UnregisterApiRequest;->eventDate:Ljava/util/Date;

    .line 49
    iput-object p5, p0, Ljp/cygames/omotenashi/core/UnregisterApiRequest;->appViewerId:Ljava/lang/String;

    .line 50
    iput-object p6, p0, Ljp/cygames/omotenashi/core/UnregisterApiRequest;->uniqueId:Ljava/lang/String;

    .line 51
    iput-object p7, p0, Ljp/cygames/omotenashi/core/UnregisterApiRequest;->persistentId:Ljava/lang/String;

    .line 52
    iput-object p8, p0, Ljp/cygames/omotenashi/core/UnregisterApiRequest;->callback:Ljp/cygames/omotenashi/core/ApiRequestCallback;

    .line 53
    iput-object p9, p0, Ljp/cygames/omotenashi/core/UnregisterApiRequest;->platformInfoProvider:Ljp/cygames/omotenashi/core/PlatformInfoProvider;

    return-void
.end method


# virtual methods
.method public getBody()[B
    .registers 3

    .line 93
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iget-boolean v1, p0, Ljp/cygames/omotenashi/core/UnregisterApiRequest;->isSandbox:Z

    invoke-static {v0, v1}, Ljp/cygames/omotenashi/core/ApiRequestHelper;->createBody(Ljava/util/Map;Z)[B

    move-result-object v0

    return-object v0
.end method

.method public getCallback()Ljp/cygames/omotenashi/core/ApiRequestCallback;
    .registers 2

    .line 65
    iget-object v0, p0, Ljp/cygames/omotenashi/core/UnregisterApiRequest;->callback:Ljp/cygames/omotenashi/core/ApiRequestCallback;

    return-object v0
.end method

.method public getHeaders(I)Ljava/util/Map;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 77
    iget-object v0, p0, Ljp/cygames/omotenashi/core/UnregisterApiRequest;->context:Landroid/content/Context;

    iget-object v1, p0, Ljp/cygames/omotenashi/core/UnregisterApiRequest;->config:Ljp/cygames/omotenashi/core/Config;

    iget-boolean v2, p0, Ljp/cygames/omotenashi/core/UnregisterApiRequest;->isSandbox:Z

    iget-object v3, p0, Ljp/cygames/omotenashi/core/UnregisterApiRequest;->eventDate:Ljava/util/Date;

    iget-object v4, p0, Ljp/cygames/omotenashi/core/UnregisterApiRequest;->appViewerId:Ljava/lang/String;

    iget-object v5, p0, Ljp/cygames/omotenashi/core/UnregisterApiRequest;->uniqueId:Ljava/lang/String;

    iget-object v6, p0, Ljp/cygames/omotenashi/core/UnregisterApiRequest;->persistentId:Ljava/lang/String;

    iget-object v8, p0, Ljp/cygames/omotenashi/core/UnregisterApiRequest;->platformInfoProvider:Ljp/cygames/omotenashi/core/PlatformInfoProvider;

    move v7, p1

    invoke-static/range {v0 .. v8}, Ljp/cygames/omotenashi/core/ApiRequestHelper;->createV1Headers(Landroid/content/Context;Ljp/cygames/omotenashi/core/Config;ZLjava/util/Date;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjp/cygames/omotenashi/core/PlatformInfoProvider;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method public getType()Ljp/cygames/omotenashi/core/ApiRequestType;
    .registers 2

    .line 59
    sget-object v0, Ljp/cygames/omotenashi/core/ApiRequestType;->UNREGISTER:Ljp/cygames/omotenashi/core/ApiRequestType;

    return-object v0
.end method

.method public getUri()Landroid/net/Uri;
    .registers 3

    .line 71
    iget-object v0, p0, Ljp/cygames/omotenashi/core/UnregisterApiRequest;->config:Ljp/cygames/omotenashi/core/Config;

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Config;->getServerUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "v1/Unregister"

    invoke-static {v0, v1}, Ljp/cygames/omotenashi/core/ApiRequestHelper;->getUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public shouldSkip(Ljp/cygames/omotenashi/core/ApiContext;)Z
    .registers 2

    .line 99
    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiContext;->getAppViewerId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    return p1
.end method

.method public updateContext(Ljp/cygames/omotenashi/core/ApiContext$Editor;)Ljp/cygames/omotenashi/core/ApiContext;
    .registers 2

    .line 105
    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiContext$Editor;->build()Ljp/cygames/omotenashi/core/ApiContext;

    move-result-object p1

    return-object p1
.end method
