###### Class jp.cygames.omotenashi.core.RequestResponse (jp.cygames.omotenashi.core.RequestResponse)
.class public Ljp/cygames/omotenashi/core/RequestResponse;
.super Ljava/lang/Object;
.source "RequestResponse.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/cygames/omotenashi/core/RequestResponse$RequestType;
    }
.end annotation


# instance fields
.field private final body:Lorg/json/JSONObject;

.field private final endpoint:Ljava/lang/String;

.field private final headers:Lorg/json/JSONObject;

.field private final isSuccess:Z

.field private final requestType:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

.field private final response:Ljava/lang/String;

.field private final statusCode:I


# direct methods
.method constructor <init>(Ljp/cygames/omotenashi/core/ApiResponse;)V
    .registers 4

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiResponse;->getRequestHeaders()Ljava/util/Map;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Ljp/cygames/omotenashi/core/RequestResponse;->headers:Lorg/json/JSONObject;

    .line 81
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiResponse;->getRequestBody()Ljava/util/Map;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Ljp/cygames/omotenashi/core/RequestResponse;->body:Lorg/json/JSONObject;

    .line 82
    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiResponse;->getRequestPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/cygames/omotenashi/core/RequestResponse;->endpoint:Ljava/lang/String;

    .line 83
    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiResponse;->getResponseBody()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/cygames/omotenashi/core/RequestResponse;->response:Ljava/lang/String;

    .line 84
    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiResponse;->getStatusCode()I

    move-result v0

    iput v0, p0, Ljp/cygames/omotenashi/core/RequestResponse;->statusCode:I

    .line 85
    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiResponse;->getRequestType()Ljp/cygames/omotenashi/core/ApiRequestType;

    move-result-object v0

    invoke-static {v0}, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;->access$000(Ljp/cygames/omotenashi/core/ApiRequestType;)Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    move-result-object v0

    iput-object v0, p0, Ljp/cygames/omotenashi/core/RequestResponse;->requestType:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    .line 86
    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiResponse;->isSuccess()Z

    move-result p1

    iput-boolean p1, p0, Ljp/cygames/omotenashi/core/RequestResponse;->isSuccess:Z

    return-void
.end method


# virtual methods
.method public getBody()Lorg/json/JSONObject;
    .registers 2

    .line 96
    iget-object v0, p0, Ljp/cygames/omotenashi/core/RequestResponse;->body:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getEndpoint()Ljava/lang/String;
    .registers 2

    .line 101
    iget-object v0, p0, Ljp/cygames/omotenashi/core/RequestResponse;->endpoint:Ljava/lang/String;

    return-object v0
.end method

.method public getHeader()Lorg/json/JSONObject;
    .registers 2

    .line 91
    iget-object v0, p0, Ljp/cygames/omotenashi/core/RequestResponse;->headers:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getIsSuceess()Z
    .registers 2

    .line 120
    iget-boolean v0, p0, Ljp/cygames/omotenashi/core/RequestResponse;->isSuccess:Z

    return v0
.end method

.method public getRequestType()Ljp/cygames/omotenashi/core/RequestResponse$RequestType;
    .registers 2

    .line 115
    iget-object v0, p0, Ljp/cygames/omotenashi/core/RequestResponse;->requestType:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    return-object v0
.end method

.method public getResponse()Ljava/lang/String;
    .registers 2

    .line 106
    iget-object v0, p0, Ljp/cygames/omotenashi/core/RequestResponse;->response:Ljava/lang/String;

    if-nez v0, :cond_6

    const-string v0, ""

    :cond_6
    return-object v0
.end method

.method public getResponseCode()I
    .registers 2

    .line 110
    iget v0, p0, Ljp/cygames/omotenashi/core/RequestResponse;->statusCode:I

    return v0
.end method

###### Class jp.cygames.omotenashi.core.RequestResponse.AnonymousClass1 (jp.cygames.omotenashi.core.RequestResponse$1)
.class synthetic Ljp/cygames/omotenashi/core/RequestResponse$1;
.super Ljava/lang/Object;
.source "RequestResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/core/RequestResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$jp$cygames$omotenashi$core$ApiRequestType:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 22
    invoke-static {}, Ljp/cygames/omotenashi/core/ApiRequestType;->values()[Ljp/cygames/omotenashi/core/ApiRequestType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Ljp/cygames/omotenashi/core/RequestResponse$1;->$SwitchMap$jp$cygames$omotenashi$core$ApiRequestType:[I

    :try_start_9
    sget-object v1, Ljp/cygames/omotenashi/core/ApiRequestType;->SESSION:Ljp/cygames/omotenashi/core/ApiRequestType;

    invoke-virtual {v1}, Ljp/cygames/omotenashi/core/ApiRequestType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Ljp/cygames/omotenashi/core/RequestResponse$1;->$SwitchMap$jp$cygames$omotenashi$core$ApiRequestType:[I

    sget-object v1, Ljp/cygames/omotenashi/core/ApiRequestType;->LAUNCH_FROM_NOTIFICATION:Ljp/cygames/omotenashi/core/ApiRequestType;

    invoke-virtual {v1}, Ljp/cygames/omotenashi/core/ApiRequestType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Ljp/cygames/omotenashi/core/RequestResponse$1;->$SwitchMap$jp$cygames$omotenashi$core$ApiRequestType:[I

    sget-object v1, Ljp/cygames/omotenashi/core/ApiRequestType;->REGISTER_TOKEN:Ljp/cygames/omotenashi/core/ApiRequestType;

    invoke-virtual {v1}, Ljp/cygames/omotenashi/core/ApiRequestType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Ljp/cygames/omotenashi/core/RequestResponse$1;->$SwitchMap$jp$cygames$omotenashi$core$ApiRequestType:[I

    sget-object v1, Ljp/cygames/omotenashi/core/ApiRequestType;->SEND_ENABLE_PUSH:Ljp/cygames/omotenashi/core/ApiRequestType;

    invoke-virtual {v1}, Ljp/cygames/omotenashi/core/ApiRequestType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Ljp/cygames/omotenashi/core/RequestResponse$1;->$SwitchMap$jp$cygames$omotenashi$core$ApiRequestType:[I

    sget-object v1, Ljp/cygames/omotenashi/core/ApiRequestType;->UNREGISTER:Ljp/cygames/omotenashi/core/ApiRequestType;

    invoke-virtual {v1}, Ljp/cygames/omotenashi/core/ApiRequestType;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    return-void
.end method

###### Class jp.cygames.omotenashi.core.RequestResponse.RequestType (jp.cygames.omotenashi.core.RequestResponse$RequestType)
.class public final enum Ljp/cygames/omotenashi/core/RequestResponse$RequestType;
.super Ljava/lang/Enum;
.source "RequestResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/core/RequestResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RequestType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ljp/cygames/omotenashi/core/RequestResponse$RequestType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

.field public static final enum DEVICE_TOKEN_RECEIVED:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

.field public static final enum IS_ENABLED_PUSH:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

.field public static final enum LAUNCH_FROM_PUSH:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

.field public static final enum SESSION:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

.field public static final enum UNDEFINED:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

.field public static final enum UNREGISTER:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 14
    new-instance v0, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    const-string v1, "SESSION"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;->SESSION:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    .line 15
    new-instance v1, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    const-string v2, "LAUNCH_FROM_PUSH"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;->LAUNCH_FROM_PUSH:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    .line 16
    new-instance v2, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    const-string v3, "DEVICE_TOKEN_RECEIVED"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;->DEVICE_TOKEN_RECEIVED:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    .line 17
    new-instance v3, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    const-string v4, "IS_ENABLED_PUSH"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;->IS_ENABLED_PUSH:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    .line 18
    new-instance v4, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    const-string v5, "UNREGISTER"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;->UNREGISTER:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    .line 19
    new-instance v5, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    const-string v6, "UNDEFINED"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;-><init>(Ljava/lang/String;I)V

    sput-object v5, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;->UNDEFINED:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    .line 13
    filled-new-array/range {v0 .. v5}, [Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    move-result-object v0

    sput-object v0, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;->$VALUES:[Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 13
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$000(Ljp/cygames/omotenashi/core/ApiRequestType;)Ljp/cygames/omotenashi/core/RequestResponse$RequestType;
    .registers 1

    .line 13
    invoke-static {p0}, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;->fromApiRequestType(Ljp/cygames/omotenashi/core/ApiRequestType;)Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    move-result-object p0

    return-object p0
.end method

.method private static fromApiRequestType(Ljp/cygames/omotenashi/core/ApiRequestType;)Ljp/cygames/omotenashi/core/RequestResponse$RequestType;
    .registers 2

    .line 22
    sget-object v0, Ljp/cygames/omotenashi/core/RequestResponse$1;->$SwitchMap$jp$cygames$omotenashi$core$ApiRequestType:[I

    invoke-virtual {p0}, Ljp/cygames/omotenashi/core/ApiRequestType;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_26

    const/4 v0, 0x2

    if-eq p0, v0, :cond_23

    const/4 v0, 0x3

    if-eq p0, v0, :cond_20

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1d

    const/4 v0, 0x5

    if-eq p0, v0, :cond_1a

    .line 34
    sget-object p0, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;->UNDEFINED:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    return-object p0

    .line 32
    :cond_1a
    sget-object p0, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;->UNREGISTER:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    return-object p0

    .line 30
    :cond_1d
    sget-object p0, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;->IS_ENABLED_PUSH:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    return-object p0

    .line 28
    :cond_20
    sget-object p0, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;->DEVICE_TOKEN_RECEIVED:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    return-object p0

    .line 26
    :cond_23
    sget-object p0, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;->LAUNCH_FROM_PUSH:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    return-object p0

    .line 24
    :cond_26
    sget-object p0, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;->SESSION:Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/cygames/omotenashi/core/RequestResponse$RequestType;
    .registers 2

    .line 13
    const-class v0, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    return-object p0
.end method

.method public static values()[Ljp/cygames/omotenashi/core/RequestResponse$RequestType;
    .registers 1

    .line 13
    sget-object v0, Ljp/cygames/omotenashi/core/RequestResponse$RequestType;->$VALUES:[Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    invoke-virtual {v0}, [Ljp/cygames/omotenashi/core/RequestResponse$RequestType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljp/cygames/omotenashi/core/RequestResponse$RequestType;

    return-object v0
.end method
