###### Class jp.cygames.omotenashi.core.EventApiPendingRequest (jp.cygames.omotenashi.core.EventApiPendingRequest)
.class Ljp/cygames/omotenashi/core/EventApiPendingRequest;
.super Ljava/lang/Object;
.source "EventApiPendingRequest.java"

# interfaces
.implements Ljp/cygames/omotenashi/core/ApiPendingRequest;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;,
        Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;,
        Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;
    }
.end annotation


# static fields
.field private static final EVENT_OS_CODE:I = 0x1


# instance fields
.field private final callback:Ljp/cygames/omotenashi/core/ApiRequestCallback;

.field private final config:Ljp/cygames/omotenashi/core/Config;

.field private final contextDelegate:Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;

.field private final eventDate:Ljava/util/Date;

.field private final isSandbox:Z

.field private final itemName:Ljava/lang/String;

.field private final label:Ljava/lang/String;

.field private final orderId:Ljava/lang/String;

.field private final persistentId:Ljava/lang/String;

.field private final platformInfoProvider:Ljp/cygames/omotenashi/core/PlatformInfoProvider;

.field private final sku:Ljava/lang/String;

.field private final type:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

.field private final uniqueId:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;Ljp/cygames/omotenashi/core/Config;ZLjava/util/Date;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/ApiRequestCallback;Ljp/cygames/omotenashi/core/PlatformInfoProvider;Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;)V
    .registers 14

    .line 209
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 210
    iput-object p1, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->type:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    .line 211
    iput-object p2, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->config:Ljp/cygames/omotenashi/core/Config;

    .line 212
    iput-boolean p3, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->isSandbox:Z

    .line 213
    iput-object p4, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->eventDate:Ljava/util/Date;

    .line 214
    iput-object p5, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->uniqueId:Ljava/lang/String;

    .line 215
    iput-object p6, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->persistentId:Ljava/lang/String;

    .line 216
    iput-object p7, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->label:Ljava/lang/String;

    .line 217
    iput-object p8, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->sku:Ljava/lang/String;

    .line 218
    iput-object p9, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->itemName:Ljava/lang/String;

    .line 219
    iput-object p10, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->orderId:Ljava/lang/String;

    .line 220
    iput-object p11, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->callback:Ljp/cygames/omotenashi/core/ApiRequestCallback;

    .line 221
    iput-object p12, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->platformInfoProvider:Ljp/cygames/omotenashi/core/PlatformInfoProvider;

    .line 222
    iput-object p13, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->contextDelegate:Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;

    return-void
.end method

.method static synthetic access$000(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljp/cygames/omotenashi/core/ApiRequestCallback;
    .registers 1

    .line 17
    iget-object p0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->callback:Ljp/cygames/omotenashi/core/ApiRequestCallback;

    return-object p0
.end method

.method static synthetic access$1000(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljava/lang/String;
    .registers 1

    .line 17
    iget-object p0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->orderId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1100(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljava/lang/String;
    .registers 1

    .line 17
    iget-object p0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->sku:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1200(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljava/lang/String;
    .registers 1

    .line 17
    iget-object p0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->itemName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1300(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;
    .registers 1

    .line 17
    iget-object p0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->contextDelegate:Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;

    return-object p0
.end method

.method static synthetic access$200(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljp/cygames/omotenashi/core/Config;
    .registers 1

    .line 17
    iget-object p0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->config:Ljp/cygames/omotenashi/core/Config;

    return-object p0
.end method

.method static synthetic access$300(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Z
    .registers 1

    .line 17
    iget-boolean p0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->isSandbox:Z

    return p0
.end method

.method static synthetic access$400(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljava/util/Date;
    .registers 1

    .line 17
    iget-object p0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->eventDate:Ljava/util/Date;

    return-object p0
.end method

.method static synthetic access$500(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljava/lang/String;
    .registers 1

    .line 17
    iget-object p0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->uniqueId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$600(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljava/lang/String;
    .registers 1

    .line 17
    iget-object p0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->persistentId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$700(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljp/cygames/omotenashi/core/PlatformInfoProvider;
    .registers 1

    .line 17
    iget-object p0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->platformInfoProvider:Ljp/cygames/omotenashi/core/PlatformInfoProvider;

    return-object p0
.end method

.method static synthetic access$900(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljava/lang/String;
    .registers 1

    .line 17
    iget-object p0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->label:Ljava/lang/String;

    return-object p0
.end method

.method public static createLaunchFromNotificationApiPendingRequest(Ljp/cygames/omotenashi/core/Config;ZLjava/util/Date;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/ApiRequestCallback;Ljp/cygames/omotenashi/core/PlatformInfoProvider;)Ljp/cygames/omotenashi/core/ApiPendingRequest;
    .registers 25

    .line 245
    new-instance v14, Ljp/cygames/omotenashi/core/EventApiPendingRequest;

    sget-object v1, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->LAUNCH_FROM_NOTIFICATION:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    const-string v10, ""

    .line 258
    invoke-static {}, Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;->standardDelegate()Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;

    move-result-object v13

    move-object v0, v14

    move-object v2, p0

    move/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p7

    move-object/from16 v9, p6

    move-object/from16 v11, p8

    move-object/from16 v12, p9

    invoke-direct/range {v0 .. v13}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;-><init>(Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;Ljp/cygames/omotenashi/core/Config;ZLjava/util/Date;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/ApiRequestCallback;Ljp/cygames/omotenashi/core/PlatformInfoProvider;Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;)V

    return-object v14
.end method

.method public static createRegisterTokenApiPendingRequest(Ljp/cygames/omotenashi/core/Config;ZLjava/util/Date;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/ApiRequestCallback;Ljp/cygames/omotenashi/core/PlatformInfoProvider;)Ljp/cygames/omotenashi/core/ApiPendingRequest;
    .registers 24

    .line 273
    new-instance v14, Ljp/cygames/omotenashi/core/EventApiPendingRequest;

    sget-object v1, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->REGISTER_TOKEN:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    new-instance v13, Ljp/cygames/omotenashi/core/EventApiPendingRequest$1;

    move-object/from16 v9, p5

    move-object/from16 v10, p6

    invoke-direct {v13, v9, v10}, Ljp/cygames/omotenashi/core/EventApiPendingRequest$1;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v7, 0x0

    const-string v8, ""

    move-object v0, v14

    move-object v2, p0

    move/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v11, p7

    move-object/from16 v12, p8

    invoke-direct/range {v0 .. v13}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;-><init>(Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;Ljp/cygames/omotenashi/core/Config;ZLjava/util/Date;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/ApiRequestCallback;Ljp/cygames/omotenashi/core/PlatformInfoProvider;Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;)V

    return-object v14
.end method

.method public static createSetEnableApiPendingRequest(Ljp/cygames/omotenashi/core/Config;ZLjava/util/Date;Ljava/lang/String;Ljava/lang/String;ZLjp/cygames/omotenashi/core/ApiRequestCallback;Ljp/cygames/omotenashi/core/PlatformInfoProvider;)Ljp/cygames/omotenashi/core/ApiPendingRequest;
    .registers 23

    .line 316
    new-instance v14, Ljp/cygames/omotenashi/core/EventApiPendingRequest;

    sget-object v1, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->IS_ENABLE_PUSH:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    const/4 v0, 0x1

    .line 324
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    if-eqz p5, :cond_e

    .line 325
    const-string v0, "ON"

    goto :goto_10

    :cond_e
    const-string v0, "OFF"

    :goto_10
    move-object v9, v0

    const-string v10, ""

    .line 329
    invoke-static {}, Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;->standardDelegate()Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;

    move-result-object v13

    const/4 v7, 0x0

    move-object v0, v14

    move-object v2, p0

    move/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v11, p6

    move-object/from16 v12, p7

    invoke-direct/range {v0 .. v13}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;-><init>(Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;Ljp/cygames/omotenashi/core/Config;ZLjava/util/Date;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/ApiRequestCallback;Ljp/cygames/omotenashi/core/PlatformInfoProvider;Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;)V

    return-object v14
.end method


# virtual methods
.method public createRequest(Landroid/content/Context;Ljava/lang/String;)Ljp/cygames/omotenashi/core/ApiRequest;
    .registers 5

    .line 228
    new-instance v0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;

    iget-object v1, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->type:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    invoke-direct {v0, v1, p1, p2, p0}, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;-><init>(Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;Landroid/content/Context;Ljava/lang/String;Ljp/cygames/omotenashi/core/EventApiPendingRequest;)V

    return-object v0
.end method

###### Class jp.cygames.omotenashi.core.EventApiPendingRequest.AnonymousClass1 (jp.cygames.omotenashi.core.EventApiPendingRequest$1)
.class Ljp/cygames/omotenashi/core/EventApiPendingRequest$1;
.super Ljava/lang/Object;
.source "EventApiPendingRequest.java"

# interfaces
.implements Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/cygames/omotenashi/core/EventApiPendingRequest;->createRegisterTokenApiPendingRequest(Ljp/cygames/omotenashi/core/Config;ZLjava/util/Date;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljp/cygames/omotenashi/core/ApiRequestCallback;Ljp/cygames/omotenashi/core/PlatformInfoProvider;)Ljp/cygames/omotenashi/core/ApiPendingRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$country:Ljava/lang/String;

.field final synthetic val$deviceToken:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 286
    iput-object p1, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$1;->val$deviceToken:Ljava/lang/String;

    iput-object p2, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$1;->val$country:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public shouldSkip(Ljp/cygames/omotenashi/core/ApiContext;)Z
    .registers 4

    .line 290
    iget-object v0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$1;->val$deviceToken:Ljava/lang/String;

    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiContext;->getToken()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$1;->val$country:Ljava/lang/String;

    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiContext;->getCountry()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1f

    .line 291
    const-string p1, "Token and country are not changed. skip token registration."

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->i(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_1f
    const/4 p1, 0x0

    return p1
.end method

.method public updateContext(Ljp/cygames/omotenashi/core/ApiContext$Editor;)Ljp/cygames/omotenashi/core/ApiContext;
    .registers 3

    .line 300
    iget-object v0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$1;->val$deviceToken:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljp/cygames/omotenashi/core/ApiContext$Editor;->setToken(Ljava/lang/String;)Ljp/cygames/omotenashi/core/ApiContext$Editor;

    move-result-object p1

    iget-object v0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$1;->val$country:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljp/cygames/omotenashi/core/ApiContext$Editor;->setCountry(Ljava/lang/String;)Ljp/cygames/omotenashi/core/ApiContext$Editor;

    move-result-object p1

    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiContext$Editor;->build()Ljp/cygames/omotenashi/core/ApiContext;

    move-result-object p1

    return-object p1
.end method

###### Class jp.cygames.omotenashi.core.EventApiPendingRequest.AnonymousClass2 (jp.cygames.omotenashi.core.EventApiPendingRequest$2)
.class synthetic Ljp/cygames/omotenashi/core/EventApiPendingRequest$2;
.super Ljava/lang/Object;
.source "EventApiPendingRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/core/EventApiPendingRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$jp$cygames$omotenashi$core$EventApiPendingRequest$EventType:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 75
    invoke-static {}, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->values()[Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$2;->$SwitchMap$jp$cygames$omotenashi$core$EventApiPendingRequest$EventType:[I

    :try_start_9
    sget-object v1, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->IS_ENABLE_PUSH:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    invoke-virtual {v1}, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$2;->$SwitchMap$jp$cygames$omotenashi$core$EventApiPendingRequest$EventType:[I

    sget-object v1, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->REGISTER_TOKEN:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    invoke-virtual {v1}, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$2;->$SwitchMap$jp$cygames$omotenashi$core$EventApiPendingRequest$EventType:[I

    sget-object v1, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->LAUNCH_FROM_NOTIFICATION:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    invoke-virtual {v1}, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    return-void
.end method

###### Class jp.cygames.omotenashi.core.EventApiPendingRequest.ContextDelegate (jp.cygames.omotenashi.core.EventApiPendingRequest$ContextDelegate)
.class interface abstract Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;
.super Ljava/lang/Object;
.source "EventApiPendingRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/core/EventApiPendingRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "ContextDelegate"
.end annotation


# direct methods
.method public static standardDelegate()Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;
    .registers 1

    .line 155
    new-instance v0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate$1;

    invoke-direct {v0}, Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate$1;-><init>()V

    return-object v0
.end method


# virtual methods
.method public abstract shouldSkip(Ljp/cygames/omotenashi/core/ApiContext;)Z
.end method

.method public abstract updateContext(Ljp/cygames/omotenashi/core/ApiContext$Editor;)Ljp/cygames/omotenashi/core/ApiContext;
.end method

###### Class jp.cygames.omotenashi.core.EventApiPendingRequest.ContextDelegate.AnonymousClass1 (jp.cygames.omotenashi.core.EventApiPendingRequest$ContextDelegate$1)
.class Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate$1;
.super Ljava/lang/Object;
.source "EventApiPendingRequest.java"

# interfaces
.implements Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;->standardDelegate()Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public shouldSkip(Ljp/cygames/omotenashi/core/ApiContext;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public updateContext(Ljp/cygames/omotenashi/core/ApiContext$Editor;)Ljp/cygames/omotenashi/core/ApiContext;
    .registers 2

    .line 164
    invoke-virtual {p1}, Ljp/cygames/omotenashi/core/ApiContext$Editor;->build()Ljp/cygames/omotenashi/core/ApiContext;

    move-result-object p1

    return-object p1
.end method

###### Class jp.cygames.omotenashi.core.EventApiPendingRequest.EventApiRequest (jp.cygames.omotenashi.core.EventApiPendingRequest$EventApiRequest)
.class Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;
.super Ljava/lang/Object;
.source "EventApiPendingRequest.java"

# interfaces
.implements Ljp/cygames/omotenashi/core/ApiRequest;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/core/EventApiPendingRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "EventApiRequest"
.end annotation


# static fields
.field private static final URI_RELATIVE_PATH:Ljava/lang/String; = "v1/MeasurementEvent"


# instance fields
.field private final appViewerId:Ljava/lang/String;

.field private final context:Landroid/content/Context;

.field private final pendingRequest:Ljp/cygames/omotenashi/core/EventApiPendingRequest;

.field private final type:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;


# direct methods
.method constructor <init>(Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;Landroid/content/Context;Ljava/lang/String;Ljp/cygames/omotenashi/core/EventApiPendingRequest;)V
    .registers 5

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    iput-object p1, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->type:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    .line 67
    iput-object p2, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->context:Landroid/content/Context;

    .line 68
    iput-object p3, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->appViewerId:Ljava/lang/String;

    .line 69
    iput-object p4, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->pendingRequest:Ljp/cygames/omotenashi/core/EventApiPendingRequest;

    return-void
.end method


# virtual methods
.method public getBody()[B
    .registers 13

    .line 120
    iget-object v0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->type:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    .line 121
    invoke-static {v0}, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->access$100(Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;)I

    move-result v1

    iget-object v0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->type:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    .line 122
    invoke-static {v0}, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->access$800(Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;)Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->pendingRequest:Ljp/cygames/omotenashi/core/EventApiPendingRequest;

    .line 123
    invoke-static {v0}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->access$900(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->pendingRequest:Ljp/cygames/omotenashi/core/EventApiPendingRequest;

    .line 124
    invoke-static {v0}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->access$1000(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->pendingRequest:Ljp/cygames/omotenashi/core/EventApiPendingRequest;

    .line 125
    invoke-static {v0}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->access$1100(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljava/lang/String;

    move-result-object v5

    iget-object v0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->pendingRequest:Ljp/cygames/omotenashi/core/EventApiPendingRequest;

    .line 126
    invoke-static {v0}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->access$1200(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljava/lang/String;

    move-result-object v6

    iget-object v0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->pendingRequest:Ljp/cygames/omotenashi/core/EventApiPendingRequest;

    .line 130
    invoke-static {v0}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->access$300(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Z

    move-result v11

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 120
    invoke-static/range {v1 .. v11}, Ljp/cygames/omotenashi/core/ApiRequestHelper;->createMeasurementEventBody(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DILjava/lang/String;Z)[B

    move-result-object v0

    return-object v0
.end method

.method public getCallback()Ljp/cygames/omotenashi/core/ApiRequestCallback;
    .registers 2

    .line 90
    iget-object v0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->pendingRequest:Ljp/cygames/omotenashi/core/EventApiPendingRequest;

    invoke-static {v0}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->access$000(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljp/cygames/omotenashi/core/ApiRequestCallback;

    move-result-object v0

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

    .line 104
    iget-object v0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->context:Landroid/content/Context;

    iget-object v1, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->pendingRequest:Ljp/cygames/omotenashi/core/EventApiPendingRequest;

    .line 106
    invoke-static {v1}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->access$200(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljp/cygames/omotenashi/core/Config;

    move-result-object v1

    iget-object v2, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->pendingRequest:Ljp/cygames/omotenashi/core/EventApiPendingRequest;

    .line 107
    invoke-static {v2}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->access$300(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Z

    move-result v2

    iget-object v3, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->pendingRequest:Ljp/cygames/omotenashi/core/EventApiPendingRequest;

    .line 108
    invoke-static {v3}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->access$400(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljava/util/Date;

    move-result-object v3

    iget-object v4, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->appViewerId:Ljava/lang/String;

    iget-object v5, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->pendingRequest:Ljp/cygames/omotenashi/core/EventApiPendingRequest;

    .line 110
    invoke-static {v5}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->access$500(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->pendingRequest:Ljp/cygames/omotenashi/core/EventApiPendingRequest;

    .line 111
    invoke-static {v6}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->access$600(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->pendingRequest:Ljp/cygames/omotenashi/core/EventApiPendingRequest;

    .line 113
    invoke-static {v7}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->access$700(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljp/cygames/omotenashi/core/PlatformInfoProvider;

    move-result-object v8

    move v7, p1

    .line 104
    invoke-static/range {v0 .. v8}, Ljp/cygames/omotenashi/core/ApiRequestHelper;->createV1Headers(Landroid/content/Context;Ljp/cygames/omotenashi/core/Config;ZLjava/util/Date;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjp/cygames/omotenashi/core/PlatformInfoProvider;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method public getType()Ljp/cygames/omotenashi/core/ApiRequestType;
    .registers 4

    .line 75
    sget-object v0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$2;->$SwitchMap$jp$cygames$omotenashi$core$EventApiPendingRequest$EventType:[I

    iget-object v1, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->type:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    invoke-virtual {v1}, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_30

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2d

    const/4 v1, 0x3

    if-ne v0, v1, :cond_16

    .line 81
    sget-object v0, Ljp/cygames/omotenashi/core/ApiRequestType;->LAUNCH_FROM_NOTIFICATION:Ljp/cygames/omotenashi/core/ApiRequestType;

    return-object v0

    .line 83
    :cond_16
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid Event Type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->type:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 79
    :cond_2d
    sget-object v0, Ljp/cygames/omotenashi/core/ApiRequestType;->REGISTER_TOKEN:Ljp/cygames/omotenashi/core/ApiRequestType;

    return-object v0

    .line 77
    :cond_30
    sget-object v0, Ljp/cygames/omotenashi/core/ApiRequestType;->SEND_ENABLE_PUSH:Ljp/cygames/omotenashi/core/ApiRequestType;

    return-object v0
.end method

.method public getUri()Landroid/net/Uri;
    .registers 4

    .line 96
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 97
    iget-object v1, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->type:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    invoke-static {v1}, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->access$100(Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "EVENT_ID"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    iget-object v1, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->pendingRequest:Ljp/cygames/omotenashi/core/EventApiPendingRequest;

    invoke-static {v1}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->access$200(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljp/cygames/omotenashi/core/Config;

    move-result-object v1

    invoke-virtual {v1}, Ljp/cygames/omotenashi/core/Config;->getServerUrl()Ljava/lang/String;

    move-result-object v1

    const-string v2, "v1/MeasurementEvent"

    invoke-static {v1, v2, v0}, Ljp/cygames/omotenashi/core/ApiRequestHelper;->getUri(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public shouldSkip(Ljp/cygames/omotenashi/core/ApiContext;)Z
    .registers 3

    .line 136
    iget-object v0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->pendingRequest:Ljp/cygames/omotenashi/core/EventApiPendingRequest;

    invoke-static {v0}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->access$1300(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;

    move-result-object v0

    invoke-interface {v0, p1}, Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;->shouldSkip(Ljp/cygames/omotenashi/core/ApiContext;)Z

    move-result p1

    return p1
.end method

.method public updateContext(Ljp/cygames/omotenashi/core/ApiContext$Editor;)Ljp/cygames/omotenashi/core/ApiContext;
    .registers 3

    .line 142
    iget-object v0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventApiRequest;->pendingRequest:Ljp/cygames/omotenashi/core/EventApiPendingRequest;

    invoke-static {v0}, Ljp/cygames/omotenashi/core/EventApiPendingRequest;->access$1300(Ljp/cygames/omotenashi/core/EventApiPendingRequest;)Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;

    move-result-object v0

    invoke-interface {v0, p1}, Ljp/cygames/omotenashi/core/EventApiPendingRequest$ContextDelegate;->updateContext(Ljp/cygames/omotenashi/core/ApiContext$Editor;)Ljp/cygames/omotenashi/core/ApiContext;

    move-result-object p1

    return-object p1
.end method

###### Class jp.cygames.omotenashi.core.EventApiPendingRequest.EventType (jp.cygames.omotenashi.core.EventApiPendingRequest$EventType)
.class final enum Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;
.super Ljava/lang/Enum;
.source "EventApiPendingRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/core/EventApiPendingRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "EventType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

.field public static final enum IS_ENABLE_PUSH:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

.field public static final enum LAUNCH_FROM_NOTIFICATION:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

.field public static final enum REGISTER_TOKEN:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;


# instance fields
.field private final action:Ljava/lang/String;

.field private final id:I


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 23
    new-instance v0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    const/16 v1, 0x2711

    const-string v2, "LaunchFromNotification"

    const-string v3, "LAUNCH_FROM_NOTIFICATION"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->LAUNCH_FROM_NOTIFICATION:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    .line 24
    new-instance v1, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    const/16 v2, 0x2712

    const-string v3, "PushDeviceTokenReceived"

    const-string v4, "REGISTER_TOKEN"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2, v3}, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v1, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->REGISTER_TOKEN:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    .line 25
    new-instance v2, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    const/16 v3, 0x2713

    const-string v4, "IsEnabledPush"

    const-string v5, "IS_ENABLE_PUSH"

    const/4 v6, 0x2

    invoke-direct {v2, v5, v6, v3, v4}, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v2, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->IS_ENABLE_PUSH:Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    .line 22
    filled-new-array {v0, v1, v2}, [Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    move-result-object v0

    sput-object v0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->$VALUES:[Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 32
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 33
    iput p3, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->id:I

    .line 34
    iput-object p4, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->action:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$100(Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;)I
    .registers 1

    .line 22
    iget p0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->id:I

    return p0
.end method

.method static synthetic access$800(Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;)Ljava/lang/String;
    .registers 1

    .line 22
    iget-object p0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->action:Ljava/lang/String;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;
    .registers 2

    .line 22
    const-class v0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    return-object p0
.end method

.method public static values()[Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;
    .registers 1

    .line 22
    sget-object v0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->$VALUES:[Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    invoke-virtual {v0}, [Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;

    return-object v0
.end method


# virtual methods
.method public getAction()Ljava/lang/String;
    .registers 2

    .line 43
    iget-object v0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->action:Ljava/lang/String;

    return-object v0
.end method

.method public getId()I
    .registers 2

    .line 38
    iget v0, p0, Ljp/cygames/omotenashi/core/EventApiPendingRequest$EventType;->id:I

    return v0
.end method
