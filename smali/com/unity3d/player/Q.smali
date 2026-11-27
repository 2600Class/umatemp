###### Class com.unity3d.player.Q (com.unity3d.player.Q)
.class final Lcom/unity3d/player/Q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field final synthetic a:Lcom/unity3d/player/S;


# direct methods
.method constructor <init>(Lcom/unity3d/player/S;)V
    .registers 2

    iput-object p1, p0, Lcom/unity3d/player/Q;->a:Lcom/unity3d/player/S;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 p1, 0x6

    const/4 p3, 0x0

    if-ne p2, p1, :cond_d

    iget-object p1, p0, Lcom/unity3d/player/Q;->a:Lcom/unity3d/player/S;

    invoke-virtual {p1}, Lcom/unity3d/player/S;->b()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, p3}, Lcom/unity3d/player/S;->a(Ljava/lang/String;Z)V

    :cond_d
    return p3
.end method
