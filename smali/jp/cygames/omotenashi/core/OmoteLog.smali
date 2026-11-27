###### Class jp.cygames.omotenashi.core.OmoteLog (jp.cygames.omotenashi.core.OmoteLog)
.class public Ljp/cygames/omotenashi/core/OmoteLog;
.super Ljava/lang/Object;
.source "OmoteLog.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "Omotenashi"

.field private static sDebugLogEnabled:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static d(Ljava/lang/String;)V
    .registers 2

    .line 71
    sget-boolean v0, Ljp/cygames/omotenashi/core/OmoteLog;->sDebugLogEnabled:Z

    if-eqz v0, :cond_9

    .line 72
    const-string v0, "Omotenashi"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method public static varargs d(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    .line 60
    sget-boolean v0, Ljp/cygames/omotenashi/core/OmoteLog;->sDebugLogEnabled:Z

    if-eqz v0, :cond_d

    .line 61
    const-string v0, "Omotenashi"

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    return-void
.end method

.method public static e(Ljava/lang/String;)V
    .registers 2

    .line 140
    sget-boolean v0, Ljp/cygames/omotenashi/core/OmoteLog;->sDebugLogEnabled:Z

    if-eqz v0, :cond_9

    .line 141
    const-string v0, "Omotenashi"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method public static varargs e(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    .line 129
    sget-boolean v0, Ljp/cygames/omotenashi/core/OmoteLog;->sDebugLogEnabled:Z

    if-eqz v0, :cond_d

    .line 130
    const-string v0, "Omotenashi"

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    return-void
.end method

.method public static i(Ljava/lang/String;)V
    .registers 2

    .line 94
    sget-boolean v0, Ljp/cygames/omotenashi/core/OmoteLog;->sDebugLogEnabled:Z

    if-eqz v0, :cond_9

    .line 95
    const-string v0, "Omotenashi"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method public static varargs i(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    .line 83
    sget-boolean v0, Ljp/cygames/omotenashi/core/OmoteLog;->sDebugLogEnabled:Z

    if-eqz v0, :cond_d

    .line 84
    const-string v0, "Omotenashi"

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    return-void
.end method

.method public static printStackTrace(Ljava/lang/Throwable;)V
    .registers 2

    .line 151
    sget-boolean v0, Ljp/cygames/omotenashi/core/OmoteLog;->sDebugLogEnabled:Z

    if-eqz v0, :cond_b

    .line 152
    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    :cond_b
    return-void
.end method

.method static setDebugLogEnabled(Z)V
    .registers 1

    .line 27
    sput-boolean p0, Ljp/cygames/omotenashi/core/OmoteLog;->sDebugLogEnabled:Z

    return-void
.end method

.method public static v(Ljava/lang/String;)V
    .registers 2

    .line 48
    sget-boolean v0, Ljp/cygames/omotenashi/core/OmoteLog;->sDebugLogEnabled:Z

    if-eqz v0, :cond_9

    .line 49
    const-string v0, "Omotenashi"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method public static varargs v(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    .line 37
    sget-boolean v0, Ljp/cygames/omotenashi/core/OmoteLog;->sDebugLogEnabled:Z

    if-eqz v0, :cond_d

    .line 38
    const-string v0, "Omotenashi"

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    return-void
.end method

.method public static w(Ljava/lang/String;)V
    .registers 2

    .line 117
    sget-boolean v0, Ljp/cygames/omotenashi/core/OmoteLog;->sDebugLogEnabled:Z

    if-eqz v0, :cond_9

    .line 118
    const-string v0, "Omotenashi"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method public static varargs w(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    .line 106
    sget-boolean v0, Ljp/cygames/omotenashi/core/OmoteLog;->sDebugLogEnabled:Z

    if-eqz v0, :cond_d

    .line 107
    const-string v0, "Omotenashi"

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    return-void
.end method
