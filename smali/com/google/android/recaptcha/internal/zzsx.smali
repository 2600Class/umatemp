###### Class com.google.android.recaptcha.internal.zzsx (com.google.android.recaptcha.internal.zzsx)
.class public final Lcom/google/android/recaptcha/internal/zzsx;
.super Lcom/google/android/recaptcha/internal/zznd;
.source "com.google.android.recaptcha:recaptcha@@18.6.1"

# interfaces
.implements Lcom/google/android/recaptcha/internal/zzoj;


# static fields
.field private static final zzb:Lcom/google/android/recaptcha/internal/zzsx;

.field private static volatile zzd:Lcom/google/android/recaptcha/internal/zzoq;


# instance fields
.field private zze:I

.field private zzf:Ljava/lang/String;

.field private zzg:Ljava/lang/String;

.field private zzh:Lcom/google/android/recaptcha/internal/zzni;

.field private zzi:I

.field private zzj:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/google/android/recaptcha/internal/zzsx;

    invoke-direct {v0}, Lcom/google/android/recaptcha/internal/zzsx;-><init>()V

    sput-object v0, Lcom/google/android/recaptcha/internal/zzsx;->zzb:Lcom/google/android/recaptcha/internal/zzsx;

    const-class v1, Lcom/google/android/recaptcha/internal/zzsx;

    .line 2
    invoke-static {v1, v0}, Lcom/google/android/recaptcha/internal/zznd;->zzI(Ljava/lang/Class;Lcom/google/android/recaptcha/internal/zznd;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/recaptcha/internal/zznd;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/google/android/recaptcha/internal/zzsx;->zzf:Ljava/lang/String;

    iput-object v0, p0, Lcom/google/android/recaptcha/internal/zzsx;->zzg:Ljava/lang/String;

    .line 2
    invoke-static {}, Lcom/google/android/recaptcha/internal/zzsx;->zzy()Lcom/google/android/recaptcha/internal/zzni;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/recaptcha/internal/zzsx;->zzh:Lcom/google/android/recaptcha/internal/zzni;

    return-void
.end method

.method public static zzf()Lcom/google/android/recaptcha/internal/zzsv;
    .registers 1

    .line 1
    sget-object v0, Lcom/google/android/recaptcha/internal/zzsx;->zzb:Lcom/google/android/recaptcha/internal/zzsx;

    invoke-virtual {v0}, Lcom/google/android/recaptcha/internal/zznd;->zzq()Lcom/google/android/recaptcha/internal/zzmx;

    move-result-object v0

    check-cast v0, Lcom/google/android/recaptcha/internal/zzsv;

    return-object v0
.end method

.method static bridge synthetic zzg()Lcom/google/android/recaptcha/internal/zzsx;
    .registers 1

    sget-object v0, Lcom/google/android/recaptcha/internal/zzsx;->zzb:Lcom/google/android/recaptcha/internal/zzsx;

    return-object v0
.end method

.method static synthetic zzi(Lcom/google/android/recaptcha/internal/zzsx;Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p0, Lcom/google/android/recaptcha/internal/zzsx;->zze:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/google/android/recaptcha/internal/zzsx;->zze:I

    iput-object p1, p0, Lcom/google/android/recaptcha/internal/zzsx;->zzg:Ljava/lang/String;

    return-void
.end method

.method static synthetic zzj(Lcom/google/android/recaptcha/internal/zzsx;Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p0, Lcom/google/android/recaptcha/internal/zzsx;->zze:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/google/android/recaptcha/internal/zzsx;->zze:I

    iput-object p1, p0, Lcom/google/android/recaptcha/internal/zzsx;->zzf:Ljava/lang/String;

    return-void
.end method

.method static synthetic zzk(Lcom/google/android/recaptcha/internal/zzsx;I)V
    .registers 2

    const/4 p1, 0x2

    iput p1, p0, Lcom/google/android/recaptcha/internal/zzsx;->zzi:I

    iget p1, p0, Lcom/google/android/recaptcha/internal/zzsx;->zze:I

    or-int/lit8 p1, p1, 0x4

    iput p1, p0, Lcom/google/android/recaptcha/internal/zzsx;->zze:I

    return-void
.end method


# virtual methods
.method protected final zzh(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    add-int/lit8 p1, p1, -0x1

    if-eqz p1, :cond_59

    const/4 p2, 0x2

    if-eq p1, p2, :cond_3e

    const/4 p2, 0x3

    if-eq p1, p2, :cond_38

    const/4 p2, 0x4

    const/4 p3, 0x0

    if-eq p1, p2, :cond_32

    const/4 p2, 0x5

    if-eq p1, p2, :cond_2f

    const/4 p2, 0x6

    if-eq p1, p2, :cond_15

    return-object p3

    .line 2
    :cond_15
    sget-object p1, Lcom/google/android/recaptcha/internal/zzsx;->zzd:Lcom/google/android/recaptcha/internal/zzoq;

    if-nez p1, :cond_2e

    const-class p2, Lcom/google/android/recaptcha/internal/zzsx;

    monitor-enter p2

    :try_start_1c
    sget-object p1, Lcom/google/android/recaptcha/internal/zzsx;->zzd:Lcom/google/android/recaptcha/internal/zzoq;

    if-nez p1, :cond_29

    new-instance p1, Lcom/google/android/recaptcha/internal/zzmy;

    sget-object p3, Lcom/google/android/recaptcha/internal/zzsx;->zzb:Lcom/google/android/recaptcha/internal/zzsx;

    invoke-direct {p1, p3}, Lcom/google/android/recaptcha/internal/zzmy;-><init>(Lcom/google/android/recaptcha/internal/zznd;)V

    sput-object p1, Lcom/google/android/recaptcha/internal/zzsx;->zzd:Lcom/google/android/recaptcha/internal/zzoq;

    .line 3
    :cond_29
    monitor-exit p2

    goto :goto_2e

    :catchall_2b
    move-exception p1

    monitor-exit p2
    :try_end_2d
    .catchall {:try_start_1c .. :try_end_2d} :catchall_2b

    throw p1

    :cond_2e
    :goto_2e
    return-object p1

    .line 4
    :cond_2f
    sget-object p1, Lcom/google/android/recaptcha/internal/zzsx;->zzb:Lcom/google/android/recaptcha/internal/zzsx;

    return-object p1

    :cond_32
    new-instance p1, Lcom/google/android/recaptcha/internal/zzsv;

    .line 5
    invoke-direct {p1, p3}, Lcom/google/android/recaptcha/internal/zzsv;-><init>(Lcom/google/android/recaptcha/internal/zzta;)V

    return-object p1

    :cond_38
    new-instance p1, Lcom/google/android/recaptcha/internal/zzsx;

    .line 6
    invoke-direct {p1}, Lcom/google/android/recaptcha/internal/zzsx;-><init>()V

    return-object p1

    .line 1
    :cond_3e
    const-string v0, "zze"

    const-string v1, "zzf"

    const-string v2, "zzg"

    const-string v3, "zzh"

    const-string v4, "zzi"

    sget-object v5, Lcom/google/android/recaptcha/internal/zzsw;->zza:Lcom/google/android/recaptcha/internal/zznh;

    const-string v6, "zzj"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/google/android/recaptcha/internal/zzsx;->zzb:Lcom/google/android/recaptcha/internal/zzsx;

    const-string p3, "\u0001\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0001\u0000\u0001\u1008\u0000\u0002\u1008\u0001\u0003\'\u0004\u180c\u0002\u0005\u1004\u0003"

    .line 4
    invoke-static {p2, p3, p1}, Lcom/google/android/recaptcha/internal/zzsx;->zzF(Lcom/google/android/recaptcha/internal/zzoi;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_59
    const/4 p1, 0x1

    .line 1
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method
