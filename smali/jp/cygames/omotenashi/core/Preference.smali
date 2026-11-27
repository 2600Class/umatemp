###### Class jp.cygames.omotenashi.core.Preference (jp.cygames.omotenashi.core.Preference)
.class public Ljp/cygames/omotenashi/core/Preference;
.super Ljava/lang/Object;
.source "Preference.java"


# static fields
.field private static final APP_PERSISTENT_NAME:Ljava/lang/String; = "omo"

.field private static final KEY_APP_VIEWER_ID:Ljava/lang/String; = "OMOTENASHI_APP_VIEWER_ID"

.field private static final KEY_REQUEST_ENABLED:Ljava/lang/String; = "OMOTENASHI_API_REQUEST_ENABLED"

.field private static final KEY_UUID:Ljava/lang/String; = "OMOTENASHI_UUID"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mIsSandbox:Z


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Ljp/cygames/omotenashi/core/Preference;->mContext:Landroid/content/Context;

    return-void
.end method

.method private getAppSharedPreferences()Landroid/content/SharedPreferences;
    .registers 4

    .line 97
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Preference;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private getPersistentSharedPreferences()Landroid/content/SharedPreferences;
    .registers 4

    .line 107
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Preference;->mContext:Landroid/content/Context;

    const-string v1, "omo"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getOmotenashiId()Ljava/lang/String;
    .registers 4

    .line 61
    invoke-direct {p0}, Ljp/cygames/omotenashi/core/Preference;->getPersistentSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "OMOTENASHI_UUID"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_24

    .line 63
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    .line 64
    invoke-direct {p0}, Ljp/cygames/omotenashi/core/Preference;->getPersistentSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_24
    return-object v0
.end method

.method public isRequestEnabled()Z
    .registers 4

    .line 76
    invoke-direct {p0}, Ljp/cygames/omotenashi/core/Preference;->getAppSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "OMOTENASHI_API_REQUEST_ENABLED"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isSandbox()Z
    .registers 2

    .line 43
    iget-boolean v0, p0, Ljp/cygames/omotenashi/core/Preference;->mIsSandbox:Z

    return v0
.end method

.method public setRequestEnabled(Z)V
    .registers 4

    .line 85
    invoke-direct {p0}, Ljp/cygames/omotenashi/core/Preference;->getAppSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "OMOTENASHI_API_REQUEST_ENABLED"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz p1, :cond_16

    .line 86
    const-string p1, "ON"

    goto :goto_18

    :cond_16
    const-string p1, "OFF"

    :goto_18
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Omotenashi \u901a\u4fe1\u306e\u8a2d\u5b9a\u3092 %s \u306b\u5207\u308a\u66ff\u3048\u307e\u3057\u305f\u3002"

    invoke-static {v0, p1}, Ljp/cygames/omotenashi/core/OmoteLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public setSandbox(Z)V
    .registers 2

    .line 34
    iput-boolean p1, p0, Ljp/cygames/omotenashi/core/Preference;->mIsSandbox:Z

    return-void
.end method
