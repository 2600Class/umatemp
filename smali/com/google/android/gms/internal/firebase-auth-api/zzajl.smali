###### Class com.google.android.gms.internal.p002firebaseauthapi.zzajl (com.google.android.gms.internal.firebase-auth-api.zzajl)
.class final Lcom/google/android/gms/internal/firebase-auth-api/zzajl;
.super Lcom/google/android/gms/internal/firebase-auth-api/zzaji;
.source "com.google.firebase:firebase-auth@@23.2.0"


# instance fields
.field private final zzd:[B

.field private zze:I

.field private zzf:I

.field private zzg:I

.field private zzh:I

.field private zzi:I

.field private zzj:I


# direct methods
.method private constructor <init>([BIIZ)V
    .registers 5

    const/4 p4, 0x0

    .line 144
    invoke-direct {p0, p4}, Lcom/google/android/gms/internal/firebase-auth-api/zzaji;-><init>(Lcom/google/android/gms/internal/firebase-auth-api/zzajn;)V

    const p4, 0x7fffffff

    .line 145
    iput p4, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzj:I

    .line 146
    iput-object p1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzd:[B

    add-int/2addr p3, p2

    .line 147
    iput p3, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zze:I

    .line 148
    iput p2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    .line 149
    iput p2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzh:I

    return-void
.end method

.method synthetic constructor <init>([BIIZLcom/google/android/gms/internal/firebase-auth-api/zzajn;)V
    .registers 6

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;-><init>([BIIZ)V

    return-void
.end method

.method private final zzaa()I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    .line 28
    iget v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zze:I

    if-eq v1, v0, :cond_74

    .line 29
    iget-object v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzd:[B

    add-int/lit8 v3, v0, 0x1

    .line 30
    aget-byte v4, v2, v0

    if-ltz v4, :cond_11

    .line 31
    iput v3, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    return v4

    :cond_11
    sub-int/2addr v1, v3

    const/16 v5, 0x9

    if-lt v1, v5, :cond_74

    add-int/lit8 v1, v0, 0x2

    .line 34
    aget-byte v3, v2, v3

    shl-int/lit8 v3, v3, 0x7

    xor-int/2addr v3, v4

    if-gez v3, :cond_22

    xor-int/lit8 v0, v3, -0x80

    goto :goto_71

    :cond_22
    add-int/lit8 v4, v0, 0x3

    .line 36
    aget-byte v1, v2, v1

    shl-int/lit8 v1, v1, 0xe

    xor-int/2addr v1, v3

    if-ltz v1, :cond_2f

    xor-int/lit16 v0, v1, 0x3f80

    :goto_2d
    move v1, v4

    goto :goto_71

    :cond_2f
    add-int/lit8 v3, v0, 0x4

    .line 38
    aget-byte v4, v2, v4

    shl-int/lit8 v4, v4, 0x15

    xor-int/2addr v1, v4

    if-gez v1, :cond_3e

    const v0, -0x1fc080

    xor-int/2addr v0, v1

    :goto_3c
    move v1, v3

    goto :goto_71

    :cond_3e
    add-int/lit8 v4, v0, 0x5

    .line 40
    aget-byte v3, v2, v3

    shl-int/lit8 v5, v3, 0x1c

    xor-int/2addr v1, v5

    const v5, 0xfe03f80

    xor-int/2addr v1, v5

    if-gez v3, :cond_6f

    add-int/lit8 v3, v0, 0x6

    .line 43
    aget-byte v4, v2, v4

    if-gez v4, :cond_6d

    add-int/lit8 v4, v0, 0x7

    aget-byte v3, v2, v3

    if-gez v3, :cond_6f

    add-int/lit8 v3, v0, 0x8

    aget-byte v4, v2, v4

    if-gez v4, :cond_6d

    add-int/lit8 v4, v0, 0x9

    aget-byte v3, v2, v3

    if-gez v3, :cond_6f

    add-int/lit8 v0, v0, 0xa

    aget-byte v2, v2, v4

    if-ltz v2, :cond_74

    move v6, v1

    move v1, v0

    move v0, v6

    goto :goto_71

    :cond_6d
    move v0, v1

    goto :goto_3c

    :cond_6f
    move v0, v1

    goto :goto_2d

    .line 44
    :goto_71
    iput v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    return v0

    .line 46
    :cond_74
    invoke-virtual {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzaji;->zzm()J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method private final zzab()J
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    .line 62
    iget v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zze:I

    sub-int/2addr v1, v0

    const/16 v2, 0x8

    if-lt v1, v2, :cond_5b

    .line 64
    iget-object v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzd:[B

    add-int/lit8 v3, v0, 0x8

    .line 65
    iput v3, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    .line 66
    aget-byte v3, v1, v0

    int-to-long v3, v3

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    add-int/lit8 v7, v0, 0x1

    aget-byte v7, v1, v7

    int-to-long v7, v7

    and-long/2addr v7, v5

    shl-long/2addr v7, v2

    or-long v2, v3, v7

    add-int/lit8 v4, v0, 0x2

    aget-byte v4, v1, v4

    int-to-long v7, v4

    and-long/2addr v7, v5

    const/16 v4, 0x10

    shl-long/2addr v7, v4

    or-long/2addr v2, v7

    add-int/lit8 v4, v0, 0x3

    aget-byte v4, v1, v4

    int-to-long v7, v4

    and-long/2addr v7, v5

    const/16 v4, 0x18

    shl-long/2addr v7, v4

    or-long/2addr v2, v7

    add-int/lit8 v4, v0, 0x4

    aget-byte v4, v1, v4

    int-to-long v7, v4

    and-long/2addr v7, v5

    const/16 v4, 0x20

    shl-long/2addr v7, v4

    or-long/2addr v2, v7

    add-int/lit8 v4, v0, 0x5

    aget-byte v4, v1, v4

    int-to-long v7, v4

    and-long/2addr v7, v5

    const/16 v4, 0x28

    shl-long/2addr v7, v4

    or-long/2addr v2, v7

    add-int/lit8 v4, v0, 0x6

    aget-byte v4, v1, v4

    int-to-long v7, v4

    and-long/2addr v7, v5

    const/16 v4, 0x30

    shl-long/2addr v7, v4

    or-long/2addr v2, v7

    add-int/lit8 v0, v0, 0x7

    aget-byte v0, v1, v0

    int-to-long v0, v0

    and-long/2addr v0, v5

    const/16 v4, 0x38

    shl-long/2addr v0, v4

    or-long/2addr v0, v2

    return-wide v0

    .line 63
    :cond_5b
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;->zzj()Lcom/google/android/gms/internal/firebase-auth-api/zzakm;

    move-result-object v0

    throw v0
.end method

.method private final zzac()J
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    .line 68
    iget v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zze:I

    if-eq v1, v0, :cond_bb

    .line 69
    iget-object v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzd:[B

    add-int/lit8 v3, v0, 0x1

    .line 70
    aget-byte v4, v2, v0

    if-ltz v4, :cond_12

    .line 71
    iput v3, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    int-to-long v0, v4

    return-wide v0

    :cond_12
    sub-int/2addr v1, v3

    const/16 v5, 0x9

    if-lt v1, v5, :cond_bb

    add-int/lit8 v1, v0, 0x2

    .line 74
    aget-byte v3, v2, v3

    shl-int/lit8 v3, v3, 0x7

    xor-int/2addr v3, v4

    if-gez v3, :cond_25

    xor-int/lit8 v0, v3, -0x80

    int-to-long v2, v0

    goto/16 :goto_b8

    :cond_25
    add-int/lit8 v4, v0, 0x3

    .line 76
    aget-byte v1, v2, v1

    shl-int/lit8 v1, v1, 0xe

    xor-int/2addr v1, v3

    if-ltz v1, :cond_34

    xor-int/lit16 v0, v1, 0x3f80

    int-to-long v2, v0

    move v1, v4

    goto/16 :goto_b8

    :cond_34
    add-int/lit8 v3, v0, 0x4

    .line 78
    aget-byte v4, v2, v4

    shl-int/lit8 v4, v4, 0x15

    xor-int/2addr v1, v4

    if-gez v1, :cond_47

    const v0, -0x1fc080

    xor-int/2addr v0, v1

    int-to-long v0, v0

    move-wide v10, v0

    move v1, v3

    move-wide v2, v10

    goto/16 :goto_b8

    :cond_47
    int-to-long v4, v1

    add-int/lit8 v1, v0, 0x5

    .line 80
    aget-byte v3, v2, v3

    int-to-long v6, v3

    const/16 v3, 0x1c

    shl-long/2addr v6, v3

    xor-long v3, v4, v6

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-ltz v7, :cond_5e

    const-wide/32 v5, 0xfe03f80

    :goto_5b
    xor-long v2, v3, v5

    goto :goto_b8

    :cond_5e
    add-int/lit8 v7, v0, 0x6

    .line 82
    aget-byte v1, v2, v1

    int-to-long v8, v1

    const/16 v1, 0x23

    shl-long/2addr v8, v1

    xor-long/2addr v3, v8

    cmp-long v1, v3, v5

    if-gez v1, :cond_74

    const-wide v0, -0x7f01fc080L

    :goto_70
    xor-long v2, v3, v0

    move v1, v7

    goto :goto_b8

    :cond_74
    add-int/lit8 v1, v0, 0x7

    .line 84
    aget-byte v7, v2, v7

    int-to-long v7, v7

    const/16 v9, 0x2a

    shl-long/2addr v7, v9

    xor-long/2addr v3, v7

    cmp-long v7, v3, v5

    if-ltz v7, :cond_87

    const-wide v5, 0x3f80fe03f80L

    goto :goto_5b

    :cond_87
    add-int/lit8 v7, v0, 0x8

    .line 86
    aget-byte v1, v2, v1

    int-to-long v8, v1

    const/16 v1, 0x31

    shl-long/2addr v8, v1

    xor-long/2addr v3, v8

    cmp-long v1, v3, v5

    if-gez v1, :cond_9a

    const-wide v0, -0x1fc07f01fc080L

    goto :goto_70

    :cond_9a
    add-int/lit8 v1, v0, 0x9

    .line 88
    aget-byte v7, v2, v7

    int-to-long v7, v7

    const/16 v9, 0x38

    shl-long/2addr v7, v9

    xor-long/2addr v3, v7

    const-wide v7, 0xfe03f80fe03f80L

    xor-long/2addr v3, v7

    cmp-long v7, v3, v5

    if-gez v7, :cond_b7

    add-int/lit8 v0, v0, 0xa

    .line 91
    aget-byte v1, v2, v1

    int-to-long v1, v1

    cmp-long v1, v1, v5

    if-ltz v1, :cond_bb

    move v1, v0

    :cond_b7
    move-wide v2, v3

    .line 92
    :goto_b8
    iput v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    return-wide v2

    .line 94
    :cond_bb
    invoke-virtual {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzaji;->zzm()J

    move-result-wide v0

    return-wide v0
.end method

.method private final zzad()V
    .registers 4

    .line 157
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zze:I

    iget v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzf:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zze:I

    .line 158
    iget v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzh:I

    sub-int v1, v0, v1

    .line 159
    iget v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzj:I

    if-le v1, v2, :cond_16

    sub-int/2addr v1, v2

    .line 160
    iput v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzf:I

    sub-int/2addr v0, v1

    .line 161
    iput v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zze:I

    return-void

    :cond_16
    const/4 v0, 0x0

    .line 162
    iput v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzf:I

    return-void
.end method

.method private final zzf(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p1, :cond_d

    .line 164
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zze:I

    iget v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    sub-int/2addr v0, v1

    if-gt p1, v0, :cond_d

    add-int/2addr v1, p1

    .line 165
    iput v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    return-void

    :cond_d
    if-gez p1, :cond_14

    .line 168
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;->zzf()Lcom/google/android/gms/internal/firebase-auth-api/zzakm;

    move-result-object p1

    throw p1

    .line 169
    :cond_14
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;->zzj()Lcom/google/android/gms/internal/firebase-auth-api/zzakm;

    move-result-object p1

    throw p1
.end method

.method private final zzy()B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    iget v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zze:I

    if-eq v0, v1, :cond_f

    .line 3
    iget-object v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzd:[B

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    aget-byte v0, v1, v0

    return v0

    .line 2
    :cond_f
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;->zzj()Lcom/google/android/gms/internal/firebase-auth-api/zzakm;

    move-result-object v0

    throw v0
.end method

.method private final zzz()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    .line 22
    iget v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zze:I

    sub-int/2addr v1, v0

    const/4 v2, 0x4

    if-lt v1, v2, :cond_2e

    .line 24
    iget-object v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzd:[B

    add-int/lit8 v2, v0, 0x4

    .line 25
    iput v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    .line 26
    aget-byte v2, v1, v0

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v3, v0, 0x1

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    add-int/lit8 v3, v0, 0x2

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x3

    aget-byte v0, v1, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    or-int/2addr v0, v2

    return v0

    .line 23
    :cond_2e
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;->zzj()Lcom/google/android/gms/internal/firebase-auth-api/zzakm;

    move-result-object v0

    throw v0
.end method


# virtual methods
.method public final zza()D
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzab()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public final zzb()F
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 5
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzz()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    return v0
.end method

.method public final zzb(I)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/firebase-auth-api/zzakm;
        }
    .end annotation

    if-ltz p1, :cond_1d

    .line 9
    invoke-virtual {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzaji;->zzc()I

    move-result v0

    add-int/2addr p1, v0

    if-ltz p1, :cond_18

    .line 12
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzj:I

    if-gt p1, v0, :cond_13

    .line 15
    iput p1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzj:I

    .line 16
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzad()V

    return v0

    .line 14
    :cond_13
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;->zzj()Lcom/google/android/gms/internal/firebase-auth-api/zzakm;

    move-result-object p1

    throw p1

    .line 11
    :cond_18
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;->zzg()Lcom/google/android/gms/internal/firebase-auth-api/zzakm;

    move-result-object p1

    throw p1

    .line 8
    :cond_1d
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;->zzf()Lcom/google/android/gms/internal/firebase-auth-api/zzakm;

    move-result-object p1

    throw p1
.end method

.method public final zzc()I
    .registers 3

    .line 6
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    iget v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzh:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public final zzc(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/firebase-auth-api/zzakm;
        }
    .end annotation

    .line 151
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzi:I

    if-ne v0, p1, :cond_5

    return-void

    .line 152
    :cond_5
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;->zzb()Lcom/google/android/gms/internal/firebase-auth-api/zzakm;

    move-result-object p1

    throw p1
.end method

.method public final zzd()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzaa()I

    move-result v0

    return v0
.end method

.method public final zzd(I)V
    .registers 2

    .line 154
    iput p1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzj:I

    .line 155
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzad()V

    return-void
.end method

.method public final zze()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 19
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzz()I

    move-result v0

    return v0
.end method

.method public final zze(I)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    and-int/lit8 v0, p1, 0x7

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_39

    if-eq v0, v2, :cond_33

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2b

    const/4 v3, 0x4

    const/4 v4, 0x3

    if-eq v0, v4, :cond_21

    if-eq v0, v3, :cond_1d

    const/4 p1, 0x5

    if-ne v0, p1, :cond_18

    .line 201
    invoke-direct {p0, v3}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzf(I)V

    return v2

    .line 203
    :cond_18
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;->zza()Lcom/google/android/gms/internal/firebase-auth-api/zzakp;

    move-result-object p1

    throw p1

    .line 199
    :cond_1d
    invoke-virtual {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzaji;->zzu()V

    return v1

    .line 193
    :cond_21
    invoke-virtual {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzaji;->zzv()V

    ushr-int/2addr p1, v4

    shl-int/2addr p1, v4

    or-int/2addr p1, v3

    .line 197
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzaji;->zzc(I)V

    return v2

    .line 191
    :cond_2b
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzaa()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzf(I)V

    return v2

    :cond_33
    const/16 p1, 0x8

    .line 189
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzf(I)V

    return v2

    .line 176
    :cond_39
    iget p1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zze:I

    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    sub-int/2addr p1, v0

    const/16 v0, 0xa

    if-lt p1, v0, :cond_58

    :goto_42
    if-ge v1, v0, :cond_53

    .line 179
    iget-object p1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzd:[B

    iget v3, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    aget-byte p1, p1, v3

    if-gez p1, :cond_63

    add-int/lit8 v1, v1, 0x1

    goto :goto_42

    .line 181
    :cond_53
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;->zze()Lcom/google/android/gms/internal/firebase-auth-api/zzakm;

    move-result-object p1

    throw p1

    :cond_58
    :goto_58
    if-ge v1, v0, :cond_64

    .line 185
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzy()B

    move-result p1

    if-gez p1, :cond_63

    add-int/lit8 v1, v1, 0x1

    goto :goto_58

    :cond_63
    return v2

    .line 187
    :cond_64
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;->zze()Lcom/google/android/gms/internal/firebase-auth-api/zzakm;

    move-result-object p1

    throw p1
.end method

.method public final zzf()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzaa()I

    move-result v0

    return v0
.end method

.method public final zzg()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzz()I

    move-result v0

    return v0
.end method

.method public final zzh()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzaa()I

    move-result v0

    invoke-static {v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zza(I)I

    move-result v0

    return v0
.end method

.method public final zzi()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    invoke-virtual {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzaji;->zzw()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    .line 50
    iput v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzi:I

    return v0

    .line 52
    :cond_a
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzaa()I

    move-result v0

    iput v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzi:I

    ushr-int/lit8 v1, v0, 0x3

    if-eqz v1, :cond_15

    return v0

    .line 56
    :cond_15
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;->zzc()Lcom/google/android/gms/internal/firebase-auth-api/zzakm;

    move-result-object v0

    throw v0
.end method

.method public final zzj()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzaa()I

    move-result v0

    return v0
.end method

.method public final zzk()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzab()J

    move-result-wide v0

    return-wide v0
.end method

.method public final zzl()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzac()J

    move-result-wide v0

    return-wide v0
.end method

.method final zzm()J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_3
    const/16 v3, 0x40

    if-ge v2, v3, :cond_18

    .line 97
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzy()B

    move-result v3

    and-int/lit8 v4, v3, 0x7f

    int-to-long v4, v4

    shl-long/2addr v4, v2

    or-long/2addr v0, v4

    and-int/lit16 v3, v3, 0x80

    if-nez v3, :cond_15

    return-wide v0

    :cond_15
    add-int/lit8 v2, v2, 0x7

    goto :goto_3

    .line 102
    :cond_18
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;->zze()Lcom/google/android/gms/internal/firebase-auth-api/zzakm;

    move-result-object v0

    throw v0
.end method

.method public final zzn()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 103
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzab()J

    move-result-wide v0

    return-wide v0
.end method

.method public final zzo()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzac()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zza(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public final zzp()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzac()J

    move-result-wide v0

    return-wide v0
.end method

.method public final zzq()Lcom/google/android/gms/internal/firebase-auth-api/zzaiw;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzaa()I

    move-result v0

    if-lez v0, :cond_19

    .line 107
    iget v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zze:I

    iget v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_19

    .line 108
    iget-object v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzd:[B

    invoke-static {v1, v2, v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzaiw;->zza([BII)Lcom/google/android/gms/internal/firebase-auth-api/zzaiw;

    move-result-object v1

    .line 109
    iget v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    return-object v1

    :cond_19
    if-nez v0, :cond_1e

    .line 112
    sget-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzaiw;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zzaiw;

    return-object v0

    :cond_1e
    if-lez v0, :cond_31

    .line 114
    iget v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zze:I

    iget v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_31

    add-int/2addr v0, v2

    .line 116
    iput v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    .line 117
    iget-object v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzd:[B

    invoke-static {v1, v2, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    goto :goto_37

    :cond_31
    if-gtz v0, :cond_41

    if-nez v0, :cond_3c

    .line 120
    sget-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzaki;->zzb:[B

    .line 123
    :goto_37
    invoke-static {v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzaiw;->zzb([B)Lcom/google/android/gms/internal/firebase-auth-api/zzaiw;

    move-result-object v0

    return-object v0

    .line 121
    :cond_3c
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;->zzf()Lcom/google/android/gms/internal/firebase-auth-api/zzakm;

    move-result-object v0

    throw v0

    .line 122
    :cond_41
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;->zzj()Lcom/google/android/gms/internal/firebase-auth-api/zzakm;

    move-result-object v0

    throw v0
.end method

.method public final zzr()Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 124
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzaa()I

    move-result v0

    if-lez v0, :cond_1e

    .line 125
    iget v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zze:I

    iget v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_1e

    .line 126
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzd:[B

    iget v3, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    sget-object v4, Lcom/google/android/gms/internal/firebase-auth-api/zzaki;->zza:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3, v0, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 127
    iget v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    return-object v1

    :cond_1e
    if-nez v0, :cond_23

    .line 130
    const-string v0, ""

    return-object v0

    :cond_23
    if-gez v0, :cond_2a

    .line 132
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;->zzf()Lcom/google/android/gms/internal/firebase-auth-api/zzakm;

    move-result-object v0

    throw v0

    .line 133
    :cond_2a
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;->zzj()Lcom/google/android/gms/internal/firebase-auth-api/zzakm;

    move-result-object v0

    throw v0
.end method

.method public final zzs()Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzaa()I

    move-result v0

    if-lez v0, :cond_19

    .line 135
    iget v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zze:I

    iget v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_19

    .line 136
    iget-object v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzd:[B

    invoke-static {v1, v2, v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzanb;->zzb([BII)Ljava/lang/String;

    move-result-object v1

    .line 137
    iget v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    return-object v1

    :cond_19
    if-nez v0, :cond_1e

    .line 140
    const-string v0, ""

    return-object v0

    :cond_1e
    if-gtz v0, :cond_25

    .line 142
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;->zzf()Lcom/google/android/gms/internal/firebase-auth-api/zzakm;

    move-result-object v0

    throw v0

    .line 143
    :cond_25
    invoke-static {}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;->zzj()Lcom/google/android/gms/internal/firebase-auth-api/zzakm;

    move-result-object v0

    throw v0
.end method

.method public final zzw()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 170
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzg:I

    iget v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zze:I

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public final zzx()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 171
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajl;->zzac()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method
