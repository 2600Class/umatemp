###### Class jp.cygames.omotenashi.push.InitializedStatus (jp.cygames.omotenashi.push.InitializedStatus)
.class public final enum Ljp/cygames/omotenashi/push/InitializedStatus;
.super Ljava/lang/Enum;
.source "InitializedStatus.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ljp/cygames/omotenashi/push/InitializedStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ljp/cygames/omotenashi/push/InitializedStatus;

.field public static final enum AUTO_INIT:Ljp/cygames/omotenashi/push/InitializedStatus;

.field public static final enum NOT_INITIALIZED:Ljp/cygames/omotenashi/push/InitializedStatus;

.field public static final enum USER_INIT:Ljp/cygames/omotenashi/push/InitializedStatus;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 4
    new-instance v0, Ljp/cygames/omotenashi/push/InitializedStatus;

    const-string v1, "NOT_INITIALIZED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljp/cygames/omotenashi/push/InitializedStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljp/cygames/omotenashi/push/InitializedStatus;->NOT_INITIALIZED:Ljp/cygames/omotenashi/push/InitializedStatus;

    .line 5
    new-instance v1, Ljp/cygames/omotenashi/push/InitializedStatus;

    const-string v2, "AUTO_INIT"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljp/cygames/omotenashi/push/InitializedStatus;-><init>(Ljava/lang/String;I)V

    sput-object v1, Ljp/cygames/omotenashi/push/InitializedStatus;->AUTO_INIT:Ljp/cygames/omotenashi/push/InitializedStatus;

    .line 6
    new-instance v2, Ljp/cygames/omotenashi/push/InitializedStatus;

    const-string v3, "USER_INIT"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljp/cygames/omotenashi/push/InitializedStatus;-><init>(Ljava/lang/String;I)V

    sput-object v2, Ljp/cygames/omotenashi/push/InitializedStatus;->USER_INIT:Ljp/cygames/omotenashi/push/InitializedStatus;

    .line 3
    filled-new-array {v0, v1, v2}, [Ljp/cygames/omotenashi/push/InitializedStatus;

    move-result-object v0

    sput-object v0, Ljp/cygames/omotenashi/push/InitializedStatus;->$VALUES:[Ljp/cygames/omotenashi/push/InitializedStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/cygames/omotenashi/push/InitializedStatus;
    .registers 2

    .line 3
    const-class v0, Ljp/cygames/omotenashi/push/InitializedStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljp/cygames/omotenashi/push/InitializedStatus;

    return-object p0
.end method

.method public static values()[Ljp/cygames/omotenashi/push/InitializedStatus;
    .registers 1

    .line 3
    sget-object v0, Ljp/cygames/omotenashi/push/InitializedStatus;->$VALUES:[Ljp/cygames/omotenashi/push/InitializedStatus;

    invoke-virtual {v0}, [Ljp/cygames/omotenashi/push/InitializedStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljp/cygames/omotenashi/push/InitializedStatus;

    return-object v0
.end method
