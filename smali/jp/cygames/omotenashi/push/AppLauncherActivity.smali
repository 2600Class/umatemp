###### Class jp.cygames.omotenashi.push.AppLauncherActivity (jp.cygames.omotenashi.push.AppLauncherActivity)
.class public Ljp/cygames/omotenashi/push/AppLauncherActivity;
.super Landroid/app/Activity;
.source "AppLauncherActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 79
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 81
    invoke-static {}, Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;->getInstance()Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;

    move-result-object p1

    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/AppLauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;->setIntent(Landroid/content/Intent;)V

    .line 82
    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/AppLauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "AppLauncherActivity onCreate (Intent = %s)"

    invoke-static {v0, p1}, Ljp/cygames/omotenashi/core/OmoteLog;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method protected onResume()V
    .registers 5

    .line 87
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 93
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 94
    const-string v1, "android.intent.action.MAIN"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 96
    new-instance v1, Ljp/cygames/omotenashi/push/ConfigModel;

    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/AppLauncherActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Ljp/cygames/omotenashi/push/ConfigModel;-><init>(Landroid/content/Context;)V

    .line 97
    invoke-virtual {v1}, Ljp/cygames/omotenashi/push/ConfigModel;->getLaunchActivityName()Ljava/lang/String;

    move-result-object v1

    .line 98
    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/AppLauncherActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    .line 99
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 102
    invoke-static {}, Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;->getInstance()Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;

    move-result-object v1

    invoke-virtual {v1}, Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;->getIntent()Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_65

    .line 104
    const-string v2, "action"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 105
    invoke-static {v2}, Ljp/cygames/omotenashi/push/NotificationType;->getNotificationTypeFromAction(Ljava/lang/String;)Ljp/cygames/omotenashi/push/NotificationType$Type;

    move-result-object v2

    .line 106
    sget-object v3, Ljp/cygames/omotenashi/push/NotificationType$Type;->Remote:Ljp/cygames/omotenashi/push/NotificationType$Type;

    if-ne v2, v3, :cond_52

    .line 107
    const-string v2, "extra"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_65

    .line 108
    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 109
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_65

    .line 111
    :cond_52
    sget-object v3, Ljp/cygames/omotenashi/push/NotificationType$Type;->Local:Ljp/cygames/omotenashi/push/NotificationType$Type;

    if-ne v2, v3, :cond_65

    .line 112
    const-string v2, "envelop"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_65

    .line 113
    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 114
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 119
    :cond_65
    :goto_65
    invoke-virtual {p0, v0}, Ljp/cygames/omotenashi/push/AppLauncherActivity;->startActivity(Landroid/content/Intent;)V

    .line 120
    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/AppLauncherActivity;->finish()V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.AppLauncherActivity.IntentHolder (jp.cygames.omotenashi.push.AppLauncherActivity$IntentHolder)
.class Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;
.super Ljava/lang/Object;
.source "AppLauncherActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/push/AppLauncherActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "IntentHolder"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder$Holder;
    }
.end annotation


# instance fields
.field private mIntent:Landroid/content/Intent;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;
    .registers 1

    .line 43
    invoke-static {}, Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder$Holder;->access$000()Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getIntent()Landroid/content/Intent;
    .registers 2

    .line 73
    iget-object v0, p0, Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;->mIntent:Landroid/content/Intent;

    return-object v0
.end method

.method public popIntent()Landroid/content/Intent;
    .registers 3

    .line 53
    iget-object v0, p0, Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;->mIntent:Landroid/content/Intent;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 56
    :cond_6
    invoke-virtual {v0}, Landroid/content/Intent;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    .line 57
    iput-object v1, p0, Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;->mIntent:Landroid/content/Intent;

    return-object v0
.end method

.method public setIntent(Landroid/content/Intent;)V
    .registers 2

    .line 68
    iput-object p1, p0, Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;->mIntent:Landroid/content/Intent;

    return-void
.end method

###### Class jp.cygames.omotenashi.push.AppLauncherActivity.IntentHolder.Holder (jp.cygames.omotenashi.push.AppLauncherActivity$IntentHolder$Holder)
.class Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder$Holder;
.super Ljava/lang/Object;
.source "AppLauncherActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation


# static fields
.field private static final sInstance:Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 30
    new-instance v0, Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;

    invoke-direct {v0}, Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;-><init>()V

    sput-object v0, Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder$Holder;->sInstance:Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;
    .registers 1

    .line 29
    sget-object v0, Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder$Holder;->sInstance:Ljp/cygames/omotenashi/push/AppLauncherActivity$IntentHolder;

    return-object v0
.end method
