###### Class com.facebook.appevents.AppEventsManager (com.facebook.appevents.AppEventsManager)
.class public final Lcom/facebook/appevents/AppEventsManager;
.super Ljava/lang/Object;
.source "AppEventsManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0003\u001a\u00020\u0004H\u0007\u00a8\u0006\u0005"
    }
    d2 = {
        "Lcom/facebook/appevents/AppEventsManager;",
        "",
        "()V",
        "start",
        "",
        "facebook-core_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lcom/facebook/appevents/AppEventsManager;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/facebook/appevents/AppEventsManager;

    invoke-direct {v0}, Lcom/facebook/appevents/AppEventsManager;-><init>()V

    sput-object v0, Lcom/facebook/appevents/AppEventsManager;->INSTANCE:Lcom/facebook/appevents/AppEventsManager;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final start()V
    .registers 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-class v0, Lcom/facebook/appevents/AppEventsManager;

    invoke-static {v0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->isObjectCrashing(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    return-void

    .line 40
    :cond_9
    :try_start_9
    sget-object v1, Lcom/facebook/internal/FetchedAppSettingsManager;->INSTANCE:Lcom/facebook/internal/FetchedAppSettingsManager;

    .line 41
    new-instance v1, Lcom/facebook/appevents/AppEventsManager$start$1;

    invoke-direct {v1}, Lcom/facebook/appevents/AppEventsManager$start$1;-><init>()V

    check-cast v1, Lcom/facebook/internal/FetchedAppSettingsManager$FetchedAppSettingsCallback;

    .line 40
    invoke-static {v1}, Lcom/facebook/internal/FetchedAppSettingsManager;->getAppSettingsAsync(Lcom/facebook/internal/FetchedAppSettingsManager$FetchedAppSettingsCallback;)V
    :try_end_15
    .catchall {:try_start_9 .. :try_end_15} :catchall_16

    return-void

    :catchall_16
    move-exception v1

    .line 102
    invoke-static {v1, v0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->handleThrowable(Ljava/lang/Throwable;Ljava/lang/Object;)V

    return-void
.end method

###### Class com.facebook.appevents.AppEventsManager.AnonymousClass1 (com.facebook.appevents.AppEventsManager$start$1)
.class public final Lcom/facebook/appevents/AppEventsManager$start$1;
.super Ljava/lang/Object;
.source "AppEventsManager.kt"

# interfaces
.implements Lcom/facebook/internal/FetchedAppSettingsManager$FetchedAppSettingsCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/facebook/appevents/AppEventsManager;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0012\u0010\u0004\u001a\u00020\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0016\u00a8\u0006\u0007"
    }
    d2 = {
        "com/facebook/appevents/AppEventsManager$start$1",
        "Lcom/facebook/internal/FetchedAppSettingsManager$FetchedAppSettingsCallback;",
        "onError",
        "",
        "onSuccess",
        "fetchedAppSettings",
        "Lcom/facebook/internal/FetchedAppSettings;",
        "facebook-core_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# direct methods
.method public static synthetic $r8$lambda$0PAUrm8uz6IRZB7p4YmFOFdu0xQ(Z)V
    .registers 1

    invoke-static {p0}, Lcom/facebook/appevents/AppEventsManager$start$1;->onSuccess$lambda-8(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$6VwpB02p8fYWMLtsPHG0s4HMAoI(Z)V
    .registers 1

    invoke-static {p0}, Lcom/facebook/appevents/AppEventsManager$start$1;->onSuccess$lambda-6(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$Nj_IsII4v6-SGb0DbyCZZ0u0Deg(Z)V
    .registers 1

    invoke-static {p0}, Lcom/facebook/appevents/AppEventsManager$start$1;->onSuccess$lambda-9(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$WoWBqbKRkhOfRu_nmbLjeJWjYWg(Z)V
    .registers 1

    invoke-static {p0}, Lcom/facebook/appevents/AppEventsManager$start$1;->onSuccess$lambda-2(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$YJAJXpmWNU5JTD1OMRfdNdhwff0(Z)V
    .registers 1

    invoke-static {p0}, Lcom/facebook/appevents/AppEventsManager$start$1;->onSuccess$lambda-7(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$dYsIi3VTi2UuibG-V1tO6X_LXp4(Z)V
    .registers 1

    invoke-static {p0}, Lcom/facebook/appevents/AppEventsManager$start$1;->onSuccess$lambda-5(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$gN0hC5jxVRk4Tu4kjCsGfCl2Av0(Z)V
    .registers 1

    invoke-static {p0}, Lcom/facebook/appevents/AppEventsManager$start$1;->onSuccess$lambda-4(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$pInvfxCR4DySOgduPz0IqkeVKGA(Z)V
    .registers 1

    invoke-static {p0}, Lcom/facebook/appevents/AppEventsManager$start$1;->onSuccess$lambda-1(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$poHoCNQx-olf5G5jcbI3O-g3ihI(Z)V
    .registers 1

    invoke-static {p0}, Lcom/facebook/appevents/AppEventsManager$start$1;->onSuccess$lambda-0(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$z-EiCT5blJ0TIMkew9QcSSSWGZg(Z)V
    .registers 1

    invoke-static {p0}, Lcom/facebook/appevents/AppEventsManager$start$1;->onSuccess$lambda-3(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$z6Plrl8OJncP5oHd5nGxgkn5OF4(Z)V
    .registers 1

    invoke-static {p0}, Lcom/facebook/appevents/AppEventsManager$start$1;->onSuccess$lambda-10(Z)V

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onSuccess$lambda-0(Z)V
    .registers 1

    if-eqz p0, :cond_7

    .line 45
    sget-object p0, Lcom/facebook/appevents/aam/MetadataIndexer;->INSTANCE:Lcom/facebook/appevents/aam/MetadataIndexer;

    invoke-static {}, Lcom/facebook/appevents/aam/MetadataIndexer;->enable()V

    :cond_7
    return-void
.end method

.method private static final onSuccess$lambda-1(Z)V
    .registers 1

    if-eqz p0, :cond_7

    .line 50
    sget-object p0, Lcom/facebook/appevents/restrictivedatafilter/RestrictiveDataManager;->INSTANCE:Lcom/facebook/appevents/restrictivedatafilter/RestrictiveDataManager;

    invoke-static {}, Lcom/facebook/appevents/restrictivedatafilter/RestrictiveDataManager;->enable()V

    :cond_7
    return-void
.end method

.method private static final onSuccess$lambda-10(Z)V
    .registers 1

    if-eqz p0, :cond_7

    .line 95
    sget-object p0, Lcom/facebook/appevents/cloudbridge/AppEventsCAPIManager;->INSTANCE:Lcom/facebook/appevents/cloudbridge/AppEventsCAPIManager;

    invoke-static {}, Lcom/facebook/appevents/cloudbridge/AppEventsCAPIManager;->enable()V

    :cond_7
    return-void
.end method

.method private static final onSuccess$lambda-2(Z)V
    .registers 1

    if-eqz p0, :cond_7

    .line 55
    sget-object p0, Lcom/facebook/appevents/ml/ModelManager;->INSTANCE:Lcom/facebook/appevents/ml/ModelManager;

    invoke-static {}, Lcom/facebook/appevents/ml/ModelManager;->enable()V

    :cond_7
    return-void
.end method

.method private static final onSuccess$lambda-3(Z)V
    .registers 1

    if-eqz p0, :cond_7

    .line 60
    sget-object p0, Lcom/facebook/appevents/eventdeactivation/EventDeactivationManager;->INSTANCE:Lcom/facebook/appevents/eventdeactivation/EventDeactivationManager;

    invoke-static {}, Lcom/facebook/appevents/eventdeactivation/EventDeactivationManager;->enable()V

    :cond_7
    return-void
.end method

.method private static final onSuccess$lambda-4(Z)V
    .registers 1

    if-eqz p0, :cond_7

    .line 65
    sget-object p0, Lcom/facebook/appevents/iap/InAppPurchaseManager;->INSTANCE:Lcom/facebook/appevents/iap/InAppPurchaseManager;

    invoke-static {}, Lcom/facebook/appevents/iap/InAppPurchaseManager;->enableAutoLogging()V

    :cond_7
    return-void
.end method

.method private static final onSuccess$lambda-5(Z)V
    .registers 1

    if-eqz p0, :cond_7

    .line 70
    sget-object p0, Lcom/facebook/appevents/integrity/ProtectedModeManager;->INSTANCE:Lcom/facebook/appevents/integrity/ProtectedModeManager;

    invoke-static {}, Lcom/facebook/appevents/integrity/ProtectedModeManager;->enable()V

    :cond_7
    return-void
.end method

.method private static final onSuccess$lambda-6(Z)V
    .registers 1

    if-eqz p0, :cond_7

    .line 75
    sget-object p0, Lcom/facebook/appevents/integrity/MACARuleMatchingManager;->INSTANCE:Lcom/facebook/appevents/integrity/MACARuleMatchingManager;

    invoke-static {}, Lcom/facebook/appevents/integrity/MACARuleMatchingManager;->enable()V

    :cond_7
    return-void
.end method

.method private static final onSuccess$lambda-7(Z)V
    .registers 1

    if-eqz p0, :cond_7

    .line 80
    sget-object p0, Lcom/facebook/appevents/integrity/BlocklistEventsManager;->INSTANCE:Lcom/facebook/appevents/integrity/BlocklistEventsManager;

    invoke-static {}, Lcom/facebook/appevents/integrity/BlocklistEventsManager;->enable()V

    :cond_7
    return-void
.end method

.method private static final onSuccess$lambda-8(Z)V
    .registers 1

    if-eqz p0, :cond_7

    .line 85
    sget-object p0, Lcom/facebook/appevents/integrity/RedactedEventsManager;->INSTANCE:Lcom/facebook/appevents/integrity/RedactedEventsManager;

    invoke-static {}, Lcom/facebook/appevents/integrity/RedactedEventsManager;->enable()V

    :cond_7
    return-void
.end method

.method private static final onSuccess$lambda-9(Z)V
    .registers 1

    if-eqz p0, :cond_7

    .line 90
    sget-object p0, Lcom/facebook/appevents/integrity/SensitiveParamsManager;->INSTANCE:Lcom/facebook/appevents/integrity/SensitiveParamsManager;

    invoke-static {}, Lcom/facebook/appevents/integrity/SensitiveParamsManager;->enable()V

    :cond_7
    return-void
.end method


# virtual methods
.method public onError()V
    .registers 1

    return-void
.end method

.method public onSuccess(Lcom/facebook/internal/FetchedAppSettings;)V
    .registers 3

    .line 43
    sget-object p1, Lcom/facebook/internal/FeatureManager;->INSTANCE:Lcom/facebook/internal/FeatureManager;

    sget-object p1, Lcom/facebook/internal/FeatureManager$Feature;->AAM:Lcom/facebook/internal/FeatureManager$Feature;

    new-instance v0, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1, v0}, Lcom/facebook/internal/FeatureManager;->checkFeature(Lcom/facebook/internal/FeatureManager$Feature;Lcom/facebook/internal/FeatureManager$Callback;)V

    .line 48
    sget-object p1, Lcom/facebook/internal/FeatureManager;->INSTANCE:Lcom/facebook/internal/FeatureManager;

    sget-object p1, Lcom/facebook/internal/FeatureManager$Feature;->RestrictiveDataFiltering:Lcom/facebook/internal/FeatureManager$Feature;

    new-instance v0, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {p1, v0}, Lcom/facebook/internal/FeatureManager;->checkFeature(Lcom/facebook/internal/FeatureManager$Feature;Lcom/facebook/internal/FeatureManager$Callback;)V

    .line 53
    sget-object p1, Lcom/facebook/internal/FeatureManager;->INSTANCE:Lcom/facebook/internal/FeatureManager;

    sget-object p1, Lcom/facebook/internal/FeatureManager$Feature;->PrivacyProtection:Lcom/facebook/internal/FeatureManager$Feature;

    new-instance v0, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda4;-><init>()V

    invoke-static {p1, v0}, Lcom/facebook/internal/FeatureManager;->checkFeature(Lcom/facebook/internal/FeatureManager$Feature;Lcom/facebook/internal/FeatureManager$Callback;)V

    .line 58
    sget-object p1, Lcom/facebook/internal/FeatureManager;->INSTANCE:Lcom/facebook/internal/FeatureManager;

    sget-object p1, Lcom/facebook/internal/FeatureManager$Feature;->EventDeactivation:Lcom/facebook/internal/FeatureManager$Feature;

    new-instance v0, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda5;-><init>()V

    invoke-static {p1, v0}, Lcom/facebook/internal/FeatureManager;->checkFeature(Lcom/facebook/internal/FeatureManager$Feature;Lcom/facebook/internal/FeatureManager$Callback;)V

    .line 63
    sget-object p1, Lcom/facebook/internal/FeatureManager;->INSTANCE:Lcom/facebook/internal/FeatureManager;

    sget-object p1, Lcom/facebook/internal/FeatureManager$Feature;->IapLogging:Lcom/facebook/internal/FeatureManager$Feature;

    new-instance v0, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda6;-><init>()V

    invoke-static {p1, v0}, Lcom/facebook/internal/FeatureManager;->checkFeature(Lcom/facebook/internal/FeatureManager$Feature;Lcom/facebook/internal/FeatureManager$Callback;)V

    .line 68
    sget-object p1, Lcom/facebook/internal/FeatureManager;->INSTANCE:Lcom/facebook/internal/FeatureManager;

    sget-object p1, Lcom/facebook/internal/FeatureManager$Feature;->ProtectedMode:Lcom/facebook/internal/FeatureManager$Feature;

    new-instance v0, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda7;-><init>()V

    invoke-static {p1, v0}, Lcom/facebook/internal/FeatureManager;->checkFeature(Lcom/facebook/internal/FeatureManager$Feature;Lcom/facebook/internal/FeatureManager$Callback;)V

    .line 73
    sget-object p1, Lcom/facebook/internal/FeatureManager;->INSTANCE:Lcom/facebook/internal/FeatureManager;

    sget-object p1, Lcom/facebook/internal/FeatureManager$Feature;->MACARuleMatching:Lcom/facebook/internal/FeatureManager$Feature;

    new-instance v0, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda8;-><init>()V

    invoke-static {p1, v0}, Lcom/facebook/internal/FeatureManager;->checkFeature(Lcom/facebook/internal/FeatureManager$Feature;Lcom/facebook/internal/FeatureManager$Callback;)V

    .line 78
    sget-object p1, Lcom/facebook/internal/FeatureManager;->INSTANCE:Lcom/facebook/internal/FeatureManager;

    sget-object p1, Lcom/facebook/internal/FeatureManager$Feature;->BlocklistEvents:Lcom/facebook/internal/FeatureManager$Feature;

    new-instance v0, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda9;-><init>()V

    invoke-static {p1, v0}, Lcom/facebook/internal/FeatureManager;->checkFeature(Lcom/facebook/internal/FeatureManager$Feature;Lcom/facebook/internal/FeatureManager$Callback;)V

    .line 83
    sget-object p1, Lcom/facebook/internal/FeatureManager;->INSTANCE:Lcom/facebook/internal/FeatureManager;

    sget-object p1, Lcom/facebook/internal/FeatureManager$Feature;->FilterRedactedEvents:Lcom/facebook/internal/FeatureManager$Feature;

    new-instance v0, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda10;-><init>()V

    invoke-static {p1, v0}, Lcom/facebook/internal/FeatureManager;->checkFeature(Lcom/facebook/internal/FeatureManager$Feature;Lcom/facebook/internal/FeatureManager$Callback;)V

    .line 88
    sget-object p1, Lcom/facebook/internal/FeatureManager;->INSTANCE:Lcom/facebook/internal/FeatureManager;

    sget-object p1, Lcom/facebook/internal/FeatureManager$Feature;->FilterSensitiveParams:Lcom/facebook/internal/FeatureManager$Feature;

    new-instance v0, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p1, v0}, Lcom/facebook/internal/FeatureManager;->checkFeature(Lcom/facebook/internal/FeatureManager$Feature;Lcom/facebook/internal/FeatureManager$Callback;)V

    .line 93
    sget-object p1, Lcom/facebook/internal/FeatureManager;->INSTANCE:Lcom/facebook/internal/FeatureManager;

    sget-object p1, Lcom/facebook/internal/FeatureManager$Feature;->CloudBridge:Lcom/facebook/internal/FeatureManager$Feature;

    new-instance v0, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {p1, v0}, Lcom/facebook/internal/FeatureManager;->checkFeature(Lcom/facebook/internal/FeatureManager$Feature;Lcom/facebook/internal/FeatureManager$Callback;)V

    return-void
.end method

###### Class com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda0 (com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/facebook/internal/FeatureManager$Callback;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCompleted(Z)V
    .registers 2

    .line 0
    invoke-static {p1}, Lcom/facebook/appevents/AppEventsManager$start$1;->$r8$lambda$poHoCNQx-olf5G5jcbI3O-g3ihI(Z)V

    return-void
.end method

###### Class com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda1 (com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/facebook/internal/FeatureManager$Callback;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCompleted(Z)V
    .registers 2

    .line 0
    invoke-static {p1}, Lcom/facebook/appevents/AppEventsManager$start$1;->$r8$lambda$Nj_IsII4v6-SGb0DbyCZZ0u0Deg(Z)V

    return-void
.end method

###### Class com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda10 (com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda10)
.class public final synthetic Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/facebook/internal/FeatureManager$Callback;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCompleted(Z)V
    .registers 2

    .line 0
    invoke-static {p1}, Lcom/facebook/appevents/AppEventsManager$start$1;->$r8$lambda$0PAUrm8uz6IRZB7p4YmFOFdu0xQ(Z)V

    return-void
.end method

###### Class com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda2 (com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/facebook/internal/FeatureManager$Callback;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCompleted(Z)V
    .registers 2

    .line 0
    invoke-static {p1}, Lcom/facebook/appevents/AppEventsManager$start$1;->$r8$lambda$z6Plrl8OJncP5oHd5nGxgkn5OF4(Z)V

    return-void
.end method

###### Class com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda3 (com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/facebook/internal/FeatureManager$Callback;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCompleted(Z)V
    .registers 2

    .line 0
    invoke-static {p1}, Lcom/facebook/appevents/AppEventsManager$start$1;->$r8$lambda$pInvfxCR4DySOgduPz0IqkeVKGA(Z)V

    return-void
.end method

###### Class com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda4 (com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/facebook/internal/FeatureManager$Callback;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCompleted(Z)V
    .registers 2

    .line 0
    invoke-static {p1}, Lcom/facebook/appevents/AppEventsManager$start$1;->$r8$lambda$WoWBqbKRkhOfRu_nmbLjeJWjYWg(Z)V

    return-void
.end method

###### Class com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda5 (com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda5)
.class public final synthetic Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/facebook/internal/FeatureManager$Callback;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCompleted(Z)V
    .registers 2

    .line 0
    invoke-static {p1}, Lcom/facebook/appevents/AppEventsManager$start$1;->$r8$lambda$z-EiCT5blJ0TIMkew9QcSSSWGZg(Z)V

    return-void
.end method

###### Class com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda6 (com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda6)
.class public final synthetic Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/facebook/internal/FeatureManager$Callback;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCompleted(Z)V
    .registers 2

    .line 0
    invoke-static {p1}, Lcom/facebook/appevents/AppEventsManager$start$1;->$r8$lambda$gN0hC5jxVRk4Tu4kjCsGfCl2Av0(Z)V

    return-void
.end method

###### Class com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda7 (com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda7)
.class public final synthetic Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/facebook/internal/FeatureManager$Callback;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCompleted(Z)V
    .registers 2

    .line 0
    invoke-static {p1}, Lcom/facebook/appevents/AppEventsManager$start$1;->$r8$lambda$dYsIi3VTi2UuibG-V1tO6X_LXp4(Z)V

    return-void
.end method

###### Class com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda8 (com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda8)
.class public final synthetic Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/facebook/internal/FeatureManager$Callback;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCompleted(Z)V
    .registers 2

    .line 0
    invoke-static {p1}, Lcom/facebook/appevents/AppEventsManager$start$1;->$r8$lambda$6VwpB02p8fYWMLtsPHG0s4HMAoI(Z)V

    return-void
.end method

###### Class com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda9 (com.facebook.appevents.AppEventsManager$start$1$$ExternalSyntheticLambda9)
.class public final synthetic Lcom/facebook/appevents/AppEventsManager$start$1$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/facebook/internal/FeatureManager$Callback;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCompleted(Z)V
    .registers 2

    .line 0
    invoke-static {p1}, Lcom/facebook/appevents/AppEventsManager$start$1;->$r8$lambda$YJAJXpmWNU5JTD1OMRfdNdhwff0(Z)V

    return-void
.end method
