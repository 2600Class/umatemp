###### Class com.adjust.sdk.AdjustDeeplink (com.adjust.sdk.AdjustDeeplink)
.class public Lcom/adjust/sdk/AdjustDeeplink;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field referrer:Landroid/net/Uri;

.field url:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Landroid/net/Uri;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/adjust/sdk/AdjustDeeplink;->url:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public getReferrer()Landroid/net/Uri;
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/adjust/sdk/AdjustDeeplink;->referrer:Landroid/net/Uri;

    return-object v0
.end method

.method public getUrl()Landroid/net/Uri;
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/adjust/sdk/AdjustDeeplink;->url:Landroid/net/Uri;

    return-object v0
.end method

.method public isValid()Z
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/adjust/sdk/AdjustDeeplink;->url:Landroid/net/Uri;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_11

    :cond_f
    const/4 v0, 0x1

    return v0

    :cond_11
    :goto_11
    const/4 v0, 0x0

    return v0
.end method

.method public setReferrer(Landroid/net/Uri;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lcom/adjust/sdk/AdjustDeeplink;->referrer:Landroid/net/Uri;

    return-void
.end method
