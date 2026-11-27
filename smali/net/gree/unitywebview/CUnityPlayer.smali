###### Class net.gree.unitywebview.CUnityPlayer (net.gree.unitywebview.CUnityPlayer)
.class public Lnet/gree/unitywebview/CUnityPlayer;
.super Lcom/unity3d/player/UnityPlayer;
.source "CUnityPlayer.java"


# direct methods
.method public constructor <init>(Landroid/content/ContextWrapper;)V
    .registers 2

    .line 12
    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayer;-><init>(Landroid/content/ContextWrapper;)V

    return-void
.end method


# virtual methods
.method public addView(Landroid/view/View;)V
    .registers 4

    .line 16
    instance-of v0, p1, Landroid/view/SurfaceView;

    if-eqz v0, :cond_b

    .line 17
    move-object v0, p1

    check-cast v0, Landroid/view/SurfaceView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setZOrderOnTop(Z)V

    .line 19
    :cond_b
    invoke-super {p0, p1}, Lcom/unity3d/player/UnityPlayer;->addView(Landroid/view/View;)V

    return-void
.end method
