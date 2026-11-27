###### Class jp.cygames.omotenashi.unity.OmotenashiBase (jp.cygames.omotenashi.unity.OmotenashiBase)
.class public Ljp/cygames/omotenashi/unity/OmotenashiBase;
.super Ljava/lang/Object;
.source "OmotenashiBase.java"


# static fields
.field private static final SEND_GAME_OBJECT:Ljava/lang/String; = "OmotePlugin"


# instance fields
.field private omotenashi:Ljp/cygames/omotenashi/core/Omotenashi;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$unregister$3(Z)V
    .registers 3

    if-eqz p0, :cond_5

    .line 180
    const-string p0, "Success"

    goto :goto_7

    :cond_5
    const-string p0, "Fail"

    .line 177
    :goto_7
    const-string v0, "OmotePlugin"

    const-string v1, "CallbackUnregister"

    invoke-static {v0, v1, p0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method getCore()Ljp/cygames/omotenashi/core/Omotenashi;
    .registers 2

    .line 233
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase;->omotenashi:Ljp/cygames/omotenashi/core/Omotenashi;

    return-object v0
.end method

.method public getDebugRequestTimeoutMsec()I
    .registers 2

    .line 192
    invoke-static {}, Ljp/cygames/omotenashi/core/OmotenashiPrivate;->getDebugRequestTimeoutMsec()I

    move-result v0

    return v0
.end method

.method public getFcmVersion()Ljava/lang/String;
    .registers 2

    .line 222
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase;->omotenashi:Ljp/cygames/omotenashi/core/Omotenashi;

    if-nez v0, :cond_c

    .line 223
    const-string v0, "OmotenashiCore is not initialized."

    invoke-static {v0}, Ljp/cygames/omotenashi/core/OmoteLog;->w(Ljava/lang/String;)V

    .line 224
    const-string v0, ""

    return-object v0

    .line 226
    :cond_c
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Omotenashi;->getFcmVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSdkVersion()Ljava/lang/String;
    .registers 2

    .line 157
    invoke-static {}, Ljp/cygames/omotenashi/core/Omotenashi;->getSdkVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getServerUrl()Ljava/lang/String;
    .registers 2

    .line 143
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase;->omotenashi:Ljp/cygames/omotenashi/core/Omotenashi;

    if-nez v0, :cond_c

    .line 144
    const-string v0, "OmotenashiCore is not initialized."

    invoke-static {v0}, Ljp/cygames/omotenashi/core/OmoteLog;->w(Ljava/lang/String;)V

    .line 145
    const-string v0, ""

    return-object v0

    .line 147
    :cond_c
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Omotenashi;->getServerUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized initialize()V
    .registers 4

    monitor-enter p0

    .line 35
    :try_start_1
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 36
    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 39
    iget-object v1, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase;->omotenashi:Ljp/cygames/omotenashi/core/Omotenashi;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_20

    if-eqz v1, :cond_d

    .line 40
    monitor-exit p0

    return-void

    .line 43
    :cond_d
    :try_start_d
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 44
    new-instance v2, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0}, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda3;-><init>(Ljp/cygames/omotenashi/unity/OmotenashiBase;Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1e
    .catchall {:try_start_d .. :try_end_1e} :catchall_20

    .line 48
    monitor-exit p0

    return-void

    :catchall_20
    move-exception v0

    :try_start_21
    monitor-exit p0
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_20

    throw v0
.end method

.method public isRequestEnabled()Z
    .registers 2

    .line 114
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase;->omotenashi:Ljp/cygames/omotenashi/core/Omotenashi;

    if-nez v0, :cond_b

    .line 115
    const-string v0, "OmotenashiCore is not initialized."

    invoke-static {v0}, Ljp/cygames/omotenashi/core/OmoteLog;->w(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0

    .line 118
    :cond_b
    invoke-virtual {v0}, Ljp/cygames/omotenashi/core/Omotenashi;->isRequestEnabled()Z

    move-result v0

    return v0
.end method

.method synthetic lambda$initialize$0$jp-cygames-omotenashi-unity-OmotenashiBase(Landroid/content/Context;)V
    .registers 4

    .line 45
    new-instance v0, Ljp/cygames/omotenashi/core/Omotenashi;

    new-instance v1, Ljp/cygames/omotenashi/core/PlatformDefaultInfoProvider;

    invoke-direct {v1}, Ljp/cygames/omotenashi/core/PlatformDefaultInfoProvider;-><init>()V

    invoke-direct {v0, p1, v1}, Ljp/cygames/omotenashi/core/Omotenashi;-><init>(Landroid/content/Context;Ljp/cygames/omotenashi/core/PlatformInfoProvider;)V

    iput-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase;->omotenashi:Ljp/cygames/omotenashi/core/Omotenashi;

    .line 46
    new-instance p1, Ljp/cygames/omotenashi/unity/OmotenashiCallback;

    invoke-direct {p1}, Ljp/cygames/omotenashi/unity/OmotenashiCallback;-><init>()V

    invoke-virtual {v0, p1}, Ljp/cygames/omotenashi/core/Omotenashi;->setCallbackBlock(Ljp/cygames/omotenashi/core/CallbackBlock;)V

    return-void
.end method

.method synthetic lambda$sendConversion$1$jp-cygames-omotenashi-unity-OmotenashiBase(Ljava/lang/String;)V
    .registers 3

    .line 69
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase;->omotenashi:Ljp/cygames/omotenashi/core/Omotenashi;

    if-nez v0, :cond_a

    .line 70
    const-string p1, "OmotenashiCore is not initialized."

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->w(Ljava/lang/String;)V

    return-void

    .line 73
    :cond_a
    invoke-virtual {v0, p1}, Ljp/cygames/omotenashi/core/Omotenashi;->sendConversion(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$sendSession$2$jp-cygames-omotenashi-unity-OmotenashiBase(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 86
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase;->omotenashi:Ljp/cygames/omotenashi/core/Omotenashi;

    if-nez v0, :cond_a

    .line 87
    const-string p1, "OmotenashiCore is not initialized."

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->w(Ljava/lang/String;)V

    return-void

    .line 90
    :cond_a
    invoke-virtual {v0, p1, p2}, Ljp/cygames/omotenashi/core/Omotenashi;->sendSession(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setSandbox$4$jp-cygames-omotenashi-unity-OmotenashiBase(Z)V
    .registers 3

    .line 212
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase;->omotenashi:Ljp/cygames/omotenashi/core/Omotenashi;

    if-nez v0, :cond_a

    .line 213
    const-string p1, "OmotenashiCore is not initialized."

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->w(Ljava/lang/String;)V

    return-void

    .line 216
    :cond_a
    invoke-virtual {v0, p1}, Ljp/cygames/omotenashi/core/Omotenashi;->setSandbox(Z)V

    return-void
.end method

.method public sendConversion(Ljava/lang/String;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    .line 67
    :cond_3
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 68
    new-instance v1, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda4;-><init>(Ljp/cygames/omotenashi/unity/OmotenashiBase;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public sendSession(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 84
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 85
    new-instance v1, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda2;-><init>(Ljp/cygames/omotenashi/unity/OmotenashiBase;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setDebugLogEnabled(Z)V
    .registers 3

    .line 129
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase;->omotenashi:Ljp/cygames/omotenashi/core/Omotenashi;

    if-nez v0, :cond_a

    .line 130
    const-string p1, "OmotenashiCore is not initialized."

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->w(Ljava/lang/String;)V

    return-void

    .line 133
    :cond_a
    invoke-static {p1}, Ljp/cygames/omotenashi/core/Omotenashi;->setDebugLogEnabled(Z)V

    return-void
.end method

.method public setDebugRequestTimeoutMsec(I)V
    .registers 2

    .line 201
    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmotenashiPrivate;->setDebugRequestTimeoutMsec(I)V

    return-void
.end method

.method public setRequestEnabled(Z)V
    .registers 3

    .line 101
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase;->omotenashi:Ljp/cygames/omotenashi/core/Omotenashi;

    if-nez v0, :cond_a

    .line 102
    const-string p1, "OmotenashiCore is not initialized."

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->w(Ljava/lang/String;)V

    return-void

    .line 105
    :cond_a
    invoke-virtual {v0, p1}, Ljp/cygames/omotenashi/core/Omotenashi;->setRequestEnabled(Z)V

    return-void
.end method

.method public setSandbox(Z)V
    .registers 4

    .line 210
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 211
    new-instance v1, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda0;-><init>(Ljp/cygames/omotenashi/unity/OmotenashiBase;Z)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public tearDown()V
    .registers 2

    const/4 v0, 0x0

    .line 55
    iput-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase;->omotenashi:Ljp/cygames/omotenashi/core/Omotenashi;

    return-void
.end method

.method public unregister(Z)V
    .registers 4

    .line 164
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase;->omotenashi:Ljp/cygames/omotenashi/core/Omotenashi;

    if-nez v0, :cond_13

    .line 165
    const-string p1, "OmotenashiCore is not initialized."

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->w(Ljava/lang/String;)V

    .line 168
    const-string p1, "CallbackUnregister"

    const-string v0, "Fail"

    const-string v1, "OmotePlugin"

    invoke-static {v1, p1, v0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 175
    :cond_13
    new-instance v1, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, p1, v1}, Ljp/cygames/omotenashi/core/Omotenashi;->unregister(ZLjp/cygames/omotenashi/core/UnregisterApiListener;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.unity.OmotenashiBase$$ExternalSyntheticLambda0 (jp.cygames.omotenashi.unity.OmotenashiBase$$ExternalSyntheticLambda0)
.class public final synthetic Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/unity/OmotenashiBase;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/unity/OmotenashiBase;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda0;->f$0:Ljp/cygames/omotenashi/unity/OmotenashiBase;

    iput-boolean p2, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda0;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda0;->f$0:Ljp/cygames/omotenashi/unity/OmotenashiBase;

    iget-boolean v1, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda0;->f$1:Z

    invoke-virtual {v0, v1}, Ljp/cygames/omotenashi/unity/OmotenashiBase;->lambda$setSandbox$4$jp-cygames-omotenashi-unity-OmotenashiBase(Z)V

    return-void
.end method

###### Class jp.cygames.omotenashi.unity.OmotenashiBase$$ExternalSyntheticLambda1 (jp.cygames.omotenashi.unity.OmotenashiBase$$ExternalSyntheticLambda1)
.class public final synthetic Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljp/cygames/omotenashi/core/UnregisterApiListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onUnregistered(Z)V
    .registers 2

    .line 0
    invoke-static {p1}, Ljp/cygames/omotenashi/unity/OmotenashiBase;->lambda$unregister$3(Z)V

    return-void
.end method

###### Class jp.cygames.omotenashi.unity.OmotenashiBase$$ExternalSyntheticLambda2 (jp.cygames.omotenashi.unity.OmotenashiBase$$ExternalSyntheticLambda2)
.class public final synthetic Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/unity/OmotenashiBase;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/unity/OmotenashiBase;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda2;->f$0:Ljp/cygames/omotenashi/unity/OmotenashiBase;

    iput-object p2, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iput-object p3, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda2;->f$0:Ljp/cygames/omotenashi/unity/OmotenashiBase;

    iget-object v1, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iget-object v2, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljp/cygames/omotenashi/unity/OmotenashiBase;->lambda$sendSession$2$jp-cygames-omotenashi-unity-OmotenashiBase(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.unity.OmotenashiBase$$ExternalSyntheticLambda3 (jp.cygames.omotenashi.unity.OmotenashiBase$$ExternalSyntheticLambda3)
.class public final synthetic Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/unity/OmotenashiBase;

.field public final synthetic f$1:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/unity/OmotenashiBase;Landroid/content/Context;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda3;->f$0:Ljp/cygames/omotenashi/unity/OmotenashiBase;

    iput-object p2, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda3;->f$1:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda3;->f$0:Ljp/cygames/omotenashi/unity/OmotenashiBase;

    iget-object v1, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda3;->f$1:Landroid/content/Context;

    invoke-virtual {v0, v1}, Ljp/cygames/omotenashi/unity/OmotenashiBase;->lambda$initialize$0$jp-cygames-omotenashi-unity-OmotenashiBase(Landroid/content/Context;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.unity.OmotenashiBase$$ExternalSyntheticLambda4 (jp.cygames.omotenashi.unity.OmotenashiBase$$ExternalSyntheticLambda4)
.class public final synthetic Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/unity/OmotenashiBase;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/unity/OmotenashiBase;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda4;->f$0:Ljp/cygames/omotenashi/unity/OmotenashiBase;

    iput-object p2, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda4;->f$0:Ljp/cygames/omotenashi/unity/OmotenashiBase;

    iget-object v1, p0, Ljp/cygames/omotenashi/unity/OmotenashiBase$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljp/cygames/omotenashi/unity/OmotenashiBase;->lambda$sendConversion$1$jp-cygames-omotenashi-unity-OmotenashiBase(Ljava/lang/String;)V

    return-void
.end method
