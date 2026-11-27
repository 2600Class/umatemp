###### Class com.facebook.unity.FBUnityLoginActivity (com.facebook.unity.FBUnityLoginActivity)
.class public Lcom/facebook/unity/FBUnityLoginActivity;
.super Lcom/facebook/unity/BaseActivity;
.source "FBUnityLoginActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/facebook/unity/FBUnityLoginActivity$LoginType;
    }
.end annotation


# static fields
.field public static final LOGIN_PARAMS:Ljava/lang/String; = "login_params"

.field public static final LOGIN_TYPE:Ljava/lang/String; = "login_type"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Lcom/facebook/unity/BaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public getCallbackManager()Lcom/facebook/CallbackManager;
    .registers 2

    .line 55
    iget-object v0, p0, Lcom/facebook/unity/FBUnityLoginActivity;->mCallbackManager:Lcom/facebook/CallbackManager;

    return-object v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 35
    invoke-super {p0, p1}, Lcom/facebook/unity/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 36
    invoke-virtual {p0}, Lcom/facebook/unity/FBUnityLoginActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "login_type"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

    .line 37
    invoke-virtual {p0}, Lcom/facebook/unity/FBUnityLoginActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "login_params"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 38
    sget-object v1, Lcom/facebook/unity/FBUnityLoginActivity$1;->$SwitchMap$com$facebook$unity$FBUnityLoginActivity$LoginType:[I

    invoke-virtual {p1}, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;->ordinal()I

    move-result p1

    aget p1, v1, p1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_3a

    const/4 v1, 0x2

    if-eq p1, v1, :cond_36

    const/4 v1, 0x3

    if-eq p1, v1, :cond_32

    const/4 v1, 0x4

    if-eq p1, v1, :cond_2e

    goto :goto_3d

    .line 49
    :cond_2e
    invoke-static {v0, p0}, Lcom/facebook/unity/FBLogin;->loginForTVWithPublishPermissions(Ljava/lang/String;Lcom/facebook/unity/FBUnityLoginActivity;)V

    goto :goto_3d

    .line 46
    :cond_32
    invoke-static {v0, p0}, Lcom/facebook/unity/FBLogin;->loginForTVWithReadPermissions(Ljava/lang/String;Lcom/facebook/unity/FBUnityLoginActivity;)V

    goto :goto_3d

    .line 43
    :cond_36
    invoke-static {v0, p0}, Lcom/facebook/unity/FBLogin;->loginWithPublishPermissions(Ljava/lang/String;Lcom/facebook/unity/FBUnityLoginActivity;)V

    goto :goto_3d

    .line 40
    :cond_3a
    invoke-static {v0, p0}, Lcom/facebook/unity/FBLogin;->loginWithReadPermissions(Ljava/lang/String;Lcom/facebook/unity/FBUnityLoginActivity;)V

    :goto_3d
    return-void
.end method

###### Class com.facebook.unity.FBUnityLoginActivity.AnonymousClass1 (com.facebook.unity.FBUnityLoginActivity$1)
.class synthetic Lcom/facebook/unity/FBUnityLoginActivity$1;
.super Ljava/lang/Object;
.source "FBUnityLoginActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/facebook/unity/FBUnityLoginActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$facebook$unity$FBUnityLoginActivity$LoginType:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 38
    invoke-static {}, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;->values()[Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/facebook/unity/FBUnityLoginActivity$1;->$SwitchMap$com$facebook$unity$FBUnityLoginActivity$LoginType:[I

    :try_start_9
    sget-object v1, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;->READ:Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

    invoke-virtual {v1}, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/facebook/unity/FBUnityLoginActivity$1;->$SwitchMap$com$facebook$unity$FBUnityLoginActivity$LoginType:[I

    sget-object v1, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;->PUBLISH:Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

    invoke-virtual {v1}, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/facebook/unity/FBUnityLoginActivity$1;->$SwitchMap$com$facebook$unity$FBUnityLoginActivity$LoginType:[I

    sget-object v1, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;->TV_READ:Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

    invoke-virtual {v1}, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/facebook/unity/FBUnityLoginActivity$1;->$SwitchMap$com$facebook$unity$FBUnityLoginActivity$LoginType:[I

    sget-object v1, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;->TV_PUBLISH:Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

    invoke-virtual {v1}, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    return-void
.end method

###### Class com.facebook.unity.FBUnityLoginActivity.LoginType (com.facebook.unity.FBUnityLoginActivity$LoginType)
.class public final enum Lcom/facebook/unity/FBUnityLoginActivity$LoginType;
.super Ljava/lang/Enum;
.source "FBUnityLoginActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/facebook/unity/FBUnityLoginActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LoginType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/facebook/unity/FBUnityLoginActivity$LoginType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

.field public static final enum PUBLISH:Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

.field public static final enum READ:Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

.field public static final enum TV_PUBLISH:Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

.field public static final enum TV_READ:Lcom/facebook/unity/FBUnityLoginActivity$LoginType;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 59
    new-instance v0, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

    const-string v1, "READ"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;->READ:Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

    .line 60
    new-instance v1, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

    const-string v2, "PUBLISH"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;->PUBLISH:Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

    .line 61
    new-instance v2, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

    const-string v3, "TV_READ"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;->TV_READ:Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

    .line 62
    new-instance v3, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

    const-string v4, "TV_PUBLISH"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;->TV_PUBLISH:Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

    .line 58
    filled-new-array {v0, v1, v2, v3}, [Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

    move-result-object v0

    sput-object v0, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;->$VALUES:[Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 58
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/facebook/unity/FBUnityLoginActivity$LoginType;
    .registers 2

    .line 58
    const-class v0, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

    return-object p0
.end method

.method public static values()[Lcom/facebook/unity/FBUnityLoginActivity$LoginType;
    .registers 1

    .line 58
    sget-object v0, Lcom/facebook/unity/FBUnityLoginActivity$LoginType;->$VALUES:[Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

    invoke-virtual {v0}, [Lcom/facebook/unity/FBUnityLoginActivity$LoginType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/facebook/unity/FBUnityLoginActivity$LoginType;

    return-object v0
.end method
