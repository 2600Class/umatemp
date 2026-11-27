###### Class jp.co.cygames.urlscheme.IntentReceiveActivity (jp.co.cygames.urlscheme.IntentReceiveActivity)
.class public Ljp/co/cygames/urlscheme/IntentReceiveActivity;
.super Landroid/app/Activity;
.source "IntentReceiveActivity.java"


# static fields
.field private static mMoveActivityHandler:Landroid/os/Handler; = null

.field private static mThisActivity:Landroid/app/Activity; = null

.field private static packagename:Ljava/lang/String; = ""


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 20
    new-instance v0, Ljp/co/cygames/urlscheme/IntentReceiveActivity$1;

    invoke-direct {v0}, Ljp/co/cygames/urlscheme/IntentReceiveActivity$1;-><init>()V

    sput-object v0, Ljp/co/cygames/urlscheme/IntentReceiveActivity;->mMoveActivityHandler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/app/Activity;
    .registers 1

    .line 15
    sget-object v0, Ljp/co/cygames/urlscheme/IntentReceiveActivity;->mThisActivity:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$002(Landroid/app/Activity;)Landroid/app/Activity;
    .registers 1

    .line 15
    sput-object p0, Ljp/co/cygames/urlscheme/IntentReceiveActivity;->mThisActivity:Landroid/app/Activity;

    return-object p0
.end method


# virtual methods
.method public deletePreferenceString(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    .line 64
    sget-object v0, Ljp/co/cygames/urlscheme/IntentReceiveActivity;->packagename:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 65
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public getPreferenceString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 58
    sget-object v0, Ljp/co/cygames/urlscheme/IntentReceiveActivity;->packagename:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 59
    const-string v0, ""

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onBackPressed()V
    .registers 1

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7

    .line 36
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 38
    new-instance p1, Ljp/co/cygames/urlscheme/CustomUncaughtExceptionHandler;

    .line 39
    invoke-virtual {p0}, Ljp/co/cygames/urlscheme/IntentReceiveActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Ljp/co/cygames/urlscheme/CustomUncaughtExceptionHandler;-><init>(Landroid/content/Context;)V

    .line 40
    invoke-static {p1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 41
    invoke-virtual {p0}, Ljp/co/cygames/urlscheme/IntentReceiveActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 43
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 44
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 45
    invoke-virtual {p0}, Ljp/co/cygames/urlscheme/IntentReceiveActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    .line 46
    const-string v3, "androidUrlSchemeScheme"

    invoke-virtual {v2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 47
    const-string v3, "androidUrlSchemeHost"

    invoke-virtual {v2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 48
    const-string v3, "androidUrlSchemeFull"

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 49
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 51
    sput-object p0, Ljp/co/cygames/urlscheme/IntentReceiveActivity;->mThisActivity:Landroid/app/Activity;

    .line 52
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Ljp/co/cygames/urlscheme/IntentReceiveActivity;->packagename:Ljava/lang/String;

    .line 54
    sget-object p1, Ljp/co/cygames/urlscheme/IntentReceiveActivity;->mMoveActivityHandler:Landroid/os/Handler;

    const-wide/16 v2, 0xa

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

###### Class jp.co.cygames.urlscheme.IntentReceiveActivity.AnonymousClass1 (jp.co.cygames.urlscheme.IntentReceiveActivity$1)
.class Ljp/co/cygames/urlscheme/IntentReceiveActivity$1;
.super Landroid/os/Handler;
.source "IntentReceiveActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/co/cygames/urlscheme/IntentReceiveActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4

    .line 24
    invoke-static {}, Ljp/co/cygames/urlscheme/IntentReceiveActivity;->access$000()Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_27

    .line 26
    new-instance p1, Landroid/content/Intent;

    invoke-static {}, Ljp/co/cygames/urlscheme/IntentReceiveActivity;->access$000()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    const-class v1, Ljp/co/cygames/umamusume_activity/UmamusumeActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 27
    invoke-static {}, Ljp/co/cygames/urlscheme/IntentReceiveActivity;->access$000()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 28
    invoke-static {}, Ljp/co/cygames/urlscheme/IntentReceiveActivity;->access$000()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    const/4 p1, 0x0

    .line 29
    invoke-static {p1}, Ljp/co/cygames/urlscheme/IntentReceiveActivity;->access$002(Landroid/app/Activity;)Landroid/app/Activity;

    :cond_27
    return-void
.end method
