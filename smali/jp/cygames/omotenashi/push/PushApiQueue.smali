###### Class jp.cygames.omotenashi.push.PushApiQueue (jp.cygames.omotenashi.push.PushApiQueue)
.class Ljp/cygames/omotenashi/push/PushApiQueue;
.super Ljava/lang/Object;
.source "PushApiQueue.java"


# instance fields
.field private omotenashi:Ljp/cygames/omotenashi/core/Omotenashi;

.field private final pendingApis:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Ljp/cygames/omotenashi/push/PendingPushApi;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .registers 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Ljp/cygames/omotenashi/push/PushApiQueue;->pendingApis:Ljava/util/Queue;

    return-void
.end method


# virtual methods
.method append(Ljp/cygames/omotenashi/push/PendingPushApi;)V
    .registers 3

    .line 31
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushApiQueue;->omotenashi:Ljp/cygames/omotenashi/core/Omotenashi;

    if-eqz v0, :cond_8

    .line 32
    invoke-interface {p1, v0}, Ljp/cygames/omotenashi/push/PendingPushApi;->call(Ljp/cygames/omotenashi/core/Omotenashi;)V

    goto :goto_d

    .line 34
    :cond_8
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushApiQueue;->pendingApis:Ljava/util/Queue;

    invoke-interface {v0, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    :goto_d
    return-void
.end method

.method dequeAll(Ljp/cygames/omotenashi/core/Omotenashi;)V
    .registers 4

    .line 43
    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushApiQueue;->omotenashi:Ljp/cygames/omotenashi/core/Omotenashi;

    .line 44
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushApiQueue;->pendingApis:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljp/cygames/omotenashi/push/PendingPushApi;

    .line 45
    invoke-interface {v1, p1}, Ljp/cygames/omotenashi/push/PendingPushApi;->call(Ljp/cygames/omotenashi/core/Omotenashi;)V

    goto :goto_8

    :cond_18
    return-void
.end method
