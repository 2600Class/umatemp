###### Class com.unity3d.player.PlatformSupport (com.unity3d.player.PlatformSupport)
.class public Lcom/unity3d/player/PlatformSupport;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field static final MARSHMALLOW_SUPPORT:Z

.field static final NOUGAT_SUPPORT:Z

.field static final PIE_SUPPORT:Z

.field static final RED_VELVET_CAKE_SUPPORT:Z

.field static final SNOW_CONE_SUPPORT:Z

.field static final TIRAMISU_SUPPORT:Z

.field static final UPSIDE_DOWN_CAKE_SUPPORT:Z

.field static final VANILLA_ICE_CREAM_SUPPORT:Z


# direct methods
.method static constructor <clinit>()V
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    sput-boolean v1, Lcom/unity3d/player/PlatformSupport;->MARSHMALLOW_SUPPORT:Z

    sput-boolean v1, Lcom/unity3d/player/PlatformSupport;->NOUGAT_SUPPORT:Z

    const/16 v2, 0x1c

    const/4 v3, 0x0

    if-lt v0, v2, :cond_e

    move v2, v1

    goto :goto_f

    :cond_e
    move v2, v3

    :goto_f
    sput-boolean v2, Lcom/unity3d/player/PlatformSupport;->PIE_SUPPORT:Z

    const/16 v2, 0x1e

    if-lt v0, v2, :cond_17

    move v2, v1

    goto :goto_18

    :cond_17
    move v2, v3

    :goto_18
    sput-boolean v2, Lcom/unity3d/player/PlatformSupport;->RED_VELVET_CAKE_SUPPORT:Z

    const/16 v2, 0x1f

    if-lt v0, v2, :cond_20

    move v2, v1

    goto :goto_21

    :cond_20
    move v2, v3

    :goto_21
    sput-boolean v2, Lcom/unity3d/player/PlatformSupport;->SNOW_CONE_SUPPORT:Z

    const/16 v2, 0x21

    if-lt v0, v2, :cond_29

    move v2, v1

    goto :goto_2a

    :cond_29
    move v2, v3

    :goto_2a
    sput-boolean v2, Lcom/unity3d/player/PlatformSupport;->TIRAMISU_SUPPORT:Z

    const/16 v2, 0x22

    if-lt v0, v2, :cond_32

    move v2, v1

    goto :goto_33

    :cond_32
    move v2, v3

    :goto_33
    sput-boolean v2, Lcom/unity3d/player/PlatformSupport;->UPSIDE_DOWN_CAKE_SUPPORT:Z

    const/16 v2, 0x23

    if-lt v0, v2, :cond_3a

    goto :goto_3b

    :cond_3a
    move v1, v3

    :goto_3b
    sput-boolean v1, Lcom/unity3d/player/PlatformSupport;->VANILLA_ICE_CREAM_SUPPORT:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
