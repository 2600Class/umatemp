###### Class com.facebook.internal.DialogFeature (com.facebook.internal.DialogFeature)
.class public interface abstract Lcom/facebook/internal/DialogFeature;
.super Ljava/lang/Object;
.source "DialogFeature.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/facebook/internal/DialogFeature$DefaultImpls;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0000\u0008f\u0018\u00002\u00020\u0001J\u0008\u0010\u0007\u001a\u00020\u0003H&J\u0008\u0010\u0008\u001a\u00020\tH&R\u001a\u0010\u0002\u001a\u00020\u00038gX\u00a6\u0004\u00a2\u0006\u000c\u0012\u0004\u0008\u0004\u0010\u0005\u001a\u0004\u0008\u0002\u0010\u0006\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/facebook/internal/DialogFeature;",
        "",
        "name",
        "",
        "name$annotations",
        "()V",
        "()Ljava/lang/String;",
        "getAction",
        "getMinVersion",
        "",
        "facebook-common_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# virtual methods
.method public abstract getAction()Ljava/lang/String;
.end method

.method public abstract getMinVersion()I
.end method

.method public abstract name()Ljava/lang/String;
.end method

###### Class com.facebook.internal.DialogFeature.DefaultImpls (com.facebook.internal.DialogFeature$DefaultImpls)
.class public final Lcom/facebook/internal/DialogFeature$DefaultImpls;
.super Ljava/lang/Object;
.source "DialogFeature.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/facebook/internal/DialogFeature;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# direct methods
.method public static synthetic name$annotations()V
    .registers 0

    return-void
.end method
