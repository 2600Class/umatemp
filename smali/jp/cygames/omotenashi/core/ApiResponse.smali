###### Class jp.cygames.omotenashi.core.ApiResponse (jp.cygames.omotenashi.core.ApiResponse)
.class Ljp/cygames/omotenashi/core/ApiResponse;
.super Ljava/lang/Object;
.source "ApiResponse.java"


# instance fields
.field private final error:Ljava/lang/Exception;

.field private final request:Ljp/cygames/omotenashi/core/ApiRequest;

.field private final responseBody:Ljava/lang/String;

.field private final retryCount:I

.field private final statusCode:I


# direct methods
.method constructor <init>(Ljp/cygames/omotenashi/core/ApiRequest;IILjava/lang/String;Ljava/lang/Exception;)V
    .registers 6

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Ljp/cygames/omotenashi/core/ApiResponse;->request:Ljp/cygames/omotenashi/core/ApiRequest;

    .line 38
    iput p2, p0, Ljp/cygames/omotenashi/core/ApiResponse;->retryCount:I

    .line 39
    iput p3, p0, Ljp/cygames/omotenashi/core/ApiResponse;->statusCode:I

    .line 40
    iput-object p4, p0, Ljp/cygames/omotenashi/core/ApiResponse;->responseBody:Ljava/lang/String;

    .line 41
    iput-object p5, p0, Ljp/cygames/omotenashi/core/ApiResponse;->error:Ljava/lang/Exception;

    return-void
.end method

.method private stringFromBytes([B)Ljava/lang/String;
    .registers 4

    .line 98
    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method


# virtual methods
.method public getError()Ljava/lang/Exception;
    .registers 2

    .line 75
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiResponse;->error:Ljava/lang/Exception;

    return-object v0
.end method

.method getRequestBody()Ljava/util/Map;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 51
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiResponse;->request:Ljp/cygames/omotenashi/core/ApiRequest;

    invoke-interface {v0}, Ljp/cygames/omotenashi/core/ApiRequest;->getBody()[B

    move-result-object v0

    invoke-direct {p0, v0}, Ljp/cygames/omotenashi/core/ApiResponse;->stringFromBytes([B)Ljava/lang/String;

    move-result-object v0

    .line 52
    const-string v1, "&"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 53
    new-instance v1, Ljava/util/HashMap;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    .line 54
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_19
    if-ge v4, v2, :cond_33

    aget-object v5, v0, v4

    .line 55
    const-string v6, "="

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 56
    array-length v6, v5

    const/4 v7, 0x2

    if-ge v6, v7, :cond_28

    goto :goto_30

    .line 59
    :cond_28
    aget-object v6, v5, v3

    const/4 v7, 0x1

    aget-object v5, v5, v7

    invoke-interface {v1, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_30
    add-int/lit8 v4, v4, 0x1

    goto :goto_19

    :cond_33
    return-object v1
.end method

.method getRequestHeaders()Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 46
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiResponse;->request:Ljp/cygames/omotenashi/core/ApiRequest;

    iget v1, p0, Ljp/cygames/omotenashi/core/ApiResponse;->retryCount:I

    invoke-interface {v0, v1}, Ljp/cygames/omotenashi/core/ApiRequest;->getHeaders(I)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getRequestPath()Ljava/lang/String;
    .registers 2

    .line 80
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiResponse;->request:Ljp/cygames/omotenashi/core/ApiRequest;

    invoke-interface {v0}, Ljp/cygames/omotenashi/core/ApiRequest;->getUri()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRequestType()Ljp/cygames/omotenashi/core/ApiRequestType;
    .registers 2

    .line 85
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiResponse;->request:Ljp/cygames/omotenashi/core/ApiRequest;

    invoke-interface {v0}, Ljp/cygames/omotenashi/core/ApiRequest;->getType()Ljp/cygames/omotenashi/core/ApiRequestType;

    move-result-object v0

    return-object v0
.end method

.method public getResponseBody()Ljava/lang/String;
    .registers 2

    .line 70
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiResponse;->responseBody:Ljava/lang/String;

    return-object v0
.end method

.method public getStatusCode()I
    .registers 2

    .line 65
    iget v0, p0, Ljp/cygames/omotenashi/core/ApiResponse;->statusCode:I

    return v0
.end method

.method public isSuccess()Z
    .registers 3

    .line 89
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiResponse;->error:Ljava/lang/Exception;

    if-nez v0, :cond_10

    iget v0, p0, Ljp/cygames/omotenashi/core/ApiResponse;->statusCode:I

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_10

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public shouldRetry()Z
    .registers 3

    .line 93
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiResponse;->error:Ljava/lang/Exception;

    if-nez v0, :cond_d

    iget v0, p0, Ljp/cygames/omotenashi/core/ApiResponse;->statusCode:I

    const/16 v1, 0x1f4

    if-lt v0, v1, :cond_b

    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 v0, 0x1

    :goto_e
    return v0
.end method
