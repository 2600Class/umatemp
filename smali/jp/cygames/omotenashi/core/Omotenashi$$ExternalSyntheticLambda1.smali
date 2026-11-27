###### Class jp.cygames.omotenashi.core.Omotenashi$$ExternalSyntheticLambda1 (jp.cygames.omotenashi.core.Omotenashi$$ExternalSyntheticLambda1)
.class public final synthetic Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljp/cygames/omotenashi/core/ApiRequestCallback;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/core/Omotenashi;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/core/Omotenashi;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda1;->f$0:Ljp/cygames/omotenashi/core/Omotenashi;

    return-void
.end method


# virtual methods
.method public final onResponse(Ljp/cygames/omotenashi/core/ApiResponse;)V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Omotenashi$$ExternalSyntheticLambda1;->f$0:Ljp/cygames/omotenashi/core/Omotenashi;

    invoke-static {v0, p1}, Ljp/cygames/omotenashi/core/Omotenashi;->$r8$lambda$D-VYSXJD2IjqOl85yHw4LsMJZS8(Ljp/cygames/omotenashi/core/Omotenashi;Ljp/cygames/omotenashi/core/ApiResponse;)V

    return-void
.end method
