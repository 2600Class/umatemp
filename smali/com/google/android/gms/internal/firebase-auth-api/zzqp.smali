###### Class com.google.android.gms.internal.p002firebaseauthapi.zzqp (com.google.android.gms.internal.firebase-auth-api.zzqp)
.class public final Lcom/google/android/gms/internal/firebase-auth-api/zzqp;
.super Ljava/lang/Object;
.source "com.google.firebase:firebase-auth@@23.2.0"


# static fields
.field private static final zza:Lcom/google/android/gms/internal/firebase-auth-api/zzoy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/firebase-auth-api/zzoy<",
            "Lcom/google/android/gms/internal/firebase-auth-api/zzql;",
            "Lcom/google/android/gms/internal/firebase-auth-api/zzqh;",
            ">;"
        }
    .end annotation
.end field

.field private static final zzb:Lcom/google/android/gms/internal/firebase-auth-api/zzoy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/firebase-auth-api/zzoy<",
            "Lcom/google/android/gms/internal/firebase-auth-api/zzql;",
            "Lcom/google/android/gms/internal/firebase-auth-api/zzcd;",
            ">;"
        }
    .end annotation
.end field

.field private static final zzc:Lcom/google/android/gms/internal/firebase-auth-api/zzbn;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/firebase-auth-api/zzbn<",
            "Lcom/google/android/gms/internal/firebase-auth-api/zzcd;",
            ">;"
        }
    .end annotation
.end field

.field private static final zzd:Lcom/google/android/gms/internal/firebase-auth-api/zzog;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/firebase-auth-api/zzog<",
            "Lcom/google/android/gms/internal/firebase-auth-api/zzqs;",
            ">;"
        }
    .end annotation
.end field

.field private static final zze:Lcom/google/android/gms/internal/firebase-auth-api/zzoe;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/firebase-auth-api/zzoe<",
            "Lcom/google/android/gms/internal/firebase-auth-api/zzqs;",
            ">;"
        }
    .end annotation
.end field

.field private static final zzf:Lcom/google/android/gms/internal/firebase-auth-api/zzij$zza;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 7
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzqo;

    invoke-direct {v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzqo;-><init>()V

    const-class v1, Lcom/google/android/gms/internal/firebase-auth-api/zzql;

    const-class v2, Lcom/google/android/gms/internal/firebase-auth-api/zzqh;

    .line 8
    invoke-static {v0, v1, v2}, Lcom/google/android/gms/internal/firebase-auth-api/zzoy;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzpa;Ljava/lang/Class;Ljava/lang/Class;)Lcom/google/android/gms/internal/firebase-auth-api/zzoy;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzqp;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zzoy;

    .line 9
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzqr;

    invoke-direct {v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzqr;-><init>()V

    const-class v1, Lcom/google/android/gms/internal/firebase-auth-api/zzql;

    const-class v2, Lcom/google/android/gms/internal/firebase-auth-api/zzcd;

    .line 10
    invoke-static {v0, v1, v2}, Lcom/google/android/gms/internal/firebase-auth-api/zzoy;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzpa;Ljava/lang/Class;Ljava/lang/Class;)Lcom/google/android/gms/internal/firebase-auth-api/zzoy;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzqp;->zzb:Lcom/google/android/gms/internal/firebase-auth-api/zzoy;

    .line 11
    const-class v0, Lcom/google/android/gms/internal/firebase-auth-api/zzcd;

    sget-object v1, Lcom/google/android/gms/internal/firebase-auth-api/zzwb$zza;->zzb:Lcom/google/android/gms/internal/firebase-auth-api/zzwb$zza;

    .line 12
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzvb;->zzg()Lcom/google/android/gms/internal/firebase-auth-api/zzalw;

    move-result-object v2

    .line 13
    const-string v3, "type.googleapis.com/google.crypto.tink.HmacKey"

    invoke-static {v3, v0, v1, v2}, Lcom/google/android/gms/internal/firebase-auth-api/zznl;->zza(Ljava/lang/String;Ljava/lang/Class;Lcom/google/android/gms/internal/firebase-auth-api/zzwb$zza;Lcom/google/android/gms/internal/firebase-auth-api/zzalw;)Lcom/google/android/gms/internal/firebase-auth-api/zzbn;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzqp;->zzc:Lcom/google/android/gms/internal/firebase-auth-api/zzbn;

    .line 14
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzqq;

    invoke-direct {v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzqq;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzqp;->zzd:Lcom/google/android/gms/internal/firebase-auth-api/zzog;

    .line 15
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzqt;

    invoke-direct {v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzqt;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzqp;->zze:Lcom/google/android/gms/internal/firebase-auth-api/zzoe;

    .line 16
    sget-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzij$zza;->zzb:Lcom/google/android/gms/internal/firebase-auth-api/zzij$zza;

    sput-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzqp;->zzf:Lcom/google/android/gms/internal/firebase-auth-api/zzij$zza;

    return-void
.end method

.method static zza(Lcom/google/android/gms/internal/firebase-auth-api/zzqs;Ljava/lang/Integer;)Lcom/google/android/gms/internal/firebase-auth-api/zzql;
    .registers 3
    .param p1    # Ljava/lang/Integer;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 1
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzql;->zzb()Lcom/google/android/gms/internal/firebase-auth-api/zzql$zza;

    move-result-object v0

    .line 2
    invoke-virtual {v0, p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzql$zza;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzqs;)Lcom/google/android/gms/internal/firebase-auth-api/zzql$zza;

    move-result-object v0

    .line 3
    invoke-virtual {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs;->zzc()I

    move-result p0

    invoke-static {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzzo;->zza(I)Lcom/google/android/gms/internal/firebase-auth-api/zzzo;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzql$zza;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzzo;)Lcom/google/android/gms/internal/firebase-auth-api/zzql$zza;

    move-result-object p0

    .line 4
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzql$zza;->zza(Ljava/lang/Integer;)Lcom/google/android/gms/internal/firebase-auth-api/zzql$zza;

    move-result-object p0

    .line 5
    invoke-virtual {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzql$zza;->zza()Lcom/google/android/gms/internal/firebase-auth-api/zzql;

    move-result-object p0

    return-object p0
.end method

.method public static zza(Z)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 17
    sget-object p0, Lcom/google/android/gms/internal/firebase-auth-api/zzqp;->zzf:Lcom/google/android/gms/internal/firebase-auth-api/zzij$zza;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzij$zza;->zza()Z

    move-result v0

    if-eqz v0, :cond_16a

    .line 19
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzrs;->zza()V

    .line 20
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzon;->zza()Lcom/google/android/gms/internal/firebase-auth-api/zzon;

    move-result-object v0

    sget-object v1, Lcom/google/android/gms/internal/firebase-auth-api/zzqp;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zzoy;

    .line 21
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/firebase-auth-api/zzon;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzoy;)V

    .line 22
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzon;->zza()Lcom/google/android/gms/internal/firebase-auth-api/zzon;

    move-result-object v0

    sget-object v1, Lcom/google/android/gms/internal/firebase-auth-api/zzqp;->zzb:Lcom/google/android/gms/internal/firebase-auth-api/zzoy;

    .line 23
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/firebase-auth-api/zzon;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzoy;)V

    .line 24
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzok;->zza()Lcom/google/android/gms/internal/firebase-auth-api/zzok;

    move-result-object v0

    .line 25
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 26
    const-string v2, "HMAC_SHA256_128BITTAG"

    sget-object v3, Lcom/google/android/gms/internal/firebase-auth-api/zzrb;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zzqs;

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs;->zzd()Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    const/16 v3, 0x20

    .line 29
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(I)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    const/16 v4, 0x10

    .line 30
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zzb(I)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    sget-object v5, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;->zzd:Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;

    .line 31
    invoke-virtual {v2, v5}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    sget-object v5, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;->zzc:Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;

    .line 32
    invoke-virtual {v2, v5}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 33
    invoke-virtual {v2}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza()Lcom/google/android/gms/internal/firebase-auth-api/zzqs;

    move-result-object v2

    .line 34
    const-string v5, "HMAC_SHA256_128BITTAG_RAW"

    invoke-interface {v1, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs;->zzd()Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 37
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(I)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 38
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zzb(I)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    sget-object v5, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;

    .line 39
    invoke-virtual {v2, v5}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    sget-object v5, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;->zzc:Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;

    .line 40
    invoke-virtual {v2, v5}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 41
    invoke-virtual {v2}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza()Lcom/google/android/gms/internal/firebase-auth-api/zzqs;

    move-result-object v2

    .line 42
    const-string v5, "HMAC_SHA256_256BITTAG"

    invoke-interface {v1, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs;->zzd()Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 45
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(I)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 46
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zzb(I)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    sget-object v5, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;->zzd:Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;

    .line 47
    invoke-virtual {v2, v5}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    sget-object v5, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;->zzc:Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;

    .line 48
    invoke-virtual {v2, v5}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 49
    invoke-virtual {v2}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza()Lcom/google/android/gms/internal/firebase-auth-api/zzqs;

    move-result-object v2

    .line 50
    const-string v5, "HMAC_SHA256_256BITTAG_RAW"

    invoke-interface {v1, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs;->zzd()Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    const/16 v5, 0x40

    .line 53
    invoke-virtual {v2, v5}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(I)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 54
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zzb(I)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    sget-object v6, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;

    .line 55
    invoke-virtual {v2, v6}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    sget-object v6, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;->zze:Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;

    .line 56
    invoke-virtual {v2, v6}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 57
    invoke-virtual {v2}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza()Lcom/google/android/gms/internal/firebase-auth-api/zzqs;

    move-result-object v2

    .line 58
    const-string v6, "HMAC_SHA512_128BITTAG"

    invoke-interface {v1, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs;->zzd()Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 61
    invoke-virtual {v2, v5}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(I)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 62
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zzb(I)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    sget-object v4, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;->zzd:Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;

    .line 63
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    sget-object v4, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;->zze:Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;

    .line 64
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 65
    invoke-virtual {v2}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza()Lcom/google/android/gms/internal/firebase-auth-api/zzqs;

    move-result-object v2

    .line 66
    const-string v4, "HMAC_SHA512_128BITTAG_RAW"

    invoke-interface {v1, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs;->zzd()Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 69
    invoke-virtual {v2, v5}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(I)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 70
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zzb(I)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    sget-object v4, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;

    .line 71
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    sget-object v4, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;->zze:Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;

    .line 72
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 73
    invoke-virtual {v2}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza()Lcom/google/android/gms/internal/firebase-auth-api/zzqs;

    move-result-object v2

    .line 74
    const-string v4, "HMAC_SHA512_256BITTAG"

    invoke-interface {v1, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs;->zzd()Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 77
    invoke-virtual {v2, v5}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(I)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 78
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zzb(I)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    sget-object v3, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;->zzd:Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;

    .line 79
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    sget-object v3, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;->zze:Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;

    .line 80
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 81
    invoke-virtual {v2}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza()Lcom/google/android/gms/internal/firebase-auth-api/zzqs;

    move-result-object v2

    .line 82
    const-string v3, "HMAC_SHA512_256BITTAG_RAW"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    const-string v2, "HMAC_SHA512_512BITTAG"

    sget-object v3, Lcom/google/android/gms/internal/firebase-auth-api/zzrb;->zzb:Lcom/google/android/gms/internal/firebase-auth-api/zzqs;

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs;->zzd()Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 86
    invoke-virtual {v2, v5}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(I)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 87
    invoke-virtual {v2, v5}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zzb(I)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    sget-object v3, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;->zzd:Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;

    .line 88
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzc;)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    sget-object v3, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;->zze:Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;

    .line 89
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zza;)Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;

    move-result-object v2

    .line 90
    invoke-virtual {v2}, Lcom/google/android/gms/internal/firebase-auth-api/zzqs$zzb;->zza()Lcom/google/android/gms/internal/firebase-auth-api/zzqs;

    move-result-object v2

    .line 91
    const-string v3, "HMAC_SHA512_512BITTAG_RAW"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    .line 93
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/firebase-auth-api/zzok;->zza(Ljava/util/Map;)V

    .line 94
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzoc;->zza()Lcom/google/android/gms/internal/firebase-auth-api/zzoc;

    move-result-object v0

    sget-object v1, Lcom/google/android/gms/internal/firebase-auth-api/zzqp;->zze:Lcom/google/android/gms/internal/firebase-auth-api/zzoe;

    const-class v2, Lcom/google/android/gms/internal/firebase-auth-api/zzqs;

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/firebase-auth-api/zzoc;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzoe;Ljava/lang/Class;)V

    .line 95
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzoh;->zza()Lcom/google/android/gms/internal/firebase-auth-api/zzoh;

    move-result-object v0

    sget-object v1, Lcom/google/android/gms/internal/firebase-auth-api/zzqp;->zzd:Lcom/google/android/gms/internal/firebase-auth-api/zzog;

    const-class v2, Lcom/google/android/gms/internal/firebase-auth-api/zzqs;

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/firebase-auth-api/zzoh;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzog;Ljava/lang/Class;)V

    .line 96
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzna;->zza()Lcom/google/android/gms/internal/firebase-auth-api/zzna;

    move-result-object v0

    sget-object v1, Lcom/google/android/gms/internal/firebase-auth-api/zzqp;->zzc:Lcom/google/android/gms/internal/firebase-auth-api/zzbn;

    const/4 v2, 0x1

    .line 97
    invoke-virtual {v0, v1, p0, v2}, Lcom/google/android/gms/internal/firebase-auth-api/zzna;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzbn;Lcom/google/android/gms/internal/firebase-auth-api/zzij$zza;Z)V

    return-void

    .line 18
    :cond_16a
    new-instance p0, Ljava/security/GeneralSecurityException;

    const-string v0, "Can not use HMAC in FIPS-mode, as BoringCrypto module is not available."

    invoke-direct {p0, v0}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

###### Class com.google.android.gms.internal.p002firebaseauthapi.zzqo (com.google.android.gms.internal.firebase-auth-api.zzqo)
.class public final synthetic Lcom/google/android/gms/internal/firebase-auth-api/zzqo;
.super Ljava/lang/Object;
.source "com.google.firebase:firebase-auth@@23.2.0"

# interfaces
.implements Lcom/google/android/gms/internal/firebase-auth-api/zzpa;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final zza(Lcom/google/android/gms/internal/firebase-auth-api/zzbo;)Ljava/lang/Object;
    .registers 3

    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzrp;

    check-cast p1, Lcom/google/android/gms/internal/firebase-auth-api/zzql;

    invoke-direct {v0, p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzrp;-><init>(Lcom/google/android/gms/internal/firebase-auth-api/zzql;)V

    check-cast v0, Lcom/google/android/gms/internal/firebase-auth-api/zzqh;

    return-object v0
.end method

###### Class com.google.android.gms.internal.p002firebaseauthapi.zzqq (com.google.android.gms.internal.firebase-auth-api.zzqq)
.class public final synthetic Lcom/google/android/gms/internal/firebase-auth-api/zzqq;
.super Ljava/lang/Object;
.source "com.google.firebase:firebase-auth@@23.2.0"

# interfaces
.implements Lcom/google/android/gms/internal/firebase-auth-api/zzog;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class com.google.android.gms.internal.p002firebaseauthapi.zzqr (com.google.android.gms.internal.firebase-auth-api.zzqr)
.class public final synthetic Lcom/google/android/gms/internal/firebase-auth-api/zzqr;
.super Ljava/lang/Object;
.source "com.google.firebase:firebase-auth@@23.2.0"

# interfaces
.implements Lcom/google/android/gms/internal/firebase-auth-api/zzpa;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final zza(Lcom/google/android/gms/internal/firebase-auth-api/zzbo;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lcom/google/android/gms/internal/firebase-auth-api/zzql;

    invoke-static {p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzzg;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzql;)Lcom/google/android/gms/internal/firebase-auth-api/zzcd;

    move-result-object p1

    return-object p1
.end method

###### Class com.google.android.gms.internal.p002firebaseauthapi.zzqt (com.google.android.gms.internal.firebase-auth-api.zzqt)
.class public final synthetic Lcom/google/android/gms/internal/firebase-auth-api/zzqt;
.super Ljava/lang/Object;
.source "com.google.firebase:firebase-auth@@23.2.0"

# interfaces
.implements Lcom/google/android/gms/internal/firebase-auth-api/zzoe;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final zza(Lcom/google/android/gms/internal/firebase-auth-api/zzcg;Ljava/lang/Integer;)Lcom/google/android/gms/internal/firebase-auth-api/zzbo;
    .registers 3

    check-cast p1, Lcom/google/android/gms/internal/firebase-auth-api/zzqs;

    invoke-static {p1, p2}, Lcom/google/android/gms/internal/firebase-auth-api/zzqp;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzqs;Ljava/lang/Integer;)Lcom/google/android/gms/internal/firebase-auth-api/zzql;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/internal/firebase-auth-api/zzbo;

    return-object p1
.end method
