###### Class jp.cygames.omotenashi.core.ApiClient (jp.cygames.omotenashi.core.ApiClient)
.class Ljp/cygames/omotenashi/core/ApiClient;
.super Ljava/lang/Object;
.source "ApiClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/cygames/omotenashi/core/ApiClient$Holder;
    }
.end annotation


# static fields
.field private static final MAX_RETRY_COUNT:I = 0x5

.field private static final RETRY_WAIT_BASE_SECONDS:I = 0x4

.field private static final random:Ljava/util/Random;


# instance fields
.field private context:Ljp/cygames/omotenashi/core/ApiContext;

.field private final executor:Ljp/cygames/omotenashi/core/ApiExecutor;

.field private final pendingRequests:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljp/cygames/omotenashi/core/ApiPendingRequest;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 45
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Ljp/cygames/omotenashi/core/ApiClient;->random:Ljava/util/Random;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    new-instance v0, Ljp/cygames/omotenashi/core/ApiContext;

    invoke-direct {v0}, Ljp/cygames/omotenashi/core/ApiContext;-><init>()V

    iput-object v0, p0, Ljp/cygames/omotenashi/core/ApiClient;->context:Ljp/cygames/omotenashi/core/ApiContext;

    .line 67
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ljp/cygames/omotenashi/core/ApiClient;->pendingRequests:Ljava/util/Map;

    .line 68
    new-instance v0, Ljp/cygames/omotenashi/core/ApiExecutor;

    invoke-direct {v0}, Ljp/cygames/omotenashi/core/ApiExecutor;-><init>()V

    iput-object v0, p0, Ljp/cygames/omotenashi/core/ApiClient;->executor:Ljp/cygames/omotenashi/core/ApiExecutor;

    return-void
.end method

.method synthetic constructor <init>(Ljp/cygames/omotenashi/core/ApiClient$1;)V
    .registers 2

    .line 23
    invoke-direct {p0}, Ljp/cygames/omotenashi/core/ApiClient;-><init>()V

    return-void
.end method

.method private getDelaySeconds(IZ)I
    .registers 4

    if-ltz p1, :cond_14

    if-nez p2, :cond_8

    if-nez p1, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    const/4 p2, 0x1

    shl-int p1, p2, p1

    mul-int/lit8 p1, p1, 0x4

    .line 201
    sget-object p2, Ljp/cygames/omotenashi/core/ApiClient;->random:Ljava/util/Random;

    invoke-virtual {p2, p1}, Ljava/util/Random;->nextInt(I)I

    move-result p1

    return p1

    .line 190
    :cond_14
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Invalid retryCount: %d"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public static getInstance()Ljp/cygames/omotenashi/core/ApiClient;
    .registers 1

    .line 62
    invoke-static {}, Ljp/cygames/omotenashi/core/ApiClient$Holder;->access$100()Ljp/cygames/omotenashi/core/ApiClient;

    move-result-object v0

    return-object v0
.end method

.method private static getRequestDescription(Ljp/cygames/omotenashi/core/ApiRequest;I)Ljava/lang/String;
    .registers 5

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 144
    const-string v1, "POST"

    invoke-interface {p0}, Ljp/cygames/omotenashi/core/ApiRequest;->getUri()Landroid/net/Uri;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%s %s%n"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 145
    invoke-interface {p0, p1}, Ljp/cygames/omotenashi/core/ApiRequest;->getHeaders(I)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_24
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_46

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 146
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    filled-new-array {v2, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%s: %s%n"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_24

    .line 148
    :cond_46
    new-instance p1, Ljava/lang/String;

    invoke-interface {p0}, Ljp/cygames/omotenashi/core/ApiRequest;->getBody()[B

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getResponseDescription(Ljp/cygames/omotenashi/core/ApiRequest;Ljp/cygames/omotenashi/core/ApiResponse;)Ljava/lang/String;
    .registers 5

    .line 154
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 155
    const-string v1, "POST"

    invoke-interface {p0}, Ljp/cygames/omotenashi/core/ApiRequest;->getUri()Landroid/net/Uri;

    move-result-object p0

    filled-new-array {v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%s %s%n"

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiResponse;->getError()Ljava/lang/Exception;

    move-result-object p0

    if-eqz p0, :cond_35

    .line 157
    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiResponse;->getError()Ljava/lang/Exception;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 158
    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiResponse;->getError()Ljava/lang/Exception;

    move-result-object p0

    invoke-static {p0}, Ljp/cygames/omotenashi/core/ApiClient;->getStackTraceAsString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_63

    .line 160
    :cond_35
    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiResponse;->getStatusCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Status: %d"

    invoke-static {p0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiResponse;->getResponseBody()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_5e

    .line 162
    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiResponse;->getResponseBody()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_63

    .line 164
    :cond_5e
    const-string p0, "(No response body)"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    :goto_63
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getStackTraceAsString(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 3

    .line 172
    :try_start_0
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_2c

    .line 173
    :try_start_5
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_22

    .line 174
    :try_start_a
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 175
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_18

    .line 176
    :try_start_11
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_22

    .line 177
    :try_start_14
    invoke-virtual {v0}, Ljava/io/StringWriter;->close()V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_17} :catch_2c

    return-object p0

    :catchall_18
    move-exception p0

    .line 173
    :try_start_19
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_1d

    goto :goto_21

    :catchall_1d
    move-exception v1

    :try_start_1e
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_21
    throw p0
    :try_end_22
    .catchall {:try_start_1e .. :try_end_22} :catchall_22

    :catchall_22
    move-exception p0

    .line 172
    :try_start_23
    invoke-virtual {v0}, Ljava/io/StringWriter;->close()V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_27

    goto :goto_2b

    :catchall_27
    move-exception v0

    :try_start_28
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2b
    throw p0
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_2c} :catch_2c

    .line 178
    :catch_2c
    const-string p0, "Cannot open StringWriter"

    return-object p0
.end method

.method private processRequest(Ljp/cygames/omotenashi/core/ApiRequest;I)V
    .registers 9

    .line 106
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    .line 107
    invoke-static {p1, p2}, Ljp/cygames/omotenashi/core/ApiClient;->getRequestDescription(Ljp/cygames/omotenashi/core/ApiRequest;I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "omotenashi Request [%s] ---> %s"

    invoke-static {v2, v1}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 109
    iget-object v1, p0, Ljp/cygames/omotenashi/core/ApiClient;->context:Ljp/cygames/omotenashi/core/ApiContext;

    invoke-interface {p1, v1}, Ljp/cygames/omotenashi/core/ApiRequest;->shouldSkip(Ljp/cygames/omotenashi/core/ApiContext;)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 110
    const-string p1, "omotenashi Request Skipped: [%s]"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 114
    :cond_27
    new-instance v1, Ljp/cygames/omotenashi/core/ApiExecutor$Task;

    .line 115
    invoke-interface {p1, p2}, Ljp/cygames/omotenashi/core/ApiRequest;->getHeaders(I)Ljava/util/Map;

    move-result-object v2

    .line 116
    invoke-interface {p1}, Ljp/cygames/omotenashi/core/ApiRequest;->getUri()Landroid/net/Uri;

    move-result-object v3

    .line 117
    invoke-interface {p1}, Ljp/cygames/omotenashi/core/ApiRequest;->getBody()[B

    move-result-object v4

    new-instance v5, Ljp/cygames/omotenashi/core/ApiClient$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0, p1, p2, v0}, Ljp/cygames/omotenashi/core/ApiClient$$ExternalSyntheticLambda0;-><init>(Ljp/cygames/omotenashi/core/ApiClient;Ljp/cygames/omotenashi/core/ApiRequest;ILjava/lang/String;)V

    invoke-direct {v1, v2, v3, v4, v5}, Ljp/cygames/omotenashi/core/ApiExecutor$Task;-><init>(Ljava/util/Map;Landroid/net/Uri;[BLjp/cygames/omotenashi/core/ApiExecutor$ResultCallback;)V

    .line 132
    invoke-interface {p1}, Ljp/cygames/omotenashi/core/ApiRequest;->getType()Ljp/cygames/omotenashi/core/ApiRequestType;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/ApiRequestType;->allowInitialDelay()Z

    move-result v0

    invoke-direct {p0, p2, v0}, Ljp/cygames/omotenashi/core/ApiClient;->getDelaySeconds(IZ)I

    move-result p2

    .line 133
    invoke-interface {p1}, Ljp/cygames/omotenashi/core/ApiRequest;->getUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "API Request [%s] runs after %d seconds."

    invoke-static {v0, p1}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 134
    iget-object p1, p0, Ljp/cygames/omotenashi/core/ApiClient;->executor:Ljp/cygames/omotenashi/core/ApiExecutor;

    invoke-virtual {p1, p2, v1}, Ljp/cygames/omotenashi/core/ApiExecutor;->schedule(ILjp/cygames/omotenashi/core/ApiExecutor$Task;)V

    return-void
.end method

.method private static shouldRetry(Ljp/cygames/omotenashi/core/ApiRequest;Ljp/cygames/omotenashi/core/ApiResponse;I)Z
    .registers 4

    const/4 v0, 0x5

    if-ge p2, v0, :cond_15

    .line 138
    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiResponse;->shouldRetry()Z

    move-result p1

    if-eqz p1, :cond_15

    invoke-interface {p0}, Ljp/cygames/omotenashi/core/ApiRequest;->getType()Ljp/cygames/omotenashi/core/ApiRequestType;

    move-result-object p0

    invoke-virtual {p0}, Ljp/cygames/omotenashi/core/ApiRequestType;->shouldRetry()Z

    move-result p0

    if-eqz p0, :cond_15

    const/4 p0, 0x1

    goto :goto_16

    :cond_15
    const/4 p0, 0x0

    :goto_16
    return p0
.end method


# virtual methods
.method public enqueueWaitConversion(Landroid/content/Context;Ljava/lang/String;Ljp/cygames/omotenashi/core/ApiPendingRequest;)V
    .registers 5

    .line 76
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiClient;->context:Ljp/cygames/omotenashi/core/ApiContext;

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/ApiContext;->getAppViewerId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 77
    iget-object p1, p0, Ljp/cygames/omotenashi/core/ApiClient;->pendingRequests:Ljava/util/Map;

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_26

    .line 79
    :cond_12
    iget-object p2, p0, Ljp/cygames/omotenashi/core/ApiClient;->context:Ljp/cygames/omotenashi/core/ApiContext;

    invoke-virtual {p2}, Ljp/cygames/omotenashi/core/ApiContext;->getAppViewerId()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-interface {p3, p1, p2}, Ljp/cygames/omotenashi/core/ApiPendingRequest;->createRequest(Landroid/content/Context;Ljava/lang/String;)Ljp/cygames/omotenashi/core/ApiRequest;

    move-result-object p1

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Ljp/cygames/omotenashi/core/ApiClient;->processRequest(Ljp/cygames/omotenashi/core/ApiRequest;I)V

    :goto_26
    return-void
.end method

.method public getAppViewerId()Ljava/lang/String;
    .registers 2

    .line 53
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiClient;->context:Ljp/cygames/omotenashi/core/ApiContext;

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/ApiContext;->getAppViewerId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$processRequest$0$jp-cygames-omotenashi-core-ApiClient(Ljp/cygames/omotenashi/core/ApiRequest;ILjava/lang/String;ILjava/lang/String;Ljava/lang/Exception;)V
    .registers 14

    .line 119
    new-instance v6, Ljp/cygames/omotenashi/core/ApiResponse;

    move-object v0, v6

    move-object v1, p1

    move v2, p2

    move v3, p4

    move-object v4, p5

    move-object v5, p6

    invoke-direct/range {v0 .. v5}, Ljp/cygames/omotenashi/core/ApiResponse;-><init>(Ljp/cygames/omotenashi/core/ApiRequest;IILjava/lang/String;Ljava/lang/Exception;)V

    .line 120
    invoke-static {p1, v6}, Ljp/cygames/omotenashi/core/ApiClient;->getResponseDescription(Ljp/cygames/omotenashi/core/ApiRequest;Ljp/cygames/omotenashi/core/ApiResponse;)Ljava/lang/String;

    move-result-object p4

    filled-new-array {p3, p4}, [Ljava/lang/Object;

    move-result-object p3

    const-string p4, "omotenashi Response [%s] <--- %s"

    invoke-static {p4, p3}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 121
    invoke-interface {p1}, Ljp/cygames/omotenashi/core/ApiRequest;->getCallback()Ljp/cygames/omotenashi/core/ApiRequestCallback;

    move-result-object p3

    invoke-interface {p3, v6}, Ljp/cygames/omotenashi/core/ApiRequestCallback;->onResponse(Ljp/cygames/omotenashi/core/ApiResponse;)V

    .line 124
    invoke-static {p1, v6, p2}, Ljp/cygames/omotenashi/core/ApiClient;->shouldRetry(Ljp/cygames/omotenashi/core/ApiRequest;Ljp/cygames/omotenashi/core/ApiResponse;I)Z

    move-result p3

    if-eqz p3, :cond_2b

    add-int/lit8 p2, p2, 0x1

    .line 125
    invoke-direct {p0, p1, p2}, Ljp/cygames/omotenashi/core/ApiClient;->processRequest(Ljp/cygames/omotenashi/core/ApiRequest;I)V

    goto :goto_38

    .line 127
    :cond_2b
    new-instance p2, Ljp/cygames/omotenashi/core/ApiContext$Editor;

    iget-object p3, p0, Ljp/cygames/omotenashi/core/ApiClient;->context:Ljp/cygames/omotenashi/core/ApiContext;

    invoke-direct {p2, p3}, Ljp/cygames/omotenashi/core/ApiContext$Editor;-><init>(Ljp/cygames/omotenashi/core/ApiContext;)V

    invoke-interface {p1, p2}, Ljp/cygames/omotenashi/core/ApiRequest;->updateContext(Ljp/cygames/omotenashi/core/ApiContext$Editor;)Ljp/cygames/omotenashi/core/ApiContext;

    move-result-object p1

    iput-object p1, p0, Ljp/cygames/omotenashi/core/ApiClient;->context:Ljp/cygames/omotenashi/core/ApiContext;

    :goto_38
    return-void
.end method

.method public notifyConversion(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    .line 88
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 89
    const-string p1, "Empty appViewerId is set to ApiClient"

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->w(Ljava/lang/String;)V

    return-void

    .line 93
    :cond_c
    new-instance v0, Ljp/cygames/omotenashi/core/ApiContext$Editor;

    iget-object v1, p0, Ljp/cygames/omotenashi/core/ApiClient;->context:Ljp/cygames/omotenashi/core/ApiContext;

    invoke-direct {v0, v1}, Ljp/cygames/omotenashi/core/ApiContext$Editor;-><init>(Ljp/cygames/omotenashi/core/ApiContext;)V

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/ApiContext$Editor;->clear()Ljp/cygames/omotenashi/core/ApiContext$Editor;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljp/cygames/omotenashi/core/ApiContext$Editor;->setAppViewerId(Ljava/lang/String;)Ljp/cygames/omotenashi/core/ApiContext$Editor;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/ApiContext$Editor;->build()Ljp/cygames/omotenashi/core/ApiContext;

    move-result-object v0

    iput-object v0, p0, Ljp/cygames/omotenashi/core/ApiClient;->context:Ljp/cygames/omotenashi/core/ApiContext;

    .line 94
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiClient;->pendingRequests:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_46

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 95
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljp/cygames/omotenashi/core/ApiPendingRequest;

    invoke-interface {v1, p1, p2}, Ljp/cygames/omotenashi/core/ApiPendingRequest;->createRequest(Landroid/content/Context;Ljava/lang/String;)Ljp/cygames/omotenashi/core/ApiRequest;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Ljp/cygames/omotenashi/core/ApiClient;->processRequest(Ljp/cygames/omotenashi/core/ApiRequest;I)V

    goto :goto_2b

    .line 97
    :cond_46
    iget-object p1, p0, Ljp/cygames/omotenashi/core/ApiClient;->pendingRequests:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public notifyUninstall()V
    .registers 3

    .line 101
    new-instance v0, Ljp/cygames/omotenashi/core/ApiContext$Editor;

    iget-object v1, p0, Ljp/cygames/omotenashi/core/ApiClient;->context:Ljp/cygames/omotenashi/core/ApiContext;

    invoke-direct {v0, v1}, Ljp/cygames/omotenashi/core/ApiContext$Editor;-><init>(Ljp/cygames/omotenashi/core/ApiContext;)V

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/ApiContext$Editor;->clear()Ljp/cygames/omotenashi/core/ApiContext$Editor;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/ApiContext$Editor;->build()Ljp/cygames/omotenashi/core/ApiContext;

    move-result-object v0

    iput-object v0, p0, Ljp/cygames/omotenashi/core/ApiClient;->context:Ljp/cygames/omotenashi/core/ApiContext;

    .line 102
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiClient;->pendingRequests:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public send(Ljp/cygames/omotenashi/core/ApiRequest;)V
    .registers 3

    const/4 v0, 0x0

    .line 84
    invoke-direct {p0, p1, v0}, Ljp/cygames/omotenashi/core/ApiClient;->processRequest(Ljp/cygames/omotenashi/core/ApiRequest;I)V

    return-void
.end method

###### Class jp.cygames.omotenashi.core.ApiClient.AnonymousClass1 (jp.cygames.omotenashi.core.ApiClient$1)
.class synthetic Ljp/cygames/omotenashi/core/ApiClient$1;
.super Ljava/lang/Object;
.source "ApiClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/core/ApiClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class jp.cygames.omotenashi.core.ApiClient.Holder (jp.cygames.omotenashi.core.ApiClient$Holder)
.class Ljp/cygames/omotenashi/core/ApiClient$Holder;
.super Ljava/lang/Object;
.source "ApiClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/core/ApiClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation


# static fields
.field private static final instance:Ljp/cygames/omotenashi/core/ApiClient;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 57
    new-instance v0, Ljp/cygames/omotenashi/core/ApiClient;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljp/cygames/omotenashi/core/ApiClient;-><init>(Ljp/cygames/omotenashi/core/ApiClient$1;)V

    sput-object v0, Ljp/cygames/omotenashi/core/ApiClient$Holder;->instance:Ljp/cygames/omotenashi/core/ApiClient;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Ljp/cygames/omotenashi/core/ApiClient;
    .registers 1

    .line 56
    sget-object v0, Ljp/cygames/omotenashi/core/ApiClient$Holder;->instance:Ljp/cygames/omotenashi/core/ApiClient;

    return-object v0
.end method

###### Class jp.cygames.omotenashi.core.ApiClient$$ExternalSyntheticLambda0 (jp.cygames.omotenashi.core.ApiClient$$ExternalSyntheticLambda0)
.class public final synthetic Ljp/cygames/omotenashi/core/ApiClient$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljp/cygames/omotenashi/core/ApiExecutor$ResultCallback;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/core/ApiClient;

.field public final synthetic f$1:Ljp/cygames/omotenashi/core/ApiRequest;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/core/ApiClient;Ljp/cygames/omotenashi/core/ApiRequest;ILjava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/core/ApiClient$$ExternalSyntheticLambda0;->f$0:Ljp/cygames/omotenashi/core/ApiClient;

    iput-object p2, p0, Ljp/cygames/omotenashi/core/ApiClient$$ExternalSyntheticLambda0;->f$1:Ljp/cygames/omotenashi/core/ApiRequest;

    iput p3, p0, Ljp/cygames/omotenashi/core/ApiClient$$ExternalSyntheticLambda0;->f$2:I

    iput-object p4, p0, Ljp/cygames/omotenashi/core/ApiClient$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onFinish(ILjava/lang/String;Ljava/lang/Exception;)V
    .registers 11

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiClient$$ExternalSyntheticLambda0;->f$0:Ljp/cygames/omotenashi/core/ApiClient;

    iget-object v1, p0, Ljp/cygames/omotenashi/core/ApiClient$$ExternalSyntheticLambda0;->f$1:Ljp/cygames/omotenashi/core/ApiRequest;

    iget v2, p0, Ljp/cygames/omotenashi/core/ApiClient$$ExternalSyntheticLambda0;->f$2:I

    iget-object v3, p0, Ljp/cygames/omotenashi/core/ApiClient$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    move v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-virtual/range {v0 .. v6}, Ljp/cygames/omotenashi/core/ApiClient;->lambda$processRequest$0$jp-cygames-omotenashi-core-ApiClient(Ljp/cygames/omotenashi/core/ApiRequest;ILjava/lang/String;ILjava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method
