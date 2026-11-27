###### Class com.google.android.gms.common.api.internal.zaan (com.google.android.gms.common.api.internal.zaan)
.class final Lcom/google/android/gms/common/api/internal/zaan;
.super Lcom/google/android/gms/common/api/internal/zaas;
.source "com.google.android.gms:play-services-base@@18.6.0"


# instance fields
.field final synthetic zaa:Lcom/google/android/gms/common/api/internal/zaau;

.field private final zac:Ljava/util/Map;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/common/api/internal/zaau;Ljava/util/Map;)V
    .registers 4

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/zaan;->zaa:Lcom/google/android/gms/common/api/internal/zaau;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/common/api/internal/zaas;-><init>(Lcom/google/android/gms/common/api/internal/zaau;Lcom/google/android/gms/common/api/internal/zaat;)V

    iput-object p2, p0, Lcom/google/android/gms/common/api/internal/zaan;->zac:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final zaa()V
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/zaan;->zaa:Lcom/google/android/gms/common/api/internal/zaau;

    new-instance v1, Lcom/google/android/gms/common/internal/zal;

    invoke-static {v0}, Lcom/google/android/gms/common/api/internal/zaau;->zaf(Lcom/google/android/gms/common/api/internal/zaau;)Lcom/google/android/gms/common/GoogleApiAvailabilityLight;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/google/android/gms/common/internal/zal;-><init>(Lcom/google/android/gms/common/GoogleApiAvailabilityLight;)V

    new-instance v0, Ljava/util/ArrayList;

    .line 2
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    .line 3
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, p0, Lcom/google/android/gms/common/api/internal/zaan;->zac:Ljava/util/Map;

    .line 4
    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_47

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/common/api/Api$Client;

    .line 5
    invoke-interface {v4}, Lcom/google/android/gms/common/api/Api$Client;->requiresGooglePlayServices()Z

    move-result v5

    if-eqz v5, :cond_43

    iget-object v5, p0, Lcom/google/android/gms/common/api/internal/zaan;->zac:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/common/api/internal/zaak;

    invoke-static {v5}, Lcom/google/android/gms/common/api/internal/zaak;->zaa(Lcom/google/android/gms/common/api/internal/zaak;)Z

    move-result v5

    if-nez v5, :cond_43

    .line 7
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    .line 6
    :cond_43
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    .line 8
    :cond_47
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, -0x1

    if-eqz v3, :cond_6a

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    :cond_53
    if-ge v4, v0, :cond_84

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 9
    check-cast v3, Lcom/google/android/gms/common/api/Api$Client;

    iget-object v5, p0, Lcom/google/android/gms/common/api/internal/zaan;->zaa:Lcom/google/android/gms/common/api/internal/zaau;

    invoke-static {v5}, Lcom/google/android/gms/common/api/internal/zaau;->zac(Lcom/google/android/gms/common/api/internal/zaau;)Landroid/content/Context;

    move-result-object v5

    .line 10
    invoke-virtual {v1, v5, v3}, Lcom/google/android/gms/common/internal/zal;->zab(Landroid/content/Context;Lcom/google/android/gms/common/api/Api$Client;)I

    move-result v5

    add-int/lit8 v4, v4, 0x1

    if-nez v5, :cond_53

    goto :goto_84

    .line 20
    :cond_6a
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    :cond_6e
    if-ge v4, v2, :cond_84

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 11
    check-cast v3, Lcom/google/android/gms/common/api/Api$Client;

    iget-object v5, p0, Lcom/google/android/gms/common/api/internal/zaan;->zaa:Lcom/google/android/gms/common/api/internal/zaau;

    invoke-static {v5}, Lcom/google/android/gms/common/api/internal/zaau;->zac(Lcom/google/android/gms/common/api/internal/zaau;)Landroid/content/Context;

    move-result-object v5

    .line 12
    invoke-virtual {v1, v5, v3}, Lcom/google/android/gms/common/internal/zal;->zab(Landroid/content/Context;Lcom/google/android/gms/common/api/Api$Client;)I

    move-result v5

    add-int/lit8 v4, v4, 0x1

    if-eqz v5, :cond_6e

    :cond_84
    :goto_84
    if-eqz v5, :cond_9b

    .line 13
    new-instance v0, Lcom/google/android/gms/common/ConnectionResult;

    const/4 v1, 0x0

    invoke-direct {v0, v5, v1}, Lcom/google/android/gms/common/ConnectionResult;-><init>(ILandroid/app/PendingIntent;)V

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/zaan;->zaa:Lcom/google/android/gms/common/api/internal/zaau;

    invoke-static {v1}, Lcom/google/android/gms/common/api/internal/zaau;->zak(Lcom/google/android/gms/common/api/internal/zaau;)Lcom/google/android/gms/common/api/internal/zabg;

    move-result-object v2

    new-instance v3, Lcom/google/android/gms/common/api/internal/zaal;

    invoke-direct {v3, p0, v1, v0}, Lcom/google/android/gms/common/api/internal/zaal;-><init>(Lcom/google/android/gms/common/api/internal/zaan;Lcom/google/android/gms/common/api/internal/zabd;Lcom/google/android/gms/common/ConnectionResult;)V

    .line 14
    invoke-virtual {v2, v3}, Lcom/google/android/gms/common/api/internal/zabg;->zal(Lcom/google/android/gms/common/api/internal/zabe;)V

    return-void

    :cond_9b
    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/zaan;->zaa:Lcom/google/android/gms/common/api/internal/zaau;

    invoke-static {v0}, Lcom/google/android/gms/common/api/internal/zaau;->zav(Lcom/google/android/gms/common/api/internal/zaau;)Z

    move-result v2

    if-eqz v2, :cond_b0

    invoke-static {v0}, Lcom/google/android/gms/common/api/internal/zaau;->zan(Lcom/google/android/gms/common/api/internal/zaau;)Lcom/google/android/gms/signin/zae;

    move-result-object v2

    if-eqz v2, :cond_b0

    invoke-static {v0}, Lcom/google/android/gms/common/api/internal/zaau;->zan(Lcom/google/android/gms/common/api/internal/zaau;)Lcom/google/android/gms/signin/zae;

    move-result-object v0

    .line 15
    invoke-interface {v0}, Lcom/google/android/gms/signin/zae;->zab()V

    :cond_b0
    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/zaan;->zac:Ljava/util/Map;

    .line 16
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_ba
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/common/api/Api$Client;

    iget-object v3, p0, Lcom/google/android/gms/common/api/internal/zaan;->zac:Ljava/util/Map;

    .line 17
    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/common/internal/BaseGmsClient$ConnectionProgressReportCallbacks;

    .line 18
    invoke-interface {v2}, Lcom/google/android/gms/common/api/Api$Client;->requiresGooglePlayServices()Z

    move-result v4

    if-eqz v4, :cond_ef

    iget-object v4, p0, Lcom/google/android/gms/common/api/internal/zaan;->zaa:Lcom/google/android/gms/common/api/internal/zaau;

    invoke-static {v4}, Lcom/google/android/gms/common/api/internal/zaau;->zac(Lcom/google/android/gms/common/api/internal/zaau;)Landroid/content/Context;

    move-result-object v4

    .line 19
    invoke-virtual {v1, v4, v2}, Lcom/google/android/gms/common/internal/zal;->zab(Landroid/content/Context;Lcom/google/android/gms/common/api/Api$Client;)I

    move-result v4

    if-eqz v4, :cond_ef

    iget-object v2, p0, Lcom/google/android/gms/common/api/internal/zaan;->zaa:Lcom/google/android/gms/common/api/internal/zaau;

    invoke-static {v2}, Lcom/google/android/gms/common/api/internal/zaau;->zak(Lcom/google/android/gms/common/api/internal/zaau;)Lcom/google/android/gms/common/api/internal/zabg;

    move-result-object v4

    new-instance v5, Lcom/google/android/gms/common/api/internal/zaam;

    invoke-direct {v5, p0, v2, v3}, Lcom/google/android/gms/common/api/internal/zaam;-><init>(Lcom/google/android/gms/common/api/internal/zaan;Lcom/google/android/gms/common/api/internal/zabd;Lcom/google/android/gms/common/internal/BaseGmsClient$ConnectionProgressReportCallbacks;)V

    .line 21
    invoke-virtual {v4, v5}, Lcom/google/android/gms/common/api/internal/zabg;->zal(Lcom/google/android/gms/common/api/internal/zabe;)V

    goto :goto_ba

    .line 20
    :cond_ef
    invoke-interface {v2, v3}, Lcom/google/android/gms/common/api/Api$Client;->connect(Lcom/google/android/gms/common/internal/BaseGmsClient$ConnectionProgressReportCallbacks;)V

    goto :goto_ba

    :cond_f3
    return-void
.end method
