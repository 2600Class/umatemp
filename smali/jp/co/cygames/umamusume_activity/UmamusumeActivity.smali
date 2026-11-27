###### Class jp.co.cygames.umamusume_activity.UmamusumeActivity (jp.co.cygames.umamusume_activity.UmamusumeActivity)
.class public Ljp/co/cygames/umamusume_activity/UmamusumeActivity;
.super Lcom/unity3d/player/UnityPlayerActivity;
.source "UmamusumeActivity.java"


# static fields
.field static requestPermissionListener:Ljp/co/cygames/umamusume_activity/RequestPermissionListener;


# instance fields
.field splashView:Ljp/co/cygames/umamusume_activity/SplashView;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayerActivity;-><init>()V

    return-void
.end method

.method private AddSplashView()V
    .registers 3

    .line 58
    iget-object v0, p0, Ljp/co/cygames/umamusume_activity/UmamusumeActivity;->splashView:Ljp/co/cygames/umamusume_activity/SplashView;

    if-nez v0, :cond_12

    .line 59
    new-instance v0, Ljp/co/cygames/umamusume_activity/SplashView;

    invoke-direct {v0, p0}, Ljp/co/cygames/umamusume_activity/SplashView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljp/co/cygames/umamusume_activity/UmamusumeActivity;->splashView:Ljp/co/cygames/umamusume_activity/SplashView;

    .line 60
    iget-object v0, p0, Ljp/co/cygames/umamusume_activity/UmamusumeActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    iget-object v1, p0, Ljp/co/cygames/umamusume_activity/UmamusumeActivity;->splashView:Ljp/co/cygames/umamusume_activity/SplashView;

    invoke-virtual {v0, v1}, Lcom/unity3d/player/UnityPlayer;->addView(Landroid/view/View;)V

    :cond_12
    return-void
.end method

.method static synthetic access$000(Ljp/co/cygames/umamusume_activity/UmamusumeActivity;)Lcom/unity3d/player/UnityPlayer;
    .registers 1

    .line 12
    iget-object p0, p0, Ljp/co/cygames/umamusume_activity/UmamusumeActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    return-object p0
.end method

.method public static setRequestPermissionListener(Ljp/co/cygames/umamusume_activity/RequestPermissionListener;)V
    .registers 1

    .line 36
    sput-object p0, Ljp/co/cygames/umamusume_activity/UmamusumeActivity;->requestPermissionListener:Ljp/co/cygames/umamusume_activity/RequestPermissionListener;

    return-void
.end method


# virtual methods
.method public RemoveSplashView()V
    .registers 2

    .line 65
    iget-object v0, p0, Ljp/co/cygames/umamusume_activity/UmamusumeActivity;->splashView:Ljp/co/cygames/umamusume_activity/SplashView;

    if-eqz v0, :cond_c

    .line 66
    new-instance v0, Ljp/co/cygames/umamusume_activity/UmamusumeActivity$1;

    invoke-direct {v0, p0}, Ljp/co/cygames/umamusume_activity/UmamusumeActivity$1;-><init>(Ljp/co/cygames/umamusume_activity/UmamusumeActivity;)V

    invoke-virtual {p0, v0}, Ljp/co/cygames/umamusume_activity/UmamusumeActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_c
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 20
    invoke-super {p0, p1}, Lcom/unity3d/player/UnityPlayerActivity;->onCreate(Landroid/os/Bundle;)V

    .line 22
    invoke-direct {p0}, Ljp/co/cygames/umamusume_activity/UmamusumeActivity;->AddSplashView()V

    .line 25
    iget-object p1, p0, Ljp/co/cygames/umamusume_activity/UmamusumeActivity;->mUnityPlayer:Lcom/unity3d/player/UnityPlayer;

    const/16 v0, 0x1706

    invoke-virtual {p1, v0}, Lcom/unity3d/player/UnityPlayer;->setSystemUiVisibility(I)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 8

    if-eqz p1, :cond_3

    return-void

    .line 45
    :cond_3
    array-length v0, p3

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    if-ge v2, v0, :cond_10

    aget v3, p3, v2

    if-eqz v3, :cond_d

    goto :goto_11

    :cond_d
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_10
    const/4 v1, 0x1

    .line 51
    :goto_11
    sget-object v0, Ljp/co/cygames/umamusume_activity/UmamusumeActivity;->requestPermissionListener:Ljp/co/cygames/umamusume_activity/RequestPermissionListener;

    if-eqz v0, :cond_18

    .line 52
    invoke-interface {v0, v1}, Ljp/co/cygames/umamusume_activity/RequestPermissionListener;->OnComplete(Z)V

    .line 54
    :cond_18
    invoke-super {p0, p1, p2, p3}, Lcom/unity3d/player/UnityPlayerActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    return-void
.end method

###### Class jp.co.cygames.umamusume_activity.UmamusumeActivity.AnonymousClass1 (jp.co.cygames.umamusume_activity.UmamusumeActivity$1)
.class Ljp/co/cygames/umamusume_activity/UmamusumeActivity$1;
.super Ljava/lang/Object;
.source "UmamusumeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/co/cygames/umamusume_activity/UmamusumeActivity;->RemoveSplashView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ljp/co/cygames/umamusume_activity/UmamusumeActivity;


# direct methods
.method constructor <init>(Ljp/co/cygames/umamusume_activity/UmamusumeActivity;)V
    .registers 2

    .line 66
    iput-object p1, p0, Ljp/co/cygames/umamusume_activity/UmamusumeActivity$1;->this$0:Ljp/co/cygames/umamusume_activity/UmamusumeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 69
    iget-object v0, p0, Ljp/co/cygames/umamusume_activity/UmamusumeActivity$1;->this$0:Ljp/co/cygames/umamusume_activity/UmamusumeActivity;

    invoke-static {v0}, Ljp/co/cygames/umamusume_activity/UmamusumeActivity;->access$000(Ljp/co/cygames/umamusume_activity/UmamusumeActivity;)Lcom/unity3d/player/UnityPlayer;

    move-result-object v0

    iget-object v1, p0, Ljp/co/cygames/umamusume_activity/UmamusumeActivity$1;->this$0:Ljp/co/cygames/umamusume_activity/UmamusumeActivity;

    iget-object v1, v1, Ljp/co/cygames/umamusume_activity/UmamusumeActivity;->splashView:Ljp/co/cygames/umamusume_activity/SplashView;

    invoke-virtual {v0, v1}, Lcom/unity3d/player/UnityPlayer;->removeView(Landroid/view/View;)V

    .line 70
    iget-object v0, p0, Ljp/co/cygames/umamusume_activity/UmamusumeActivity$1;->this$0:Ljp/co/cygames/umamusume_activity/UmamusumeActivity;

    const/4 v1, 0x0

    iput-object v1, v0, Ljp/co/cygames/umamusume_activity/UmamusumeActivity;->splashView:Ljp/co/cygames/umamusume_activity/SplashView;

    return-void
.end method
