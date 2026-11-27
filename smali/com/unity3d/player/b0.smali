###### Class com.unity3d.player.C0077b0 (com.unity3d.player.b0)
.class final Lcom/unity3d/player/b0;
.super Landroid/widget/EditText;
.source "SourceFile"


# instance fields
.field final synthetic a:Lcom/unity3d/player/S;

.field final synthetic b:Lcom/unity3d/player/c0;


# direct methods
.method constructor <init>(Lcom/unity3d/player/c0;Landroid/content/Context;Lcom/unity3d/player/S;)V
    .registers 4

    iput-object p1, p0, Lcom/unity3d/player/b0;->b:Lcom/unity3d/player/c0;

    iput-object p3, p0, Lcom/unity3d/player/b0;->a:Lcom/unity3d/player/S;

    invoke-direct {p0, p2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final onKeyPreIme(ILandroid/view/KeyEvent;)Z
    .registers 6

    const/4 v0, 0x4

    const/4 v1, 0x1

    if-ne p1, v0, :cond_12

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_11

    iget-object p1, p0, Lcom/unity3d/player/b0;->b:Lcom/unity3d/player/c0;

    iget-object p1, p1, Lcom/unity3d/player/c0;->h:Lcom/unity3d/player/U;

    invoke-virtual {p1}, Lcom/unity3d/player/U;->onBackPressed()V

    :cond_11
    return v1

    :cond_12
    const/16 v0, 0x54

    if-ne p1, v0, :cond_17

    return v1

    :cond_17
    const/16 v0, 0x42

    if-ne p1, v0, :cond_35

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_35

    invoke-virtual {p0}, Landroid/widget/EditText;->getInputType()I

    move-result v0

    const/high16 v2, 0x20000

    and-int/2addr v0, v2

    if-nez v0, :cond_35

    iget-object p1, p0, Lcom/unity3d/player/b0;->a:Lcom/unity3d/player/S;

    const/4 p2, 0x0

    invoke-virtual {p1}, Lcom/unity3d/player/S;->b()Ljava/lang/String;

    move-result-object v0

    .line 0
    invoke-virtual {p1, v0, p2}, Lcom/unity3d/player/S;->a(Ljava/lang/String;Z)V

    return v1

    :cond_35
    const/16 v0, 0x6f

    if-ne p1, v0, :cond_49

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_49

    iget-object p1, p0, Lcom/unity3d/player/b0;->a:Lcom/unity3d/player/S;

    invoke-virtual {p1}, Lcom/unity3d/player/S;->b()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v1}, Lcom/unity3d/player/S;->a(Ljava/lang/String;Z)V

    return v1

    :cond_49
    invoke-super {p0, p1, p2}, Landroid/widget/EditText;->onKeyPreIme(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public final onWindowFocusChanged(Z)V
    .registers 2

    invoke-super {p0, p1}, Landroid/widget/EditText;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_d

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    iget-object p1, p0, Lcom/unity3d/player/b0;->a:Lcom/unity3d/player/S;

    invoke-virtual {p1}, Lcom/unity3d/player/S;->f()V

    :cond_d
    return-void
.end method
