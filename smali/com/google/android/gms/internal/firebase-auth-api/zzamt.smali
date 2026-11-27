###### Class com.google.android.gms.internal.p002firebaseauthapi.zzamt (com.google.android.gms.internal.firebase-auth-api.zzamt)
.class public final Lcom/google/android/gms/internal/firebase-auth-api/zzamt;
.super Lcom/google/android/gms/internal/firebase-auth-api/zzakg;
.source "com.google.firebase:firebase-auth@@23.2.0"

# interfaces
.implements Lcom/google/android/gms/internal/firebase-auth-api/zzalp;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/firebase-auth-api/zzamt$zza;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/internal/firebase-auth-api/zzakg<",
        "Lcom/google/android/gms/internal/firebase-auth-api/zzamt;",
        "Lcom/google/android/gms/internal/firebase-auth-api/zzamt$zza;",
        ">;",
        "Lcom/google/android/gms/internal/firebase-auth-api/zzalp;"
    }
.end annotation


# static fields
.field private static final zzc:Lcom/google/android/gms/internal/firebase-auth-api/zzamt;

.field private static volatile zzd:Lcom/google/android/gms/internal/firebase-auth-api/zzalw;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/firebase-auth-api/zzalw<",
            "Lcom/google/android/gms/internal/firebase-auth-api/zzamt;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private zze:J

.field private zzf:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 28
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;

    invoke-direct {v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;-><init>()V

    .line 29
    sput-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;->zzc:Lcom/google/android/gms/internal/firebase-auth-api/zzamt;

    .line 30
    const-class v1, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzakg;->zza(Ljava/lang/Class;Lcom/google/android/gms/internal/firebase-auth-api/zzakg;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzakg;-><init>()V

    return-void
.end method

.method static synthetic zza(Lcom/google/android/gms/internal/firebase-auth-api/zzamt;I)V
    .registers 2

    .line 23
    iput p1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;->zzf:I

    return-void
.end method

.method static synthetic zza(Lcom/google/android/gms/internal/firebase-auth-api/zzamt;J)V
    .registers 3

    .line 26
    iput-wide p1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;->zze:J

    return-void
.end method

.method public static zzc()Lcom/google/android/gms/internal/firebase-auth-api/zzamt$zza;
    .registers 1

    .line 3
    sget-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;->zzc:Lcom/google/android/gms/internal/firebase-auth-api/zzamt;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzakg;->zzm()Lcom/google/android/gms/internal/firebase-auth-api/zzakg$zzb;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/firebase-auth-api/zzamt$zza;

    return-object v0
.end method

.method static bridge synthetic zzd()Lcom/google/android/gms/internal/firebase-auth-api/zzamt;
    .registers 1

    sget-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;->zzc:Lcom/google/android/gms/internal/firebase-auth-api/zzamt;

    return-object v0
.end method


# virtual methods
.method public final zza()I
    .registers 2

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;->zzf:I

    return v0
.end method

.method protected final zza(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 4
    sget-object p2, Lcom/google/android/gms/internal/firebase-auth-api/zzams;->zza:[I

    const/4 p3, 0x1

    sub-int/2addr p1, p3

    aget p1, p2, p1

    const/4 p2, 0x0

    packed-switch p1, :pswitch_data_4a

    .line 21
    throw p2

    .line 20
    :pswitch_b
    invoke-static {p3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1

    .line 11
    :pswitch_10
    sget-object p1, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;->zzd:Lcom/google/android/gms/internal/firebase-auth-api/zzalw;

    if-nez p1, :cond_29

    .line 13
    const-class p2, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;

    monitor-enter p2

    .line 14
    :try_start_17
    sget-object p1, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;->zzd:Lcom/google/android/gms/internal/firebase-auth-api/zzalw;

    if-nez p1, :cond_24

    .line 16
    new-instance p1, Lcom/google/android/gms/internal/firebase-auth-api/zzakg$zza;

    sget-object p3, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;->zzc:Lcom/google/android/gms/internal/firebase-auth-api/zzamt;

    invoke-direct {p1, p3}, Lcom/google/android/gms/internal/firebase-auth-api/zzakg$zza;-><init>(Lcom/google/android/gms/internal/firebase-auth-api/zzakg;)V

    .line 17
    sput-object p1, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;->zzd:Lcom/google/android/gms/internal/firebase-auth-api/zzalw;

    .line 18
    :cond_24
    monitor-exit p2

    goto :goto_29

    :catchall_26
    move-exception p1

    monitor-exit p2
    :try_end_28
    .catchall {:try_start_17 .. :try_end_28} :catchall_26

    throw p1

    :cond_29
    :goto_29
    return-object p1

    .line 10
    :pswitch_2a
    sget-object p1, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;->zzc:Lcom/google/android/gms/internal/firebase-auth-api/zzamt;

    return-object p1

    .line 7
    :pswitch_2d
    const-string p1, "zze"

    const-string p2, "zzf"

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 8
    const-string p2, "\u0000\u0002\u0000\u0000\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u0002\u0002\u0004"

    .line 9
    sget-object p3, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;->zzc:Lcom/google/android/gms/internal/firebase-auth-api/zzamt;

    invoke-static {p3, p2, p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzaln;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 6
    :pswitch_3e
    new-instance p1, Lcom/google/android/gms/internal/firebase-auth-api/zzamt$zza;

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/firebase-auth-api/zzamt$zza;-><init>(Lcom/google/android/gms/internal/firebase-auth-api/zzamu;)V

    return-object p1

    .line 5
    :pswitch_44
    new-instance p1, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;

    invoke-direct {p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;-><init>()V

    return-object p1

    :pswitch_data_4a
    .packed-switch 0x1
        :pswitch_44
        :pswitch_3e
        :pswitch_2d
        :pswitch_2a
        :pswitch_10
        :pswitch_b
    .end packed-switch
.end method

.method public final zzb()J
    .registers 3

    .line 2
    iget-wide v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;->zze:J

    return-wide v0
.end method

###### Class com.google.android.gms.internal.firebase-auth-api.zzamt.zza (com.google.android.gms.internal.firebase-auth-api.zzamt$zza)
.class public final Lcom/google/android/gms/internal/firebase-auth-api/zzamt$zza;
.super Lcom/google/android/gms/internal/firebase-auth-api/zzakg$zzb;
.source "com.google.firebase:firebase-auth@@23.2.0"

# interfaces
.implements Lcom/google/android/gms/internal/firebase-auth-api/zzalp;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/firebase-auth-api/zzamt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "zza"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/internal/firebase-auth-api/zzakg$zzb<",
        "Lcom/google/android/gms/internal/firebase-auth-api/zzamt;",
        "Lcom/google/android/gms/internal/firebase-auth-api/zzamt$zza;",
        ">;",
        "Lcom/google/android/gms/internal/firebase-auth-api/zzalp;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 11
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;->zzd()Lcom/google/android/gms/internal/firebase-auth-api/zzamt;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzakg$zzb;-><init>(Lcom/google/android/gms/internal/firebase-auth-api/zzakg;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/gms/internal/firebase-auth-api/zzamu;)V
    .registers 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzamt$zza;-><init>()V

    return-void
.end method


# virtual methods
.method public final zza(I)Lcom/google/android/gms/internal/firebase-auth-api/zzamt$zza;
    .registers 3

    .line 2
    iget-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzakg$zzb;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zzakg;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzakg;->zzw()Z

    move-result v0

    if-nez v0, :cond_b

    .line 3
    invoke-virtual {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzakg$zzb;->zzh()V

    .line 4
    :cond_b
    iget-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzamt$zza;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zzakg;

    check-cast v0, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;

    invoke-static {v0, p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzamt;I)V

    return-object p0
.end method

.method public final zza(J)Lcom/google/android/gms/internal/firebase-auth-api/zzamt$zza;
    .registers 4

    .line 7
    iget-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzakg$zzb;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zzakg;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzakg;->zzw()Z

    move-result v0

    if-nez v0, :cond_b

    .line 8
    invoke-virtual {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzakg$zzb;->zzh()V

    .line 9
    :cond_b
    iget-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzamt$zza;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zzakg;

    check-cast v0, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;

    invoke-static {v0, p1, p2}, Lcom/google/android/gms/internal/firebase-auth-api/zzamt;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzamt;J)V

    return-object p0
.end method
