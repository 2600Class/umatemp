###### Class jp.cygames.omotenashi.core.ApiRequest (jp.cygames.omotenashi.core.ApiRequest)
.class interface abstract Ljp/cygames/omotenashi/core/ApiRequest;
.super Ljava/lang/Object;
.source "ApiRequest.java"


# virtual methods
.method public abstract getBody()[B
.end method

.method public abstract getCallback()Ljp/cygames/omotenashi/core/ApiRequestCallback;
.end method

.method public abstract getHeaders(I)Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getType()Ljp/cygames/omotenashi/core/ApiRequestType;
.end method

.method public abstract getUri()Landroid/net/Uri;
.end method

.method public abstract shouldSkip(Ljp/cygames/omotenashi/core/ApiContext;)Z
.end method

.method public abstract updateContext(Ljp/cygames/omotenashi/core/ApiContext$Editor;)Ljp/cygames/omotenashi/core/ApiContext;
.end method
