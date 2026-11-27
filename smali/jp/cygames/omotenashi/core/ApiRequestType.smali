###### Class jp.cygames.omotenashi.core.ApiRequestType (jp.cygames.omotenashi.core.ApiRequestType)
.class final enum Ljp/cygames/omotenashi/core/ApiRequestType;
.super Ljava/lang/Enum;
.source "ApiRequestType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ljp/cygames/omotenashi/core/ApiRequestType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ljp/cygames/omotenashi/core/ApiRequestType;

.field public static final enum LAUNCH_FROM_NOTIFICATION:Ljp/cygames/omotenashi/core/ApiRequestType;

.field public static final enum REGISTER_TOKEN:Ljp/cygames/omotenashi/core/ApiRequestType;

.field public static final enum SEND_ENABLE_PUSH:Ljp/cygames/omotenashi/core/ApiRequestType;

.field public static final enum SESSION:Ljp/cygames/omotenashi/core/ApiRequestType;

.field public static final enum UNREGISTER:Ljp/cygames/omotenashi/core/ApiRequestType;


# instance fields
.field private final allowInitialDelay:Z

.field private final shouldRetry:Z


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 7
    new-instance v0, Ljp/cygames/omotenashi/core/ApiRequestType;

    const-string v1, "SESSION"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3, v3}, Ljp/cygames/omotenashi/core/ApiRequestType;-><init>(Ljava/lang/String;IZZ)V

    sput-object v0, Ljp/cygames/omotenashi/core/ApiRequestType;->SESSION:Ljp/cygames/omotenashi/core/ApiRequestType;

    .line 8
    new-instance v1, Ljp/cygames/omotenashi/core/ApiRequestType;

    const-string v4, "REGISTER_TOKEN"

    invoke-direct {v1, v4, v3, v2, v3}, Ljp/cygames/omotenashi/core/ApiRequestType;-><init>(Ljava/lang/String;IZZ)V

    sput-object v1, Ljp/cygames/omotenashi/core/ApiRequestType;->REGISTER_TOKEN:Ljp/cygames/omotenashi/core/ApiRequestType;

    .line 9
    new-instance v4, Ljp/cygames/omotenashi/core/ApiRequestType;

    const-string v5, "LAUNCH_FROM_NOTIFICATION"

    const/4 v6, 0x2

    invoke-direct {v4, v5, v6, v3, v3}, Ljp/cygames/omotenashi/core/ApiRequestType;-><init>(Ljava/lang/String;IZZ)V

    sput-object v4, Ljp/cygames/omotenashi/core/ApiRequestType;->LAUNCH_FROM_NOTIFICATION:Ljp/cygames/omotenashi/core/ApiRequestType;

    .line 10
    new-instance v3, Ljp/cygames/omotenashi/core/ApiRequestType;

    const-string v5, "SEND_ENABLE_PUSH"

    const/4 v6, 0x3

    invoke-direct {v3, v5, v6, v2, v2}, Ljp/cygames/omotenashi/core/ApiRequestType;-><init>(Ljava/lang/String;IZZ)V

    sput-object v3, Ljp/cygames/omotenashi/core/ApiRequestType;->SEND_ENABLE_PUSH:Ljp/cygames/omotenashi/core/ApiRequestType;

    .line 11
    new-instance v5, Ljp/cygames/omotenashi/core/ApiRequestType;

    const-string v6, "UNREGISTER"

    const/4 v7, 0x4

    invoke-direct {v5, v6, v7, v2, v2}, Ljp/cygames/omotenashi/core/ApiRequestType;-><init>(Ljava/lang/String;IZZ)V

    sput-object v5, Ljp/cygames/omotenashi/core/ApiRequestType;->UNREGISTER:Ljp/cygames/omotenashi/core/ApiRequestType;

    .line 6
    filled-new-array {v0, v1, v4, v3, v5}, [Ljp/cygames/omotenashi/core/ApiRequestType;

    move-result-object v0

    sput-object v0, Ljp/cygames/omotenashi/core/ApiRequestType;->$VALUES:[Ljp/cygames/omotenashi/core/ApiRequestType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IZZ)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ)V"
        }
    .end annotation

    .line 16
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 17
    iput-boolean p3, p0, Ljp/cygames/omotenashi/core/ApiRequestType;->shouldRetry:Z

    .line 18
    iput-boolean p4, p0, Ljp/cygames/omotenashi/core/ApiRequestType;->allowInitialDelay:Z

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/cygames/omotenashi/core/ApiRequestType;
    .registers 2

    .line 6
    const-class v0, Ljp/cygames/omotenashi/core/ApiRequestType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljp/cygames/omotenashi/core/ApiRequestType;

    return-object p0
.end method

.method public static values()[Ljp/cygames/omotenashi/core/ApiRequestType;
    .registers 1

    .line 6
    sget-object v0, Ljp/cygames/omotenashi/core/ApiRequestType;->$VALUES:[Ljp/cygames/omotenashi/core/ApiRequestType;

    invoke-virtual {v0}, [Ljp/cygames/omotenashi/core/ApiRequestType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljp/cygames/omotenashi/core/ApiRequestType;

    return-object v0
.end method


# virtual methods
.method public allowInitialDelay()Z
    .registers 2

    .line 36
    iget-boolean v0, p0, Ljp/cygames/omotenashi/core/ApiRequestType;->allowInitialDelay:Z

    return v0
.end method

.method public shouldRetry()Z
    .registers 2

    .line 27
    iget-boolean v0, p0, Ljp/cygames/omotenashi/core/ApiRequestType;->shouldRetry:Z

    return v0
.end method
