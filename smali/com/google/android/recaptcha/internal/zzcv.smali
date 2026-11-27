###### Class com.google.android.recaptcha.internal.zzcv (com.google.android.recaptcha.internal.zzcv)
.class public final Lcom/google/android/recaptcha/internal/zzcv;
.super Ljava/lang/Object;
.source "com.google.android.recaptcha:recaptcha@@18.6.1"


# instance fields
.field private final zza:Landroid/app/Application;

.field private final zzb:Lkotlinx/coroutines/sync/Mutex;

.field private zzc:Lcom/google/android/recaptcha/internal/zzdc;

.field private final zzd:Ljava/lang/String;

.field private final zze:Lcom/google/android/recaptcha/internal/zzl;

.field private zzf:Lcom/google/android/recaptcha/internal/zzbi;


# direct methods
.method public constructor <init>(Landroid/app/Application;)V
    .registers 10

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/recaptcha/internal/zzcv;->zza:Landroid/app/Application;

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lkotlinx/coroutines/sync/MutexKt;->Mutex$default(ZILjava/lang/Object;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object v3

    iput-object v3, p0, Lcom/google/android/recaptcha/internal/zzcv;->zzb:Lkotlinx/coroutines/sync/Mutex;

    .line 2
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/google/android/recaptcha/internal/zzcv;->zzd:Ljava/lang/String;

    new-instance v3, Lcom/google/android/recaptcha/internal/zzbi;

    .line 3
    invoke-direct {v3}, Lcom/google/android/recaptcha/internal/zzbi;-><init>()V

    move-object v4, v3

    check-cast v4, Lcom/google/android/recaptcha/internal/zzbi;

    iput-object v3, p0, Lcom/google/android/recaptcha/internal/zzcv;->zzf:Lcom/google/android/recaptcha/internal/zzbi;

    new-instance v3, Lcom/google/android/recaptcha/internal/zzl;

    .line 4
    invoke-direct {v3, v2, v1, v2}, Lcom/google/android/recaptcha/internal/zzl;-><init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v3, p0, Lcom/google/android/recaptcha/internal/zzcv;->zze:Lcom/google/android/recaptcha/internal/zzl;

    .line 5
    sget v3, Lcom/google/android/recaptcha/internal/zzav;->zza:I

    const/16 v3, 0xd

    new-array v4, v3, [Lcom/google/android/recaptcha/internal/zzaw;

    new-instance v5, Lcom/google/android/recaptcha/internal/zzaz;

    .line 6
    invoke-direct {v5, v2, v1, v2}, Lcom/google/android/recaptcha/internal/zzaz;-><init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-class v6, Lcom/google/android/recaptcha/internal/zzaz;

    .line 7
    const-string v6, "com.google.android.recaptcha.internal.zzaz"

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v6

    new-instance v7, Lcom/google/android/recaptcha/internal/zzaw;

    invoke-direct {v7, v6, v5}, Lcom/google/android/recaptcha/internal/zzaw;-><init>(ILjava/lang/Object;)V

    aput-object v7, v4, v0

    new-instance v5, Lcom/google/android/recaptcha/internal/zzfu;

    invoke-direct {v5}, Lcom/google/android/recaptcha/internal/zzfu;-><init>()V

    const-class v6, Lcom/google/android/recaptcha/internal/zzfu;

    .line 8
    const-string v6, "com.google.android.recaptcha.internal.zzfu"

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v6

    new-instance v7, Lcom/google/android/recaptcha/internal/zzaw;

    invoke-direct {v7, v6, v5}, Lcom/google/android/recaptcha/internal/zzaw;-><init>(ILjava/lang/Object;)V

    aput-object v7, v4, v1

    new-instance v5, Lcom/google/android/recaptcha/internal/zzbe;

    .line 9
    invoke-direct {v5}, Lcom/google/android/recaptcha/internal/zzbe;-><init>()V

    const-class v6, Lcom/google/android/recaptcha/internal/zzbe;

    .line 10
    const-string v6, "com.google.android.recaptcha.internal.zzbe"

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v6

    new-instance v7, Lcom/google/android/recaptcha/internal/zzaw;

    invoke-direct {v7, v6, v5}, Lcom/google/android/recaptcha/internal/zzaw;-><init>(ILjava/lang/Object;)V

    const/4 v5, 0x2

    aput-object v7, v4, v5

    new-instance v5, Lcom/google/android/recaptcha/internal/zzjd;

    invoke-direct {v5}, Lcom/google/android/recaptcha/internal/zzjd;-><init>()V

    const-class v6, Lcom/google/android/recaptcha/internal/zzjd;

    .line 11
    const-string v6, "com.google.android.recaptcha.internal.zzjd"

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v6

    new-instance v7, Lcom/google/android/recaptcha/internal/zzaw;

    invoke-direct {v7, v6, v5}, Lcom/google/android/recaptcha/internal/zzaw;-><init>(ILjava/lang/Object;)V

    const/4 v5, 0x3

    aput-object v7, v4, v5

    new-instance v5, Lcom/google/android/recaptcha/internal/zzbr;

    const-string v6, "https://www.recaptcha.net/recaptcha/api3"

    .line 12
    invoke-direct {v5, v6}, Lcom/google/android/recaptcha/internal/zzbr;-><init>(Ljava/lang/String;)V

    const-class v6, Lcom/google/android/recaptcha/internal/zzbr;

    .line 13
    const-string v6, "com.google.android.recaptcha.internal.zzbr"

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v6

    new-instance v7, Lcom/google/android/recaptcha/internal/zzaw;

    invoke-direct {v7, v6, v5}, Lcom/google/android/recaptcha/internal/zzaw;-><init>(ILjava/lang/Object;)V

    const/4 v5, 0x4

    aput-object v7, v4, v5

    new-instance v5, Lcom/google/android/recaptcha/internal/zzex;

    .line 14
    invoke-direct {v5, v2, v1, v2}, Lcom/google/android/recaptcha/internal/zzex;-><init>(Lcom/google/android/recaptcha/internal/zzfm;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-class v2, Lcom/google/android/recaptcha/internal/zzex;

    .line 15
    const-string v2, "com.google.android.recaptcha.internal.zzex"

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    new-instance v6, Lcom/google/android/recaptcha/internal/zzaw;

    invoke-direct {v6, v2, v5}, Lcom/google/android/recaptcha/internal/zzaw;-><init>(ILjava/lang/Object;)V

    const/4 v2, 0x5

    aput-object v6, v4, v2

    new-instance v2, Lcom/google/android/recaptcha/internal/zzfk;

    .line 16
    invoke-direct {v2, v1}, Lcom/google/android/recaptcha/internal/zzfk;-><init>(Z)V

    const-class v1, Lcom/google/android/recaptcha/internal/zzfk;

    .line 17
    const-string v1, "com.google.android.recaptcha.internal.zzfk"

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    new-instance v5, Lcom/google/android/recaptcha/internal/zzaw;

    invoke-direct {v5, v1, v2}, Lcom/google/android/recaptcha/internal/zzaw;-><init>(ILjava/lang/Object;)V

    const/4 v1, 0x6

    aput-object v5, v4, v1

    const-class v1, Landroid/app/Application;

    .line 18
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    new-instance v2, Lcom/google/android/recaptcha/internal/zzaw;

    invoke-direct {v2, v1, p1}, Lcom/google/android/recaptcha/internal/zzaw;-><init>(ILjava/lang/Object;)V

    const/4 v1, 0x7

    aput-object v2, v4, v1

    new-instance v1, Lcom/google/android/recaptcha/internal/zzbf;

    .line 19
    check-cast p1, Landroid/content/Context;

    invoke-direct {v1, p1}, Lcom/google/android/recaptcha/internal/zzbf;-><init>(Landroid/content/Context;)V

    const-class v2, Lcom/google/android/recaptcha/internal/zzbf;

    .line 20
    const-string v2, "com.google.android.recaptcha.internal.zzbf"

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    new-instance v5, Lcom/google/android/recaptcha/internal/zzaw;

    invoke-direct {v5, v2, v1}, Lcom/google/android/recaptcha/internal/zzaw;-><init>(ILjava/lang/Object;)V

    const/16 v1, 0x8

    aput-object v5, v4, v1

    new-instance v1, Lcom/google/android/recaptcha/internal/zzfj;

    .line 21
    invoke-direct {v1}, Lcom/google/android/recaptcha/internal/zzfj;-><init>()V

    const-class v2, Lcom/google/android/recaptcha/internal/zzfj;

    .line 22
    const-string v2, "com.google.android.recaptcha.internal.zzfj"

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    new-instance v5, Lcom/google/android/recaptcha/internal/zzaw;

    invoke-direct {v5, v2, v1}, Lcom/google/android/recaptcha/internal/zzaw;-><init>(ILjava/lang/Object;)V

    const/16 v1, 0x9

    aput-object v5, v4, v1

    new-instance v1, Lcom/google/android/recaptcha/internal/zzbm;

    .line 23
    invoke-direct {v1, p1}, Lcom/google/android/recaptcha/internal/zzbm;-><init>(Landroid/content/Context;)V

    const-class p1, Lcom/google/android/recaptcha/internal/zzaq;

    .line 24
    const-string p1, "com.google.android.recaptcha.internal.zzaq"

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    new-instance v2, Lcom/google/android/recaptcha/internal/zzaw;

    invoke-direct {v2, p1, v1}, Lcom/google/android/recaptcha/internal/zzaw;-><init>(ILjava/lang/Object;)V

    const/16 p1, 0xa

    aput-object v2, v4, p1

    new-instance p1, Lcom/google/android/recaptcha/internal/zzfa;

    .line 25
    invoke-direct {p1}, Lcom/google/android/recaptcha/internal/zzfa;-><init>()V

    const-class v1, Lcom/google/android/recaptcha/internal/zzey;

    .line 26
    const-string v1, "com.google.android.recaptcha.internal.zzey"

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    new-instance v2, Lcom/google/android/recaptcha/internal/zzaw;

    invoke-direct {v2, v1, p1}, Lcom/google/android/recaptcha/internal/zzaw;-><init>(ILjava/lang/Object;)V

    const/16 p1, 0xb

    aput-object v2, v4, p1

    new-instance p1, Lcom/google/android/recaptcha/internal/zzff;

    .line 27
    invoke-direct {p1}, Lcom/google/android/recaptcha/internal/zzff;-><init>()V

    const-class v1, Lcom/google/android/recaptcha/internal/zzff;

    .line 28
    const-string v1, "com.google.android.recaptcha.internal.zzff"

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    new-instance v2, Lcom/google/android/recaptcha/internal/zzaw;

    invoke-direct {v2, v1, p1}, Lcom/google/android/recaptcha/internal/zzaw;-><init>(ILjava/lang/Object;)V

    const/16 p1, 0xc

    aput-object v2, v4, p1

    :goto_144
    if-ge v0, v3, :cond_16c

    .line 29
    aget-object p1, v4, v0

    invoke-static {}, Lcom/google/android/recaptcha/internal/zzav;->zzc()Ljava/util/Map;

    move-result-object v1

    .line 30
    invoke-virtual {p1}, Lcom/google/android/recaptcha/internal/zzaw;->zza()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_169

    invoke-static {}, Lcom/google/android/recaptcha/internal/zzav;->zzc()Ljava/util/Map;

    move-result-object v1

    .line 31
    invoke-virtual {p1}, Lcom/google/android/recaptcha/internal/zzaw;->zza()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_169
    add-int/lit8 v0, v0, 0x1

    goto :goto_144

    :cond_16c
    return-void
.end method

.method public static final synthetic zza(Lcom/google/android/recaptcha/internal/zzcv;Ljava/lang/String;)Lcom/google/android/recaptcha/internal/zzdc;
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/google/android/recaptcha/internal/zzcv;->zzc:Lcom/google/android/recaptcha/internal/zzdc;

    const/4 v0, 0x0

    if-eqz p0, :cond_1a

    invoke-virtual {p0}, Lcom/google/android/recaptcha/internal/zzdc;->zzd()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_10

    goto :goto_1b

    .line 2
    :cond_10
    new-instance p0, Lcom/google/android/recaptcha/internal/zzbd;

    sget-object p1, Lcom/google/android/recaptcha/internal/zzbb;->zzd:Lcom/google/android/recaptcha/internal/zzbb;

    sget-object v1, Lcom/google/android/recaptcha/internal/zzba;->zzam:Lcom/google/android/recaptcha/internal/zzba;

    .line 3
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/recaptcha/internal/zzbd;-><init>(Lcom/google/android/recaptcha/internal/zzbb;Lcom/google/android/recaptcha/internal/zzba;Ljava/lang/String;)V

    .line 2
    throw p0

    :cond_1a
    move-object p0, v0

    :goto_1b
    return-object p0
.end method

.method public static final synthetic zzb(Lcom/google/android/recaptcha/internal/zzcv;Lcom/google/android/recaptcha/internal/zzdc;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lcom/google/android/recaptcha/internal/zzcv;->zzc:Lcom/google/android/recaptcha/internal/zzdc;

    return-void
.end method

.method public static final synthetic zzc(Lcom/google/android/recaptcha/internal/zzcv;J)V
    .registers 5

    const-wide/16 v0, 0x1388

    cmp-long p1, p1, v0

    const/4 p2, 0x0

    if-ltz p1, :cond_1e

    .line 1
    iget-object p0, p0, Lcom/google/android/recaptcha/internal/zzcv;->zza:Landroid/app/Application;

    .line 3
    check-cast p0, Landroid/content/Context;

    const-string p1, "android.permission.INTERNET"

    invoke-static {p0, p1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_14

    return-void

    .line 4
    :cond_14
    new-instance p0, Lcom/google/android/recaptcha/internal/zzbd;

    sget-object p1, Lcom/google/android/recaptcha/internal/zzbb;->zzc:Lcom/google/android/recaptcha/internal/zzbb;

    sget-object v0, Lcom/google/android/recaptcha/internal/zzba;->zzao:Lcom/google/android/recaptcha/internal/zzba;

    .line 5
    invoke-direct {p0, p1, v0, p2}, Lcom/google/android/recaptcha/internal/zzbd;-><init>(Lcom/google/android/recaptcha/internal/zzbb;Lcom/google/android/recaptcha/internal/zzba;Ljava/lang/String;)V

    .line 4
    throw p0

    .line 1
    :cond_1e
    new-instance p0, Lcom/google/android/recaptcha/internal/zzbd;

    sget-object p1, Lcom/google/android/recaptcha/internal/zzbb;->zzj:Lcom/google/android/recaptcha/internal/zzbb;

    sget-object v0, Lcom/google/android/recaptcha/internal/zzba;->zzI:Lcom/google/android/recaptcha/internal/zzba;

    .line 2
    invoke-direct {p0, p1, v0, p2}, Lcom/google/android/recaptcha/internal/zzbd;-><init>(Lcom/google/android/recaptcha/internal/zzbb;Lcom/google/android/recaptcha/internal/zzba;Ljava/lang/String;)V

    .line 1
    throw p0
.end method

.method public static final synthetic zze(Lcom/google/android/recaptcha/internal/zzcv;Ljava/lang/String;Lcom/google/android/recaptcha/internal/zzbi;Lcom/google/android/recaptcha/internal/zzch;Lcom/google/android/recaptcha/internal/zzek;)Lcom/google/android/recaptcha/internal/zzcn;
    .registers 6

    .line 1
    iget-object p0, p0, Lcom/google/android/recaptcha/internal/zzcv;->zze:Lcom/google/android/recaptcha/internal/zzl;

    new-instance v0, Lcom/google/android/recaptcha/internal/zzdt;

    invoke-direct {v0, p1, p2, p4, p0}, Lcom/google/android/recaptcha/internal/zzdt;-><init>(Ljava/lang/String;Lcom/google/android/recaptcha/internal/zzbi;Lcom/google/android/recaptcha/internal/zzek;Lcom/google/android/recaptcha/internal/zzl;)V

    sget-object p0, Lcom/google/android/recaptcha/internal/zzch;->zza:Lcom/google/android/recaptcha/internal/zzch;

    .line 2
    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_17

    new-instance p0, Lcom/google/android/recaptcha/internal/zzef;

    .line 3
    invoke-direct {p0, v0}, Lcom/google/android/recaptcha/internal/zzef;-><init>(Lcom/google/android/recaptcha/internal/zzdt;)V

    check-cast p0, Lcom/google/android/recaptcha/internal/zzcn;

    goto :goto_23

    :cond_17
    new-instance p0, Lcom/google/android/recaptcha/internal/zzec;

    new-instance p1, Lcom/google/android/recaptcha/internal/zzbo;

    invoke-direct {p1}, Lcom/google/android/recaptcha/internal/zzbo;-><init>()V

    .line 4
    invoke-direct {p0, v0, p2, p4, p1}, Lcom/google/android/recaptcha/internal/zzec;-><init>(Lcom/google/android/recaptcha/internal/zzdt;Lcom/google/android/recaptcha/internal/zzbi;Lcom/google/android/recaptcha/internal/zzek;Lcom/google/android/recaptcha/internal/zzbo;)V

    .line 5
    check-cast p0, Lcom/google/android/recaptcha/internal/zzcn;

    :goto_23
    return-object p0
.end method

.method public static synthetic zzf(Lcom/google/android/recaptcha/internal/zzcv;Ljava/lang/String;Lcom/google/android/recaptcha/internal/zzcn;Lcom/google/android/recaptcha/internal/zzbi;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/common/api/ApiException;,
            Lcom/google/android/recaptcha/RecaptchaException;
        }
    .end annotation

    move-object v0, p0

    .line 1
    iget-object v5, v0, Lcom/google/android/recaptcha/internal/zzcv;->zzf:Lcom/google/android/recaptcha/internal/zzbi;

    sget-object v6, Lcom/google/android/recaptcha/internal/zzch;->zzb:Lcom/google/android/recaptcha/internal/zzch;

    const/4 v8, 0x2

    const/4 v9, 0x0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    move-object v1, p1

    move-object v7, p4

    invoke-static/range {v0 .. v9}, Lcom/google/android/recaptcha/internal/zzcv;->zzh(Lcom/google/android/recaptcha/internal/zzcv;Ljava/lang/String;JLcom/google/android/recaptcha/internal/zzcn;Lcom/google/android/recaptcha/internal/zzbi;Lcom/google/android/recaptcha/internal/zzch;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic zzh(Lcom/google/android/recaptcha/internal/zzcv;Ljava/lang/String;JLcom/google/android/recaptcha/internal/zzcn;Lcom/google/android/recaptcha/internal/zzbi;Lcom/google/android/recaptcha/internal/zzch;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lkotlinx/coroutines/TimeoutCancellationException;,
            Lcom/google/android/gms/common/api/ApiException;,
            Lcom/google/android/recaptcha/RecaptchaException;
        }
    .end annotation

    and-int/lit8 v0, p8, 0x8

    if-eqz v0, :cond_9

    move-object v0, p0

    .line 1
    iget-object v1, v0, Lcom/google/android/recaptcha/internal/zzcv;->zzf:Lcom/google/android/recaptcha/internal/zzbi;

    move-object v6, v1

    goto :goto_b

    :cond_9
    move-object v0, p0

    move-object v6, p5

    :goto_b
    and-int/lit8 v1, p8, 0x10

    if-eqz v1, :cond_13

    sget-object v1, Lcom/google/android/recaptcha/internal/zzch;->zza:Lcom/google/android/recaptcha/internal/zzch;

    move-object v7, v1

    goto :goto_14

    :cond_13
    move-object v7, p6

    :goto_14
    and-int/lit8 v1, p8, 0x2

    if-eqz v1, :cond_1c

    const-wide/16 v1, 0x2710

    move-wide v3, v1

    goto :goto_1d

    :cond_1c
    move-wide v3, p2

    :goto_1d
    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v8, p7

    invoke-virtual/range {v1 .. v8}, Lcom/google/android/recaptcha/internal/zzcv;->zzg(Ljava/lang/String;JLcom/google/android/recaptcha/internal/zzcn;Lcom/google/android/recaptcha/internal/zzbi;Lcom/google/android/recaptcha/internal/zzch;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic zzi(Lcom/google/android/recaptcha/internal/zzcv;Ljava/lang/String;ILkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 5

    const/4 p1, 0x0

    const/4 p2, 0x0

    .line 1
    invoke-direct {p0, p1, p2, p1, p4}, Lcom/google/android/recaptcha/internal/zzcv;->zzj(Ljava/lang/String;ILkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final zzj(Ljava/lang/String;ILkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 10

    instance-of v0, p4, Lcom/google/android/recaptcha/internal/zzcu;

    if-eqz v0, :cond_13

    move-object v0, p4

    check-cast v0, Lcom/google/android/recaptcha/internal/zzcu;

    iget v1, v0, Lcom/google/android/recaptcha/internal/zzcu;->zzc:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/google/android/recaptcha/internal/zzcu;->zzc:I

    goto :goto_18

    .line 1
    :cond_13
    new-instance v0, Lcom/google/android/recaptcha/internal/zzcu;

    invoke-direct {v0, p0, p4}, Lcom/google/android/recaptcha/internal/zzcu;-><init>(Lcom/google/android/recaptcha/internal/zzcv;Lkotlin/coroutines/Continuation;)V

    .line 0
    :goto_18
    iget-object p4, v0, Lcom/google/android/recaptcha/internal/zzcu;->zza:Ljava/lang/Object;

    .line 1
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lcom/google/android/recaptcha/internal/zzcu;->zzc:I

    const/4 v3, 0x1

    if-eqz v2, :cond_3a

    if-ne v2, v3, :cond_32

    iget-object p1, v0, Lcom/google/android/recaptcha/internal/zzcu;->zzd:Lcom/google/android/recaptcha/internal/zzen;

    move-object p2, p1

    check-cast p2, Lcom/google/android/recaptcha/internal/zzen;

    :try_start_2a
    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2d
    .catch Lcom/google/android/recaptcha/internal/zzbd; {:try_start_2a .. :try_end_2d} :catch_30
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2d} :catch_2e

    goto :goto_53

    :catch_2e
    move-exception p2

    goto :goto_5c

    :catch_30
    move-exception p2

    goto :goto_75

    :cond_32
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3a
    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p4, p0, Lcom/google/android/recaptcha/internal/zzcv;->zzf:Lcom/google/android/recaptcha/internal/zzbi;

    .line 2
    invoke-direct {p0, p1, p4, p2}, Lcom/google/android/recaptcha/internal/zzcv;->zzk(Ljava/lang/String;Lcom/google/android/recaptcha/internal/zzbi;I)Lcom/google/android/recaptcha/internal/zzek;

    move-result-object p1

    const/4 p2, 0x6

    .line 3
    invoke-virtual {p1, p2}, Lcom/google/android/recaptcha/internal/zzek;->zzf(I)Lcom/google/android/recaptcha/internal/zzen;

    move-result-object p2

    .line 4
    :try_start_48
    iput-object p2, v0, Lcom/google/android/recaptcha/internal/zzcu;->zzd:Lcom/google/android/recaptcha/internal/zzen;

    iput v3, v0, Lcom/google/android/recaptcha/internal/zzcu;->zzc:I

    invoke-interface {p3, p1, v0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4
    :try_end_50
    .catch Lcom/google/android/recaptcha/internal/zzbd; {:try_start_48 .. :try_end_50} :catch_71
    .catch Ljava/lang/Exception; {:try_start_48 .. :try_end_50} :catch_58

    if-eq p4, v1, :cond_57

    move-object p1, p2

    .line 5
    :goto_53
    :try_start_53
    invoke-virtual {p1}, Lcom/google/android/recaptcha/internal/zzen;->zza()V
    :try_end_56
    .catch Lcom/google/android/recaptcha/internal/zzbd; {:try_start_53 .. :try_end_56} :catch_30
    .catch Ljava/lang/Exception; {:try_start_53 .. :try_end_56} :catch_2e

    return-object p4

    :cond_57
    return-object v1

    :catch_58
    move-exception p1

    move-object v4, p2

    move-object p2, p1

    move-object p1, v4

    .line 6
    :goto_5c
    new-instance p3, Lcom/google/android/recaptcha/internal/zzbd;

    sget-object p4, Lcom/google/android/recaptcha/internal/zzbb;->zzb:Lcom/google/android/recaptcha/internal/zzbb;

    sget-object v0, Lcom/google/android/recaptcha/internal/zzba;->zza:Lcom/google/android/recaptcha/internal/zzba;

    .line 7
    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p3, p4, v0, p2}, Lcom/google/android/recaptcha/internal/zzbd;-><init>(Lcom/google/android/recaptcha/internal/zzbb;Lcom/google/android/recaptcha/internal/zzba;Ljava/lang/String;)V

    .line 8
    invoke-virtual {p1, p3}, Lcom/google/android/recaptcha/internal/zzen;->zzb(Lcom/google/android/recaptcha/internal/zzbd;)V

    .line 9
    invoke-virtual {p3}, Lcom/google/android/recaptcha/internal/zzbd;->zzc()Lcom/google/android/recaptcha/RecaptchaException;

    move-result-object p1

    throw p1

    :catch_71
    move-exception p1

    move-object v4, p2

    move-object p2, p1

    move-object p1, v4

    .line 10
    :goto_75
    invoke-virtual {p1, p2}, Lcom/google/android/recaptcha/internal/zzen;->zzb(Lcom/google/android/recaptcha/internal/zzbd;)V

    .line 11
    invoke-virtual {p2}, Lcom/google/android/recaptcha/internal/zzbd;->zzc()Lcom/google/android/recaptcha/RecaptchaException;

    move-result-object p1

    throw p1
.end method

.method private final zzk(Ljava/lang/String;Lcom/google/android/recaptcha/internal/zzbi;I)Lcom/google/android/recaptcha/internal/zzek;
    .registers 13

    .line 1
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2
    sget v1, Lcom/google/android/recaptcha/internal/zzav;->zza:I

    .line 3
    sget-object v1, Lcom/google/android/recaptcha/internal/zzcr;->zza:Lcom/google/android/recaptcha/internal/zzcr;

    check-cast v1, Lkotlin/jvm/functions/Function0;

    .line 2
    invoke-static {v1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v1

    new-instance v2, Lcom/google/android/recaptcha/internal/zzes;

    iget-object v3, p0, Lcom/google/android/recaptcha/internal/zzcv;->zza:Landroid/app/Application;

    .line 4
    check-cast v3, Landroid/content/Context;

    new-instance v4, Lcom/google/android/recaptcha/internal/zzeu;

    .line 5
    invoke-interface {v1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/recaptcha/internal/zzbr;

    .line 6
    invoke-virtual {v1}, Lcom/google/android/recaptcha/internal/zzbr;->zzc()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v1}, Lcom/google/android/recaptcha/internal/zzeu;-><init>(Ljava/lang/String;)V

    check-cast v4, Lcom/google/android/recaptcha/internal/zzet;

    .line 7
    invoke-virtual {p2}, Lcom/google/android/recaptcha/internal/zzbi;->zza()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p2

    .line 8
    invoke-direct {v2, v3, v4, p2}, Lcom/google/android/recaptcha/internal/zzes;-><init>(Landroid/content/Context;Lcom/google/android/recaptcha/internal/zzet;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object p2, p0, Lcom/google/android/recaptcha/internal/zzcv;->zza:Landroid/app/Application;

    .line 9
    move-object v6, p2

    check-cast v6, Landroid/content/Context;

    .line 10
    move-object v7, v2

    check-cast v7, Lcom/google/android/recaptcha/internal/zzeo;

    iget-object v3, p0, Lcom/google/android/recaptcha/internal/zzcv;->zzd:Ljava/lang/String;

    new-instance p2, Lcom/google/android/recaptcha/internal/zzek;

    const/4 v8, 0x0

    move-object v1, p2

    move-object v2, p1

    move-object v4, v0

    move v5, p3

    invoke-direct/range {v1 .. v8}, Lcom/google/android/recaptcha/internal/zzek;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/content/Context;Lcom/google/android/recaptcha/internal/zzeo;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 11
    invoke-virtual {p2, v0}, Lcom/google/android/recaptcha/internal/zzek;->zzc(Ljava/lang/String;)Lcom/google/android/recaptcha/internal/zzek;

    return-object p2
.end method


# virtual methods
.method public final zzd()Lcom/google/android/recaptcha/internal/zzbi;
    .registers 2

    iget-object v0, p0, Lcom/google/android/recaptcha/internal/zzcv;->zzf:Lcom/google/android/recaptcha/internal/zzbi;

    return-object v0
.end method

.method public final zzg(Ljava/lang/String;JLcom/google/android/recaptcha/internal/zzcn;Lcom/google/android/recaptcha/internal/zzbi;Lcom/google/android/recaptcha/internal/zzch;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 29
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lkotlinx/coroutines/TimeoutCancellationException;,
            Lcom/google/android/gms/common/api/ApiException;,
            Lcom/google/android/recaptcha/RecaptchaException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p7

    instance-of v2, v0, Lcom/google/android/recaptcha/internal/zzcs;

    if-eqz v2, :cond_17

    move-object v2, v0

    check-cast v2, Lcom/google/android/recaptcha/internal/zzcs;

    iget v3, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzg:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_17

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzg:I

    goto :goto_1c

    .line 1
    :cond_17
    new-instance v2, Lcom/google/android/recaptcha/internal/zzcs;

    invoke-direct {v2, v1, v0}, Lcom/google/android/recaptcha/internal/zzcs;-><init>(Lcom/google/android/recaptcha/internal/zzcv;Lkotlin/coroutines/Continuation;)V

    .line 0
    :goto_1c
    iget-object v0, v2, Lcom/google/android/recaptcha/internal/zzcs;->zze:Ljava/lang/Object;

    .line 1
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzg:I

    const/4 v5, 0x1

    const/4 v6, 0x2

    const/4 v15, 0x0

    if-eqz v4, :cond_6e

    if-eq v4, v5, :cond_43

    if-ne v4, v6, :cond_3b

    iget-object v2, v2, Lcom/google/android/recaptcha/internal/zzcs;->zza:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/sync/Mutex;

    :try_start_31
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_37

    move-object v6, v15

    goto/16 :goto_d9

    :catchall_37
    move-exception v0

    move-object v6, v15

    goto/16 :goto_e6

    :cond_3b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_43
    iget-wide v4, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzd:J

    iget-object v7, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzc:Ljava/lang/Object;

    check-cast v7, Lkotlinx/coroutines/sync/Mutex;

    iget-object v8, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzi:Lcom/google/android/recaptcha/internal/zzch;

    move-object v9, v8

    check-cast v9, Lcom/google/android/recaptcha/internal/zzch;

    iget-object v9, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzj:Lcom/google/android/recaptcha/internal/zzbi;

    move-object v10, v9

    check-cast v10, Lcom/google/android/recaptcha/internal/zzbi;

    iget-object v10, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzb:Ljava/lang/Object;

    move-object v10, v15

    check-cast v10, Lcom/google/android/recaptcha/internal/zzcn;

    iget-object v10, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzh:Ljava/lang/String;

    move-object v11, v10

    check-cast v11, Ljava/lang/String;

    iget-object v11, v2, Lcom/google/android/recaptcha/internal/zzcs;->zza:Ljava/lang/Object;

    check-cast v11, Lcom/google/android/recaptcha/internal/zzcv;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v14, v8

    move-object v13, v9

    move-object v0, v11

    move-wide/from16 v19, v4

    move-object v5, v7

    move-object v4, v10

    move-wide/from16 v10, v19

    goto :goto_96

    :cond_6e
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object v0, v1, Lcom/google/android/recaptcha/internal/zzcv;->zzb:Lkotlinx/coroutines/sync/Mutex;

    .line 2
    iput-object v1, v2, Lcom/google/android/recaptcha/internal/zzcs;->zza:Ljava/lang/Object;

    move-object/from16 v4, p1

    iput-object v4, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzh:Ljava/lang/String;

    iput-object v15, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzb:Ljava/lang/Object;

    move-object/from16 v7, p5

    iput-object v7, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzj:Lcom/google/android/recaptcha/internal/zzbi;

    move-object/from16 v8, p6

    iput-object v8, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzi:Lcom/google/android/recaptcha/internal/zzch;

    iput-object v0, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzc:Ljava/lang/Object;

    move-wide/from16 v9, p2

    iput-wide v9, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzd:J

    iput v5, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzg:I

    invoke-interface {v0, v15, v2}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-eq v5, v3, :cond_ea

    move-object v5, v0

    move-object v0, v1

    move-object v13, v7

    move-object v14, v8

    move-wide v10, v9

    :goto_96
    :try_start_96
    sget-object v7, Lcom/google/android/recaptcha/internal/zzch;->zza:Lcom/google/android/recaptcha/internal/zzch;

    .line 3
    invoke-static {v14, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a1

    const/4 v7, 0x3

    :goto_9f
    move v12, v7

    goto :goto_ac

    .line 6
    :cond_a1
    sget-object v7, Lcom/google/android/recaptcha/internal/zzch;->zzb:Lcom/google/android/recaptcha/internal/zzch;

    .line 4
    invoke-static {v14, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_ab

    const/4 v7, 0x4

    goto :goto_9f

    :cond_ab
    move v12, v6

    .line 5
    :goto_ac
    new-instance v16, Lcom/google/android/recaptcha/internal/zzct;
    :try_end_ae
    .catchall {:try_start_96 .. :try_end_ae} :catchall_e3

    const/16 v17, 0x0

    move-object/from16 v7, v16

    move-object v8, v0

    move-object v9, v4

    move/from16 v18, v12

    move-object v12, v15

    move-object v6, v15

    move-object/from16 v15, v17

    :try_start_ba
    invoke-direct/range {v7 .. v15}, Lcom/google/android/recaptcha/internal/zzct;-><init>(Lcom/google/android/recaptcha/internal/zzcv;Ljava/lang/String;JLcom/google/android/recaptcha/internal/zzcn;Lcom/google/android/recaptcha/internal/zzbi;Lcom/google/android/recaptcha/internal/zzch;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v7, v16

    check-cast v7, Lkotlin/jvm/functions/Function2;

    iput-object v5, v2, Lcom/google/android/recaptcha/internal/zzcs;->zza:Ljava/lang/Object;

    iput-object v6, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzh:Ljava/lang/String;

    iput-object v6, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzb:Ljava/lang/Object;

    iput-object v6, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzj:Lcom/google/android/recaptcha/internal/zzbi;

    iput-object v6, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzi:Lcom/google/android/recaptcha/internal/zzch;

    iput-object v6, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzc:Ljava/lang/Object;

    const/4 v8, 0x2

    iput v8, v2, Lcom/google/android/recaptcha/internal/zzcs;->zzg:I

    move/from16 v8, v18

    invoke-direct {v0, v4, v8, v7, v2}, Lcom/google/android/recaptcha/internal/zzcv;->zzj(Ljava/lang/String;ILkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_d6
    .catchall {:try_start_ba .. :try_end_d6} :catchall_e1

    if-eq v0, v3, :cond_ea

    move-object v2, v5

    .line 1
    :goto_d9
    :try_start_d9
    check-cast v0, Lcom/google/android/recaptcha/internal/zzdc;
    :try_end_db
    .catchall {:try_start_d9 .. :try_end_db} :catchall_df

    .line 6
    invoke-interface {v2, v6}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object v0

    :catchall_df
    move-exception v0

    goto :goto_e6

    :catchall_e1
    move-exception v0

    goto :goto_e5

    :catchall_e3
    move-exception v0

    move-object v6, v15

    :goto_e5
    move-object v2, v5

    :goto_e6
    invoke-interface {v2, v6}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw v0

    :cond_ea
    return-object v3
.end method
