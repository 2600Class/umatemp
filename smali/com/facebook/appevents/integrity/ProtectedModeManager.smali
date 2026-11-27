###### Class com.facebook.appevents.integrity.ProtectedModeManager (com.facebook.appevents.integrity.ProtectedModeManager)
.class public final Lcom/facebook/appevents/integrity/ProtectedModeManager;
.super Ljava/lang/Object;
.source "ProtectedModeManager.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nProtectedModeManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ProtectedModeManager.kt\ncom/facebook/appevents/integrity/ProtectedModeManager\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,228:1\n1849#2,2:229\n1849#2,2:231\n*S KotlinDebug\n*F\n+ 1 ProtectedModeManager.kt\ncom/facebook/appevents/integrity/ProtectedModeManager\n*L\n211#1:229,2\n217#1:231,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J&\u0010\u0010\u001a\u0016\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0007j\n\u0012\u0004\u0012\u00020\u0004\u0018\u0001`\u00082\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0012H\u0002J\u0008\u0010\u0013\u001a\u00020\u0014H\u0007J\u0008\u0010\u0015\u001a\u00020\u0014H\u0007J\u0008\u0010\u0016\u001a\u00020\u0014H\u0002J\u0012\u0010\u0017\u001a\u00020\u00142\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0019H\u0007J\u000e\u0010\u001a\u001a\u00020\u000e2\u0006\u0010\u0018\u001a\u00020\u0019R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R+\u0010\u0006\u001a\u0012\u0012\u0004\u0012\u00020\u00040\u0007j\u0008\u0012\u0004\u0012\u00020\u0004`\u00088FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000b\u0010\u000c\u001a\u0004\u0008\t\u0010\nR\u000e\u0010\r\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\"\u0010\u000f\u001a\u0016\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0007j\n\u0012\u0004\u0012\u00020\u0004\u0018\u0001`\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/facebook/appevents/integrity/ProtectedModeManager;",
        "",
        "()V",
        "PROTECTED_MODE_IS_APPLIED_KEY",
        "",
        "PROTECTED_MODE_IS_APPLIED_VALUE",
        "defaultStandardParameterNames",
        "Ljava/util/HashSet;",
        "Lkotlin/collections/HashSet;",
        "getDefaultStandardParameterNames",
        "()Ljava/util/HashSet;",
        "defaultStandardParameterNames$delegate",
        "Lkotlin/Lazy;",
        "enabled",
        "",
        "standardParams",
        "convertJSONArrayToHashSet",
        "jsonArray",
        "Lorg/json/JSONArray;",
        "disable",
        "",
        "enable",
        "loadStandardParams",
        "processParametersForProtectedMode",
        "parameters",
        "Landroid/os/Bundle;",
        "protectedModeIsApplied",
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
.field public static final INSTANCE:Lcom/facebook/appevents/integrity/ProtectedModeManager;

.field private static final PROTECTED_MODE_IS_APPLIED_KEY:Ljava/lang/String; = "pm"

.field private static final PROTECTED_MODE_IS_APPLIED_VALUE:Ljava/lang/String; = "1"

.field private static final defaultStandardParameterNames$delegate:Lkotlin/Lazy;

.field private static enabled:Z

.field private static standardParams:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 23
    new-instance v0, Lcom/facebook/appevents/integrity/ProtectedModeManager;

    invoke-direct {v0}, Lcom/facebook/appevents/integrity/ProtectedModeManager;-><init>()V

    sput-object v0, Lcom/facebook/appevents/integrity/ProtectedModeManager;->INSTANCE:Lcom/facebook/appevents/integrity/ProtectedModeManager;

    sget-object v0, Lcom/facebook/appevents/integrity/ProtectedModeManager$defaultStandardParameterNames$2;->INSTANCE:Lcom/facebook/appevents/integrity/ProtectedModeManager$defaultStandardParameterNames$2;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/facebook/appevents/integrity/ProtectedModeManager;->defaultStandardParameterNames$delegate:Lkotlin/Lazy;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final convertJSONArrayToHashSet(Lorg/json/JSONArray;)Ljava/util/HashSet;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {p0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->isObjectCrashing(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    :cond_8
    if-eqz p1, :cond_35

    .line 189
    :try_start_a
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_11

    goto :goto_35

    .line 192
    :cond_11
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 193
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_30

    const/4 v3, 0x0

    :goto_1d
    add-int/lit8 v4, v3, 0x1

    .line 194
    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v5, "jsonArray.getString(i)"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 195
    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_2b
    .catchall {:try_start_a .. :try_end_2b} :catchall_31

    if-lt v4, v2, :cond_2e

    goto :goto_30

    :cond_2e
    move v3, v4

    goto :goto_1d

    :cond_30
    :goto_30
    return-object v0

    :catchall_31
    move-exception p1

    .line 197
    invoke-static {p1, p0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->handleThrowable(Ljava/lang/Throwable;Ljava/lang/Object;)V

    :cond_35
    :goto_35
    return-object v1
.end method

.method public static final disable()V
    .registers 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-class v0, Lcom/facebook/appevents/integrity/ProtectedModeManager;

    invoke-static {v0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->isObjectCrashing(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    return-void

    :cond_9
    const/4 v1, 0x0

    .line 177
    :try_start_a
    sput-boolean v1, Lcom/facebook/appevents/integrity/ProtectedModeManager;->enabled:Z
    :try_end_c
    .catchall {:try_start_a .. :try_end_c} :catchall_d

    return-void

    :catchall_d
    move-exception v1

    .line 178
    invoke-static {v1, v0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->handleThrowable(Ljava/lang/Throwable;Ljava/lang/Object;)V

    return-void
.end method

.method public static final enable()V
    .registers 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-class v0, Lcom/facebook/appevents/integrity/ProtectedModeManager;

    invoke-static {v0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->isObjectCrashing(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    return-void

    .line 171
    :cond_9
    :try_start_9
    sget-object v1, Lcom/facebook/appevents/integrity/ProtectedModeManager;->INSTANCE:Lcom/facebook/appevents/integrity/ProtectedModeManager;

    const/4 v2, 0x1

    sput-boolean v2, Lcom/facebook/appevents/integrity/ProtectedModeManager;->enabled:Z

    .line 172
    invoke-direct {v1}, Lcom/facebook/appevents/integrity/ProtectedModeManager;->loadStandardParams()V
    :try_end_11
    .catchall {:try_start_9 .. :try_end_11} :catchall_12

    return-void

    :catchall_12
    move-exception v1

    .line 173
    invoke-static {v1, v0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->handleThrowable(Ljava/lang/Throwable;Ljava/lang/Object;)V

    return-void
.end method

.method private final loadStandardParams()V
    .registers 3

    invoke-static {p0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->isObjectCrashing(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 181
    :cond_7
    :try_start_7
    sget-object v0, Lcom/facebook/internal/FetchedAppSettingsManager;->INSTANCE:Lcom/facebook/internal/FetchedAppSettingsManager;

    sget-object v0, Lcom/facebook/FacebookSdk;->INSTANCE:Lcom/facebook/FacebookSdk;

    invoke-static {}, Lcom/facebook/FacebookSdk;->getApplicationId()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/facebook/internal/FetchedAppSettingsManager;->queryAppSettings(Ljava/lang/String;Z)Lcom/facebook/internal/FetchedAppSettings;

    move-result-object v0

    if-nez v0, :cond_17

    return-void

    .line 185
    :cond_17
    invoke-virtual {v0}, Lcom/facebook/internal/FetchedAppSettings;->getProtectedModeStandardParamsSetting()Lorg/json/JSONArray;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/facebook/appevents/integrity/ProtectedModeManager;->convertJSONArrayToHashSet(Lorg/json/JSONArray;)Ljava/util/HashSet;

    move-result-object v0

    if-nez v0, :cond_25

    invoke-virtual {p0}, Lcom/facebook/appevents/integrity/ProtectedModeManager;->getDefaultStandardParameterNames()Ljava/util/HashSet;

    move-result-object v0

    :cond_25
    sput-object v0, Lcom/facebook/appevents/integrity/ProtectedModeManager;->standardParams:Ljava/util/HashSet;
    :try_end_27
    .catchall {:try_start_7 .. :try_end_27} :catchall_28

    return-void

    :catchall_28
    move-exception v0

    .line 186
    invoke-static {v0, p0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->handleThrowable(Ljava/lang/Throwable;Ljava/lang/Object;)V

    return-void
.end method

.method public static final processParametersForProtectedMode(Landroid/os/Bundle;)V
    .registers 6
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-class v0, Lcom/facebook/appevents/integrity/ProtectedModeManager;

    invoke-static {v0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->isObjectCrashing(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    return-void

    .line 205
    :cond_9
    :try_start_9
    sget-boolean v1, Lcom/facebook/appevents/integrity/ProtectedModeManager;->enabled:Z

    if-eqz v1, :cond_6d

    if-eqz p0, :cond_6d

    invoke-virtual {p0}, Landroid/os/Bundle;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6d

    sget-object v1, Lcom/facebook/appevents/integrity/ProtectedModeManager;->standardParams:Ljava/util/HashSet;

    if-nez v1, :cond_1a

    goto :goto_6d

    .line 209
    :cond_1a
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 211
    invoke-virtual {p0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v2

    const-string v3, "parameters.keySet()"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/Iterable;

    .line 229
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_30
    :goto_30
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_50

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 212
    sget-object v4, Lcom/facebook/appevents/integrity/ProtectedModeManager;->standardParams:Ljava/util/HashSet;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_30

    .line 213
    const-string v4, "param"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_30

    .line 217
    :cond_50
    check-cast v1, Ljava/lang/Iterable;

    .line 231
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_56
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_66

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 218
    invoke-virtual {p0, v2}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    goto :goto_56

    .line 221
    :cond_66
    const-string v1, "pm"

    const-string v2, "1"

    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6d
    .catchall {:try_start_9 .. :try_end_6d} :catchall_6e

    :cond_6d
    :goto_6d
    return-void

    :catchall_6e
    move-exception p0

    .line 222
    invoke-static {p0, v0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->handleThrowable(Ljava/lang/Throwable;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final getDefaultStandardParameterNames()Ljava/util/HashSet;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {p0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->isObjectCrashing(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    .line 23
    :cond_8
    :try_start_8
    sget-object v0, Lcom/facebook/appevents/integrity/ProtectedModeManager;->defaultStandardParameterNames$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashSet;
    :try_end_10
    .catchall {:try_start_8 .. :try_end_10} :catchall_11

    return-object v0

    :catchall_11
    move-exception v0

    invoke-static {v0, p0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->handleThrowable(Ljava/lang/Throwable;Ljava/lang/Object;)V

    return-object v1
.end method

.method public final protectedModeIsApplied(Landroid/os/Bundle;)Z
    .registers 5

    const-string v0, "pm"

    invoke-static {p0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->isObjectCrashing(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    return v2

    :cond_a
    :try_start_a
    const-string v1, "parameters"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 225
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "1"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1
    :try_end_1f
    .catchall {:try_start_a .. :try_end_1f} :catchall_23

    if-eqz p1, :cond_22

    const/4 v2, 0x1

    :cond_22
    return v2

    :catchall_23
    move-exception p1

    invoke-static {p1, p0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->handleThrowable(Ljava/lang/Throwable;Ljava/lang/Object;)V

    return v2
.end method

###### Class com.facebook.appevents.integrity.ProtectedModeManager$defaultStandardParameterNames$2 (com.facebook.appevents.integrity.ProtectedModeManager$defaultStandardParameterNames$2)
.class final Lcom/facebook/appevents/integrity/ProtectedModeManager$defaultStandardParameterNames$2;
.super Lkotlin/jvm/internal/Lambda;
.source "ProtectedModeManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/facebook/appevents/integrity/ProtectedModeManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Ljava/util/HashSet<",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u0012\u0012\u0004\u0012\u00020\u00020\u0001j\u0008\u0012\u0004\u0012\u00020\u0002`\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "Ljava/util/HashSet;",
        "",
        "Lkotlin/collections/HashSet;"
    }
    k = 0x3
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lcom/facebook/appevents/integrity/ProtectedModeManager$defaultStandardParameterNames$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/facebook/appevents/integrity/ProtectedModeManager$defaultStandardParameterNames$2;

    invoke-direct {v0}, Lcom/facebook/appevents/integrity/ProtectedModeManager$defaultStandardParameterNames$2;-><init>()V

    sput-object v0, Lcom/facebook/appevents/integrity/ProtectedModeManager$defaultStandardParameterNames$2;->INSTANCE:Lcom/facebook/appevents/integrity/ProtectedModeManager$defaultStandardParameterNames$2;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 23
    invoke-virtual {p0}, Lcom/facebook/appevents/integrity/ProtectedModeManager$defaultStandardParameterNames$2;->invoke()Ljava/util/HashSet;

    move-result-object v0

    return-object v0
.end method

.method public final invoke()Ljava/util/HashSet;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/16 v0, 0x7c

    .line 25
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "_currency"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    .line 26
    const-string v2, "_valueToSum"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    .line 27
    const-string v2, "fb_availability"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    .line 28
    const-string v2, "fb_body_style"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    .line 29
    const-string v2, "fb_checkin_date"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    .line 30
    const-string v2, "fb_checkout_date"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    .line 31
    const-string v2, "fb_city"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    .line 32
    const-string v2, "fb_condition_of_vehicle"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 33
    const-string v2, "fb_content_ids"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 34
    const-string v2, "fb_content_type"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 35
    const-string v2, "fb_contents"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 36
    const-string v2, "fb_country"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 37
    const-string v2, "fb_currency"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 38
    const-string v2, "fb_delivery_category"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    .line 39
    const-string v2, "fb_departing_arrival_date"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    .line 40
    const-string v2, "fb_departing_departure_date"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 41
    const-string v2, "fb_destination_airport"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    .line 42
    const-string v2, "fb_destination_ids"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    .line 43
    const-string v2, "fb_dma_code"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    .line 44
    const-string v2, "fb_drivetrain"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    .line 45
    const-string v2, "fb_exterior_color"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    .line 46
    const-string v2, "fb_fuel_type"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    .line 47
    const-string v2, "fb_hotel_score"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    .line 48
    const-string v2, "fb_interior_color"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    .line 49
    const-string v2, "fb_lease_end_date"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    .line 50
    const-string v2, "fb_lease_start_date"

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    .line 51
    const-string v2, "fb_listing_type"

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    .line 52
    const-string v2, "fb_make"

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    .line 53
    const-string v2, "fb_mileage.unit"

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    .line 54
    const-string v2, "fb_mileage.value"

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    .line 55
    const-string v2, "fb_model"

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    .line 56
    const-string v2, "fb_neighborhood"

    aput-object v2, v0, v1

    const/16 v1, 0x20

    .line 57
    const-string v2, "fb_num_adults"

    aput-object v2, v0, v1

    const/16 v1, 0x21

    .line 58
    const-string v2, "fb_num_children"

    aput-object v2, v0, v1

    const/16 v1, 0x22

    .line 59
    const-string v2, "fb_num_infants"

    aput-object v2, v0, v1

    const/16 v1, 0x23

    .line 60
    const-string v2, "fb_num_items"

    aput-object v2, v0, v1

    const/16 v1, 0x24

    .line 61
    const-string v2, "fb_order_id"

    aput-object v2, v0, v1

    const/16 v1, 0x25

    .line 62
    const-string v2, "fb_origin_airport"

    aput-object v2, v0, v1

    const/16 v1, 0x26

    .line 63
    const-string v2, "fb_postal_code"

    aput-object v2, v0, v1

    const/16 v1, 0x27

    .line 64
    const-string v2, "fb_predicted_ltv"

    aput-object v2, v0, v1

    const/16 v1, 0x28

    .line 65
    const-string v2, "fb_preferred_baths_range"

    aput-object v2, v0, v1

    const/16 v1, 0x29

    .line 66
    const-string v2, "fb_preferred_beds_range"

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    .line 67
    const-string v2, "fb_preferred_neighborhoods"

    aput-object v2, v0, v1

    const/16 v1, 0x2b

    .line 68
    const-string v2, "fb_preferred_num_stops"

    aput-object v2, v0, v1

    const/16 v1, 0x2c

    .line 69
    const-string v2, "fb_preferred_price_range"

    aput-object v2, v0, v1

    const/16 v1, 0x2d

    .line 70
    const-string v2, "fb_preferred_star_ratings"

    aput-object v2, v0, v1

    const/16 v1, 0x2e

    .line 71
    const-string v2, "fb_price"

    aput-object v2, v0, v1

    const/16 v1, 0x2f

    .line 72
    const-string v2, "fb_property_type"

    aput-object v2, v0, v1

    const/16 v1, 0x30

    .line 73
    const-string v2, "fb_region"

    aput-object v2, v0, v1

    const/16 v1, 0x31

    .line 74
    const-string v2, "fb_returning_arrival_date"

    aput-object v2, v0, v1

    const/16 v1, 0x32

    .line 75
    const-string v2, "fb_returning_departure_date"

    aput-object v2, v0, v1

    const/16 v1, 0x33

    .line 76
    const-string v2, "fb_state_of_vehicle"

    aput-object v2, v0, v1

    const/16 v1, 0x34

    .line 77
    const-string v2, "fb_suggested_destinations"

    aput-object v2, v0, v1

    const/16 v1, 0x35

    .line 78
    const-string v2, "fb_suggested_home_listings"

    aput-object v2, v0, v1

    const/16 v1, 0x36

    .line 79
    const-string v2, "fb_suggested_hotels"

    aput-object v2, v0, v1

    const/16 v1, 0x37

    .line 80
    const-string v2, "fb_suggested_jobs"

    aput-object v2, v0, v1

    const/16 v1, 0x38

    .line 81
    const-string v2, "fb_suggested_local_service_businesses"

    aput-object v2, v0, v1

    const/16 v1, 0x39

    .line 82
    const-string v2, "fb_suggested_location_based_items"

    aput-object v2, v0, v1

    const/16 v1, 0x3a

    .line 83
    const-string v2, "fb_suggested_vehicles"

    aput-object v2, v0, v1

    const/16 v1, 0x3b

    .line 84
    const-string v2, "fb_transmission"

    aput-object v2, v0, v1

    const/16 v1, 0x3c

    .line 85
    const-string v2, "fb_travel_class"

    aput-object v2, v0, v1

    const/16 v1, 0x3d

    .line 86
    const-string v2, "fb_travel_end"

    aput-object v2, v0, v1

    const/16 v1, 0x3e

    .line 87
    const-string v2, "fb_travel_start"

    aput-object v2, v0, v1

    const/16 v1, 0x3f

    .line 88
    const-string v2, "fb_trim"

    aput-object v2, v0, v1

    const/16 v1, 0x40

    .line 89
    const-string v2, "fb_user_bucket"

    aput-object v2, v0, v1

    const/16 v1, 0x41

    .line 90
    const-string v2, "fb_value"

    aput-object v2, v0, v1

    const/16 v1, 0x42

    .line 91
    const-string v2, "fb_vin"

    aput-object v2, v0, v1

    const/16 v1, 0x43

    .line 92
    const-string v2, "fb_year"

    aput-object v2, v0, v1

    const/16 v1, 0x44

    .line 93
    const-string v2, "lead_event_source"

    aput-object v2, v0, v1

    const/16 v1, 0x45

    .line 94
    const-string v2, "predicted_ltv"

    aput-object v2, v0, v1

    const/16 v1, 0x46

    .line 95
    const-string v2, "product_catalog_id"

    aput-object v2, v0, v1

    const/16 v1, 0x47

    .line 98
    const-string v2, "app_user_id"

    aput-object v2, v0, v1

    const/16 v1, 0x48

    .line 99
    const-string v2, "appVersion"

    aput-object v2, v0, v1

    const/16 v1, 0x49

    .line 100
    const-string v2, "_eventName"

    aput-object v2, v0, v1

    const/16 v1, 0x4a

    .line 101
    const-string v2, "_eventName_md5"

    aput-object v2, v0, v1

    const/16 v1, 0x4b

    .line 103
    const-string v2, "_implicitlyLogged"

    aput-object v2, v0, v1

    const/16 v1, 0x4c

    .line 104
    const-string v2, "_inBackground"

    aput-object v2, v0, v1

    const/16 v1, 0x4d

    .line 105
    const-string v2, "_isTimedEvent"

    aput-object v2, v0, v1

    const/16 v1, 0x4e

    .line 106
    const-string v2, "_logTime"

    aput-object v2, v0, v1

    const/16 v1, 0x4f

    .line 108
    const-string v2, "_session_id"

    aput-object v2, v0, v1

    const/16 v1, 0x50

    .line 109
    const-string v2, "_ui"

    aput-object v2, v0, v1

    const/16 v1, 0x51

    .line 111
    const-string v2, "_valueToUpdate"

    aput-object v2, v0, v1

    const/16 v1, 0x52

    .line 112
    const-string v2, "_is_fb_codeless"

    aput-object v2, v0, v1

    const/16 v1, 0x53

    .line 113
    const-string v2, "_is_suggested_event"

    aput-object v2, v0, v1

    const/16 v1, 0x54

    .line 114
    const-string v2, "_fb_pixel_referral_id"

    aput-object v2, v0, v1

    const/16 v1, 0x55

    .line 115
    const-string v2, "fb_pixel_id"

    aput-object v2, v0, v1

    const/16 v1, 0x56

    .line 116
    const-string v2, "trace_id"

    aput-object v2, v0, v1

    const/16 v1, 0x57

    .line 117
    const-string v2, "subscription_id"

    aput-object v2, v0, v1

    const/16 v1, 0x58

    .line 119
    const-string v2, "event_id"

    aput-object v2, v0, v1

    const/16 v1, 0x59

    .line 120
    const-string v2, "_restrictedParams"

    aput-object v2, v0, v1

    const/16 v1, 0x5a

    .line 121
    const-string v2, "_onDeviceParams"

    aput-object v2, v0, v1

    const/16 v1, 0x5b

    .line 122
    const-string v2, "purchase_valid_result_type"

    aput-object v2, v0, v1

    const/16 v1, 0x5c

    .line 123
    const-string v2, "core_lib_included"

    aput-object v2, v0, v1

    const/16 v1, 0x5d

    .line 124
    const-string v2, "login_lib_included"

    aput-object v2, v0, v1

    const/16 v1, 0x5e

    .line 125
    const-string v2, "share_lib_included"

    aput-object v2, v0, v1

    const/16 v1, 0x5f

    .line 126
    const-string v2, "place_lib_included"

    aput-object v2, v0, v1

    const/16 v1, 0x60

    .line 127
    const-string v2, "messenger_lib_included"

    aput-object v2, v0, v1

    const/16 v1, 0x61

    .line 128
    const-string v2, "applinks_lib_included"

    aput-object v2, v0, v1

    const/16 v1, 0x62

    .line 129
    const-string v2, "marketing_lib_included"

    aput-object v2, v0, v1

    const/16 v1, 0x63

    .line 130
    const-string v2, "_codeless_action"

    aput-object v2, v0, v1

    const/16 v1, 0x64

    .line 131
    const-string v2, "sdk_initialized"

    aput-object v2, v0, v1

    const/16 v1, 0x65

    .line 132
    const-string v2, "billing_client_lib_included"

    aput-object v2, v0, v1

    const/16 v1, 0x66

    .line 133
    const-string v2, "billing_service_lib_included"

    aput-object v2, v0, v1

    const/16 v1, 0x67

    .line 134
    const-string v2, "user_data_keys"

    aput-object v2, v0, v1

    const/16 v1, 0x68

    .line 135
    const-string v2, "device_push_token"

    aput-object v2, v0, v1

    const/16 v1, 0x69

    .line 136
    const-string v2, "fb_mobile_pckg_fp"

    aput-object v2, v0, v1

    const/16 v1, 0x6a

    .line 137
    const-string v2, "fb_mobile_app_cert_hash"

    aput-object v2, v0, v1

    const/16 v1, 0x6b

    .line 138
    const-string v2, "aggregate_id"

    aput-object v2, v0, v1

    const/16 v1, 0x6c

    .line 139
    const-string v2, "anonymous_id"

    aput-object v2, v0, v1

    const/16 v1, 0x6d

    .line 140
    const-string v2, "campaign_ids"

    aput-object v2, v0, v1

    const/16 v1, 0x6e

    .line 143
    const-string v2, "fb_post_attachment"

    aput-object v2, v0, v1

    const/16 v1, 0x6f

    .line 144
    const-string v2, "receipt_data"

    aput-object v2, v0, v1

    const/16 v1, 0x70

    .line 147
    const-string v2, "ad_type"

    aput-object v2, v0, v1

    const/16 v1, 0x71

    .line 148
    const-string v2, "fb_content"

    aput-object v2, v0, v1

    const/16 v1, 0x72

    .line 149
    const-string v2, "fb_content_id"

    aput-object v2, v0, v1

    const/16 v1, 0x73

    .line 152
    const-string v2, "fb_description"

    aput-object v2, v0, v1

    const/16 v1, 0x74

    .line 153
    const-string v2, "fb_level"

    aput-object v2, v0, v1

    const/16 v1, 0x75

    .line 154
    const-string v2, "fb_max_rating_value"

    aput-object v2, v0, v1

    const/16 v1, 0x76

    .line 157
    const-string v2, "fb_payment_info_available"

    aput-object v2, v0, v1

    const/16 v1, 0x77

    .line 158
    const-string v2, "fb_registration_method"

    aput-object v2, v0, v1

    const/16 v1, 0x78

    .line 160
    const-string v2, "fb_success"

    aput-object v2, v0, v1

    const/16 v1, 0x79

    .line 161
    const-string v2, "pm"

    aput-object v2, v0, v1

    const/16 v1, 0x7a

    .line 162
    const-string v2, "_audiencePropertyIds"

    aput-object v2, v0, v1

    const/16 v1, 0x7b

    .line 163
    const-string v2, "cs_maca"

    aput-object v2, v0, v1

    .line 24
    invoke-static {v0}, Lkotlin/collections/SetsKt;->hashSetOf([Ljava/lang/Object;)Ljava/util/HashSet;

    move-result-object v0

    return-object v0
.end method
