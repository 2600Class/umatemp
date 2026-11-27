###### Class com.google.android.gms.nearby.messages.MessagesOptions (com.google.android.gms.nearby.messages.MessagesOptions)
.class public Lcom/google/android/gms/nearby/messages/MessagesOptions;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-nearby@@18.0.0"

# interfaces
.implements Lcom/google/android/gms/common/api/Api$ApiOptions$Optional;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/nearby/messages/MessagesOptions$Builder;
    }
.end annotation


# instance fields
.field public final zza:Ljava/lang/String;

.field public final zzb:Z

.field public final zzc:I

.field public final zzd:Ljava/lang/String;

.field public final zze:Ljava/lang/String;


# direct methods
.method synthetic constructor <init>(Lcom/google/android/gms/nearby/messages/MessagesOptions$Builder;Lcom/google/android/gms/nearby/messages/zzd;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/google/android/gms/nearby/messages/MessagesOptions;->zza:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/nearby/messages/MessagesOptions;->zzb:Z

    invoke-static {p1}, Lcom/google/android/gms/nearby/messages/MessagesOptions$Builder;->zza(Lcom/google/android/gms/nearby/messages/MessagesOptions$Builder;)I

    move-result p1

    iput p1, p0, Lcom/google/android/gms/nearby/messages/MessagesOptions;->zzc:I

    iput-object p2, p0, Lcom/google/android/gms/nearby/messages/MessagesOptions;->zzd:Ljava/lang/String;

    iput-object p2, p0, Lcom/google/android/gms/nearby/messages/MessagesOptions;->zze:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 1
    :cond_4
    instance-of v1, p1, Lcom/google/android/gms/nearby/messages/MessagesOptions;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 2
    :cond_a
    check-cast p1, Lcom/google/android/gms/nearby/messages/MessagesOptions;

    .line 3
    iget-object v1, p1, Lcom/google/android/gms/nearby/messages/MessagesOptions;->zza:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v1, v1}, Lcom/google/android/gms/common/internal/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2e

    iget-boolean v3, p1, Lcom/google/android/gms/nearby/messages/MessagesOptions;->zzb:Z

    iget-object v3, p1, Lcom/google/android/gms/nearby/messages/MessagesOptions;->zzd:Ljava/lang/String;

    .line 4
    invoke-static {v1, v1}, Lcom/google/android/gms/common/internal/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2e

    iget-object v3, p1, Lcom/google/android/gms/nearby/messages/MessagesOptions;->zze:Ljava/lang/String;

    .line 5
    invoke-static {v1, v1}, Lcom/google/android/gms/common/internal/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    iget v1, p0, Lcom/google/android/gms/nearby/messages/MessagesOptions;->zzc:I

    iget p1, p1, Lcom/google/android/gms/nearby/messages/MessagesOptions;->zzc:I

    if-ne v1, p1, :cond_2e

    return v0

    :cond_2e
    return v2
.end method

.method public final hashCode()I
    .registers 4

    const/4 v0, 0x0

    .line 1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget v1, p0, Lcom/google/android/gms/nearby/messages/MessagesOptions;->zzc:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    filled-new-array {v2, v0, v2, v2, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 2
    invoke-static {v0}, Lcom/google/android/gms/common/internal/Objects;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

###### Class com.google.android.gms.nearby.messages.MessagesOptions.Builder (com.google.android.gms.nearby.messages.MessagesOptions$Builder)
.class public Lcom/google/android/gms/nearby/messages/MessagesOptions$Builder;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-nearby@@18.0.0"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/nearby/messages/MessagesOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private zza:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/google/android/gms/nearby/messages/MessagesOptions$Builder;->zza:I

    return-void
.end method

.method static synthetic zza(Lcom/google/android/gms/nearby/messages/MessagesOptions$Builder;)I
    .registers 1

    iget p0, p0, Lcom/google/android/gms/nearby/messages/MessagesOptions$Builder;->zza:I

    return p0
.end method


# virtual methods
.method public build()Lcom/google/android/gms/nearby/messages/MessagesOptions;
    .registers 3

    .line 1
    new-instance v0, Lcom/google/android/gms/nearby/messages/MessagesOptions;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/google/android/gms/nearby/messages/MessagesOptions;-><init>(Lcom/google/android/gms/nearby/messages/MessagesOptions$Builder;Lcom/google/android/gms/nearby/messages/zzd;)V

    return-object v0
.end method

.method public setPermissions(I)Lcom/google/android/gms/nearby/messages/MessagesOptions$Builder;
    .registers 2

    iput p1, p0, Lcom/google/android/gms/nearby/messages/MessagesOptions$Builder;->zza:I

    return-object p0
.end method
