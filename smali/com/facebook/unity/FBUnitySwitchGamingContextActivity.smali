###### Class com.facebook.unity.FBUnitySwitchGamingContextActivity (com.facebook.unity.FBUnitySwitchGamingContextActivity)
.class public Lcom/facebook/unity/FBUnitySwitchGamingContextActivity;
.super Lcom/facebook/unity/BaseActivity;
.source "FBUnitySwitchGamingContextActivity.java"


# static fields
.field private static TAG:Ljava/lang/String; = "com.facebook.unity.FBUnitySwitchGamingContextActivity"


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
    .registers 8

    .line 36
    invoke-super {p0, p1}, Lcom/facebook/unity/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 38
    invoke-virtual {p0}, Lcom/facebook/unity/FBUnitySwitchGamingContextActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 39
    const-string v0, "activity_params"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    .line 41
    new-instance v0, Lcom/facebook/unity/UnityMessage;

    const-string v1, "OnSwitchGamingContextComplete"

    invoke-direct {v0, v1}, Lcom/facebook/unity/UnityMessage;-><init>(Ljava/lang/String;)V

    .line 42
    const-string v1, "callback_id"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 43
    sget-object v3, Lcom/facebook/unity/FBUnitySwitchGamingContextActivity;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "callbackID: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v2, :cond_33

    .line 45
    invoke-virtual {v0, v1, v2}, Lcom/facebook/unity/UnityMessage;->put(Ljava/lang/String;Ljava/io/Serializable;)Lcom/facebook/unity/UnityMessage;

    .line 48
    :cond_33
    const-string v1, "gamingContextID"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 49
    new-instance v1, Lcom/facebook/gamingservices/model/ContextSwitchContent$Builder;

    invoke-direct {v1}, Lcom/facebook/gamingservices/model/ContextSwitchContent$Builder;-><init>()V

    .line 50
    invoke-virtual {v1, p1}, Lcom/facebook/gamingservices/model/ContextSwitchContent$Builder;->setContextID(Ljava/lang/String;)Lcom/facebook/gamingservices/model/ContextSwitchContent$Builder;

    .line 52
    invoke-virtual {v1}, Lcom/facebook/gamingservices/model/ContextSwitchContent$Builder;->build()Lcom/facebook/gamingservices/model/ContextSwitchContent;

    move-result-object p1

    .line 54
    new-instance v1, Lcom/facebook/gamingservices/ContextSwitchDialog;

    invoke-direct {v1, p0}, Lcom/facebook/gamingservices/ContextSwitchDialog;-><init>(Landroid/app/Activity;)V

    .line 55
    iget-object v2, p0, Lcom/facebook/unity/FBUnitySwitchGamingContextActivity;->mCallbackManager:Lcom/facebook/CallbackManager;

    new-instance v3, Lcom/facebook/unity/FBUnitySwitchGamingContextActivity$1;

    invoke-direct {v3, p0, v0}, Lcom/facebook/unity/FBUnitySwitchGamingContextActivity$1;-><init>(Lcom/facebook/unity/FBUnitySwitchGamingContextActivity;Lcom/facebook/unity/UnityMessage;)V

    invoke-virtual {v1, v2, v3}, Lcom/facebook/gamingservices/ContextSwitchDialog;->registerCallback(Lcom/facebook/CallbackManager;Lcom/facebook/FacebookCallback;)V

    .line 76
    invoke-virtual {v1, p1}, Lcom/facebook/gamingservices/ContextSwitchDialog;->show(Ljava/lang/Object;)V

    return-void
.end method

###### Class com.facebook.unity.FBUnitySwitchGamingContextActivity.AnonymousClass1 (com.facebook.unity.FBUnitySwitchGamingContextActivity$1)
.class Lcom/facebook/unity/FBUnitySwitchGamingContextActivity$1;
.super Ljava/lang/Object;
.source "FBUnitySwitchGamingContextActivity.java"

# interfaces
.implements Lcom/facebook/FacebookCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/facebook/unity/FBUnitySwitchGamingContextActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/facebook/FacebookCallback<",
        "Lcom/facebook/gamingservices/ContextSwitchDialog$Result;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/facebook/unity/FBUnitySwitchGamingContextActivity;

.field final synthetic val$response:Lcom/facebook/unity/UnityMessage;


# direct methods
.method constructor <init>(Lcom/facebook/unity/FBUnitySwitchGamingContextActivity;Lcom/facebook/unity/UnityMessage;)V
    .registers 3

    .line 55
    iput-object p1, p0, Lcom/facebook/unity/FBUnitySwitchGamingContextActivity$1;->this$0:Lcom/facebook/unity/FBUnitySwitchGamingContextActivity;

    iput-object p2, p0, Lcom/facebook/unity/FBUnitySwitchGamingContextActivity$1;->val$response:Lcom/facebook/unity/UnityMessage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .registers 2

    .line 65
    iget-object v0, p0, Lcom/facebook/unity/FBUnitySwitchGamingContextActivity$1;->val$response:Lcom/facebook/unity/UnityMessage;

    invoke-virtual {v0}, Lcom/facebook/unity/UnityMessage;->putCancelled()Lcom/facebook/unity/UnityMessage;

    .line 66
    iget-object v0, p0, Lcom/facebook/unity/FBUnitySwitchGamingContextActivity$1;->val$response:Lcom/facebook/unity/UnityMessage;

    invoke-virtual {v0}, Lcom/facebook/unity/UnityMessage;->send()V

    .line 67
    iget-object v0, p0, Lcom/facebook/unity/FBUnitySwitchGamingContextActivity$1;->this$0:Lcom/facebook/unity/FBUnitySwitchGamingContextActivity;

    invoke-virtual {v0}, Lcom/facebook/unity/FBUnitySwitchGamingContextActivity;->finish()V

    return-void
.end method

.method public onError(Lcom/facebook/FacebookException;)V
    .registers 3

    .line 72
    iget-object v0, p0, Lcom/facebook/unity/FBUnitySwitchGamingContextActivity$1;->val$response:Lcom/facebook/unity/UnityMessage;

    invoke-virtual {p1}, Lcom/facebook/FacebookException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/facebook/unity/UnityMessage;->sendError(Ljava/lang/String;)V

    .line 73
    iget-object p1, p0, Lcom/facebook/unity/FBUnitySwitchGamingContextActivity$1;->this$0:Lcom/facebook/unity/FBUnitySwitchGamingContextActivity;

    invoke-virtual {p1}, Lcom/facebook/unity/FBUnitySwitchGamingContextActivity;->finish()V

    return-void
.end method

.method public onSuccess(Lcom/facebook/gamingservices/ContextSwitchDialog$Result;)V
    .registers 4

    .line 58
    iget-object v0, p0, Lcom/facebook/unity/FBUnitySwitchGamingContextActivity$1;->val$response:Lcom/facebook/unity/UnityMessage;

    const-string v1, "contextId"

    invoke-virtual {p1}, Lcom/facebook/gamingservices/ContextSwitchDialog$Result;->getContextID()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/facebook/unity/UnityMessage;->put(Ljava/lang/String;Ljava/io/Serializable;)Lcom/facebook/unity/UnityMessage;

    .line 59
    iget-object p1, p0, Lcom/facebook/unity/FBUnitySwitchGamingContextActivity$1;->val$response:Lcom/facebook/unity/UnityMessage;

    invoke-virtual {p1}, Lcom/facebook/unity/UnityMessage;->send()V

    .line 60
    iget-object p1, p0, Lcom/facebook/unity/FBUnitySwitchGamingContextActivity$1;->this$0:Lcom/facebook/unity/FBUnitySwitchGamingContextActivity;

    invoke-virtual {p1}, Lcom/facebook/unity/FBUnitySwitchGamingContextActivity;->finish()V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .registers 2

    .line 55
    check-cast p1, Lcom/facebook/gamingservices/ContextSwitchDialog$Result;

    invoke-virtual {p0, p1}, Lcom/facebook/unity/FBUnitySwitchGamingContextActivity$1;->onSuccess(Lcom/facebook/gamingservices/ContextSwitchDialog$Result;)V

    return-void
.end method
