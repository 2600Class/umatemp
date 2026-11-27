###### Class jp.co.cygames.iabplugin.QueryInventoryCallback (jp.co.cygames.iabplugin.QueryInventoryCallback)
.class public interface abstract Ljp/co/cygames/iabplugin/QueryInventoryCallback;
.super Ljava/lang/Object;
.source "QueryInventoryCallback.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008f\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&J\u0018\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u0005H&\u00a8\u0006\n"
    }
    d2 = {
        "Ljp/co/cygames/iabplugin/QueryInventoryCallback;",
        "",
        "onSuccess",
        "",
        "json",
        "",
        "onError",
        "errorCode",
        "",
        "errorMessage",
        "iabplugin_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# virtual methods
.method public abstract onError(ILjava/lang/String;)V
.end method

.method public abstract onSuccess(Ljava/lang/String;)V
.end method
