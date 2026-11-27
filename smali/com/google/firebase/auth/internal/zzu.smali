###### Class com.google.firebase.auth.internal.zzu (com.google.firebase.auth.internal.zzu)
.class public final Lcom/google/firebase/auth/internal/zzu;
.super Ljava/lang/Object;
.source "com.google.firebase:firebase-auth@@23.2.0"

# interfaces
.implements Lcom/google/firebase/auth/ActionCodeResult;


# instance fields
.field private final zza:I

.field private final zzb:Ljava/lang/String;

.field private final zzc:Ljava/lang/String;

.field private final zzd:Lcom/google/firebase/auth/ActionCodeInfo;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/firebase-auth-api/zzahg;)V
    .registers 12

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    invoke-virtual {p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzahg;->zzg()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzahg;->zzc()Ljava/lang/String;

    move-result-object v0

    goto :goto_12

    :cond_e
    invoke-virtual {p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzahg;->zzb()Ljava/lang/String;

    move-result-object v0

    :goto_12
    iput-object v0, p0, Lcom/google/firebase/auth/internal/zzu;->zzb:Ljava/lang/String;

    .line 11
    invoke-virtual {p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzahg;->zzb()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/google/firebase/auth/internal/zzu;->zzc:Ljava/lang/String;

    .line 12
    invoke-virtual {p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzahg;->zzh()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-nez v0, :cond_27

    .line 13
    iput v2, p0, Lcom/google/firebase/auth/internal/zzu;->zza:I

    .line 14
    iput-object v1, p0, Lcom/google/firebase/auth/internal/zzu;->zzd:Lcom/google/firebase/auth/ActionCodeInfo;

    return-void

    .line 16
    :cond_27
    invoke-virtual {p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzahg;->zzd()Ljava/lang/String;

    move-result-object v0

    .line 17
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, 0x5

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x4

    const/4 v9, -0x1

    sparse-switch v3, :sswitch_data_d4

    goto :goto_7d

    :sswitch_3c
    const-string v3, "RECOVER_EMAIL"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_45

    goto :goto_7d

    :cond_45
    move v9, v4

    goto :goto_7d

    :sswitch_47
    const-string v3, "EMAIL_SIGNIN"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_50

    goto :goto_7d

    :cond_50
    move v9, v8

    goto :goto_7d

    :sswitch_52
    const-string v3, "VERIFY_AND_CHANGE_EMAIL"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5b

    goto :goto_7d

    :cond_5b
    move v9, v2

    goto :goto_7d

    :sswitch_5d
    const-string v3, "VERIFY_EMAIL"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_66

    goto :goto_7d

    :cond_66
    move v9, v5

    goto :goto_7d

    :sswitch_68
    const-string v3, "PASSWORD_RESET"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_71

    goto :goto_7d

    :cond_71
    move v9, v6

    goto :goto_7d

    :sswitch_73
    const-string v3, "REVERT_SECOND_FACTOR_ADDITION"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7c

    goto :goto_7d

    :cond_7c
    move v9, v7

    :goto_7d
    packed-switch v9, :pswitch_data_ee

    move v4, v2

    goto :goto_8b

    :pswitch_82
    move v4, v5

    goto :goto_8b

    :pswitch_84
    move v4, v8

    goto :goto_8b

    :pswitch_86
    move v4, v6

    goto :goto_8b

    :pswitch_88
    move v4, v7

    goto :goto_8b

    :pswitch_8a
    const/4 v4, 0x6

    .line 25
    :goto_8b
    :pswitch_8b
    iput v4, p0, Lcom/google/firebase/auth/internal/zzu;->zza:I

    if-eq v4, v8, :cond_d0

    if-ne v4, v2, :cond_92

    goto :goto_d0

    .line 30
    :cond_92
    invoke-virtual {p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzahg;->zzf()Z

    move-result v0

    if-eqz v0, :cond_aa

    .line 31
    new-instance v1, Lcom/google/firebase/auth/internal/zzv;

    .line 32
    invoke-virtual {p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzahg;->zzb()Ljava/lang/String;

    move-result-object v0

    .line 33
    invoke-virtual {p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzahg;->zza()Lcom/google/android/gms/internal/firebase-auth-api/zzagz;

    move-result-object p1

    invoke-static {p1}, Lcom/google/firebase/auth/internal/zzbk;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzagz;)Lcom/google/firebase/auth/MultiFactorInfo;

    move-result-object p1

    invoke-direct {v1, v0, p1}, Lcom/google/firebase/auth/internal/zzv;-><init>(Ljava/lang/String;Lcom/google/firebase/auth/MultiFactorInfo;)V

    goto :goto_cd

    .line 35
    :cond_aa
    invoke-virtual {p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzahg;->zzg()Z

    move-result v0

    if-eqz v0, :cond_be

    .line 36
    new-instance v1, Lcom/google/firebase/auth/internal/zzt;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzahg;->zzc()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzahg;->zzb()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v0, p1}, Lcom/google/firebase/auth/internal/zzt;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_cd

    .line 37
    :cond_be
    invoke-virtual {p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzahg;->zze()Z

    move-result v0

    if-eqz v0, :cond_cd

    .line 38
    new-instance v1, Lcom/google/firebase/auth/internal/zzs;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzahg;->zzb()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/google/firebase/auth/internal/zzs;-><init>(Ljava/lang/String;)V

    .line 40
    :cond_cd
    :goto_cd
    iput-object v1, p0, Lcom/google/firebase/auth/internal/zzu;->zzd:Lcom/google/firebase/auth/ActionCodeInfo;

    return-void

    .line 27
    :cond_d0
    :goto_d0
    iput-object v1, p0, Lcom/google/firebase/auth/internal/zzu;->zzd:Lcom/google/firebase/auth/ActionCodeInfo;

    return-void

    nop

    :sswitch_data_d4
    .sparse-switch
        -0x6fbac124 -> :sswitch_73
        -0x56916d75 -> :sswitch_68
        -0x4ffacbca -> :sswitch_5d
        -0x4183d145 -> :sswitch_52
        0x33e669c5 -> :sswitch_47
        0x39d86cc1 -> :sswitch_3c
    .end sparse-switch

    :pswitch_data_ee
    .packed-switch 0x0
        :pswitch_8a
        :pswitch_88
        :pswitch_86
        :pswitch_8b
        :pswitch_84
        :pswitch_82
    .end packed-switch
.end method


# virtual methods
.method public final getData(I)Ljava/lang/String;
    .registers 5

    .line 3
    iget v0, p0, Lcom/google/firebase/auth/internal/zzu;->zza:I

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-ne v0, v1, :cond_7

    return-object v2

    :cond_7
    if-eqz p1, :cond_10

    const/4 v0, 0x1

    if-eq p1, v0, :cond_d

    return-object v2

    .line 7
    :cond_d
    iget-object p1, p0, Lcom/google/firebase/auth/internal/zzu;->zzc:Ljava/lang/String;

    return-object p1

    .line 6
    :cond_10
    iget-object p1, p0, Lcom/google/firebase/auth/internal/zzu;->zzb:Ljava/lang/String;

    return-object p1
.end method

.method public final getInfo()Lcom/google/firebase/auth/ActionCodeInfo;
    .registers 2

    .line 2
    iget-object v0, p0, Lcom/google/firebase/auth/internal/zzu;->zzd:Lcom/google/firebase/auth/ActionCodeInfo;

    return-object v0
.end method

.method public final getOperation()I
    .registers 2

    .line 1
    iget v0, p0, Lcom/google/firebase/auth/internal/zzu;->zza:I

    return v0
.end method
