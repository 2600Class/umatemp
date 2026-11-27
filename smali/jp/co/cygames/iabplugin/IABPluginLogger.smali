###### Class jp.co.cygames.iabplugin.IABPluginLogger (jp.co.cygames.iabplugin.IABPluginLogger)
.class public final Ljp/co/cygames/iabplugin/IABPluginLogger;
.super Ljava/lang/Object;
.source "IABPluginLogger.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/co/cygames/iabplugin/IABPluginLogger$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0007\u0018\u0000 \r2\u00020\u0001:\u0001\rB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0016\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0007J\u0016\u0010\t\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\u0007J\u0016\u0010\n\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\n\u001a\u00020\u0007J\u0016\u0010\u000b\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u000b\u001a\u00020\u0007J\u0016\u0010\u000c\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u000c\u001a\u00020\u0007\u00a8\u0006\u000e"
    }
    d2 = {
        "Ljp/co/cygames/iabplugin/IABPluginLogger;",
        "",
        "<init>",
        "()V",
        "infomation",
        "",
        "tag",
        "",
        "info",
        "warn",
        "verbose",
        "debug",
        "error",
        "Companion",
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


# static fields
.field public static final Companion:Ljp/co/cygames/iabplugin/IABPluginLogger$Companion;

.field private static isDebug:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljp/co/cygames/iabplugin/IABPluginLogger$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Ljp/co/cygames/iabplugin/IABPluginLogger;->Companion:Ljp/co/cygames/iabplugin/IABPluginLogger$Companion;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$isDebug$cp()Z
    .registers 1

    .line 8
    sget-boolean v0, Ljp/co/cygames/iabplugin/IABPluginLogger;->isDebug:Z

    return v0
.end method

.method public static final synthetic access$setDebug$cp(Z)V
    .registers 1

    .line 8
    sput-boolean p0, Ljp/co/cygames/iabplugin/IABPluginLogger;->isDebug:Z

    return-void
.end method


# virtual methods
.method public final debug(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    const-string v0, "tag"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "debug"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    sget-boolean v0, Ljp/co/cygames/iabplugin/IABPluginLogger;->isDebug:Z

    if-nez v0, :cond_f

    return-void

    .line 35
    :cond_f
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final error(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    const-string v0, "tag"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "error"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    sget-boolean v0, Ljp/co/cygames/iabplugin/IABPluginLogger;->isDebug:Z

    if-nez v0, :cond_f

    return-void

    .line 42
    :cond_f
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final infomation(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    const-string v0, "tag"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "info"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    sget-boolean v0, Ljp/co/cygames/iabplugin/IABPluginLogger;->isDebug:Z

    if-nez v0, :cond_f

    return-void

    .line 14
    :cond_f
    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final verbose(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    const-string v0, "tag"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "verbose"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    sget-boolean v0, Ljp/co/cygames/iabplugin/IABPluginLogger;->isDebug:Z

    if-nez v0, :cond_f

    return-void

    .line 28
    :cond_f
    invoke-static {p1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final warn(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    const-string v0, "tag"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "warn"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    sget-boolean v0, Ljp/co/cygames/iabplugin/IABPluginLogger;->isDebug:Z

    if-nez v0, :cond_f

    return-void

    .line 21
    :cond_f
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

###### Class jp.co.cygames.iabplugin.IABPluginLogger.Companion (jp.co.cygames.iabplugin.IABPluginLogger$Companion)
.class public final Ljp/co/cygames/iabplugin/IABPluginLogger$Companion;
.super Ljava/lang/Object;
.source "IABPluginLogger.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/co/cygames/iabplugin/IABPluginLogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0004\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\t"
    }
    d2 = {
        "Ljp/co/cygames/iabplugin/IABPluginLogger$Companion;",
        "",
        "<init>",
        "()V",
        "isDebug",
        "",
        "()Z",
        "setDebug",
        "(Z)V",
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


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Ljp/co/cygames/iabplugin/IABPluginLogger$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final isDebug()Z
    .registers 2

    .line 46
    invoke-static {}, Ljp/co/cygames/iabplugin/IABPluginLogger;->access$isDebug$cp()Z

    move-result v0

    return v0
.end method

.method public final setDebug(Z)V
    .registers 2

    .line 46
    invoke-static {p1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->access$setDebug$cp(Z)V

    return-void
.end method
