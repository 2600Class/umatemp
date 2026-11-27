###### Class com.google.android.gms.internal.p002firebaseauthapi.zzau (com.google.android.gms.internal.firebase-auth-api.zzau)
.class final Lcom/google/android/gms/internal/firebase-auth-api/zzau;
.super Lcom/google/android/gms/internal/firebase-auth-api/zzan;
.source "com.google.firebase:firebase-auth@@23.2.0"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/google/android/gms/internal/firebase-auth-api/zzan<",
        "TK;TV;>;"
    }
.end annotation


# static fields
.field private static final zza:Lcom/google/android/gms/internal/firebase-auth-api/zzan;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/firebase-auth-api/zzan<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final transient zzb:Ljava/lang/Object;

.field private final transient zzc:[Ljava/lang/Object;

.field private final transient zzd:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 178
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzau;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-direct {v0, v3, v2, v1}, Lcom/google/android/gms/internal/firebase-auth-api/zzau;-><init>(Ljava/lang/Object;[Ljava/lang/Object;I)V

    sput-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzau;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zzan;

    return-void
.end method

.method private constructor <init>(Ljava/lang/Object;[Ljava/lang/Object;I)V
    .registers 4

    .line 179
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzan;-><init>()V

    .line 180
    iput-object p1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzau;->zzb:Ljava/lang/Object;

    .line 181
    iput-object p2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzau;->zzc:[Ljava/lang/Object;

    .line 182
    iput p3, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzau;->zzd:I

    return-void
.end method

.method static zza(I[Ljava/lang/Object;Lcom/google/android/gms/internal/firebase-auth-api/zzaq;)Lcom/google/android/gms/internal/firebase-auth-api/zzau;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(I[",
            "Ljava/lang/Object;",
            "Lcom/google/android/gms/internal/firebase-auth-api/zzaq<",
            "TK;TV;>;)",
            "Lcom/google/android/gms/internal/firebase-auth-api/zzau<",
            "TK;TV;>;"
        }
    .end annotation

    move/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    if-nez v0, :cond_d

    .line 7
    sget-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzau;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zzan;

    check-cast v0, Lcom/google/android/gms/internal/firebase-auth-api/zzau;

    return-object v0

    :cond_d
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v0, v5, :cond_27

    .line 10
    aget-object v0, v1, v4

    .line 11
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    aget-object v2, v1, v5

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 12
    invoke-static {v0, v2}, Lcom/google/android/gms/internal/firebase-auth-api/zzag;->zza(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 13
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzau;

    invoke-direct {v0, v3, v1, v5}, Lcom/google/android/gms/internal/firebase-auth-api/zzau;-><init>(Ljava/lang/Object;[Ljava/lang/Object;I)V

    return-object v0

    .line 14
    :cond_27
    array-length v6, v1

    shr-int/2addr v6, v5

    invoke-static {v0, v6}, Lcom/google/android/gms/internal/firebase-auth-api/zzw;->zzb(II)I

    const/4 v6, 0x2

    .line 16
    invoke-static {v0, v6}, Ljava/lang/Math;->max(II)I

    move-result v7

    const v8, 0x2ccccccc

    if-ge v7, v8, :cond_4c

    add-int/lit8 v8, v7, -0x1

    .line 18
    invoke-static {v8}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v8

    shl-int/2addr v8, v5

    :goto_3d
    int-to-double v9, v8

    const-wide v11, 0x3fe6666666666666L    # 0.7

    mul-double/2addr v9, v11

    int-to-double v11, v7

    cmpg-double v9, v9, v11

    if-gez v9, :cond_55

    shl-int/lit8 v8, v8, 0x1

    goto :goto_3d

    :cond_4c
    const/high16 v8, 0x40000000    # 2.0f

    if-ge v7, v8, :cond_52

    move v7, v5

    goto :goto_53

    :cond_52
    move v7, v4

    :goto_53
    if-eqz v7, :cond_1f0

    :cond_55
    if-ne v0, v5, :cond_6a

    .line 29
    aget-object v7, v1, v4

    .line 30
    invoke-static {v7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    aget-object v8, v1, v5

    .line 31
    invoke-static {v8}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    .line 32
    invoke-static {v7, v8}, Lcom/google/android/gms/internal/firebase-auth-api/zzag;->zza(Ljava/lang/Object;Ljava/lang/Object;)V

    move v7, v5

    move v5, v6

    goto/16 :goto_1c3

    :cond_6a
    add-int/lit8 v7, v8, -0x1

    const/16 v9, 0x80

    const/4 v10, 0x3

    const/4 v11, -0x1

    if-gt v8, v9, :cond_e6

    .line 37
    new-array v8, v8, [B

    .line 38
    invoke-static {v8, v11}, Ljava/util/Arrays;->fill([BB)V

    move v9, v4

    move v11, v9

    :goto_79
    if-ge v9, v0, :cond_ce

    mul-int/lit8 v12, v9, 0x2

    mul-int/lit8 v13, v11, 0x2

    .line 43
    aget-object v14, v1, v12

    invoke-static {v14}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    xor-int/2addr v12, v5

    .line 44
    aget-object v12, v1, v12

    invoke-static {v12}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    .line 45
    invoke-static {v14, v12}, Lcom/google/android/gms/internal/firebase-auth-api/zzag;->zza(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 46
    invoke-virtual {v14}, Ljava/lang/Object;->hashCode()I

    move-result v15

    invoke-static {v15}, Lcom/google/android/gms/internal/firebase-auth-api/zzaf;->zza(I)I

    move-result v15

    :goto_97
    and-int/2addr v15, v7

    .line 48
    aget-byte v6, v8, v15

    const/16 v5, 0xff

    and-int/2addr v6, v5

    if-ne v6, v5, :cond_ad

    int-to-byte v5, v13

    .line 50
    aput-byte v5, v8, v15

    if-ge v11, v9, :cond_aa

    .line 59
    aput-object v14, v1, v13

    xor-int/lit8 v5, v13, 0x1

    .line 60
    aput-object v12, v1, v5

    :cond_aa
    add-int/lit8 v11, v11, 0x1

    goto :goto_c4

    .line 52
    :cond_ad
    aget-object v5, v1, v6

    invoke-virtual {v14, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c9

    .line 53
    new-instance v3, Lcom/google/android/gms/internal/firebase-auth-api/zzap;

    xor-int/lit8 v5, v6, 0x1

    aget-object v6, v1, v5

    .line 54
    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-direct {v3, v14, v12, v6}, Lcom/google/android/gms/internal/firebase-auth-api/zzap;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 55
    aput-object v12, v1, v5

    :goto_c4
    add-int/lit8 v9, v9, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x2

    goto :goto_79

    :cond_c9
    add-int/lit8 v15, v15, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x2

    goto :goto_97

    :cond_ce
    if-ne v11, v0, :cond_d3

    move-object v3, v8

    :goto_d1
    const/4 v5, 0x2

    goto :goto_e3

    .line 63
    :cond_d3
    new-array v5, v10, [Ljava/lang/Object;

    aput-object v8, v5, v4

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x1

    aput-object v6, v5, v7

    const/4 v6, 0x2

    aput-object v3, v5, v6

    move-object v3, v5

    move v5, v6

    :goto_e3
    const/4 v7, 0x1

    goto/16 :goto_1c3

    :cond_e6
    const v5, 0x8000

    if-gt v8, v5, :cond_158

    .line 65
    new-array v5, v8, [S

    .line 66
    invoke-static {v5, v11}, Ljava/util/Arrays;->fill([SS)V

    move v6, v4

    move v8, v6

    :goto_f2
    if-ge v6, v0, :cond_145

    mul-int/lit8 v9, v6, 0x2

    mul-int/lit8 v11, v8, 0x2

    .line 71
    aget-object v12, v1, v9

    invoke-static {v12}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    const/4 v13, 0x1

    xor-int/2addr v9, v13

    .line 72
    aget-object v9, v1, v9

    invoke-static {v9}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    .line 73
    invoke-static {v12, v9}, Lcom/google/android/gms/internal/firebase-auth-api/zzag;->zza(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 74
    invoke-virtual {v12}, Ljava/lang/Object;->hashCode()I

    move-result v13

    invoke-static {v13}, Lcom/google/android/gms/internal/firebase-auth-api/zzaf;->zza(I)I

    move-result v13

    :goto_111
    and-int/2addr v13, v7

    .line 76
    aget-short v14, v5, v13

    const v15, 0xffff

    and-int/2addr v14, v15

    if-ne v14, v15, :cond_128

    int-to-short v14, v11

    .line 78
    aput-short v14, v5, v13

    if-ge v8, v6, :cond_125

    .line 87
    aput-object v12, v1, v11

    xor-int/lit8 v11, v11, 0x1

    .line 88
    aput-object v9, v1, v11

    :cond_125
    add-int/lit8 v8, v8, 0x1

    goto :goto_13f

    .line 80
    :cond_128
    aget-object v15, v1, v14

    invoke-virtual {v12, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_142

    .line 81
    new-instance v3, Lcom/google/android/gms/internal/firebase-auth-api/zzap;

    xor-int/lit8 v11, v14, 0x1

    aget-object v13, v1, v11

    .line 82
    invoke-static {v13}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-direct {v3, v12, v9, v13}, Lcom/google/android/gms/internal/firebase-auth-api/zzap;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 83
    aput-object v9, v1, v11

    :goto_13f
    add-int/lit8 v6, v6, 0x1

    goto :goto_f2

    :cond_142
    add-int/lit8 v13, v13, 0x1

    goto :goto_111

    :cond_145
    if-ne v8, v0, :cond_148

    goto :goto_1b1

    .line 91
    :cond_148
    new-array v6, v10, [Ljava/lang/Object;

    aput-object v5, v6, v4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v7, 0x1

    aput-object v5, v6, v7

    const/4 v5, 0x2

    aput-object v3, v6, v5

    move-object v3, v6

    goto :goto_e3

    .line 92
    :cond_158
    new-array v5, v8, [I

    .line 93
    invoke-static {v5, v11}, Ljava/util/Arrays;->fill([II)V

    move v6, v4

    move v8, v6

    :goto_15f
    if-ge v6, v0, :cond_1af

    mul-int/lit8 v9, v6, 0x2

    mul-int/lit8 v12, v8, 0x2

    .line 98
    aget-object v13, v1, v9

    invoke-static {v13}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    const/4 v14, 0x1

    xor-int/2addr v9, v14

    .line 99
    aget-object v9, v1, v9

    invoke-static {v9}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    .line 100
    invoke-static {v13, v9}, Lcom/google/android/gms/internal/firebase-auth-api/zzag;->zza(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 101
    invoke-virtual {v13}, Ljava/lang/Object;->hashCode()I

    move-result v14

    invoke-static {v14}, Lcom/google/android/gms/internal/firebase-auth-api/zzaf;->zza(I)I

    move-result v14

    :goto_17e
    and-int/2addr v14, v7

    .line 103
    aget v15, v5, v14

    if-ne v15, v11, :cond_190

    .line 105
    aput v12, v5, v14

    if-ge v8, v6, :cond_18d

    .line 114
    aput-object v13, v1, v12

    xor-int/lit8 v12, v12, 0x1

    .line 115
    aput-object v9, v1, v12

    :cond_18d
    add-int/lit8 v8, v8, 0x1

    goto :goto_1a7

    .line 107
    :cond_190
    aget-object v11, v1, v15

    invoke-virtual {v13, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1ab

    .line 108
    new-instance v3, Lcom/google/android/gms/internal/firebase-auth-api/zzap;

    xor-int/lit8 v11, v15, 0x1

    aget-object v12, v1, v11

    .line 109
    invoke-static {v12}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    invoke-direct {v3, v13, v9, v12}, Lcom/google/android/gms/internal/firebase-auth-api/zzap;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 110
    aput-object v9, v1, v11

    :goto_1a7
    add-int/lit8 v6, v6, 0x1

    const/4 v11, -0x1

    goto :goto_15f

    :cond_1ab
    add-int/lit8 v14, v14, 0x1

    const/4 v11, -0x1

    goto :goto_17e

    :cond_1af
    if-ne v8, v0, :cond_1b4

    :goto_1b1
    move-object v3, v5

    goto/16 :goto_d1

    .line 118
    :cond_1b4
    new-array v6, v10, [Ljava/lang/Object;

    aput-object v5, v6, v4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v7, 0x1

    aput-object v5, v6, v7

    const/4 v5, 0x2

    aput-object v3, v6, v5

    move-object v3, v6

    .line 120
    :goto_1c3
    nop

    instance-of v6, v3, [Ljava/lang/Object;

    if-eqz v6, :cond_1ea

    .line 121
    check-cast v3, [Ljava/lang/Object;

    .line 122
    aget-object v0, v3, v5

    check-cast v0, Lcom/google/android/gms/internal/firebase-auth-api/zzap;

    if-eqz v2, :cond_1e5

    .line 125
    iput-object v0, v2, Lcom/google/android/gms/internal/firebase-auth-api/zzaq;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zzap;

    .line 126
    aget-object v0, v3, v4

    .line 127
    aget-object v2, v3, v7

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    shl-int/lit8 v3, v2, 0x1

    .line 128
    invoke-static {v1, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    move-object v3, v0

    move v0, v2

    goto :goto_1ea

    .line 124
    :cond_1e5
    invoke-virtual {v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzap;->zza()Ljava/lang/IllegalArgumentException;

    move-result-object v0

    throw v0

    .line 131
    :cond_1ea
    :goto_1ea
    new-instance v2, Lcom/google/android/gms/internal/firebase-auth-api/zzau;

    invoke-direct {v2, v3, v1, v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzau;-><init>(Ljava/lang/Object;[Ljava/lang/Object;I)V

    return-object v2

    .line 24
    :cond_1f0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "collection too large"

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    .line 132
    iget-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzau;->zzb:Ljava/lang/Object;

    iget-object v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzau;->zzc:[Ljava/lang/Object;

    iget v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzau;->zzd:I

    const/4 v3, 0x0

    if-nez p1, :cond_c

    :cond_9
    :goto_9
    move-object p1, v3

    goto/16 :goto_9e

    :cond_c
    const/4 v4, 0x1

    if-ne v2, v4, :cond_24

    const/4 v0, 0x0

    .line 136
    aget-object v0, v1, v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 137
    aget-object p1, v1, v4

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    goto/16 :goto_9e

    :cond_24
    if-nez v0, :cond_27

    goto :goto_9

    .line 142
    :cond_27
    instance-of v2, v0, [B

    if-eqz v2, :cond_52

    .line 143
    move-object v2, v0

    check-cast v2, [B

    .line 144
    array-length v0, v2

    add-int/lit8 v5, v0, -0x1

    .line 145
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-static {v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzaf;->zza(I)I

    move-result v0

    :goto_39
    and-int/2addr v0, v5

    .line 147
    aget-byte v6, v2, v0

    const/16 v7, 0xff

    and-int/2addr v6, v7

    if-ne v6, v7, :cond_42

    goto :goto_9

    .line 150
    :cond_42
    aget-object v7, v1, v6

    invoke-virtual {p1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4f

    xor-int/lit8 p1, v6, 0x1

    .line 151
    aget-object p1, v1, p1

    goto :goto_9e

    :cond_4f
    add-int/lit8 v0, v0, 0x1

    goto :goto_39

    .line 153
    :cond_52
    instance-of v2, v0, [S

    if-eqz v2, :cond_7e

    .line 154
    move-object v2, v0

    check-cast v2, [S

    .line 155
    array-length v0, v2

    add-int/lit8 v5, v0, -0x1

    .line 156
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-static {v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzaf;->zza(I)I

    move-result v0

    :goto_64
    and-int/2addr v0, v5

    .line 158
    aget-short v6, v2, v0

    const v7, 0xffff

    and-int/2addr v6, v7

    if-ne v6, v7, :cond_6e

    goto :goto_9

    .line 161
    :cond_6e
    aget-object v7, v1, v6

    invoke-virtual {p1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7b

    xor-int/lit8 p1, v6, 0x1

    .line 162
    aget-object p1, v1, p1

    goto :goto_9e

    :cond_7b
    add-int/lit8 v0, v0, 0x1

    goto :goto_64

    .line 164
    :cond_7e
    check-cast v0, [I

    .line 165
    array-length v2, v0

    sub-int/2addr v2, v4

    .line 166
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v5

    invoke-static {v5}, Lcom/google/android/gms/internal/firebase-auth-api/zzaf;->zza(I)I

    move-result v5

    :goto_8a
    and-int/2addr v5, v2

    .line 168
    aget v6, v0, v5

    const/4 v7, -0x1

    if-ne v6, v7, :cond_92

    goto/16 :goto_9

    .line 171
    :cond_92
    aget-object v7, v1, v6

    invoke-virtual {p1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a2

    xor-int/lit8 p1, v6, 0x1

    .line 172
    aget-object p1, v1, p1

    :goto_9e
    if-nez p1, :cond_a1

    return-object v3

    :cond_a1
    return-object p1

    :cond_a2
    add-int/lit8 v5, v5, 0x1

    goto :goto_8a
.end method

.method public final size()I
    .registers 2

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzau;->zzd:I

    return v0
.end method

.method final zza()Lcom/google/android/gms/internal/firebase-auth-api/zzai;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/android/gms/internal/firebase-auth-api/zzai<",
            "TV;>;"
        }
    .end annotation

    .line 2
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzay;

    iget-object v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzau;->zzc:[Ljava/lang/Object;

    const/4 v2, 0x1

    iget v3, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzau;->zzd:I

    invoke-direct {v0, v1, v2, v3}, Lcom/google/android/gms/internal/firebase-auth-api/zzay;-><init>([Ljava/lang/Object;II)V

    return-object v0
.end method

.method final zzb()Lcom/google/android/gms/internal/firebase-auth-api/zzas;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/android/gms/internal/firebase-auth-api/zzas<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    .line 3
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzat;

    iget-object v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzau;->zzc:[Ljava/lang/Object;

    const/4 v2, 0x0

    iget v3, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzau;->zzd:I

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/google/android/gms/internal/firebase-auth-api/zzat;-><init>(Lcom/google/android/gms/internal/firebase-auth-api/zzan;[Ljava/lang/Object;II)V

    return-object v0
.end method

.method final zzc()Lcom/google/android/gms/internal/firebase-auth-api/zzas;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/android/gms/internal/firebase-auth-api/zzas<",
            "TK;>;"
        }
    .end annotation

    .line 4
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzay;

    iget-object v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzau;->zzc:[Ljava/lang/Object;

    const/4 v2, 0x0

    iget v3, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzau;->zzd:I

    invoke-direct {v0, v1, v2, v3}, Lcom/google/android/gms/internal/firebase-auth-api/zzay;-><init>([Ljava/lang/Object;II)V

    .line 5
    new-instance v1, Lcom/google/android/gms/internal/firebase-auth-api/zzav;

    invoke-direct {v1, p0, v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzav;-><init>(Lcom/google/android/gms/internal/firebase-auth-api/zzan;Lcom/google/android/gms/internal/firebase-auth-api/zzaj;)V

    return-object v1
.end method

.method final zzd()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
