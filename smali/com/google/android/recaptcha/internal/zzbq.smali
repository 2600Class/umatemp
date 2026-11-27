###### Class com.google.android.recaptcha.internal.zzbq (com.google.android.recaptcha.internal.zzbq)
.class public final Lcom/google/android/recaptcha/internal/zzbq;
.super Ljava/lang/Object;
.source "com.google.android.recaptcha:recaptcha@@18.6.1"


# static fields
.field public static final zza:Lcom/google/android/recaptcha/internal/zzbq;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/google/android/recaptcha/internal/zzbq;

    invoke-direct {v0}, Lcom/google/android/recaptcha/internal/zzbq;-><init>()V

    sput-object v0, Lcom/google/android/recaptcha/internal/zzbq;->zza:Lcom/google/android/recaptcha/internal/zzbq;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final zza(Lkotlin/jvm/functions/Function1;JJDLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 28

    move-object/from16 v0, p9

    instance-of v1, v0, Lcom/google/android/recaptcha/internal/zzbp;

    if-eqz v1, :cond_17

    move-object v1, v0

    check-cast v1, Lcom/google/android/recaptcha/internal/zzbp;

    .line 1
    iget v2, v1, Lcom/google/android/recaptcha/internal/zzbp;->zzh:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_17

    sub-int/2addr v2, v3

    iput v2, v1, Lcom/google/android/recaptcha/internal/zzbp;->zzh:I

    move-object/from16 v2, p0

    goto :goto_1e

    :cond_17
    new-instance v1, Lcom/google/android/recaptcha/internal/zzbp;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/google/android/recaptcha/internal/zzbp;-><init>(Lcom/google/android/recaptcha/internal/zzbq;Lkotlin/coroutines/Continuation;)V

    :goto_1e
    iget-object v0, v1, Lcom/google/android/recaptcha/internal/zzbp;->zzf:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v1, Lcom/google/android/recaptcha/internal/zzbp;->zzh:I

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v4, :cond_64

    if-eq v4, v6, :cond_50

    if-ne v4, v5, :cond_48

    iget-wide v7, v1, Lcom/google/android/recaptcha/internal/zzbp;->zzd:J

    iget-wide v9, v1, Lcom/google/android/recaptcha/internal/zzbp;->zze:D

    iget-wide v11, v1, Lcom/google/android/recaptcha/internal/zzbp;->zzc:J

    iget-object v4, v1, Lcom/google/android/recaptcha/internal/zzbp;->zzb:Ljava/lang/Object;

    check-cast v4, Lkotlin/jvm/functions/Function1;

    iget-object v13, v1, Lcom/google/android/recaptcha/internal/zzbp;->zza:Ljava/lang/Object;

    check-cast v13, Lkotlin/jvm/functions/Function1;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    :goto_3f
    move-object v15, v13

    move-object v13, v1

    move-object v1, v15

    move-wide/from16 v16, v9

    move-wide v9, v11

    move-wide/from16 v11, v16

    goto :goto_72

    :cond_48
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2
    :cond_50
    iget-wide v7, v1, Lcom/google/android/recaptcha/internal/zzbp;->zzd:J

    iget-wide v9, v1, Lcom/google/android/recaptcha/internal/zzbp;->zze:D

    iget-wide v11, v1, Lcom/google/android/recaptcha/internal/zzbp;->zzc:J

    iget-object v4, v1, Lcom/google/android/recaptcha/internal/zzbp;->zzb:Ljava/lang/Object;

    .line 1
    check-cast v4, Lkotlin/jvm/functions/Function1;

    iget-object v13, v1, Lcom/google/android/recaptcha/internal/zzbp;->zza:Ljava/lang/Object;

    check-cast v13, Lkotlin/jvm/functions/Function1;

    :try_start_5e
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_61
    .catch Ljava/lang/Exception; {:try_start_5e .. :try_end_61} :catch_62

    goto :goto_85

    :catch_62
    move-exception v0

    goto :goto_8f

    :cond_64
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-wide/from16 v7, p2

    move-wide/from16 v9, p4

    move-wide/from16 v11, p6

    move-object/from16 v4, p8

    move-object v13, v1

    move-object/from16 v1, p1

    :goto_72
    :try_start_72
    iput-object v1, v13, Lcom/google/android/recaptcha/internal/zzbp;->zza:Ljava/lang/Object;

    iput-object v4, v13, Lcom/google/android/recaptcha/internal/zzbp;->zzb:Ljava/lang/Object;

    iput-wide v9, v13, Lcom/google/android/recaptcha/internal/zzbp;->zzc:J

    iput-wide v11, v13, Lcom/google/android/recaptcha/internal/zzbp;->zze:D

    iput-wide v7, v13, Lcom/google/android/recaptcha/internal/zzbp;->zzd:J

    iput v6, v13, Lcom/google/android/recaptcha/internal/zzbp;->zzh:I

    .line 2
    invoke-interface {v4, v13}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_72 .. :try_end_82} :catch_86

    if-ne v0, v3, :cond_85

    return-object v3

    :cond_85
    :goto_85
    return-object v0

    :catch_86
    move-exception v0

    move-object v15, v13

    move-object v13, v1

    move-object v1, v15

    move-wide/from16 v16, v9

    move-wide v9, v11

    move-wide/from16 v11, v16

    .line 3
    :goto_8f
    invoke-interface {v13, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Boolean;

    invoke-virtual {v14}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v14

    if-eqz v14, :cond_b6

    long-to-double v7, v7

    mul-double/2addr v7, v9

    double-to-long v7, v7

    .line 4
    invoke-static {v7, v8, v11, v12}, Lkotlin/ranges/RangesKt;->coerceAtMost(JJ)J

    move-result-wide v7

    iput-object v13, v1, Lcom/google/android/recaptcha/internal/zzbp;->zza:Ljava/lang/Object;

    iput-object v4, v1, Lcom/google/android/recaptcha/internal/zzbp;->zzb:Ljava/lang/Object;

    iput-wide v11, v1, Lcom/google/android/recaptcha/internal/zzbp;->zzc:J

    iput-wide v9, v1, Lcom/google/android/recaptcha/internal/zzbp;->zze:D

    iput-wide v7, v1, Lcom/google/android/recaptcha/internal/zzbp;->zzd:J

    iput v5, v1, Lcom/google/android/recaptcha/internal/zzbp;->zzh:I

    .line 5
    invoke-static {v7, v8, v1}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, v3, :cond_b5

    goto :goto_3f

    :cond_b5
    return-object v3

    .line 6
    :cond_b6
    throw v0
.end method
