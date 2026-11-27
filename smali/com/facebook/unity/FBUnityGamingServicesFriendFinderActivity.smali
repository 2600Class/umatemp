###### Class com.facebook.unity.FBUnityGamingServicesFriendFinderActivity (com.facebook.unity.FBUnityGamingServicesFriendFinderActivity)
.class public Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity;
.super Lcom/facebook/unity/BaseActivity;
.source "FBUnityGamingServicesFriendFinderActivity.java"


# static fields
.field public static final DIALOG_PARAMS:Ljava/lang/String; = "dialog_params"

.field private static TAG:Ljava/lang/String; = "com.facebook.unity.FBUnityGamingServicesFriendFinderActivity"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Lcom/facebook/unity/BaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7

    .line 37
    invoke-super {p0, p1}, Lcom/facebook/unity/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 39
    invoke-virtual {p0}, Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 40
    const-string v0, "dialog_params"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    .line 42
    new-instance v0, Lcom/facebook/unity/UnityMessage;

    const-string v1, "OnFriendFinderComplete"

    invoke-direct {v0, v1}, Lcom/facebook/unity/UnityMessage;-><init>(Ljava/lang/String;)V

    .line 43
    const-string v1, "callback_id"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 44
    sget-object v2, Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "callbackID: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_33

    .line 46
    invoke-virtual {v0, v1, p1}, Lcom/facebook/unity/UnityMessage;->put(Ljava/lang/String;Ljava/io/Serializable;)Lcom/facebook/unity/UnityMessage;

    .line 49
    :cond_33
    new-instance p1, Lcom/facebook/gamingservices/FriendFinderDialog;

    invoke-direct {p1, p0}, Lcom/facebook/gamingservices/FriendFinderDialog;-><init>(Landroid/app/Activity;)V

    .line 50
    iget-object v1, p0, Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity;->mCallbackManager:Lcom/facebook/CallbackManager;

    new-instance v2, Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity$1;

    invoke-direct {v2, p0, v0}, Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity$1;-><init>(Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity;Lcom/facebook/unity/UnityMessage;)V

    invoke-virtual {p1, v1, v2}, Lcom/facebook/gamingservices/FriendFinderDialog;->registerCallback(Lcom/facebook/CallbackManager;Lcom/facebook/FacebookCallback;)V

    .line 71
    invoke-virtual {p1}, Lcom/facebook/gamingservices/FriendFinderDialog;->show()V

    return-void
.end method

###### Class com.facebook.unity.FBUnityGamingServicesFriendFinderActivity.AnonymousClass1 (com.facebook.unity.FBUnityGamingServicesFriendFinderActivity$1)
.class Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity$1;
.super Ljava/lang/Object;
.source "FBUnityGamingServicesFriendFinderActivity.java"

# interfaces
.implements Lcom/facebook/FacebookCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/facebook/FacebookCallback<",
        "Lcom/facebook/gamingservices/FriendFinderDialog$Result;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity;

.field final synthetic val$response:Lcom/facebook/unity/UnityMessage;


# direct methods
.method constructor <init>(Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity;Lcom/facebook/unity/UnityMessage;)V
    .registers 3

    .line 50
    iput-object p1, p0, Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity$1;->this$0:Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity;

    iput-object p2, p0, Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity$1;->val$response:Lcom/facebook/unity/UnityMessage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .registers 2

    .line 60
    iget-object v0, p0, Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity$1;->val$response:Lcom/facebook/unity/UnityMessage;

    invoke-virtual {v0}, Lcom/facebook/unity/UnityMessage;->putCancelled()Lcom/facebook/unity/UnityMessage;

    .line 61
    iget-object v0, p0, Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity$1;->val$response:Lcom/facebook/unity/UnityMessage;

    invoke-virtual {v0}, Lcom/facebook/unity/UnityMessage;->send()V

    .line 62
    iget-object v0, p0, Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity$1;->this$0:Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity;

    invoke-virtual {v0}, Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity;->finish()V

    return-void
.end method

.method public onError(Lcom/facebook/FacebookException;)V
    .registers 3

    .line 67
    iget-object v0, p0, Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity$1;->val$response:Lcom/facebook/unity/UnityMessage;

    invoke-virtual {p1}, Lcom/facebook/FacebookException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/facebook/unity/UnityMessage;->sendError(Ljava/lang/String;)V

    .line 68
    iget-object p1, p0, Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity$1;->this$0:Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity;

    invoke-virtual {p1}, Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity;->finish()V

    return-void
.end method

.method public onSuccess(Lcom/facebook/gamingservices/FriendFinderDialog$Result;)V
    .registers 4

    .line 53
    iget-object p1, p0, Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity$1;->val$response:Lcom/facebook/unity/UnityMessage;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "success"

    invoke-virtual {p1, v1, v0}, Lcom/facebook/unity/UnityMessage;->put(Ljava/lang/String;Ljava/io/Serializable;)Lcom/facebook/unity/UnityMessage;

    .line 54
    iget-object p1, p0, Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity$1;->val$response:Lcom/facebook/unity/UnityMessage;

    invoke-virtual {p1}, Lcom/facebook/unity/UnityMessage;->send()V

    .line 55
    iget-object p1, p0, Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity$1;->this$0:Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity;

    invoke-virtual {p1}, Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity;->finish()V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .registers 2

    .line 50
    check-cast p1, Lcom/facebook/gamingservices/FriendFinderDialog$Result;

    invoke-virtual {p0, p1}, Lcom/facebook/unity/FBUnityGamingServicesFriendFinderActivity$1;->onSuccess(Lcom/facebook/gamingservices/FriendFinderDialog$Result;)V

    return-void
.end method
