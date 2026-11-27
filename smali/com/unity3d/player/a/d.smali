###### Class com.unity3d.player.a.d (com.unity3d.player.a.d)
.class public abstract synthetic Lcom/unity3d/player/a/d;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static synthetic a(I)I
    .registers 3

    const/4 v0, 0x1

    if-ne p0, v0, :cond_5

    const/4 p0, -0x1

    return p0

    :cond_5
    const/4 v1, 0x2

    if-ne p0, v1, :cond_a

    const/4 p0, 0x0

    return p0

    :cond_a
    const/4 v1, 0x3

    if-ne p0, v1, :cond_e

    return v0

    :cond_e
    const/4 p0, 0x0

    throw p0
.end method
