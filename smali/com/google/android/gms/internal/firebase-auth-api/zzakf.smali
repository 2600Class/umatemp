###### Class com.google.android.gms.internal.p002firebaseauthapi.zzakf (com.google.android.gms.internal.firebase-auth-api.zzakf)
.class final enum Lcom/google/android/gms/internal/firebase-auth-api/zzakf;
.super Ljava/lang/Enum;
.source "com.google.firebase:firebase-auth@@23.2.0"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/google/android/gms/internal/firebase-auth-api/zzakf;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum zza:Lcom/google/android/gms/internal/firebase-auth-api/zzakf;

.field public static final enum zzb:Lcom/google/android/gms/internal/firebase-auth-api/zzakf;

.field public static final enum zzc:Lcom/google/android/gms/internal/firebase-auth-api/zzakf;

.field public static final enum zzd:Lcom/google/android/gms/internal/firebase-auth-api/zzakf;

.field private static final synthetic zze:[Lcom/google/android/gms/internal/firebase-auth-api/zzakf;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzakf;

    const-string v1, "SCALAR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/google/android/gms/internal/firebase-auth-api/zzakf;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzakf;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zzakf;

    .line 2
    new-instance v1, Lcom/google/android/gms/internal/firebase-auth-api/zzakf;

    const-string v3, "VECTOR"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/google/android/gms/internal/firebase-auth-api/zzakf;-><init>(Ljava/lang/String;IZ)V

    sput-object v1, Lcom/google/android/gms/internal/firebase-auth-api/zzakf;->zzb:Lcom/google/android/gms/internal/firebase-auth-api/zzakf;

    .line 3
    new-instance v3, Lcom/google/android/gms/internal/firebase-auth-api/zzakf;

    const-string v5, "PACKED_VECTOR"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v4}, Lcom/google/android/gms/internal/firebase-auth-api/zzakf;-><init>(Ljava/lang/String;IZ)V

    sput-object v3, Lcom/google/android/gms/internal/firebase-auth-api/zzakf;->zzc:Lcom/google/android/gms/internal/firebase-auth-api/zzakf;

    .line 4
    new-instance v4, Lcom/google/android/gms/internal/firebase-auth-api/zzakf;

    const-string v5, "MAP"

    const/4 v6, 0x3

    invoke-direct {v4, v5, v6, v2}, Lcom/google/android/gms/internal/firebase-auth-api/zzakf;-><init>(Ljava/lang/String;IZ)V

    sput-object v4, Lcom/google/android/gms/internal/firebase-auth-api/zzakf;->zzd:Lcom/google/android/gms/internal/firebase-auth-api/zzakf;

    .line 5
    filled-new-array {v0, v1, v3, v4}, [Lcom/google/android/gms/internal/firebase-auth-api/zzakf;

    move-result-object v0

    .line 6
    sput-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzakf;->zze:[Lcom/google/android/gms/internal/firebase-auth-api/zzakf;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)V"
        }
    .end annotation

    .line 7
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static values()[Lcom/google/android/gms/internal/firebase-auth-api/zzakf;
    .registers 1

    .line 9
    sget-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzakf;->zze:[Lcom/google/android/gms/internal/firebase-auth-api/zzakf;

    invoke-virtual {v0}, [Lcom/google/android/gms/internal/firebase-auth-api/zzakf;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/gms/internal/firebase-auth-api/zzakf;

    return-object v0
.end method
