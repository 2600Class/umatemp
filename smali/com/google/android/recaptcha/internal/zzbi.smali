###### Class com.google.android.recaptcha.internal.zzbi (com.google.android.recaptcha.internal.zzbi)
.class public final Lcom/google/android/recaptcha/internal/zzbi;
.super Ljava/lang/Object;
.source "com.google.android.recaptcha:recaptcha@@18.6.1"


# instance fields
.field private final zza:Lkotlinx/coroutines/CoroutineScope;

.field private final zzb:Lkotlinx/coroutines/CoroutineScope;

.field private final zzc:Lkotlinx/coroutines/CoroutineScope;

.field private final zzd:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method public constructor <init>()V
    .registers 9

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lkotlinx/coroutines/CoroutineScopeKt;->MainScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/recaptcha/internal/zzbi;->zza:Lkotlinx/coroutines/CoroutineScope;

    .line 2
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/ExecutorsKt;->from(Ljava/util/concurrent/ExecutorService;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    .line 3
    new-instance v1, Lcom/google/android/recaptcha/internal/zzbh;

    const/4 v7, 0x0

    invoke-direct {v1, v7}, Lcom/google/android/recaptcha/internal/zzbh;-><init>(Lkotlin/coroutines/Continuation;)V

    move-object v4, v1

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, v0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iput-object v0, p0, Lcom/google/android/recaptcha/internal/zzbi;->zzb:Lkotlinx/coroutines/CoroutineScope;

    .line 4
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/recaptcha/internal/zzbi;->zzc:Lkotlinx/coroutines/CoroutineScope;

    .line 5
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/ExecutorsKt;->from(Ljava/util/concurrent/ExecutorService;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    new-instance v1, Lcom/google/android/recaptcha/internal/zzbg;

    .line 6
    invoke-direct {v1, v7}, Lcom/google/android/recaptcha/internal/zzbg;-><init>(Lkotlin/coroutines/Continuation;)V

    move-object v4, v1

    check-cast v4, Lkotlin/jvm/functions/Function2;

    move-object v1, v0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iput-object v0, p0, Lcom/google/android/recaptcha/internal/zzbi;->zzd:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method


# virtual methods
.method public final zza()Lkotlinx/coroutines/CoroutineScope;
    .registers 2

    iget-object v0, p0, Lcom/google/android/recaptcha/internal/zzbi;->zzc:Lkotlinx/coroutines/CoroutineScope;

    return-object v0
.end method

.method public final zzb()Lkotlinx/coroutines/CoroutineScope;
    .registers 2

    iget-object v0, p0, Lcom/google/android/recaptcha/internal/zzbi;->zza:Lkotlinx/coroutines/CoroutineScope;

    return-object v0
.end method

.method public final zzc()Lkotlinx/coroutines/CoroutineScope;
    .registers 2

    iget-object v0, p0, Lcom/google/android/recaptcha/internal/zzbi;->zzd:Lkotlinx/coroutines/CoroutineScope;

    return-object v0
.end method

.method public final zzd()Lkotlinx/coroutines/CoroutineScope;
    .registers 2

    iget-object v0, p0, Lcom/google/android/recaptcha/internal/zzbi;->zzb:Lkotlinx/coroutines/CoroutineScope;

    return-object v0
.end method
