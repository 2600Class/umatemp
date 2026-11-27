###### Class net.gree.unitywebview.CWebViewPluginInterface (net.gree.unitywebview.CWebViewPluginInterface)
.class Lnet/gree/unitywebview/CWebViewPluginInterface;
.super Ljava/lang/Object;
.source "CWebViewPlugin.java"


# instance fields
.field private mGameObject:Ljava/lang/String;

.field private mPlugin:Lnet/gree/unitywebview/CWebViewPlugin;


# direct methods
.method public constructor <init>(Lnet/gree/unitywebview/CWebViewPlugin;Ljava/lang/String;)V
    .registers 3

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput-object p1, p0, Lnet/gree/unitywebview/CWebViewPluginInterface;->mPlugin:Lnet/gree/unitywebview/CWebViewPlugin;

    .line 71
    iput-object p2, p0, Lnet/gree/unitywebview/CWebViewPluginInterface;->mGameObject:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lnet/gree/unitywebview/CWebViewPluginInterface;)Lnet/gree/unitywebview/CWebViewPlugin;
    .registers 1

    .line 65
    iget-object p0, p0, Lnet/gree/unitywebview/CWebViewPluginInterface;->mPlugin:Lnet/gree/unitywebview/CWebViewPlugin;

    return-object p0
.end method

.method static synthetic access$100(Lnet/gree/unitywebview/CWebViewPluginInterface;)Ljava/lang/String;
    .registers 1

    .line 65
    iget-object p0, p0, Lnet/gree/unitywebview/CWebViewPluginInterface;->mGameObject:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public call(Ljava/lang/String;)V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 76
    const-string v0, "CallFromJS"

    invoke-virtual {p0, v0, p1}, Lnet/gree/unitywebview/CWebViewPluginInterface;->call(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public call(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 80
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 81
    new-instance v1, Lnet/gree/unitywebview/CWebViewPluginInterface$1;

    invoke-direct {v1, p0, p1, p2}, Lnet/gree/unitywebview/CWebViewPluginInterface$1;-><init>(Lnet/gree/unitywebview/CWebViewPluginInterface;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class net.gree.unitywebview.CWebViewPluginInterface.AnonymousClass1 (net.gree.unitywebview.CWebViewPluginInterface$1)
.class Lnet/gree/unitywebview/CWebViewPluginInterface$1;
.super Ljava/lang/Object;
.source "CWebViewPlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/gree/unitywebview/CWebViewPluginInterface;->call(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/gree/unitywebview/CWebViewPluginInterface;

.field final synthetic val$message:Ljava/lang/String;

.field final synthetic val$method:Ljava/lang/String;


# direct methods
.method constructor <init>(Lnet/gree/unitywebview/CWebViewPluginInterface;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 81
    iput-object p1, p0, Lnet/gree/unitywebview/CWebViewPluginInterface$1;->this$0:Lnet/gree/unitywebview/CWebViewPluginInterface;

    iput-object p2, p0, Lnet/gree/unitywebview/CWebViewPluginInterface$1;->val$method:Ljava/lang/String;

    iput-object p3, p0, Lnet/gree/unitywebview/CWebViewPluginInterface$1;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 82
    iget-object v0, p0, Lnet/gree/unitywebview/CWebViewPluginInterface$1;->this$0:Lnet/gree/unitywebview/CWebViewPluginInterface;

    invoke-static {v0}, Lnet/gree/unitywebview/CWebViewPluginInterface;->access$000(Lnet/gree/unitywebview/CWebViewPluginInterface;)Lnet/gree/unitywebview/CWebViewPlugin;

    move-result-object v0

    invoke-virtual {v0}, Lnet/gree/unitywebview/CWebViewPlugin;->IsInitialized()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 83
    iget-object v0, p0, Lnet/gree/unitywebview/CWebViewPluginInterface$1;->this$0:Lnet/gree/unitywebview/CWebViewPluginInterface;

    invoke-static {v0}, Lnet/gree/unitywebview/CWebViewPluginInterface;->access$100(Lnet/gree/unitywebview/CWebViewPluginInterface;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lnet/gree/unitywebview/CWebViewPluginInterface$1;->val$method:Ljava/lang/String;

    iget-object v2, p0, Lnet/gree/unitywebview/CWebViewPluginInterface$1;->val$message:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_19
    return-void
.end method
