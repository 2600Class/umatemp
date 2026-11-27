###### Class jp.cygames.omotenashi.core.ApiContext (jp.cygames.omotenashi.core.ApiContext)
.class Ljp/cygames/omotenashi/core/ApiContext;
.super Ljava/lang/Object;
.source "ApiContext.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/cygames/omotenashi/core/ApiContext$Editor;
    }
.end annotation


# instance fields
.field private appViewerId:Ljava/lang/String;

.field private country:Ljava/lang/String;

.field private token:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Ljp/cygames/omotenashi/core/ApiContext;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 10
    iput-object p1, p0, Ljp/cygames/omotenashi/core/ApiContext;->appViewerId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$102(Ljp/cygames/omotenashi/core/ApiContext;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 10
    iput-object p1, p0, Ljp/cygames/omotenashi/core/ApiContext;->token:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$202(Ljp/cygames/omotenashi/core/ApiContext;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 10
    iput-object p1, p0, Ljp/cygames/omotenashi/core/ApiContext;->country:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public getAppViewerId()Ljava/lang/String;
    .registers 2

    .line 23
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiContext;->appViewerId:Ljava/lang/String;

    return-object v0
.end method

.method public getCountry()Ljava/lang/String;
    .registers 2

    .line 33
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiContext;->country:Ljava/lang/String;

    return-object v0
.end method

.method public getToken()Ljava/lang/String;
    .registers 2

    .line 28
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiContext;->token:Ljava/lang/String;

    return-object v0
.end method

###### Class jp.cygames.omotenashi.core.ApiContext.Editor (jp.cygames.omotenashi.core.ApiContext$Editor)
.class Ljp/cygames/omotenashi/core/ApiContext$Editor;
.super Ljava/lang/Object;
.source "ApiContext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/core/ApiContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Editor"
.end annotation


# instance fields
.field private final context:Ljp/cygames/omotenashi/core/ApiContext;


# direct methods
.method constructor <init>(Ljp/cygames/omotenashi/core/ApiContext;)V
    .registers 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Ljp/cygames/omotenashi/core/ApiContext$Editor;->context:Ljp/cygames/omotenashi/core/ApiContext;

    return-void
.end method


# virtual methods
.method build()Ljp/cygames/omotenashi/core/ApiContext;
    .registers 2

    .line 73
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiContext$Editor;->context:Ljp/cygames/omotenashi/core/ApiContext;

    return-object v0
.end method

.method clear()Ljp/cygames/omotenashi/core/ApiContext$Editor;
    .registers 3

    .line 65
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiContext$Editor;->context:Ljp/cygames/omotenashi/core/ApiContext;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljp/cygames/omotenashi/core/ApiContext;->access$002(Ljp/cygames/omotenashi/core/ApiContext;Ljava/lang/String;)Ljava/lang/String;

    .line 66
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiContext$Editor;->context:Ljp/cygames/omotenashi/core/ApiContext;

    invoke-static {v0, v1}, Ljp/cygames/omotenashi/core/ApiContext;->access$102(Ljp/cygames/omotenashi/core/ApiContext;Ljava/lang/String;)Ljava/lang/String;

    .line 67
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiContext$Editor;->context:Ljp/cygames/omotenashi/core/ApiContext;

    invoke-static {v0, v1}, Ljp/cygames/omotenashi/core/ApiContext;->access$202(Ljp/cygames/omotenashi/core/ApiContext;Ljava/lang/String;)Ljava/lang/String;

    return-object p0
.end method

.method setAppViewerId(Ljava/lang/String;)Ljp/cygames/omotenashi/core/ApiContext$Editor;
    .registers 3

    .line 47
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiContext$Editor;->context:Ljp/cygames/omotenashi/core/ApiContext;

    invoke-static {v0, p1}, Ljp/cygames/omotenashi/core/ApiContext;->access$002(Ljp/cygames/omotenashi/core/ApiContext;Ljava/lang/String;)Ljava/lang/String;

    return-object p0
.end method

.method setCountry(Ljava/lang/String;)Ljp/cygames/omotenashi/core/ApiContext$Editor;
    .registers 3

    .line 59
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiContext$Editor;->context:Ljp/cygames/omotenashi/core/ApiContext;

    invoke-static {v0, p1}, Ljp/cygames/omotenashi/core/ApiContext;->access$202(Ljp/cygames/omotenashi/core/ApiContext;Ljava/lang/String;)Ljava/lang/String;

    return-object p0
.end method

.method setToken(Ljava/lang/String;)Ljp/cygames/omotenashi/core/ApiContext$Editor;
    .registers 3

    .line 53
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiContext$Editor;->context:Ljp/cygames/omotenashi/core/ApiContext;

    invoke-static {v0, p1}, Ljp/cygames/omotenashi/core/ApiContext;->access$102(Ljp/cygames/omotenashi/core/ApiContext;Ljava/lang/String;)Ljava/lang/String;

    return-object p0
.end method
