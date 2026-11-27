###### Class com.facebook.unity.FBUnityChooseGamingContextActivity (com.facebook.unity.FBUnityChooseGamingContextActivity)
.class public Lcom/facebook/unity/FBUnityChooseGamingContextActivity;
.super Lcom/facebook/unity/BaseActivity;
.source "FBUnityChooseGamingContextActivity.java"


# static fields
.field private static TAG:Ljava/lang/String; = "com.facebook.unity.FBUnityChooseGamingContextActivity"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Lcom/facebook/unity/BaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 9

    const-string v0, "ChooseGamingContext filters: "

    .line 42
    invoke-super {p0, p1}, Lcom/facebook/unity/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 44
    invoke-virtual {p0}, Lcom/facebook/unity/FBUnityChooseGamingContextActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 45
    const-string v1, "activity_params"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    .line 47
    new-instance v1, Lcom/facebook/unity/UnityMessage;

    const-string v2, "OnChooseGamingContextComplete"

    invoke-direct {v1, v2}, Lcom/facebook/unity/UnityMessage;-><init>(Ljava/lang/String;)V

    .line 48
    const-string v2, "callback_id"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 49
    sget-object v4, Lcom/facebook/unity/FBUnityChooseGamingContextActivity;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "callbackID: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v3, :cond_35

    .line 51
    invoke-virtual {v1, v2, v3}, Lcom/facebook/unity/UnityMessage;->put(Ljava/lang/String;Ljava/io/Serializable;)Lcom/facebook/unity/UnityMessage;

    .line 54
    :cond_35
    new-instance v2, Lcom/facebook/gamingservices/model/ContextChooseContent$Builder;

    invoke-direct {v2}, Lcom/facebook/gamingservices/model/ContextChooseContent$Builder;-><init>()V

    .line 56
    sget-object v3, Lcom/facebook/unity/FBUnityChooseGamingContextActivity;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "ChooseGamingContext("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    :try_start_54
    const-string v3, "filters"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    .line 63
    sget-object v4, Lcom/facebook/unity/FBUnityChooseGamingContextActivity;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ""

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    const-string v0, "minSize"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 66
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_88

    .line 67
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_89

    :cond_88
    move-object v0, v5

    .line 70
    :goto_89
    const-string v4, "maxSize"

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 71
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_9d

    .line 72
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5
    :try_end_9d
    .catch Ljava/lang/Exception; {:try_start_54 .. :try_end_9d} :catch_c3

    .line 79
    :cond_9d
    invoke-virtual {v2}, Lcom/facebook/gamingservices/model/ContextChooseContent$Builder;->build()Lcom/facebook/gamingservices/model/ContextChooseContent;

    move-result-object p1

    if-eqz v3, :cond_a6

    .line 81
    invoke-virtual {v2, v3}, Lcom/facebook/gamingservices/model/ContextChooseContent$Builder;->setFilters(Ljava/util/List;)Lcom/facebook/gamingservices/model/ContextChooseContent$Builder;

    :cond_a6
    if-eqz v0, :cond_ab

    .line 84
    invoke-virtual {v2, v0}, Lcom/facebook/gamingservices/model/ContextChooseContent$Builder;->setMinSize(Ljava/lang/Integer;)Lcom/facebook/gamingservices/model/ContextChooseContent$Builder;

    :cond_ab
    if-eqz v5, :cond_b0

    .line 87
    invoke-virtual {v2, v5}, Lcom/facebook/gamingservices/model/ContextChooseContent$Builder;->setMaxSize(Ljava/lang/Integer;)Lcom/facebook/gamingservices/model/ContextChooseContent$Builder;

    .line 90
    :cond_b0
    new-instance v0, Lcom/facebook/gamingservices/ContextChooseDialog;

    invoke-direct {v0, p0}, Lcom/facebook/gamingservices/ContextChooseDialog;-><init>(Landroid/app/Activity;)V

    .line 91
    iget-object v2, p0, Lcom/facebook/unity/FBUnityChooseGamingContextActivity;->mCallbackManager:Lcom/facebook/CallbackManager;

    new-instance v3, Lcom/facebook/unity/FBUnityChooseGamingContextActivity$1;

    invoke-direct {v3, p0, v1}, Lcom/facebook/unity/FBUnityChooseGamingContextActivity$1;-><init>(Lcom/facebook/unity/FBUnityChooseGamingContextActivity;Lcom/facebook/unity/UnityMessage;)V

    invoke-virtual {v0, v2, v3}, Lcom/facebook/gamingservices/ContextChooseDialog;->registerCallback(Lcom/facebook/CallbackManager;Lcom/facebook/FacebookCallback;)V

    .line 112
    invoke-virtual {v0, p1}, Lcom/facebook/gamingservices/ContextChooseDialog;->show(Ljava/lang/Object;)V

    return-void

    :catch_c3
    move-exception p1

    .line 75
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Invalid params: %s"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/facebook/unity/UnityMessage;->sendError(Ljava/lang/String;)V

    return-void
.end method

###### Class com.facebook.unity.FBUnityChooseGamingContextActivity.AnonymousClass1 (com.facebook.unity.FBUnityChooseGamingContextActivity$1)
.class Lcom/facebook/unity/FBUnityChooseGamingContextActivity$1;
.super Ljava/lang/Object;
.source "FBUnityChooseGamingContextActivity.java"

# interfaces
.implements Lcom/facebook/FacebookCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/facebook/unity/FBUnityChooseGamingContextActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/facebook/FacebookCallback<",
        "Lcom/facebook/gamingservices/ContextChooseDialog$Result;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/facebook/unity/FBUnityChooseGamingContextActivity;

.field final synthetic val$response:Lcom/facebook/unity/UnityMessage;


# direct methods
.method constructor <init>(Lcom/facebook/unity/FBUnityChooseGamingContextActivity;Lcom/facebook/unity/UnityMessage;)V
    .registers 3

    .line 91
    iput-object p1, p0, Lcom/facebook/unity/FBUnityChooseGamingContextActivity$1;->this$0:Lcom/facebook/unity/FBUnityChooseGamingContextActivity;

    iput-object p2, p0, Lcom/facebook/unity/FBUnityChooseGamingContextActivity$1;->val$response:Lcom/facebook/unity/UnityMessage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .registers 2

    .line 101
    iget-object v0, p0, Lcom/facebook/unity/FBUnityChooseGamingContextActivity$1;->val$response:Lcom/facebook/unity/UnityMessage;

    invoke-virtual {v0}, Lcom/facebook/unity/UnityMessage;->putCancelled()Lcom/facebook/unity/UnityMessage;

    .line 102
    iget-object v0, p0, Lcom/facebook/unity/FBUnityChooseGamingContextActivity$1;->val$response:Lcom/facebook/unity/UnityMessage;

    invoke-virtual {v0}, Lcom/facebook/unity/UnityMessage;->send()V

    .line 103
    iget-object v0, p0, Lcom/facebook/unity/FBUnityChooseGamingContextActivity$1;->this$0:Lcom/facebook/unity/FBUnityChooseGamingContextActivity;

    invoke-virtual {v0}, Lcom/facebook/unity/FBUnityChooseGamingContextActivity;->finish()V

    return-void
.end method

.method public onError(Lcom/facebook/FacebookException;)V
    .registers 3

    .line 108
    iget-object v0, p0, Lcom/facebook/unity/FBUnityChooseGamingContextActivity$1;->val$response:Lcom/facebook/unity/UnityMessage;

    invoke-virtual {p1}, Lcom/facebook/FacebookException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/facebook/unity/UnityMessage;->sendError(Ljava/lang/String;)V

    .line 109
    iget-object p1, p0, Lcom/facebook/unity/FBUnityChooseGamingContextActivity$1;->this$0:Lcom/facebook/unity/FBUnityChooseGamingContextActivity;

    invoke-virtual {p1}, Lcom/facebook/unity/FBUnityChooseGamingContextActivity;->finish()V

    return-void
.end method

.method public onSuccess(Lcom/facebook/gamingservices/ContextChooseDialog$Result;)V
    .registers 4

    .line 94
    iget-object v0, p0, Lcom/facebook/unity/FBUnityChooseGamingContextActivity$1;->val$response:Lcom/facebook/unity/UnityMessage;

    const-string v1, "contextId"

    invoke-virtual {p1}, Lcom/facebook/gamingservices/ContextChooseDialog$Result;->getContextID()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/facebook/unity/UnityMessage;->put(Ljava/lang/String;Ljava/io/Serializable;)Lcom/facebook/unity/UnityMessage;

    .line 95
    iget-object p1, p0, Lcom/facebook/unity/FBUnityChooseGamingContextActivity$1;->val$response:Lcom/facebook/unity/UnityMessage;

    invoke-virtual {p1}, Lcom/facebook/unity/UnityMessage;->send()V

    .line 96
    iget-object p1, p0, Lcom/facebook/unity/FBUnityChooseGamingContextActivity$1;->this$0:Lcom/facebook/unity/FBUnityChooseGamingContextActivity;

    invoke-virtual {p1}, Lcom/facebook/unity/FBUnityChooseGamingContextActivity;->finish()V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .registers 2

    .line 91
    check-cast p1, Lcom/facebook/gamingservices/ContextChooseDialog$Result;

    invoke-virtual {p0, p1}, Lcom/facebook/unity/FBUnityChooseGamingContextActivity$1;->onSuccess(Lcom/facebook/gamingservices/ContextChooseDialog$Result;)V

    return-void
.end method
