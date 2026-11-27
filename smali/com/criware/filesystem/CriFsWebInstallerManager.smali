###### Class com.criware.filesystem.CriFsWebInstallerManager (com.criware.filesystem.CriFsWebInstallerManager)
.class public Lcom/criware/filesystem/CriFsWebInstallerManager;
.super Ljava/lang/Object;
.source "CriFsWebInstallerManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;
    }
.end annotation


# instance fields
.field public allow_insecure_ssl:Z

.field public crc_enabled:Z

.field public inactive_timeout_sec:I

.field public installer_list:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lcom/criware/filesystem/CriFsWebInstaller;",
            ">;"
        }
    .end annotation
.end field

.field public is_initialized:Z

.field public num_installers:I

.field private num_installers_max:I

.field public proxy_host:Ljava/lang/String;

.field public proxy_port:S

.field public request_headers:Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;

.field public user_agent:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const-string v0, ""

    iput-object v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->proxy_host:Ljava/lang/String;

    const/4 v0, -0x1

    .line 17
    iput-short v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->proxy_port:S

    return-void
.end method


# virtual methods
.method public CreateInstaller()Lcom/criware/filesystem/CriFsWebInstaller;
    .registers 3

    .line 62
    iget v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->num_installers:I

    iget v1, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->num_installers_max:I

    if-lt v0, v1, :cond_c

    const/4 v0, 0x3

    .line 63
    invoke-static {v0}, Lcom/criware/filesystem/CriFsWebInstaller;->ErrorEntry(I)Z

    const/4 v0, 0x0

    return-object v0

    .line 66
    :cond_c
    new-instance v0, Lcom/criware/filesystem/CriFsWebInstaller;

    invoke-direct {v0}, Lcom/criware/filesystem/CriFsWebInstaller;-><init>()V

    .line 67
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->installer_list:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 68
    iget v1, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->num_installers:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->num_installers:I

    :cond_1f
    return-object v0
.end method

.method public ExecuteMain()V
    .registers 3

    .line 75
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->installer_list:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 76
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/criware/filesystem/CriFsWebInstaller;

    .line 77
    invoke-virtual {v1}, Lcom/criware/filesystem/CriFsWebInstaller;->Update()V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public Manager_Finalize()V
    .registers 4

    .line 49
    iget-boolean v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->is_initialized:Z

    if-nez v0, :cond_5

    return-void

    .line 53
    :cond_5
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->installer_list:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    .line 54
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/criware/filesystem/CriFsWebInstaller;

    const/4 v2, 0x1

    .line 55
    iput-boolean v2, v1, Lcom/criware/filesystem/CriFsWebInstaller;->is_stop_required:Z

    .line 56
    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->installer_list:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_20
    const/4 v0, 0x0

    .line 58
    iput-boolean v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->is_initialized:Z

    return-void
.end method

.method public Manager_Initialize(Lcom/criware/filesystem/CriFsWebInstaller$Config;)V
    .registers 3

    .line 30
    iget-boolean v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->is_initialized:Z

    if-eqz v0, :cond_5

    return-void

    .line 33
    :cond_5
    iget v0, p1, Lcom/criware/filesystem/CriFsWebInstaller$Config;->num_installers:I

    iput v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->num_installers:I

    .line 34
    iget-boolean v0, p1, Lcom/criware/filesystem/CriFsWebInstaller$Config;->allow_insecure_ssl:Z

    iput-boolean v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->allow_insecure_ssl:Z

    .line 35
    iget v0, p1, Lcom/criware/filesystem/CriFsWebInstaller$Config;->inactive_timeout_sec:I

    iput v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->inactive_timeout_sec:I

    .line 36
    iget-object v0, p1, Lcom/criware/filesystem/CriFsWebInstaller$Config;->proxy_host:Ljava/lang/String;

    iput-object v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->proxy_host:Ljava/lang/String;

    .line 37
    iget-short v0, p1, Lcom/criware/filesystem/CriFsWebInstaller$Config;->proxy_port:S

    iput-short v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->proxy_port:S

    .line 38
    iget-object v0, p1, Lcom/criware/filesystem/CriFsWebInstaller$Config;->user_agent:Ljava/lang/String;

    iput-object v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->user_agent:Ljava/lang/String;

    .line 39
    iget-boolean v0, p1, Lcom/criware/filesystem/CriFsWebInstaller$Config;->crc_enabled:Z

    iput-boolean v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->crc_enabled:Z

    .line 41
    iget v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->num_installers:I

    iput v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->num_installers_max:I

    const/4 v0, 0x0

    .line 42
    iput v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->num_installers:I

    .line 43
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->installer_list:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 44
    new-instance v0, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;

    iget p1, p1, Lcom/criware/filesystem/CriFsWebInstaller$Config;->max_request_fields:I

    invoke-direct {v0, p0, p1}, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;-><init>(Lcom/criware/filesystem/CriFsWebInstallerManager;I)V

    iput-object v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->request_headers:Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;

    const/4 p1, 0x1

    .line 45
    iput-boolean p1, p0, Lcom/criware/filesystem/CriFsWebInstallerManager;->is_initialized:Z

    return-void
.end method

###### Class com.criware.filesystem.CriFsWebInstallerManager.RequestHeaders (com.criware.filesystem.CriFsWebInstallerManager$RequestHeaders)
.class public final Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;
.super Ljava/lang/Object;
.source "CriFsWebInstallerManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/criware/filesystem/CriFsWebInstallerManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "RequestHeaders"
.end annotation


# instance fields
.field private fieldAndValues:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/criware/filesystem/CriFsWebInstallerManager;


# direct methods
.method public constructor <init>(Lcom/criware/filesystem/CriFsWebInstallerManager;I)V
    .registers 3

    .line 83
    iput-object p1, p0, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;->this$0:Lcom/criware/filesystem/CriFsWebInstallerManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 82
    iput-object p1, p0, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;->fieldAndValues:Ljava/util/List;

    .line 84
    new-instance p1, Ljava/util/ArrayList;

    mul-int/lit8 p2, p2, 0x2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;->fieldAndValues:Ljava/util/List;

    return-void
.end method

.method private add(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 113
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;->fieldAndValues:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 114
    iget-object p1, p0, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;->fieldAndValues:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private removeAll(Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    .line 117
    :goto_1
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;->fieldAndValues:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_24

    .line 118
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;->fieldAndValues:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 119
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;->fieldAndValues:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 120
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;->fieldAndValues:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_21
    add-int/lit8 v0, v0, 0x2

    goto :goto_1

    :cond_24
    return-void
.end method


# virtual methods
.method public getFieldName(I)Ljava/lang/String;
    .registers 3

    mul-int/lit8 p1, p1, 0x2

    if-ltz p1, :cond_16

    .line 99
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;->fieldAndValues:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_d

    goto :goto_16

    .line 102
    :cond_d
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;->fieldAndValues:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_16
    :goto_16
    const/4 p1, 0x0

    return-object p1
.end method

.method public getValue(I)Ljava/lang/String;
    .registers 3

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x1

    if-ltz p1, :cond_18

    .line 106
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;->fieldAndValues:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_f

    goto :goto_18

    .line 109
    :cond_f
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;->fieldAndValues:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_18
    :goto_18
    const/4 p1, 0x0

    return-object p1
.end method

.method public length()I
    .registers 2

    .line 95
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;->fieldAndValues:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    return v0
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 88
    invoke-direct {p0, p1}, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;->removeAll(Ljava/lang/String;)V

    if-eqz p2, :cond_8

    .line 90
    invoke-direct {p0, p1, p2}, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;->add(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    return-void
.end method
