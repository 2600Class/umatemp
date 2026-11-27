###### Class com.google.android.recaptcha.internal.zze (com.google.android.recaptcha.internal.zze)
.class public abstract Lcom/google/android/recaptcha/internal/zze;
.super Ljava/lang/Object;
.source "com.google.android.recaptcha:recaptcha@@18.6.1"


# instance fields
.field private zza:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected zza(Ljava/lang/String;)Lcom/google/android/recaptcha/internal/zzen;
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method protected zzb()Lcom/google/android/recaptcha/internal/zzen;
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public final zzc(Ljava/lang/String;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/recaptcha/internal/zzbd;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    move-object/from16 v0, p4

    instance-of v5, v0, Lcom/google/android/recaptcha/internal/zza;

    if-eqz v5, :cond_1b

    move-object v5, v0

    check-cast v5, Lcom/google/android/recaptcha/internal/zza;

    .line 1
    iget v6, v5, Lcom/google/android/recaptcha/internal/zza;->zze:I

    const/high16 v7, -0x80000000

    and-int v8, v6, v7

    if-eqz v8, :cond_1b

    sub-int/2addr v6, v7

    iput v6, v5, Lcom/google/android/recaptcha/internal/zza;->zze:I

    goto :goto_20

    .line 3
    :cond_1b
    new-instance v5, Lcom/google/android/recaptcha/internal/zza;

    invoke-direct {v5, v1, v0}, Lcom/google/android/recaptcha/internal/zza;-><init>(Lcom/google/android/recaptcha/internal/zze;Lkotlin/coroutines/Continuation;)V

    .line 1
    :goto_20
    iget-object v0, v5, Lcom/google/android/recaptcha/internal/zza;->zzc:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v12

    iget v6, v5, Lcom/google/android/recaptcha/internal/zza;->zze:I

    const/4 v13, 0x3

    const/4 v7, 0x2

    const/4 v8, 0x1

    const/4 v14, 0x0

    if-eqz v6, :cond_72

    if-eq v6, v8, :cond_4f

    if-eq v6, v7, :cond_41

    if-ne v6, v13, :cond_39

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_e8

    .line 3
    :cond_39
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    .line 1
    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 11
    :cond_41
    iget-object v2, v5, Lcom/google/android/recaptcha/internal/zza;->zzf:Ljava/lang/String;

    .line 1
    move-object v3, v2

    check-cast v3, Ljava/lang/String;

    iget-object v3, v5, Lcom/google/android/recaptcha/internal/zza;->zza:Ljava/lang/Object;

    check-cast v3, Lcom/google/android/recaptcha/internal/zze;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_d9

    :cond_4f
    iget-wide v2, v5, Lcom/google/android/recaptcha/internal/zza;->zzb:J

    iget-object v4, v5, Lcom/google/android/recaptcha/internal/zza;->zzg:Lcom/google/android/recaptcha/internal/zzen;

    move-object v6, v4

    check-cast v6, Lcom/google/android/recaptcha/internal/zzen;

    iget-object v6, v5, Lcom/google/android/recaptcha/internal/zza;->zzf:Ljava/lang/String;

    move-object v8, v6

    check-cast v8, Ljava/lang/String;

    iget-object v8, v5, Lcom/google/android/recaptcha/internal/zza;->zza:Ljava/lang/Object;

    check-cast v8, Lcom/google/android/recaptcha/internal/zze;

    :try_start_5f
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_62
    .catch Ljava/lang/Exception; {:try_start_5f .. :try_end_62} :catch_69

    move-object/from16 v16, v6

    move-object v6, v4

    move-wide v3, v2

    move-object/from16 v2, v16

    goto :goto_91

    :catch_69
    move-exception v0

    move-object v10, v0

    move-wide/from16 v16, v2

    move-object v2, v6

    :goto_6e
    move-object v3, v8

    move-wide/from16 v8, v16

    goto :goto_b2

    :cond_72
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    invoke-virtual/range {p0 .. p1}, Lcom/google/android/recaptcha/internal/zze;->zza(Ljava/lang/String;)Lcom/google/android/recaptcha/internal/zzen;

    move-result-object v6

    .line 3
    :try_start_79
    new-instance v0, Lcom/google/android/recaptcha/internal/zzb;

    invoke-direct {v0, v1, v2, v14}, Lcom/google/android/recaptcha/internal/zzb;-><init>(Lcom/google/android/recaptcha/internal/zze;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    iput-object v1, v5, Lcom/google/android/recaptcha/internal/zza;->zza:Ljava/lang/Object;

    iput-object v2, v5, Lcom/google/android/recaptcha/internal/zza;->zzf:Ljava/lang/String;

    iput-object v6, v5, Lcom/google/android/recaptcha/internal/zza;->zzg:Lcom/google/android/recaptcha/internal/zzen;

    iput-wide v3, v5, Lcom/google/android/recaptcha/internal/zza;->zzb:J

    iput v8, v5, Lcom/google/android/recaptcha/internal/zza;->zze:I

    invoke-static {v3, v4, v0, v5}, Lkotlinx/coroutines/TimeoutKt;->withTimeout(JLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_79 .. :try_end_8e} :catch_ad

    if-eq v0, v12, :cond_ac

    move-object v8, v1

    :goto_91
    :try_start_91
    check-cast v0, Lkotlin/Result;

    invoke-virtual {v0}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    check-cast v0, Lcom/google/android/recaptcha/internal/zzsi;

    if-eqz v6, :cond_a1

    .line 4
    invoke-virtual {v6}, Lcom/google/android/recaptcha/internal/zzen;->zza()V

    .line 5
    :cond_a1
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_a5
    .catch Ljava/lang/Exception; {:try_start_91 .. :try_end_a5} :catch_a6

    goto :goto_ec

    :catch_a6
    move-exception v0

    move-object v10, v0

    move-wide/from16 v16, v3

    move-object v4, v6

    goto :goto_6e

    :cond_ac
    return-object v12

    :catch_ad
    move-exception v0

    move-object v10, v0

    move-wide v8, v3

    move-object v4, v6

    move-object v3, v1

    .line 6
    :goto_b2
    new-instance v0, Lcom/google/android/recaptcha/internal/zzbd;

    sget-object v6, Lcom/google/android/recaptcha/internal/zzbb;->zzb:Lcom/google/android/recaptcha/internal/zzbb;

    sget-object v11, Lcom/google/android/recaptcha/internal/zzba;->zzaa:Lcom/google/android/recaptcha/internal/zzba;

    .line 7
    invoke-virtual {v10}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v15

    .line 6
    invoke-direct {v0, v6, v11, v15}, Lcom/google/android/recaptcha/internal/zzbd;-><init>(Lcom/google/android/recaptcha/internal/zzbb;Lcom/google/android/recaptcha/internal/zzba;Ljava/lang/String;)V

    .line 8
    invoke-static {v10, v0}, Lcom/google/android/recaptcha/internal/zzf;->zza(Ljava/lang/Exception;Lcom/google/android/recaptcha/internal/zzbd;)Lcom/google/android/recaptcha/internal/zzbd;

    move-result-object v0

    if-eqz v4, :cond_c8

    .line 9
    invoke-virtual {v4, v0}, Lcom/google/android/recaptcha/internal/zzen;->zzb(Lcom/google/android/recaptcha/internal/zzbd;)V

    :cond_c8
    iput-object v3, v5, Lcom/google/android/recaptcha/internal/zza;->zza:Ljava/lang/Object;

    iput-object v2, v5, Lcom/google/android/recaptcha/internal/zza;->zzf:Ljava/lang/String;

    iput-object v14, v5, Lcom/google/android/recaptcha/internal/zza;->zzg:Lcom/google/android/recaptcha/internal/zzen;

    iput v7, v5, Lcom/google/android/recaptcha/internal/zza;->zze:I

    move-object v6, v3

    move-object v7, v2

    move-object v11, v5

    .line 10
    invoke-virtual/range {v6 .. v11}, Lcom/google/android/recaptcha/internal/zze;->zzi(Ljava/lang/String;JLjava/lang/Exception;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, v12, :cond_ed

    .line 11
    :goto_d9
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    iput-object v14, v5, Lcom/google/android/recaptcha/internal/zza;->zza:Ljava/lang/Object;

    iput-object v14, v5, Lcom/google/android/recaptcha/internal/zza;->zzf:Ljava/lang/String;

    iput v13, v5, Lcom/google/android/recaptcha/internal/zza;->zze:I

    invoke-virtual {v3, v2, v5}, Lcom/google/android/recaptcha/internal/zze;->zzd(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v12, :cond_e8

    return-object v12

    :cond_e8
    :goto_e8
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_ec
    return-object v0

    :cond_ed
    return-object v12
.end method

.method protected abstract zzd(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end method

.method public final zze(JLcom/google/android/recaptcha/internal/zzsc;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/recaptcha/internal/zzbd;
        }
    .end annotation

    instance-of v0, p4, Lcom/google/android/recaptcha/internal/zzc;

    if-eqz v0, :cond_13

    move-object v0, p4

    check-cast v0, Lcom/google/android/recaptcha/internal/zzc;

    .line 1
    iget v1, v0, Lcom/google/android/recaptcha/internal/zzc;->zzd:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/google/android/recaptcha/internal/zzc;->zzd:I

    goto :goto_18

    .line 5
    :cond_13
    new-instance v0, Lcom/google/android/recaptcha/internal/zzc;

    invoke-direct {v0, p0, p4}, Lcom/google/android/recaptcha/internal/zzc;-><init>(Lcom/google/android/recaptcha/internal/zze;Lkotlin/coroutines/Continuation;)V

    .line 1
    :goto_18
    iget-object p4, v0, Lcom/google/android/recaptcha/internal/zzc;->zzb:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lcom/google/android/recaptcha/internal/zzc;->zzd:I

    const/4 v3, 0x0

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v2, :cond_5a

    if-eq v2, v6, :cond_4b

    if-eq v2, v5, :cond_3d

    if-ne v2, v4, :cond_35

    .line 13
    iget-object p1, v0, Lcom/google/android/recaptcha/internal/zzc;->zza:Ljava/lang/Object;

    .line 1
    check-cast p1, Lcom/google/android/recaptcha/internal/zzbd;

    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_c7

    .line 5
    :cond_35
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    .line 1
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3d
    iget-object p1, v0, Lcom/google/android/recaptcha/internal/zzc;->zze:Lcom/google/android/recaptcha/internal/zzen;

    move-object p2, p1

    check-cast p2, Lcom/google/android/recaptcha/internal/zzen;

    iget-object p2, v0, Lcom/google/android/recaptcha/internal/zzc;->zza:Ljava/lang/Object;

    check-cast p2, Lcom/google/android/recaptcha/internal/zze;

    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_b2

    :cond_4b
    iget-object p1, v0, Lcom/google/android/recaptcha/internal/zzc;->zze:Lcom/google/android/recaptcha/internal/zzen;

    move-object p2, p1

    check-cast p2, Lcom/google/android/recaptcha/internal/zzen;

    iget-object p2, v0, Lcom/google/android/recaptcha/internal/zzc;->zza:Ljava/lang/Object;

    check-cast p2, Lcom/google/android/recaptcha/internal/zze;

    :try_start_54
    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_54 .. :try_end_57} :catch_58

    goto :goto_88

    :catch_58
    move-exception p3

    goto :goto_a3

    :cond_5a
    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    invoke-virtual {p0}, Lcom/google/android/recaptcha/internal/zze;->zzb()Lcom/google/android/recaptcha/internal/zzen;

    move-result-object p4

    iget-boolean v2, p0, Lcom/google/android/recaptcha/internal/zze;->zza:Z

    if-eqz v2, :cond_71

    .line 3
    invoke-virtual {p4}, Lcom/google/android/recaptcha/internal/zzen;->zza()V

    .line 4
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 5
    :cond_71
    :try_start_71
    new-instance v2, Lcom/google/android/recaptcha/internal/zzd;

    invoke-direct {v2, p0, p3, v3}, Lcom/google/android/recaptcha/internal/zzd;-><init>(Lcom/google/android/recaptcha/internal/zze;Lcom/google/android/recaptcha/internal/zzsc;Lkotlin/coroutines/Continuation;)V

    check-cast v2, Lkotlin/jvm/functions/Function2;

    iput-object p0, v0, Lcom/google/android/recaptcha/internal/zzc;->zza:Ljava/lang/Object;

    iput-object p4, v0, Lcom/google/android/recaptcha/internal/zzc;->zze:Lcom/google/android/recaptcha/internal/zzen;

    iput v6, v0, Lcom/google/android/recaptcha/internal/zzc;->zzd:I

    invoke-static {p1, p2, v2, v0}, Lkotlinx/coroutines/TimeoutKt;->withTimeout(JLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_71 .. :try_end_82} :catch_9f

    if-eq p1, v1, :cond_d4

    move-object p2, p0

    move-object v7, p4

    move-object p4, p1

    move-object p1, v7

    :goto_88
    :try_start_88
    check-cast p4, Lkotlin/Result;

    invoke-virtual {p4}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p3

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    sget-object p3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 6
    iput-boolean v6, p2, Lcom/google/android/recaptcha/internal/zze;->zza:Z

    if-eqz p1, :cond_9a

    .line 7
    invoke-virtual {p1}, Lcom/google/android/recaptcha/internal/zzen;->zza()V

    .line 8
    :cond_9a
    invoke-static {p3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_9e
    .catch Ljava/lang/Exception; {:try_start_88 .. :try_end_9e} :catch_58

    return-object p1

    :catch_9f
    move-exception p1

    move-object p3, p1

    move-object p2, p0

    move-object p1, p4

    :goto_a3
    const/4 p4, 0x0

    .line 9
    iput-boolean p4, p2, Lcom/google/android/recaptcha/internal/zze;->zza:Z

    iput-object p2, v0, Lcom/google/android/recaptcha/internal/zzc;->zza:Ljava/lang/Object;

    iput-object p1, v0, Lcom/google/android/recaptcha/internal/zzc;->zze:Lcom/google/android/recaptcha/internal/zzen;

    iput v5, v0, Lcom/google/android/recaptcha/internal/zzc;->zzd:I

    .line 10
    invoke-virtual {p2, p3, v0}, Lcom/google/android/recaptcha/internal/zze;->zzj(Ljava/lang/Exception;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p4

    if-eq p4, v1, :cond_d4

    .line 1
    :goto_b2
    move-object p3, p4

    check-cast p3, Lcom/google/android/recaptcha/internal/zzbd;

    if-eqz p1, :cond_ba

    .line 11
    invoke-virtual {p1, p3}, Lcom/google/android/recaptcha/internal/zzen;->zzb(Lcom/google/android/recaptcha/internal/zzbd;)V

    :cond_ba
    iput-object p3, v0, Lcom/google/android/recaptcha/internal/zzc;->zza:Ljava/lang/Object;

    iput-object v3, v0, Lcom/google/android/recaptcha/internal/zzc;->zze:Lcom/google/android/recaptcha/internal/zzen;

    iput v4, v0, Lcom/google/android/recaptcha/internal/zzc;->zzd:I

    .line 12
    invoke-virtual {p2, p3, v0}, Lcom/google/android/recaptcha/internal/zze;->zzg(Lcom/google/android/recaptcha/internal/zzbd;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-eq p1, v1, :cond_d4

    move-object p1, p3

    .line 13
    :goto_c7
    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_d4
    return-object v1
.end method

.method protected abstract zzf(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/recaptcha/internal/zzbd;
        }
    .end annotation
.end method

.method protected zzg(Lcom/google/android/recaptcha/internal/zzbd;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3

    .line 1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method protected abstract zzh(Lcom/google/android/recaptcha/internal/zzsc;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/recaptcha/internal/zzbd;
        }
    .end annotation
.end method

.method protected zzi(Ljava/lang/String;JLjava/lang/Exception;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 6

    .line 1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method protected zzj(Ljava/lang/Exception;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 6

    .line 1
    new-instance p2, Lcom/google/android/recaptcha/internal/zzbd;

    sget-object v0, Lcom/google/android/recaptcha/internal/zzbb;->zzb:Lcom/google/android/recaptcha/internal/zzbb;

    sget-object v1, Lcom/google/android/recaptcha/internal/zzba;->zzap:Lcom/google/android/recaptcha/internal/zzba;

    .line 2
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 1
    invoke-direct {p2, v0, v1, v2}, Lcom/google/android/recaptcha/internal/zzbd;-><init>(Lcom/google/android/recaptcha/internal/zzbb;Lcom/google/android/recaptcha/internal/zzba;Ljava/lang/String;)V

    .line 3
    invoke-static {p1, p2}, Lcom/google/android/recaptcha/internal/zzf;->zza(Ljava/lang/Exception;Lcom/google/android/recaptcha/internal/zzbd;)Lcom/google/android/recaptcha/internal/zzbd;

    move-result-object p1

    return-object p1
.end method

.method protected zzk(Lcom/google/android/recaptcha/internal/zzsr;)V
    .registers 2

    return-void
.end method

.method public final zzl()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/recaptcha/internal/zze;->zza:Z

    return v0
.end method
