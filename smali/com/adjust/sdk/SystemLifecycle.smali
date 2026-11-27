###### Class com.adjust.sdk.SystemLifecycle (com.adjust.sdk.SystemLifecycle)
.class public Lcom/adjust/sdk/SystemLifecycle;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCache;,
        Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCallback;
    }
.end annotation


# static fields
.field private static volatile instance:Lcom/adjust/sdk/SystemLifecycle;


# instance fields
.field private application:Landroid/app/Application;

.field private volatile callback:Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCallback;

.field private final callbackCache:Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCache;

.field public final logMessageList:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lcom/adjust/sdk/SystemLifecycle;->application:Landroid/app/Application;

    .line 3
    new-instance v0, Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCache;

    invoke-direct {v0}, Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCache;-><init>()V

    iput-object v0, p0, Lcom/adjust/sdk/SystemLifecycle;->callbackCache:Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCache;

    .line 4
    iput-object v0, p0, Lcom/adjust/sdk/SystemLifecycle;->callback:Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCallback;

    .line 5
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/adjust/sdk/SystemLifecycle;->logMessageList:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-void
.end method

.method public static getSingletonInstance()Lcom/adjust/sdk/SystemLifecycle;
    .registers 2

    .line 1
    sget-object v0, Lcom/adjust/sdk/SystemLifecycle;->instance:Lcom/adjust/sdk/SystemLifecycle;

    if-nez v0, :cond_17

    .line 3
    const-class v1, Lcom/adjust/sdk/SystemLifecycle;

    monitor-enter v1

    .line 4
    :try_start_7
    sget-object v0, Lcom/adjust/sdk/SystemLifecycle;->instance:Lcom/adjust/sdk/SystemLifecycle;

    if-nez v0, :cond_12

    .line 6
    new-instance v0, Lcom/adjust/sdk/SystemLifecycle;

    invoke-direct {v0}, Lcom/adjust/sdk/SystemLifecycle;-><init>()V

    .line 7
    sput-object v0, Lcom/adjust/sdk/SystemLifecycle;->instance:Lcom/adjust/sdk/SystemLifecycle;

    .line 9
    :cond_12
    monitor-exit v1

    return-object v0

    :catchall_14
    move-exception v0

    .line 10
    monitor-exit v1
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v0

    :cond_17
    return-object v0
.end method


# virtual methods
.method public foregroundOrElseBackgroundCached()Ljava/lang/Boolean;
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/adjust/sdk/SystemLifecycle;->callbackCache:Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCache;

    iget-object v0, v0, Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCache;->foregroundOrElseBackgroundCache:Ljava/lang/Boolean;

    return-object v0
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 3

    .line 1
    iget-object p1, p0, Lcom/adjust/sdk/SystemLifecycle;->callback:Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCallback;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCallback;->onActivityLifecycle(Z)V

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 3

    .line 1
    iget-object p1, p0, Lcom/adjust/sdk/SystemLifecycle;->callback:Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCallback;

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCallback;->onActivityLifecycle(Z)V

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public overwriteCallback(Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCallback;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lcom/adjust/sdk/SystemLifecycle;->callback:Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCallback;

    return-void
.end method

.method public declared-synchronized registerActivityLifecycleCallbacks(Landroid/content/Context;)V
    .registers 4

    monitor-enter p0

    .line 1
    :try_start_1
    iget-object v0, p0, Lcom/adjust/sdk/SystemLifecycle;->application:Landroid/app/Application;

    if-eqz v0, :cond_e

    .line 2
    iget-object p1, p0, Lcom/adjust/sdk/SystemLifecycle;->logMessageList:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-string v0, "Cannot register activity lifecycle callbacks more than once"

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_3a

    monitor-exit p0

    return-void

    :cond_e
    if-nez p1, :cond_19

    .line 7
    :try_start_10
    iget-object p1, p0, Lcom/adjust/sdk/SystemLifecycle;->logMessageList:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-string v0, "Cannot register activity lifecycle callbacks without context"

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z
    :try_end_17
    .catchall {:try_start_10 .. :try_end_17} :catchall_3a

    monitor-exit p0

    return-void

    .line 11
    :cond_19
    :try_start_19
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 12
    instance-of v0, p1, Landroid/app/Application;

    if-nez v0, :cond_2a

    .line 13
    iget-object p1, p0, Lcom/adjust/sdk/SystemLifecycle;->logMessageList:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-string v0, "Cannot register activity lifecycle callbacks without application context as Application"

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z
    :try_end_28
    .catchall {:try_start_19 .. :try_end_28} :catchall_3a

    monitor-exit p0

    return-void

    .line 18
    :cond_2a
    :try_start_2a
    iget-object v0, p0, Lcom/adjust/sdk/SystemLifecycle;->logMessageList:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-string v1, "Registering activity lifecycle callbacks"

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 20
    check-cast p1, Landroid/app/Application;

    iput-object p1, p0, Lcom/adjust/sdk/SystemLifecycle;->application:Landroid/app/Application;

    .line 21
    invoke-virtual {p1, p0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_38
    .catchall {:try_start_2a .. :try_end_38} :catchall_3a

    monitor-exit p0

    return-void

    :catchall_3a
    move-exception p1

    :try_start_3b
    monitor-exit p0
    :try_end_3c
    .catchall {:try_start_3b .. :try_end_3c} :catchall_3a

    throw p1
.end method

###### Class com.adjust.sdk.SystemLifecycle.SystemLifecycleCache (com.adjust.sdk.SystemLifecycle$SystemLifecycleCache)
.class public Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCache;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/adjust/sdk/SystemLifecycle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SystemLifecycleCache"
.end annotation


# instance fields
.field public volatile foregroundOrElseBackgroundCache:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCache;->foregroundOrElseBackgroundCache:Ljava/lang/Boolean;

    return-void
.end method


# virtual methods
.method public onActivityLifecycle(Z)V
    .registers 2

    .line 1
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCache;->foregroundOrElseBackgroundCache:Ljava/lang/Boolean;

    return-void
.end method

###### Class com.adjust.sdk.SystemLifecycle.SystemLifecycleCallback (com.adjust.sdk.SystemLifecycle$SystemLifecycleCallback)
.class public interface abstract Lcom/adjust/sdk/SystemLifecycle$SystemLifecycleCallback;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/adjust/sdk/SystemLifecycle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "SystemLifecycleCallback"
.end annotation


# virtual methods
.method public abstract onActivityLifecycle(Z)V
.end method
