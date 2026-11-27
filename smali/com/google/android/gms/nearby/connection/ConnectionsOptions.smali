###### Class com.google.android.gms.nearby.connection.ConnectionsOptions (com.google.android.gms.nearby.connection.ConnectionsOptions)
.class public Lcom/google/android/gms/nearby/connection/ConnectionsOptions;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-nearby@@18.0.0"

# interfaces
.implements Lcom/google/android/gms/common/api/Api$ApiOptions$Optional;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/nearby/connection/ConnectionsOptions$Builder;
    }
.end annotation


# instance fields
.field private final zza:Ljava/lang/String;


# direct methods
.method synthetic constructor <init>(Lcom/google/android/gms/nearby/connection/ConnectionsOptions$Builder;Lcom/google/android/gms/nearby/connection/zzl;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/gms/nearby/connection/ConnectionsOptions;->zza:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p1, p0, :cond_4

    const/4 p1, 0x1

    return p1

    .line 1
    :cond_4
    instance-of v0, p1, Lcom/google/android/gms/nearby/connection/ConnectionsOptions;

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return p1

    .line 2
    :cond_a
    check-cast p1, Lcom/google/android/gms/nearby/connection/ConnectionsOptions;

    .line 3
    iget-object p1, p1, Lcom/google/android/gms/nearby/connection/ConnectionsOptions;->zza:Ljava/lang/String;

    const/4 p1, 0x0

    invoke-static {p1, p1}, Lcom/google/android/gms/common/internal/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .registers 2

    const/4 v0, 0x0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 1
    invoke-static {v0}, Lcom/google/android/gms/common/internal/Objects;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

###### Class com.google.android.gms.nearby.connection.ConnectionsOptions.Builder (com.google.android.gms.nearby.connection.ConnectionsOptions$Builder)
.class public Lcom/google/android/gms/nearby/connection/ConnectionsOptions$Builder;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-nearby@@18.0.0"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/nearby/connection/ConnectionsOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/google/android/gms/nearby/connection/ConnectionsOptions;
    .registers 3

    .line 1
    new-instance v0, Lcom/google/android/gms/nearby/connection/ConnectionsOptions;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/google/android/gms/nearby/connection/ConnectionsOptions;-><init>(Lcom/google/android/gms/nearby/connection/ConnectionsOptions$Builder;Lcom/google/android/gms/nearby/connection/zzl;)V

    return-object v0
.end method
