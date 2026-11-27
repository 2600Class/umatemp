###### Class jp.cygames.omotenashi.push.LocaleChangeReceiver (jp.cygames.omotenashi.push.LocaleChangeReceiver)
.class public Ljp/cygames/omotenashi/push/LocaleChangeReceiver;
.super Landroid/content/BroadcastReceiver;
.source "LocaleChangeReceiver.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    if-eqz p1, :cond_e

    if-eqz p2, :cond_e

    .line 16
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_b

    goto :goto_e

    .line 20
    :cond_b
    invoke-static {p1}, Ljp/cygames/omotenashi/push/PushInternal;->updateNotificationChannel(Landroid/content/Context;)V

    :cond_e
    :goto_e
    return-void
.end method
