###### Class com.google.android.gms.internal.p002firebaseauthapi.zzalz (com.google.android.gms.internal.firebase-auth-api.zzalz)
.class public final enum Lcom/google/android/gms/internal/firebase-auth-api/zzalz;
.super Ljava/lang/Enum;
.source "com.google.firebase:firebase-auth@@23.2.0"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/google/android/gms/internal/firebase-auth-api/zzalz;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum zza:Lcom/google/android/gms/internal/firebase-auth-api/zzalz;

.field public static final enum zzb:Lcom/google/android/gms/internal/firebase-auth-api/zzalz;

.field public static final enum zzc:Lcom/google/android/gms/internal/firebase-auth-api/zzalz;

.field private static final synthetic zzd:[Lcom/google/android/gms/internal/firebase-auth-api/zzalz;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzalz;

    const-string v1, "PROTO2"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/internal/firebase-auth-api/zzalz;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzalz;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zzalz;

    .line 2
    new-instance v1, Lcom/google/android/gms/internal/firebase-auth-api/zzalz;

    const-string v2, "PROTO3"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/google/android/gms/internal/firebase-auth-api/zzalz;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/google/android/gms/internal/firebase-auth-api/zzalz;->zzb:Lcom/google/android/gms/internal/firebase-auth-api/zzalz;

    .line 3
    new-instance v2, Lcom/google/android/gms/internal/firebase-auth-api/zzalz;

    const-string v3, "EDITIONS"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/google/android/gms/internal/firebase-auth-api/zzalz;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/google/android/gms/internal/firebase-auth-api/zzalz;->zzc:Lcom/google/android/gms/internal/firebase-auth-api/zzalz;

    .line 4
    filled-new-array {v0, v1, v2}, [Lcom/google/android/gms/internal/firebase-auth-api/zzalz;

    move-result-object v0

    .line 5
    sput-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzalz;->zzd:[Lcom/google/android/gms/internal/firebase-auth-api/zzalz;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 6
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static values()[Lcom/google/android/gms/internal/firebase-auth-api/zzalz;
    .registers 1

    .line 7
    sget-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzalz;->zzd:[Lcom/google/android/gms/internal/firebase-auth-api/zzalz;

    invoke-virtual {v0}, [Lcom/google/android/gms/internal/firebase-auth-api/zzalz;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/gms/internal/firebase-auth-api/zzalz;

    return-object v0
.end method
