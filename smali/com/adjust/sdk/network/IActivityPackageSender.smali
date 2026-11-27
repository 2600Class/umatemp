###### Class com.adjust.sdk.network.IActivityPackageSender (com.adjust.sdk.network.IActivityPackageSender)
.class public interface abstract Lcom/adjust/sdk/network/IActivityPackageSender;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/adjust/sdk/network/IActivityPackageSender$ResponseDataCallbackSubscriber;
    }
.end annotation


# virtual methods
.method public abstract sendActivityPackage(Lcom/adjust/sdk/ActivityPackage;Ljava/util/Map;Lcom/adjust/sdk/network/IActivityPackageSender$ResponseDataCallbackSubscriber;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/adjust/sdk/ActivityPackage;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/adjust/sdk/network/IActivityPackageSender$ResponseDataCallbackSubscriber;",
            ")V"
        }
    .end annotation
.end method

.method public abstract sendActivityPackageSync(Lcom/adjust/sdk/ActivityPackage;Ljava/util/Map;)Lcom/adjust/sdk/ResponseData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/adjust/sdk/ActivityPackage;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/adjust/sdk/ResponseData;"
        }
    .end annotation
.end method

###### Class com.adjust.sdk.network.IActivityPackageSender.ResponseDataCallbackSubscriber (com.adjust.sdk.network.IActivityPackageSender$ResponseDataCallbackSubscriber)
.class public interface abstract Lcom/adjust/sdk/network/IActivityPackageSender$ResponseDataCallbackSubscriber;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/adjust/sdk/network/IActivityPackageSender;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ResponseDataCallbackSubscriber"
.end annotation


# virtual methods
.method public abstract onResponseDataCallback(Lcom/adjust/sdk/ResponseData;)V
.end method
