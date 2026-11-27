###### Class com.google.android.gms.internal.games_v2.zzbi (com.google.android.gms.internal.games_v2.zzbi)
.class final enum Lcom/google/android/gms/internal/games_v2/zzbi;
.super Ljava/lang/Enum;
.source "com.google.android.gms:play-services-games-v2@@17.0.0"


# static fields
.field public static final enum zza:Lcom/google/android/gms/internal/games_v2/zzbi;

.field public static final enum zzb:Lcom/google/android/gms/internal/games_v2/zzbi;

.field public static final enum zzc:Lcom/google/android/gms/internal/games_v2/zzbi;

.field public static final enum zzd:Lcom/google/android/gms/internal/games_v2/zzbi;

.field private static final synthetic zze:[Lcom/google/android/gms/internal/games_v2/zzbi;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/games_v2/zzbi;

    const-string v1, "UNINITIALIZED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/internal/games_v2/zzbi;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/google/android/gms/internal/games_v2/zzbi;->zza:Lcom/google/android/gms/internal/games_v2/zzbi;

    new-instance v1, Lcom/google/android/gms/internal/games_v2/zzbi;

    const-string v2, "AUTHENTICATING"

    const/4 v3, 0x1

    .line 2
    invoke-direct {v1, v2, v3}, Lcom/google/android/gms/internal/games_v2/zzbi;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/google/android/gms/internal/games_v2/zzbi;->zzb:Lcom/google/android/gms/internal/games_v2/zzbi;

    new-instance v2, Lcom/google/android/gms/internal/games_v2/zzbi;

    const-string v3, "AUTHENTICATED"

    const/4 v4, 0x2

    .line 3
    invoke-direct {v2, v3, v4}, Lcom/google/android/gms/internal/games_v2/zzbi;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/google/android/gms/internal/games_v2/zzbi;->zzc:Lcom/google/android/gms/internal/games_v2/zzbi;

    new-instance v3, Lcom/google/android/gms/internal/games_v2/zzbi;

    const-string v4, "AUTHENTICATION_FAILED"

    const/4 v5, 0x3

    .line 4
    invoke-direct {v3, v4, v5}, Lcom/google/android/gms/internal/games_v2/zzbi;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/google/android/gms/internal/games_v2/zzbi;->zzd:Lcom/google/android/gms/internal/games_v2/zzbi;

    filled-new-array {v0, v1, v2, v3}, [Lcom/google/android/gms/internal/games_v2/zzbi;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/games_v2/zzbi;->zze:[Lcom/google/android/gms/internal/games_v2/zzbi;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static values()[Lcom/google/android/gms/internal/games_v2/zzbi;
    .registers 1

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/games_v2/zzbi;->zze:[Lcom/google/android/gms/internal/games_v2/zzbi;

    invoke-virtual {v0}, [Lcom/google/android/gms/internal/games_v2/zzbi;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/gms/internal/games_v2/zzbi;

    return-object v0
.end method
