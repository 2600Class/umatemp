###### Class jp.cygames.omotenashi.push.PushCallback (jp.cygames.omotenashi.push.PushCallback)
.class public interface abstract Ljp/cygames/omotenashi/push/PushCallback;
.super Ljava/lang/Object;
.source "PushCallback.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/cygames/omotenashi/push/PushCallback$Result;
    }
.end annotation


# virtual methods
.method public abstract onLaunchFromLocalNotification(Ljp/cygames/omotenashi/push/PushLocalDataModel;)V
.end method

.method public abstract onLaunchFromRemotePushNotification(Ljp/cygames/omotenashi/push/PushRemoteDataModel;Lorg/json/JSONObject;)V
.end method

.method public abstract onLocalNotificationReceivedInBackground(Ljp/cygames/omotenashi/push/PushLocalDataModel;)V
.end method

.method public abstract onLocalNotificationReceivedInForeground(Ljp/cygames/omotenashi/push/PushLocalDataModel;)V
.end method

.method public abstract onNotificationCountryChanged(Ljp/cygames/omotenashi/push/PushCallback$Result;)V
.end method

.method public abstract onNotificationEnableChanged(Ljp/cygames/omotenashi/push/PushCallback$Result;)V
.end method

.method public abstract onRegistrationTokenReceived(Ljava/lang/String;)V
.end method

.method public abstract onRemoteNotificationReceivedInBackground(Ljp/cygames/omotenashi/push/PushRemoteDataModel;)V
.end method

.method public abstract onRemoteNotificationReceivedInForeground(Ljp/cygames/omotenashi/push/PushRemoteDataModel;)V
.end method

###### Class jp.cygames.omotenashi.push.PushCallback.Result (jp.cygames.omotenashi.push.PushCallback$Result)
.class public final enum Ljp/cygames/omotenashi/push/PushCallback$Result;
.super Ljava/lang/Enum;
.source "PushCallback.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/push/PushCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Result"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ljp/cygames/omotenashi/push/PushCallback$Result;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ljp/cygames/omotenashi/push/PushCallback$Result;

.field public static final enum RESULT_FAILURE:Ljp/cygames/omotenashi/push/PushCallback$Result;

.field public static final enum RESULT_SUCCESS:Ljp/cygames/omotenashi/push/PushCallback$Result;


# instance fields
.field private final mResult:I


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 14
    new-instance v0, Ljp/cygames/omotenashi/push/PushCallback$Result;

    const-string v1, "RESULT_SUCCESS"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Ljp/cygames/omotenashi/push/PushCallback$Result;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ljp/cygames/omotenashi/push/PushCallback$Result;->RESULT_SUCCESS:Ljp/cygames/omotenashi/push/PushCallback$Result;

    .line 15
    new-instance v1, Ljp/cygames/omotenashi/push/PushCallback$Result;

    const-string v4, "RESULT_FAILURE"

    invoke-direct {v1, v4, v3, v2}, Ljp/cygames/omotenashi/push/PushCallback$Result;-><init>(Ljava/lang/String;II)V

    sput-object v1, Ljp/cygames/omotenashi/push/PushCallback$Result;->RESULT_FAILURE:Ljp/cygames/omotenashi/push/PushCallback$Result;

    .line 13
    filled-new-array {v0, v1}, [Ljp/cygames/omotenashi/push/PushCallback$Result;

    move-result-object v0

    sput-object v0, Ljp/cygames/omotenashi/push/PushCallback$Result;->$VALUES:[Ljp/cygames/omotenashi/push/PushCallback$Result;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 26
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 27
    iput p3, p0, Ljp/cygames/omotenashi/push/PushCallback$Result;->mResult:I

    return-void
.end method

.method public static getResult(Z)Ljp/cygames/omotenashi/push/PushCallback$Result;
    .registers 1

    if-eqz p0, :cond_5

    .line 41
    sget-object p0, Ljp/cygames/omotenashi/push/PushCallback$Result;->RESULT_SUCCESS:Ljp/cygames/omotenashi/push/PushCallback$Result;

    goto :goto_7

    :cond_5
    sget-object p0, Ljp/cygames/omotenashi/push/PushCallback$Result;->RESULT_FAILURE:Ljp/cygames/omotenashi/push/PushCallback$Result;

    :goto_7
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/cygames/omotenashi/push/PushCallback$Result;
    .registers 2

    .line 13
    const-class v0, Ljp/cygames/omotenashi/push/PushCallback$Result;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljp/cygames/omotenashi/push/PushCallback$Result;

    return-object p0
.end method

.method public static values()[Ljp/cygames/omotenashi/push/PushCallback$Result;
    .registers 1

    .line 13
    sget-object v0, Ljp/cygames/omotenashi/push/PushCallback$Result;->$VALUES:[Ljp/cygames/omotenashi/push/PushCallback$Result;

    invoke-virtual {v0}, [Ljp/cygames/omotenashi/push/PushCallback$Result;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljp/cygames/omotenashi/push/PushCallback$Result;

    return-object v0
.end method


# virtual methods
.method public getResultValue()I
    .registers 2

    .line 37
    iget v0, p0, Ljp/cygames/omotenashi/push/PushCallback$Result;->mResult:I

    return v0
.end method
