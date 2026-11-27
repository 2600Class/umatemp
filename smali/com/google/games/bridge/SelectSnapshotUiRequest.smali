###### Class com.google.games.bridge.SelectSnapshotUiRequest (com.google.games.bridge.SelectSnapshotUiRequest)
.class Lcom/google/games/bridge/SelectSnapshotUiRequest;
.super Ljava/lang/Object;
.source "SelectSnapshotUiRequest.java"

# interfaces
.implements Lcom/google/games/bridge/HelperFragment$Request;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/games/bridge/SelectSnapshotUiRequest$Result;
    }
.end annotation


# static fields
.field static final SELECT_UI_STATUS_AUTHENTICATION_ERROR:I = -0x3

.field static final SELECT_UI_STATUS_GAME_SELECTED:I = 0x1

.field static final SELECT_UI_STATUS_INTERNAL_ERROR:I = -0x1

.field static final SELECT_UI_STATUS_UI_BUSY:I = -0x5

.field static final SELECT_UI_STATUS_USER_CLOSED_UI:I = 0x2

.field private static final TAG:Ljava/lang/String; = "SelectSnapshotUiRequest"


# instance fields
.field private allowAddButton:Z

.field private allowDelete:Z

.field private maxSnapshots:I

.field private final resultTaskSource:Lcom/google/android/gms/tasks/TaskCompletionSource;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/tasks/TaskCompletionSource<",
            "Lcom/google/games/bridge/SelectSnapshotUiRequest$Result;",
            ">;"
        }
    .end annotation
.end field

.field private title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;ZZI)V
    .registers 6

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-direct {v0}, Lcom/google/android/gms/tasks/TaskCompletionSource;-><init>()V

    iput-object v0, p0, Lcom/google/games/bridge/SelectSnapshotUiRequest;->resultTaskSource:Lcom/google/android/gms/tasks/TaskCompletionSource;

    .line 48
    iput-object p1, p0, Lcom/google/games/bridge/SelectSnapshotUiRequest;->title:Ljava/lang/String;

    .line 49
    iput-boolean p2, p0, Lcom/google/games/bridge/SelectSnapshotUiRequest;->allowAddButton:Z

    .line 50
    iput-boolean p3, p0, Lcom/google/games/bridge/SelectSnapshotUiRequest;->allowDelete:Z

    .line 51
    iput p4, p0, Lcom/google/games/bridge/SelectSnapshotUiRequest;->maxSnapshots:I

    return-void
.end method


# virtual methods
.method getTask()Lcom/google/android/gms/tasks/Task;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/android/gms/tasks/Task<",
            "Lcom/google/games/bridge/SelectSnapshotUiRequest$Result;",
            ">;"
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lcom/google/games/bridge/SelectSnapshotUiRequest;->resultTaskSource:Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-virtual {v0}, Lcom/google/android/gms/tasks/TaskCompletionSource;->getTask()Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    return-object v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    const/16 v0, 0x232c

    if-ne p1, v0, :cond_41

    const/4 p1, -0x1

    if-ne p2, p1, :cond_14

    .line 84
    const-string p1, "com.google.android.gms.games.SNAPSHOT_METADATA"

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/games/snapshot/SnapshotMetadata;

    const/4 p2, 0x1

    invoke-virtual {p0, p2, p1}, Lcom/google/games/bridge/SelectSnapshotUiRequest;->setResult(ILcom/google/android/gms/games/snapshot/SnapshotMetadata;)V

    goto :goto_41

    :cond_14
    if-nez p2, :cond_1b

    const/4 p1, 0x2

    .line 86
    invoke-virtual {p0, p1}, Lcom/google/games/bridge/SelectSnapshotUiRequest;->setResult(I)V

    goto :goto_41

    :cond_1b
    const/16 p3, 0x2711

    if-ne p2, p3, :cond_24

    const/4 p1, -0x3

    .line 88
    invoke-virtual {p0, p1}, Lcom/google/games/bridge/SelectSnapshotUiRequest;->setResult(I)V

    goto :goto_41

    .line 90
    :cond_24
    new-instance p3, Ljava/lang/StringBuilder;

    const/16 v0, 0x30

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v0, "onActivityResult unknown resultCode: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "SelectSnapshotUiRequest"

    invoke-static {p3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    invoke-virtual {p0, p1}, Lcom/google/games/bridge/SelectSnapshotUiRequest;->setResult(I)V

    :cond_41
    :goto_41
    return-void
.end method

.method public process(Lcom/google/games/bridge/HelperFragment;)V
    .registers 8

    .line 59
    invoke-virtual {p1}, Lcom/google/games/bridge/HelperFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 60
    invoke-static {v0}, Lcom/google/android/gms/games/PlayGames;->getSnapshotsClient(Landroid/app/Activity;)Lcom/google/android/gms/games/SnapshotsClient;

    move-result-object v1

    .line 61
    iget-object v2, p0, Lcom/google/games/bridge/SelectSnapshotUiRequest;->title:Ljava/lang/String;

    iget-boolean v3, p0, Lcom/google/games/bridge/SelectSnapshotUiRequest;->allowAddButton:Z

    iget-boolean v4, p0, Lcom/google/games/bridge/SelectSnapshotUiRequest;->allowDelete:Z

    iget v5, p0, Lcom/google/games/bridge/SelectSnapshotUiRequest;->maxSnapshots:I

    .line 62
    invoke-interface {v1, v2, v3, v4, v5}, Lcom/google/android/gms/games/SnapshotsClient;->getSelectSnapshotIntent(Ljava/lang/String;ZZI)Lcom/google/android/gms/tasks/Task;

    move-result-object v1

    new-instance v2, Lcom/google/games/bridge/SelectSnapshotUiRequest$2;

    invoke-direct {v2, p0, p1}, Lcom/google/games/bridge/SelectSnapshotUiRequest$2;-><init>(Lcom/google/games/bridge/SelectSnapshotUiRequest;Lcom/google/games/bridge/HelperFragment;)V

    .line 63
    invoke-virtual {v1, v0, v2}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance v1, Lcom/google/games/bridge/SelectSnapshotUiRequest$1;

    invoke-direct {v1, p0}, Lcom/google/games/bridge/SelectSnapshotUiRequest$1;-><init>(Lcom/google/games/bridge/SelectSnapshotUiRequest;)V

    .line 71
    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method setFailure(Ljava/lang/Exception;)V
    .registers 3

    .line 107
    iget-object v0, p0, Lcom/google/games/bridge/SelectSnapshotUiRequest;->resultTaskSource:Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setException(Ljava/lang/Exception;)V

    .line 108
    invoke-static {p0}, Lcom/google/games/bridge/HelperFragment;->finishRequest(Lcom/google/games/bridge/HelperFragment$Request;)V

    return-void
.end method

.method setResult(I)V
    .registers 3

    const/4 v0, 0x0

    .line 103
    invoke-virtual {p0, p1, v0}, Lcom/google/games/bridge/SelectSnapshotUiRequest;->setResult(ILcom/google/android/gms/games/snapshot/SnapshotMetadata;)V

    return-void
.end method

.method setResult(ILcom/google/android/gms/games/snapshot/SnapshotMetadata;)V
    .registers 4

    .line 97
    new-instance v0, Lcom/google/games/bridge/SelectSnapshotUiRequest$Result;

    invoke-direct {v0, p0, p1, p2}, Lcom/google/games/bridge/SelectSnapshotUiRequest$Result;-><init>(Lcom/google/games/bridge/SelectSnapshotUiRequest;ILcom/google/android/gms/games/snapshot/SnapshotMetadata;)V

    .line 98
    iget-object p1, p0, Lcom/google/games/bridge/SelectSnapshotUiRequest;->resultTaskSource:Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setResult(Ljava/lang/Object;)V

    .line 99
    invoke-static {p0}, Lcom/google/games/bridge/HelperFragment;->finishRequest(Lcom/google/games/bridge/HelperFragment$Request;)V

    return-void
.end method

###### Class com.google.games.bridge.SelectSnapshotUiRequest.AnonymousClass1 (com.google.games.bridge.SelectSnapshotUiRequest$1)
.class Lcom/google/games/bridge/SelectSnapshotUiRequest$1;
.super Ljava/lang/Object;
.source "SelectSnapshotUiRequest.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnFailureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/games/bridge/SelectSnapshotUiRequest;->process(Lcom/google/games/bridge/HelperFragment;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/games/bridge/SelectSnapshotUiRequest;


# direct methods
.method constructor <init>(Lcom/google/games/bridge/SelectSnapshotUiRequest;)V
    .registers 2

    .line 73
    iput-object p1, p0, Lcom/google/games/bridge/SelectSnapshotUiRequest$1;->this$0:Lcom/google/games/bridge/SelectSnapshotUiRequest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Exception;)V
    .registers 3

    .line 76
    iget-object v0, p0, Lcom/google/games/bridge/SelectSnapshotUiRequest$1;->this$0:Lcom/google/games/bridge/SelectSnapshotUiRequest;

    invoke-virtual {v0, p1}, Lcom/google/games/bridge/SelectSnapshotUiRequest;->setFailure(Ljava/lang/Exception;)V

    return-void
.end method

###### Class com.google.games.bridge.SelectSnapshotUiRequest.AnonymousClass2 (com.google.games.bridge.SelectSnapshotUiRequest$2)
.class Lcom/google/games/bridge/SelectSnapshotUiRequest$2;
.super Ljava/lang/Object;
.source "SelectSnapshotUiRequest.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/games/bridge/SelectSnapshotUiRequest;->process(Lcom/google/games/bridge/HelperFragment;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/tasks/OnSuccessListener<",
        "Landroid/content/Intent;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$helperFragment:Lcom/google/games/bridge/HelperFragment;


# direct methods
.method constructor <init>(Lcom/google/games/bridge/SelectSnapshotUiRequest;Lcom/google/games/bridge/HelperFragment;)V
    .registers 3

    .line 65
    iput-object p2, p0, Lcom/google/games/bridge/SelectSnapshotUiRequest$2;->val$helperFragment:Lcom/google/games/bridge/HelperFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuccess(Landroid/content/Intent;)V
    .registers 4

    .line 68
    iget-object v0, p0, Lcom/google/games/bridge/SelectSnapshotUiRequest$2;->val$helperFragment:Lcom/google/games/bridge/HelperFragment;

    const/16 v1, 0x232c

    invoke-static {v0, p1, v1}, Lcom/google/games/bridge/Utils;->startActivityForResult(Landroid/app/Fragment;Landroid/content/Intent;I)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .registers 2

    .line 65
    check-cast p1, Landroid/content/Intent;

    invoke-virtual {p0, p1}, Lcom/google/games/bridge/SelectSnapshotUiRequest$2;->onSuccess(Landroid/content/Intent;)V

    return-void
.end method

###### Class com.google.games.bridge.SelectSnapshotUiRequest.Result (com.google.games.bridge.SelectSnapshotUiRequest$Result)
.class public Lcom/google/games/bridge/SelectSnapshotUiRequest$Result;
.super Ljava/lang/Object;
.source "SelectSnapshotUiRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/games/bridge/SelectSnapshotUiRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Result"
.end annotation


# instance fields
.field public metadata:Lcom/google/android/gms/games/snapshot/SnapshotMetadata;

.field public status:I


# direct methods
.method constructor <init>(Lcom/google/games/bridge/SelectSnapshotUiRequest;ILcom/google/android/gms/games/snapshot/SnapshotMetadata;)V
    .registers 4

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput p2, p0, Lcom/google/games/bridge/SelectSnapshotUiRequest$Result;->status:I

    .line 42
    iput-object p3, p0, Lcom/google/games/bridge/SelectSnapshotUiRequest$Result;->metadata:Lcom/google/android/gms/games/snapshot/SnapshotMetadata;

    return-void
.end method
