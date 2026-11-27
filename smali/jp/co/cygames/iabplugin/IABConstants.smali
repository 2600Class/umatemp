###### Class jp.co.cygames.iabplugin.IABConstants (jp.co.cygames.iabplugin.IABConstants)
.class public final Ljp/co/cygames/iabplugin/IABConstants;
.super Ljava/lang/Object;
.source "IABConstants.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0005\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0014\u0010\u0004\u001a\u00020\u0005X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0014\u0010\u0008\u001a\u00020\u0005X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0007\u00a8\u0006\n"
    }
    d2 = {
        "Ljp/co/cygames/iabplugin/IABConstants;",
        "",
        "<init>",
        "()V",
        "BILLING_NOT_RUNNING_ERROR",
        "",
        "getBILLING_NOT_RUNNING_ERROR",
        "()Ljava/lang/String;",
        "NOT_QUERY_INVENTORY_ERROR",
        "getNOT_QUERY_INVENTORY_ERROR",
        "iabplugin_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final BILLING_NOT_RUNNING_ERROR:Ljava/lang/String;

.field public static final INSTANCE:Ljp/co/cygames/iabplugin/IABConstants;

.field private static final NOT_QUERY_INVENTORY_ERROR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljp/co/cygames/iabplugin/IABConstants;

    invoke-direct {v0}, Ljp/co/cygames/iabplugin/IABConstants;-><init>()V

    sput-object v0, Ljp/co/cygames/iabplugin/IABConstants;->INSTANCE:Ljp/co/cygames/iabplugin/IABConstants;

    .line 8
    const-string v0, "The billing service is not running or billing is not supported. Aborting."

    sput-object v0, Ljp/co/cygames/iabplugin/IABConstants;->BILLING_NOT_RUNNING_ERROR:Ljava/lang/String;

    .line 9
    const-string v0, "You must query inventory before this step"

    sput-object v0, Ljp/co/cygames/iabplugin/IABConstants;->NOT_QUERY_INVENTORY_ERROR:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getBILLING_NOT_RUNNING_ERROR()Ljava/lang/String;
    .registers 2

    .line 8
    sget-object v0, Ljp/co/cygames/iabplugin/IABConstants;->BILLING_NOT_RUNNING_ERROR:Ljava/lang/String;

    return-object v0
.end method

.method public final getNOT_QUERY_INVENTORY_ERROR()Ljava/lang/String;
    .registers 2

    .line 9
    sget-object v0, Ljp/co/cygames/iabplugin/IABConstants;->NOT_QUERY_INVENTORY_ERROR:Ljava/lang/String;

    return-object v0
.end method
