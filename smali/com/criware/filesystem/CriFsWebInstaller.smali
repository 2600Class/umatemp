###### Class com.criware.filesystem.CriFsWebInstaller (com.criware.filesystem.CriFsWebInstaller)
.class public Lcom/criware/filesystem/CriFsWebInstaller;
.super Ljava/lang/Object;
.source "CriFsWebInstaller.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;,
        Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;,
        Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;,
        Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;,
        Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;,
        Lcom/criware/filesystem/CriFsWebInstaller$Config;,
        Lcom/criware/filesystem/CriFsWebInstaller$Error;,
        Lcom/criware/filesystem/CriFsWebInstaller$Status;
    }
.end annotation


# static fields
.field private static final ENABLE_DEBUG_PRINT:Z = false

.field private static manager:Lcom/criware/filesystem/CriFsWebInstallerManager;


# instance fields
.field private can_access_asynctask:Z

.field private crc_num:Ljava/util/zip/CRC32;

.field public is_stop_required:Z

.field private is_timeouted:Z

.field private is_waiting_to_start:Z

.field private start_time:J

.field private synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

.field private task:Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;

.field private task_params:Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;

.field private timeout_start_time:J


# direct methods
.method constructor <init>()V
    .registers 2

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    new-instance v0, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    invoke-direct {v0, p0}, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;-><init>(Lcom/criware/filesystem/CriFsWebInstaller;)V

    iput-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    const/4 v0, 0x0

    .line 136
    iput-boolean v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->is_stop_required:Z

    .line 137
    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller;->manager:Lcom/criware/filesystem/CriFsWebInstallerManager;

    iget-boolean v0, v0, Lcom/criware/filesystem/CriFsWebInstallerManager;->crc_enabled:Z

    if-eqz v0, :cond_1a

    .line 138
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    iput-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->crc_num:Ljava/util/zip/CRC32;

    .line 140
    :cond_1a
    invoke-direct {p0}, Lcom/criware/filesystem/CriFsWebInstaller;->ClearMember()V

    return-void
.end method

.method private ClearMember()V
    .registers 4

    .line 650
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    sget-object v1, Lcom/criware/filesystem/CriFsWebInstaller$Status;->CRIFSWEBINSTALLER_STATUS_STOP:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    iput-object v1, v0, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->status:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    .line 651
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    sget-object v1, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_NONE:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    iput-object v1, v0, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->error:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    .line 652
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    const/4 v1, -0x1

    iput v1, v0, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->http_status_code:I

    .line 653
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    const-wide/16 v1, -0x1

    iput-wide v1, v0, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->contents_size:J

    .line 654
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->received_size:J

    .line 655
    iput-wide v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->start_time:J

    .line 656
    iput-wide v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->timeout_start_time:J

    const/4 v0, 0x0

    .line 657
    iput-boolean v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->is_waiting_to_start:Z

    .line 658
    iput-boolean v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->is_timeouted:Z

    .line 659
    iput-boolean v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->can_access_asynctask:Z

    .line 660
    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller;->manager:Lcom/criware/filesystem/CriFsWebInstallerManager;

    iget-boolean v0, v0, Lcom/criware/filesystem/CriFsWebInstallerManager;->crc_enabled:Z

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->crc_num:Ljava/util/zip/CRC32;

    if-eqz v0, :cond_35

    .line 661
    invoke-virtual {v0}, Ljava/util/zip/CRC32;->reset()V

    :cond_35
    return-void
.end method

.method public static Create()Lcom/criware/filesystem/CriFsWebInstaller;
    .registers 1

    .line 739
    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller;->manager:Lcom/criware/filesystem/CriFsWebInstallerManager;

    if-eqz v0, :cond_9

    .line 740
    invoke-virtual {v0}, Lcom/criware/filesystem/CriFsWebInstallerManager;->CreateInstaller()Lcom/criware/filesystem/CriFsWebInstaller;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x1

    .line 743
    invoke-static {v0}, Lcom/criware/filesystem/CriFsWebInstaller;->ErrorEntry(I)Z

    const/4 v0, 0x0

    return-object v0
.end method

.method private static native ErrorCallback(I)Z
.end method

.method public static ErrorEntry(I)Z
    .registers 1

    .line 840
    invoke-static {p0}, Lcom/criware/filesystem/CriFsWebInstaller;->ErrorCallback(I)Z

    move-result p0

    return p0
.end method

.method public static ExecuteMain()V
    .registers 1

    .line 733
    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller;->manager:Lcom/criware/filesystem/CriFsWebInstallerManager;

    if-eqz v0, :cond_7

    .line 734
    invoke-virtual {v0}, Lcom/criware/filesystem/CriFsWebInstallerManager;->ExecuteMain()V

    :cond_7
    return-void
.end method

.method public static Finalize()V
    .registers 1

    .line 717
    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller;->manager:Lcom/criware/filesystem/CriFsWebInstallerManager;

    if-eqz v0, :cond_b

    .line 718
    invoke-virtual {v0}, Lcom/criware/filesystem/CriFsWebInstallerManager;->Manager_Finalize()V

    const/4 v0, 0x0

    .line 719
    sput-object v0, Lcom/criware/filesystem/CriFsWebInstaller;->manager:Lcom/criware/filesystem/CriFsWebInstallerManager;

    goto :goto_f

    :cond_b
    const/4 v0, 0x1

    .line 722
    invoke-static {v0}, Lcom/criware/filesystem/CriFsWebInstaller;->ErrorEntry(I)Z

    :goto_f
    return-void
.end method

.method private GetNow()J
    .registers 3

    .line 638
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 639
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    return-wide v0
.end method

.method public static Initialize(Lcom/criware/filesystem/CriFsWebInstaller$Config;)V
    .registers 2

    .line 707
    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller;->manager:Lcom/criware/filesystem/CriFsWebInstallerManager;

    if-nez v0, :cond_f

    .line 708
    new-instance v0, Lcom/criware/filesystem/CriFsWebInstallerManager;

    invoke-direct {v0}, Lcom/criware/filesystem/CriFsWebInstallerManager;-><init>()V

    sput-object v0, Lcom/criware/filesystem/CriFsWebInstaller;->manager:Lcom/criware/filesystem/CriFsWebInstallerManager;

    .line 709
    invoke-virtual {v0, p0}, Lcom/criware/filesystem/CriFsWebInstallerManager;->Manager_Initialize(Lcom/criware/filesystem/CriFsWebInstaller$Config;)V

    goto :goto_13

    :cond_f
    const/4 p0, 0x1

    .line 712
    invoke-static {p0}, Lcom/criware/filesystem/CriFsWebInstaller;->ErrorEntry(I)Z

    :goto_13
    return-void
.end method

.method private static IsRetryable(Lcom/criware/filesystem/CriFsWebInstaller$Error;J)Z
    .registers 8

    .line 643
    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_CONNECTION:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p0, v0, :cond_d

    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_DNS:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    if-ne p0, v0, :cond_b

    goto :goto_d

    :cond_b
    move p0, v1

    goto :goto_e

    :cond_d
    :goto_d
    move p0, v2

    :goto_e
    const-wide/16 v3, -0x1

    cmp-long p1, p1, v3

    if-eqz p1, :cond_16

    move p1, v2

    goto :goto_17

    :cond_16
    move p1, v1

    :goto_17
    if-eqz p0, :cond_1c

    if-eqz p1, :cond_1c

    move v1, v2

    :cond_1c
    return v1
.end method

.method public static SetRequestHeader(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 727
    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller;->manager:Lcom/criware/filesystem/CriFsWebInstallerManager;

    if-eqz v0, :cond_9

    .line 728
    iget-object v0, v0, Lcom/criware/filesystem/CriFsWebInstallerManager;->request_headers:Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;

    invoke-virtual {v0, p0, p1}, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;->set(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    return-void
.end method

.method private StartTask(Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;)V
    .registers 7

    .line 690
    :try_start_0
    new-instance v0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;

    invoke-direct {v0, p0}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;-><init>(Lcom/criware/filesystem/CriFsWebInstaller;)V

    iput-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->task:Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;

    .line 691
    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x1

    new-array v3, v2, [Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-virtual {v0, v1, v3}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 692
    iput-boolean v2, p0, Lcom/criware/filesystem/CriFsWebInstaller;->can_access_asynctask:Z
    :try_end_14
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_14} :catch_15

    return-void

    :catch_15
    const/16 p1, 0xa

    .line 696
    invoke-static {p1}, Lcom/criware/filesystem/CriFsWebInstaller;->ErrorEntry(I)Z

    .line 697
    iget-object p1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller$Status;->CRIFSWEBINSTALLER_STATUS_ERROR:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    iput-object v0, p1, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->status:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    .line 698
    iget-object p1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_MEMORY:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    iput-object v0, p1, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->error:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    return-void
.end method

.method static synthetic access$000()Lcom/criware/filesystem/CriFsWebInstallerManager;
    .registers 1

    .line 44
    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller;->manager:Lcom/criware/filesystem/CriFsWebInstallerManager;

    return-object v0
.end method

.method static synthetic access$100(Lcom/criware/filesystem/CriFsWebInstaller;)Ljava/util/zip/CRC32;
    .registers 1

    .line 44
    iget-object p0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->crc_num:Ljava/util/zip/CRC32;

    return-object p0
.end method

.method static synthetic access$200(Lcom/criware/filesystem/CriFsWebInstaller;)Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;
    .registers 1

    .line 44
    iget-object p0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->task:Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;

    return-object p0
.end method

.method static synthetic access$202(Lcom/criware/filesystem/CriFsWebInstaller;Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;)Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;
    .registers 2

    .line 44
    iput-object p1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->task:Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;

    return-object p1
.end method

.method static synthetic access$302(Lcom/criware/filesystem/CriFsWebInstaller;Z)Z
    .registers 2

    .line 44
    iput-boolean p1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->can_access_asynctask:Z

    return p1
.end method


# virtual methods
.method public Copy(Ljava/lang/String;Ljava/lang/String;)V
    .registers 13

    .line 759
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-object v0, v0, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->status:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    sget-object v1, Lcom/criware/filesystem/CriFsWebInstaller$Status;->CRIFSWEBINSTALLER_STATUS_STOP:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    if-eq v0, v1, :cond_d

    const/4 p1, 0x2

    .line 760
    invoke-static {p1}, Lcom/criware/filesystem/CriFsWebInstaller;->ErrorEntry(I)Z

    return-void

    .line 763
    :cond_d
    invoke-direct {p0}, Lcom/criware/filesystem/CriFsWebInstaller;->ClearMember()V

    const/4 v0, 0x0

    .line 764
    iput-boolean v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->is_stop_required:Z

    .line 765
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    sget-object v1, Lcom/criware/filesystem/CriFsWebInstaller$Status;->CRIFSWEBINSTALLER_STATUS_BUSY:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    iput-object v1, v0, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->status:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    .line 767
    new-instance v0, Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;

    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-wide v6, v1, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->contents_size:J

    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-wide v8, v1, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->received_size:J

    move-object v2, v0

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v2 .. v9}, Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;-><init>(Lcom/criware/filesystem/CriFsWebInstaller;Ljava/lang/String;Ljava/lang/String;JJ)V

    iput-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->task_params:Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;

    .line 773
    invoke-direct {p0}, Lcom/criware/filesystem/CriFsWebInstaller;->GetNow()J

    move-result-wide p1

    const-wide/16 v0, 0x3e8

    div-long/2addr p1, v0

    iput-wide p1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->timeout_start_time:J

    .line 775
    iget-object p1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->task_params:Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;

    invoke-direct {p0, p1}, Lcom/criware/filesystem/CriFsWebInstaller;->StartTask(Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;)V

    return-void
.end method

.method public Destroy()V
    .registers 3

    .line 749
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-object v0, v0, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->status:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    sget-object v1, Lcom/criware/filesystem/CriFsWebInstaller$Status;->CRIFSWEBINSTALLER_STATUS_STOP:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    if-eq v0, v1, :cond_d

    const/4 v0, 0x2

    .line 750
    invoke-static {v0}, Lcom/criware/filesystem/CriFsWebInstaller;->ErrorEntry(I)Z

    return-void

    .line 753
    :cond_d
    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller;->manager:Lcom/criware/filesystem/CriFsWebInstallerManager;

    iget-object v0, v0, Lcom/criware/filesystem/CriFsWebInstallerManager;->installer_list:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 754
    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller;->manager:Lcom/criware/filesystem/CriFsWebInstallerManager;

    iget v1, v0, Lcom/criware/filesystem/CriFsWebInstallerManager;->num_installers:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lcom/criware/filesystem/CriFsWebInstallerManager;->num_installers:I

    :cond_1f
    return-void
.end method

.method public GetCRC32()J
    .registers 3

    .line 817
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->crc_num:Ljava/util/zip/CRC32;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public GetStatusInfo_contents_size()J
    .registers 3

    .line 803
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-wide v0, v0, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->contents_size:J

    return-wide v0
.end method

.method public GetStatusInfo_error()I
    .registers 2

    .line 797
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-object v0, v0, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->error:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-virtual {v0}, Lcom/criware/filesystem/CriFsWebInstaller$Error;->getValue()I

    move-result v0

    return v0
.end method

.method public GetStatusInfo_http_status_code()I
    .registers 2

    .line 800
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget v0, v0, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->http_status_code:I

    return v0
.end method

.method public GetStatusInfo_received_size()J
    .registers 3

    .line 806
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-wide v0, v0, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->received_size:J

    return-wide v0
.end method

.method public GetStatusInfo_status()I
    .registers 2

    .line 794
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-object v0, v0, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->status:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    invoke-virtual {v0}, Lcom/criware/filesystem/CriFsWebInstaller$Status;->getValue()I

    move-result v0

    return v0
.end method

.method public IsCRCEnabled()I
    .registers 2

    .line 810
    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller;->manager:Lcom/criware/filesystem/CriFsWebInstallerManager;

    iget-boolean v0, v0, Lcom/criware/filesystem/CriFsWebInstallerManager;->crc_enabled:Z

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public Stop()V
    .registers 3

    .line 779
    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller$3;->$SwitchMap$com$criware$filesystem$CriFsWebInstaller$Status:[I

    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-object v1, v1, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->status:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    invoke-virtual {v1}, Lcom/criware/filesystem/CriFsWebInstaller$Status;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1a

    const/4 v1, 0x3

    if-eq v0, v1, :cond_16

    const/4 v1, 0x4

    if-eq v0, v1, :cond_16

    goto :goto_1d

    .line 787
    :cond_16
    invoke-direct {p0}, Lcom/criware/filesystem/CriFsWebInstaller;->ClearMember()V

    goto :goto_1d

    :cond_1a
    const/4 v0, 0x1

    .line 783
    iput-boolean v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->is_stop_required:Z

    :goto_1d
    return-void
.end method

.method public Update()V
    .registers 10

    .line 556
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-object v0, v0, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->status:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    sget-object v1, Lcom/criware/filesystem/CriFsWebInstaller$Status;->CRIFSWEBINSTALLER_STATUS_BUSY:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    if-ne v0, v1, :cond_14a

    iget-boolean v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->can_access_asynctask:Z

    if-nez v0, :cond_e

    goto/16 :goto_14a

    .line 561
    :cond_e
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->task:Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;

    invoke-virtual {v0}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->GetTaskStatusInfo()Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    move-result-object v0

    if-nez v0, :cond_17

    return-void

    .line 566
    :cond_17
    sget-object v1, Lcom/criware/filesystem/CriFsWebInstaller$3;->$SwitchMap$com$criware$filesystem$CriFsWebInstaller$TaskStatus:[I

    iget-object v2, v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->status:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    invoke-virtual {v2}, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const-wide/16 v2, 0x3e8

    const/4 v4, 0x1

    if-eq v1, v4, :cond_10a

    const/4 v5, 0x2

    if-eq v1, v5, :cond_3c

    const/4 v2, 0x3

    if-eq v1, v2, :cond_2e

    goto/16 :goto_14a

    .line 630
    :cond_2e
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-wide v2, v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->contents_size:J

    iput-wide v2, v1, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->contents_size:J

    .line 631
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-wide v2, v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->received_size:J

    iput-wide v2, v1, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->received_size:J

    goto/16 :goto_14a

    .line 586
    :cond_3c
    iget-boolean v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->is_stop_required:Z

    if-eqz v1, :cond_64

    .line 587
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller;->task_params:Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;

    iget-object v2, v2, Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;->param_dst_path:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".tmp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 588
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 589
    invoke-direct {p0}, Lcom/criware/filesystem/CriFsWebInstaller;->ClearMember()V

    goto/16 :goto_14a

    .line 590
    :cond_64
    iget-boolean v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->is_timeouted:Z

    if-eqz v1, :cond_82

    .line 591
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-wide v2, v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->contents_size:J

    iput-wide v2, v1, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->contents_size:J

    .line 592
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-wide v2, v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->received_size:J

    iput-wide v2, v1, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->received_size:J

    .line 593
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    sget-object v1, Lcom/criware/filesystem/CriFsWebInstaller$Status;->CRIFSWEBINSTALLER_STATUS_ERROR:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    iput-object v1, v0, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->status:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    .line 594
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    sget-object v1, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_TIMEOUT:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    iput-object v1, v0, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->error:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    goto/16 :goto_14a

    .line 596
    :cond_82
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-wide v5, v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->contents_size:J

    iput-wide v5, v1, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->contents_size:J

    .line 597
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-wide v5, v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->received_size:J

    iput-wide v5, v1, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->received_size:J

    .line 598
    invoke-direct {p0}, Lcom/criware/filesystem/CriFsWebInstaller;->GetNow()J

    move-result-wide v5

    div-long/2addr v5, v2

    .line 599
    iget-wide v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->timeout_start_time:J

    sget-object v3, Lcom/criware/filesystem/CriFsWebInstaller;->manager:Lcom/criware/filesystem/CriFsWebInstallerManager;

    iget v3, v3, Lcom/criware/filesystem/CriFsWebInstallerManager;->inactive_timeout_sec:I

    int-to-long v7, v3

    add-long/2addr v1, v7

    cmp-long v1, v1, v5

    if-gez v1, :cond_a1

    .line 600
    iput-boolean v4, p0, Lcom/criware/filesystem/CriFsWebInstaller;->is_timeouted:Z

    .line 602
    :cond_a1
    iget-object v1, v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->error:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_NONE:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    if-ne v1, v2, :cond_b5

    .line 603
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Status;->CRIFSWEBINSTALLER_STATUS_COMPLETE:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    iput-object v2, v1, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->status:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    .line 604
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget v0, v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->http_status_code:I

    iput v0, v1, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->http_status_code:I

    goto/16 :goto_14a

    .line 606
    :cond_b5
    iget-object v1, v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->error:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-wide v2, v2, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->contents_size:J

    invoke-static {v1, v2, v3}, Lcom/criware/filesystem/CriFsWebInstaller;->IsRetryable(Lcom/criware/filesystem/CriFsWebInstaller$Error;J)Z

    move-result v1

    if-eqz v1, :cond_f7

    .line 607
    iget-boolean v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->is_waiting_to_start:Z

    if-nez v0, :cond_cf

    .line 608
    iput-boolean v4, p0, Lcom/criware/filesystem/CriFsWebInstaller;->is_waiting_to_start:Z

    .line 609
    invoke-direct {p0}, Lcom/criware/filesystem/CriFsWebInstaller;->GetNow()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->start_time:J

    goto/16 :goto_14a

    .line 611
    :cond_cf
    invoke-direct {p0}, Lcom/criware/filesystem/CriFsWebInstaller;->GetNow()J

    move-result-wide v0

    .line 612
    iget-wide v2, p0, Lcom/criware/filesystem/CriFsWebInstaller;->start_time:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long v0, v0, v2

    if-ltz v0, :cond_14a

    const/4 v0, 0x0

    .line 613
    iput-boolean v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->is_waiting_to_start:Z

    .line 615
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->task_params:Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;

    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-wide v2, v2, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->contents_size:J

    iput-wide v2, v1, Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;->param_contents_size:J

    .line 616
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->task_params:Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;

    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-wide v2, v2, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->received_size:J

    iput-wide v2, v1, Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;->param_received_size:J

    .line 617
    iput-boolean v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->can_access_asynctask:Z

    .line 618
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->task_params:Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;

    invoke-direct {p0, v0}, Lcom/criware/filesystem/CriFsWebInstaller;->StartTask(Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;)V

    goto :goto_14a

    .line 622
    :cond_f7
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Status;->CRIFSWEBINSTALLER_STATUS_ERROR:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    iput-object v2, v1, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->status:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    .line 623
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-object v2, v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->error:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    iput-object v2, v1, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->error:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    .line 624
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget v0, v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->http_status_code:I

    iput v0, v1, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->http_status_code:I

    goto :goto_14a

    .line 568
    :cond_10a
    iget-boolean v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->is_stop_required:Z

    if-eqz v1, :cond_114

    .line 569
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->task:Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;

    invoke-virtual {v0}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->Cancel()V

    goto :goto_14a

    .line 571
    :cond_114
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-wide v5, v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->contents_size:J

    iput-wide v5, v1, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->contents_size:J

    .line 572
    iget-wide v5, v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->received_size:J

    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-wide v7, v1, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->received_size:J

    cmp-long v1, v5, v7

    if-lez v1, :cond_132

    .line 574
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller;->synced_statusinfo:Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;

    iget-wide v4, v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->received_size:J

    iput-wide v4, v1, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->received_size:J

    .line 575
    invoke-direct {p0}, Lcom/criware/filesystem/CriFsWebInstaller;->GetNow()J

    move-result-wide v0

    div-long/2addr v0, v2

    iput-wide v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->timeout_start_time:J

    goto :goto_14a

    .line 577
    :cond_132
    invoke-direct {p0}, Lcom/criware/filesystem/CriFsWebInstaller;->GetNow()J

    move-result-wide v0

    div-long/2addr v0, v2

    .line 578
    iget-wide v2, p0, Lcom/criware/filesystem/CriFsWebInstaller;->timeout_start_time:J

    sget-object v5, Lcom/criware/filesystem/CriFsWebInstaller;->manager:Lcom/criware/filesystem/CriFsWebInstallerManager;

    iget v5, v5, Lcom/criware/filesystem/CriFsWebInstallerManager;->inactive_timeout_sec:I

    int-to-long v5, v5

    add-long/2addr v2, v5

    cmp-long v0, v2, v0

    if-gez v0, :cond_14a

    .line 579
    iput-boolean v4, p0, Lcom/criware/filesystem/CriFsWebInstaller;->is_timeouted:Z

    .line 580
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller;->task:Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;

    invoke-virtual {v0, v4}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->cancel(Z)Z

    :cond_14a
    :goto_14a
    return-void
.end method

###### Class com.criware.filesystem.CriFsWebInstaller.AnonymousClass1 (com.criware.filesystem.CriFsWebInstaller$1)
.class Lcom/criware/filesystem/CriFsWebInstaller$1;
.super Ljava/lang/Object;
.source "CriFsWebInstaller.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/criware/filesystem/CriFsWebInstaller;->StartTask(Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/criware/filesystem/CriFsWebInstaller;

.field final synthetic val$params:Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;


# direct methods
.method constructor <init>(Lcom/criware/filesystem/CriFsWebInstaller;Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;)V
    .registers 3

    .line 669
    iput-object p1, p0, Lcom/criware/filesystem/CriFsWebInstaller$1;->this$0:Lcom/criware/filesystem/CriFsWebInstaller;

    iput-object p2, p0, Lcom/criware/filesystem/CriFsWebInstaller$1;->val$params:Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 672
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$1;->this$0:Lcom/criware/filesystem/CriFsWebInstaller;

    new-instance v1, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;

    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$1;->this$0:Lcom/criware/filesystem/CriFsWebInstaller;

    invoke-direct {v1, v2}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;-><init>(Lcom/criware/filesystem/CriFsWebInstaller;)V

    invoke-static {v0, v1}, Lcom/criware/filesystem/CriFsWebInstaller;->access$202(Lcom/criware/filesystem/CriFsWebInstaller;Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;)Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;

    .line 673
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$1;->this$0:Lcom/criware/filesystem/CriFsWebInstaller;

    invoke-static {v0}, Lcom/criware/filesystem/CriFsWebInstaller;->access$200(Lcom/criware/filesystem/CriFsWebInstaller;)Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/criware/filesystem/CriFsWebInstaller$1;->val$params:Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;

    aput-object v4, v2, v3

    invoke-virtual {v0, v2}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 674
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$1;->this$0:Lcom/criware/filesystem/CriFsWebInstaller;

    invoke-static {v0, v1}, Lcom/criware/filesystem/CriFsWebInstaller;->access$302(Lcom/criware/filesystem/CriFsWebInstaller;Z)Z

    return-void
.end method

###### Class com.criware.filesystem.CriFsWebInstaller.AnonymousClass2 (com.criware.filesystem.CriFsWebInstaller$2)
.class Lcom/criware/filesystem/CriFsWebInstaller$2;
.super Ljava/lang/Object;
.source "CriFsWebInstaller.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/criware/filesystem/CriFsWebInstaller;->StartTask(Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/criware/filesystem/CriFsWebInstaller;

.field final synthetic val$params:Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;


# direct methods
.method constructor <init>(Lcom/criware/filesystem/CriFsWebInstaller;Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;)V
    .registers 3

    .line 680
    iput-object p1, p0, Lcom/criware/filesystem/CriFsWebInstaller$2;->this$0:Lcom/criware/filesystem/CriFsWebInstaller;

    iput-object p2, p0, Lcom/criware/filesystem/CriFsWebInstaller$2;->val$params:Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 683
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$2;->this$0:Lcom/criware/filesystem/CriFsWebInstaller;

    new-instance v1, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;

    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$2;->this$0:Lcom/criware/filesystem/CriFsWebInstaller;

    invoke-direct {v1, v2}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;-><init>(Lcom/criware/filesystem/CriFsWebInstaller;)V

    invoke-static {v0, v1}, Lcom/criware/filesystem/CriFsWebInstaller;->access$202(Lcom/criware/filesystem/CriFsWebInstaller;Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;)Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;

    .line 684
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$2;->this$0:Lcom/criware/filesystem/CriFsWebInstaller;

    invoke-static {v0}, Lcom/criware/filesystem/CriFsWebInstaller;->access$200(Lcom/criware/filesystem/CriFsWebInstaller;)Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;

    move-result-object v0

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x1

    new-array v3, v2, [Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/criware/filesystem/CriFsWebInstaller$2;->val$params:Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;

    aput-object v5, v3, v4

    invoke-virtual {v0, v1, v3}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 685
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$2;->this$0:Lcom/criware/filesystem/CriFsWebInstaller;

    invoke-static {v0, v2}, Lcom/criware/filesystem/CriFsWebInstaller;->access$302(Lcom/criware/filesystem/CriFsWebInstaller;Z)Z

    return-void
.end method

###### Class com.criware.filesystem.CriFsWebInstaller.AnonymousClass3 (com.criware.filesystem.CriFsWebInstaller$3)
.class synthetic Lcom/criware/filesystem/CriFsWebInstaller$3;
.super Ljava/lang/Object;
.source "CriFsWebInstaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/criware/filesystem/CriFsWebInstaller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$criware$filesystem$CriFsWebInstaller$Status:[I

.field static final synthetic $SwitchMap$com$criware$filesystem$CriFsWebInstaller$TaskStatus:[I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 779
    invoke-static {}, Lcom/criware/filesystem/CriFsWebInstaller$Status;->values()[Lcom/criware/filesystem/CriFsWebInstaller$Status;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/criware/filesystem/CriFsWebInstaller$3;->$SwitchMap$com$criware$filesystem$CriFsWebInstaller$Status:[I

    const/4 v1, 0x1

    :try_start_a
    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Status;->CRIFSWEBINSTALLER_STATUS_STOP:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    invoke-virtual {v2}, Lcom/criware/filesystem/CriFsWebInstaller$Status;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_12} :catch_12

    :catch_12
    const/4 v0, 0x2

    :try_start_13
    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$3;->$SwitchMap$com$criware$filesystem$CriFsWebInstaller$Status:[I

    sget-object v3, Lcom/criware/filesystem/CriFsWebInstaller$Status;->CRIFSWEBINSTALLER_STATUS_BUSY:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    invoke-virtual {v3}, Lcom/criware/filesystem/CriFsWebInstaller$Status;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_13 .. :try_end_1d} :catch_1d

    :catch_1d
    const/4 v2, 0x3

    :try_start_1e
    sget-object v3, Lcom/criware/filesystem/CriFsWebInstaller$3;->$SwitchMap$com$criware$filesystem$CriFsWebInstaller$Status:[I

    sget-object v4, Lcom/criware/filesystem/CriFsWebInstaller$Status;->CRIFSWEBINSTALLER_STATUS_COMPLETE:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    invoke-virtual {v4}, Lcom/criware/filesystem/CriFsWebInstaller$Status;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v3, Lcom/criware/filesystem/CriFsWebInstaller$3;->$SwitchMap$com$criware$filesystem$CriFsWebInstaller$Status:[I

    sget-object v4, Lcom/criware/filesystem/CriFsWebInstaller$Status;->CRIFSWEBINSTALLER_STATUS_ERROR:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    invoke-virtual {v4}, Lcom/criware/filesystem/CriFsWebInstaller$Status;->ordinal()I

    move-result v4

    const/4 v5, 0x4

    aput v5, v3, v4
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    .line 566
    :catch_33
    invoke-static {}, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;->values()[Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lcom/criware/filesystem/CriFsWebInstaller$3;->$SwitchMap$com$criware$filesystem$CriFsWebInstaller$TaskStatus:[I

    :try_start_3c
    sget-object v4, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;->BUSY:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    invoke-virtual {v4}, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_44
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3c .. :try_end_44} :catch_44

    :catch_44
    :try_start_44
    sget-object v1, Lcom/criware/filesystem/CriFsWebInstaller$3;->$SwitchMap$com$criware$filesystem$CriFsWebInstaller$TaskStatus:[I

    sget-object v3, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;->STOP:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    invoke-virtual {v3}, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;->ordinal()I

    move-result v3

    aput v0, v1, v3
    :try_end_4e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_44 .. :try_end_4e} :catch_4e

    :catch_4e
    :try_start_4e
    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller$3;->$SwitchMap$com$criware$filesystem$CriFsWebInstaller$TaskStatus:[I

    sget-object v1, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;->STOPPING:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    invoke-virtual {v1}, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_58
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4e .. :try_end_58} :catch_58

    :catch_58
    return-void
.end method

###### Class com.criware.filesystem.CriFsWebInstaller.AsyncTaskParam (com.criware.filesystem.CriFsWebInstaller$AsyncTaskParam)
.class public Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;
.super Ljava/lang/Object;
.source "CriFsWebInstaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/criware/filesystem/CriFsWebInstaller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AsyncTaskParam"
.end annotation


# instance fields
.field param_contents_size:J

.field param_dst_path:Ljava/lang/String;

.field param_received_size:J

.field param_src_path:Ljava/lang/String;

.field final synthetic this$0:Lcom/criware/filesystem/CriFsWebInstaller;


# direct methods
.method constructor <init>(Lcom/criware/filesystem/CriFsWebInstaller;Ljava/lang/String;Ljava/lang/String;JJ)V
    .registers 8

    .line 106
    iput-object p1, p0, Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;->this$0:Lcom/criware/filesystem/CriFsWebInstaller;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    iput-object p2, p0, Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;->param_src_path:Ljava/lang/String;

    .line 108
    iput-object p3, p0, Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;->param_dst_path:Ljava/lang/String;

    .line 109
    iput-wide p4, p0, Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;->param_contents_size:J

    .line 110
    iput-wide p6, p0, Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;->param_received_size:J

    return-void
.end method

###### Class com.criware.filesystem.CriFsWebInstaller.Config (com.criware.filesystem.CriFsWebInstaller$Config)
.class public Lcom/criware/filesystem/CriFsWebInstaller$Config;
.super Ljava/lang/Object;
.source "CriFsWebInstaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/criware/filesystem/CriFsWebInstaller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Config"
.end annotation


# instance fields
.field allow_insecure_ssl:Z

.field crc_enabled:Z

.field inactive_timeout_sec:I

.field max_request_fields:I

.field num_installers:I

.field proxy_host:Ljava/lang/String;

.field proxy_port:S

.field user_agent:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class com.criware.filesystem.CriFsWebInstaller.Error (com.criware.filesystem.CriFsWebInstaller$Error)
.class public final enum Lcom/criware/filesystem/CriFsWebInstaller$Error;
.super Ljava/lang/Enum;
.source "CriFsWebInstaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/criware/filesystem/CriFsWebInstaller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Error"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/criware/filesystem/CriFsWebInstaller$Error;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/criware/filesystem/CriFsWebInstaller$Error;

.field public static final enum CRIFSWEBINSTALLER_ERROR_CONNECTION:Lcom/criware/filesystem/CriFsWebInstaller$Error;

.field public static final enum CRIFSWEBINSTALLER_ERROR_DNS:Lcom/criware/filesystem/CriFsWebInstaller$Error;

.field public static final enum CRIFSWEBINSTALLER_ERROR_HTTP:Lcom/criware/filesystem/CriFsWebInstaller$Error;

.field public static final enum CRIFSWEBINSTALLER_ERROR_INTERNAL:Lcom/criware/filesystem/CriFsWebInstaller$Error;

.field public static final enum CRIFSWEBINSTALLER_ERROR_LOCALFS:Lcom/criware/filesystem/CriFsWebInstaller$Error;

.field public static final enum CRIFSWEBINSTALLER_ERROR_MEMORY:Lcom/criware/filesystem/CriFsWebInstaller$Error;

.field public static final enum CRIFSWEBINSTALLER_ERROR_NONE:Lcom/criware/filesystem/CriFsWebInstaller$Error;

.field public static final enum CRIFSWEBINSTALLER_ERROR_SSL:Lcom/criware/filesystem/CriFsWebInstaller$Error;

.field public static final enum CRIFSWEBINSTALLER_ERROR_TIMEOUT:Lcom/criware/filesystem/CriFsWebInstaller$Error;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 62
    new-instance v0, Lcom/criware/filesystem/CriFsWebInstaller$Error;

    const-string v1, "CRIFSWEBINSTALLER_ERROR_NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/criware/filesystem/CriFsWebInstaller$Error;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_NONE:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    .line 63
    new-instance v1, Lcom/criware/filesystem/CriFsWebInstaller$Error;

    const-string v2, "CRIFSWEBINSTALLER_ERROR_TIMEOUT"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, v3}, Lcom/criware/filesystem/CriFsWebInstaller$Error;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_TIMEOUT:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    .line 64
    new-instance v2, Lcom/criware/filesystem/CriFsWebInstaller$Error;

    const-string v3, "CRIFSWEBINSTALLER_ERROR_MEMORY"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4, v4}, Lcom/criware/filesystem/CriFsWebInstaller$Error;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_MEMORY:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    .line 65
    new-instance v3, Lcom/criware/filesystem/CriFsWebInstaller$Error;

    const-string v4, "CRIFSWEBINSTALLER_ERROR_LOCALFS"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5, v5}, Lcom/criware/filesystem/CriFsWebInstaller$Error;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_LOCALFS:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    .line 66
    new-instance v4, Lcom/criware/filesystem/CriFsWebInstaller$Error;

    const-string v5, "CRIFSWEBINSTALLER_ERROR_DNS"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6, v6}, Lcom/criware/filesystem/CriFsWebInstaller$Error;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_DNS:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    .line 67
    new-instance v5, Lcom/criware/filesystem/CriFsWebInstaller$Error;

    const-string v6, "CRIFSWEBINSTALLER_ERROR_CONNECTION"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7, v7}, Lcom/criware/filesystem/CriFsWebInstaller$Error;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_CONNECTION:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    .line 68
    new-instance v6, Lcom/criware/filesystem/CriFsWebInstaller$Error;

    const-string v7, "CRIFSWEBINSTALLER_ERROR_SSL"

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8, v8}, Lcom/criware/filesystem/CriFsWebInstaller$Error;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_SSL:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    .line 69
    new-instance v7, Lcom/criware/filesystem/CriFsWebInstaller$Error;

    const-string v8, "CRIFSWEBINSTALLER_ERROR_HTTP"

    const/4 v9, 0x7

    invoke-direct {v7, v8, v9, v9}, Lcom/criware/filesystem/CriFsWebInstaller$Error;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_HTTP:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    .line 70
    new-instance v8, Lcom/criware/filesystem/CriFsWebInstaller$Error;

    const-string v9, "CRIFSWEBINSTALLER_ERROR_INTERNAL"

    const/16 v10, 0x8

    invoke-direct {v8, v9, v10, v10}, Lcom/criware/filesystem/CriFsWebInstaller$Error;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_INTERNAL:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    .line 61
    filled-new-array/range {v0 .. v8}, [Lcom/criware/filesystem/CriFsWebInstaller$Error;

    move-result-object v0

    sput-object v0, Lcom/criware/filesystem/CriFsWebInstaller$Error;->$VALUES:[Lcom/criware/filesystem/CriFsWebInstaller$Error;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 73
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 74
    iput p3, p0, Lcom/criware/filesystem/CriFsWebInstaller$Error;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/criware/filesystem/CriFsWebInstaller$Error;
    .registers 2

    .line 61
    const-class v0, Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/criware/filesystem/CriFsWebInstaller$Error;

    return-object p0
.end method

.method public static values()[Lcom/criware/filesystem/CriFsWebInstaller$Error;
    .registers 1

    .line 61
    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller$Error;->$VALUES:[Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-virtual {v0}, [Lcom/criware/filesystem/CriFsWebInstaller$Error;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/criware/filesystem/CriFsWebInstaller$Error;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .registers 2

    .line 77
    iget v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$Error;->value:I

    return v0
.end method

###### Class com.criware.filesystem.CriFsWebInstaller.Status (com.criware.filesystem.CriFsWebInstaller$Status)
.class public final enum Lcom/criware/filesystem/CriFsWebInstaller$Status;
.super Ljava/lang/Enum;
.source "CriFsWebInstaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/criware/filesystem/CriFsWebInstaller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Status"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/criware/filesystem/CriFsWebInstaller$Status;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/criware/filesystem/CriFsWebInstaller$Status;

.field public static final enum CRIFSWEBINSTALLER_STATUS_BUSY:Lcom/criware/filesystem/CriFsWebInstaller$Status;

.field public static final enum CRIFSWEBINSTALLER_STATUS_COMPLETE:Lcom/criware/filesystem/CriFsWebInstaller$Status;

.field public static final enum CRIFSWEBINSTALLER_STATUS_ERROR:Lcom/criware/filesystem/CriFsWebInstaller$Status;

.field public static final enum CRIFSWEBINSTALLER_STATUS_STOP:Lcom/criware/filesystem/CriFsWebInstaller$Status;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 47
    new-instance v0, Lcom/criware/filesystem/CriFsWebInstaller$Status;

    const-string v1, "CRIFSWEBINSTALLER_STATUS_STOP"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/criware/filesystem/CriFsWebInstaller$Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/criware/filesystem/CriFsWebInstaller$Status;->CRIFSWEBINSTALLER_STATUS_STOP:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    .line 48
    new-instance v1, Lcom/criware/filesystem/CriFsWebInstaller$Status;

    const-string v2, "CRIFSWEBINSTALLER_STATUS_BUSY"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, v3}, Lcom/criware/filesystem/CriFsWebInstaller$Status;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/criware/filesystem/CriFsWebInstaller$Status;->CRIFSWEBINSTALLER_STATUS_BUSY:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    .line 49
    new-instance v2, Lcom/criware/filesystem/CriFsWebInstaller$Status;

    const-string v3, "CRIFSWEBINSTALLER_STATUS_COMPLETE"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4, v4}, Lcom/criware/filesystem/CriFsWebInstaller$Status;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Status;->CRIFSWEBINSTALLER_STATUS_COMPLETE:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    .line 50
    new-instance v3, Lcom/criware/filesystem/CriFsWebInstaller$Status;

    const-string v4, "CRIFSWEBINSTALLER_STATUS_ERROR"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5, v5}, Lcom/criware/filesystem/CriFsWebInstaller$Status;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/criware/filesystem/CriFsWebInstaller$Status;->CRIFSWEBINSTALLER_STATUS_ERROR:Lcom/criware/filesystem/CriFsWebInstaller$Status;

    .line 46
    filled-new-array {v0, v1, v2, v3}, [Lcom/criware/filesystem/CriFsWebInstaller$Status;

    move-result-object v0

    sput-object v0, Lcom/criware/filesystem/CriFsWebInstaller$Status;->$VALUES:[Lcom/criware/filesystem/CriFsWebInstaller$Status;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 53
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 54
    iput p3, p0, Lcom/criware/filesystem/CriFsWebInstaller$Status;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/criware/filesystem/CriFsWebInstaller$Status;
    .registers 2

    .line 46
    const-class v0, Lcom/criware/filesystem/CriFsWebInstaller$Status;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/criware/filesystem/CriFsWebInstaller$Status;

    return-object p0
.end method

.method public static values()[Lcom/criware/filesystem/CriFsWebInstaller$Status;
    .registers 1

    .line 46
    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller$Status;->$VALUES:[Lcom/criware/filesystem/CriFsWebInstaller$Status;

    invoke-virtual {v0}, [Lcom/criware/filesystem/CriFsWebInstaller$Status;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/criware/filesystem/CriFsWebInstaller$Status;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .registers 2

    .line 57
    iget v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$Status;->value:I

    return v0
.end method

###### Class com.criware.filesystem.CriFsWebInstaller.StatusInfo (com.criware.filesystem.CriFsWebInstaller$StatusInfo)
.class public Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;
.super Ljava/lang/Object;
.source "CriFsWebInstaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/criware/filesystem/CriFsWebInstaller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "StatusInfo"
.end annotation


# instance fields
.field contents_size:J

.field error:Lcom/criware/filesystem/CriFsWebInstaller$Error;

.field http_status_code:I

.field received_size:J

.field status:Lcom/criware/filesystem/CriFsWebInstaller$Status;

.field final synthetic this$0:Lcom/criware/filesystem/CriFsWebInstaller;


# direct methods
.method public constructor <init>(Lcom/criware/filesystem/CriFsWebInstaller;)V
    .registers 2

    .line 92
    iput-object p1, p0, Lcom/criware/filesystem/CriFsWebInstaller$StatusInfo;->this$0:Lcom/criware/filesystem/CriFsWebInstaller;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class com.criware.filesystem.CriFsWebInstaller.TaskStatus (com.criware.filesystem.CriFsWebInstaller$TaskStatus)
.class public final enum Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;
.super Ljava/lang/Enum;
.source "CriFsWebInstaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/criware/filesystem/CriFsWebInstaller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TaskStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

.field public static final enum BUSY:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

.field public static final enum STOP:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

.field public static final enum STOPPING:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 147
    new-instance v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    const-string v1, "BUSY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;->BUSY:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    .line 148
    new-instance v1, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    const-string v2, "STOP"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;->STOP:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    .line 149
    new-instance v2, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    const-string v3, "STOPPING"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;->STOPPING:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    .line 146
    filled-new-array {v0, v1, v2}, [Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    move-result-object v0

    sput-object v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;->$VALUES:[Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 146
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;
    .registers 2

    .line 146
    const-class v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    return-object p0
.end method

.method public static values()[Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;
    .registers 1

    .line 146
    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;->$VALUES:[Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    invoke-virtual {v0}, [Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    return-object v0
.end method

###### Class com.criware.filesystem.CriFsWebInstaller.TaskStatusInfo (com.criware.filesystem.CriFsWebInstaller$TaskStatusInfo)
.class public Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;
.super Ljava/lang/Object;
.source "CriFsWebInstaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/criware/filesystem/CriFsWebInstaller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TaskStatusInfo"
.end annotation


# instance fields
.field contents_size:J

.field error:Lcom/criware/filesystem/CriFsWebInstaller$Error;

.field http_status_code:I

.field received_size:J

.field status:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

.field final synthetic this$0:Lcom/criware/filesystem/CriFsWebInstaller;


# direct methods
.method constructor <init>(Lcom/criware/filesystem/CriFsWebInstaller;)V
    .registers 4

    .line 159
    iput-object p1, p0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->this$0:Lcom/criware/filesystem/CriFsWebInstaller;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 160
    sget-object p1, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;->BUSY:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    iput-object p1, p0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->status:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    .line 161
    sget-object p1, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_NONE:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    iput-object p1, p0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->error:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    const/4 p1, -0x1

    .line 162
    iput p1, p0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->http_status_code:I

    const-wide/16 v0, -0x1

    .line 163
    iput-wide v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->contents_size:J

    const-wide/16 v0, 0x0

    .line 164
    iput-wide v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->received_size:J

    return-void
.end method

###### Class com.criware.filesystem.CriFsWebInstaller.WebInstallerTask (com.criware.filesystem.CriFsWebInstaller$WebInstallerTask)
.class Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;
.super Landroid/os/AsyncTask;
.source "CriFsWebInstaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/criware/filesystem/CriFsWebInstaller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WebInstallerTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;",
        "Ljava/lang/Void;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# static fields
.field private static final CONNECT_FAILURE:I = 0x1

.field private static final CONNECT_SUCCESS:I = 0x0

.field private static final MAX_REDIRECT_COUNT:I = 0xa

.field private static final NEEDS_REDIRECT:I = 0x2


# instance fields
.field private http_connection:Ljava/net/HttpURLConnection;

.field private task_dst_path:Ljava/lang/String;

.field private task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

.field private task_src_path:Ljava/lang/String;

.field final synthetic this$0:Lcom/criware/filesystem/CriFsWebInstaller;

.field private tmp_file:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/criware/filesystem/CriFsWebInstaller;)V
    .registers 3

    .line 180
    iput-object p1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->this$0:Lcom/criware/filesystem/CriFsWebInstaller;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 v0, 0x0

    .line 181
    iput-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    .line 182
    new-instance v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    invoke-direct {v0, p1}, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;-><init>(Lcom/criware/filesystem/CriFsWebInstaller;)V

    iput-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    return-void
.end method

.method private declared-synchronized SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V
    .registers 5

    monitor-enter p0

    .line 262
    :try_start_1
    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_CONNECTION:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    if-eq p1, v0, :cond_17

    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_DNS:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    if-ne p1, v0, :cond_a

    goto :goto_17

    .line 265
    :cond_a
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->tmp_file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 266
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->tmp_file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 269
    :cond_17
    :goto_17
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    sget-object v1, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;->STOP:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    iput-object v1, v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->status:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    .line 270
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iput-object p1, v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->error:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    .line 271
    iget-object p1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iput p2, p1, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->http_status_code:I
    :try_end_25
    .catchall {:try_start_1 .. :try_end_25} :catchall_27

    .line 272
    monitor-exit p0

    return-void

    :catchall_27
    move-exception p1

    :try_start_28
    monitor-exit p0
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_27

    throw p1
.end method

.method private task_connect()I
    .registers 8

    const/4 v0, -0x1

    const/4 v1, 0x1

    .line 375
    :try_start_2
    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->connect()V

    .line 387
    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 388
    iget-object v3, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iget-wide v3, v3, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->received_size:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    const/16 v4, 0xc8

    if-lez v3, :cond_26

    if-ne v2, v4, :cond_26

    .line 391
    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_HTTP:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-direct {p0, v2, v0}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    const/16 v2, 0xf

    .line 392
    invoke-static {v2}, Lcom/criware/filesystem/CriFsWebInstaller;->ErrorEntry(I)Z

    return v1

    :cond_26
    if-ne v2, v4, :cond_30

    .line 395
    iget-object v3, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v3

    int-to-long v3, v3

    goto :goto_40

    :cond_30
    const/16 v3, 0xce

    if-ne v2, v3, :cond_4f

    .line 397
    iget-object v3, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v3

    int-to-long v3, v3

    iget-object v5, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iget-wide v5, v5, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->received_size:J

    add-long/2addr v3, v5

    .line 413
    :goto_40
    monitor-enter p0
    :try_end_41
    .catch Ljava/net/UnknownHostException; {:try_start_2 .. :try_end_41} :catch_a5
    .catch Ljava/net/SocketException; {:try_start_2 .. :try_end_41} :catch_9f
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_41} :catch_99
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_2 .. :try_end_41} :catch_93
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_41} :catch_8d
    .catch Ljavax/net/ssl/SSLException; {:try_start_2 .. :try_end_41} :catch_87
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_41} :catch_79

    .line 414
    :try_start_41
    iget-object v5, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iput v2, v5, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->http_status_code:I

    .line 415
    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iput-wide v3, v2, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->contents_size:J

    .line 416
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    :catchall_4c
    move-exception v2

    monitor-exit p0
    :try_end_4e
    .catchall {:try_start_41 .. :try_end_4e} :catchall_4c

    :try_start_4e
    throw v2

    :cond_4f
    const/16 v3, 0x12c

    if-lt v2, v3, :cond_6b

    const/16 v3, 0x133

    if-gt v2, v3, :cond_6b

    const/16 v3, 0x132

    if-eq v2, v3, :cond_6b

    const/16 v3, 0x130

    if-eq v2, v3, :cond_6b

    .line 400
    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    const-string v3, "Location"

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 402
    iput-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_src_path:Ljava/lang/String;

    const/4 v0, 0x2

    return v0

    :cond_6b
    if-ltz v2, :cond_73

    .line 405
    sget-object v3, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_HTTP:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-direct {p0, v3, v2}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    return v1

    .line 410
    :cond_73
    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_CONNECTION:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-direct {p0, v2, v0}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V
    :try_end_78
    .catch Ljava/net/UnknownHostException; {:try_start_4e .. :try_end_78} :catch_a5
    .catch Ljava/net/SocketException; {:try_start_4e .. :try_end_78} :catch_9f
    .catch Ljava/net/SocketTimeoutException; {:try_start_4e .. :try_end_78} :catch_99
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_4e .. :try_end_78} :catch_93
    .catch Ljava/io/FileNotFoundException; {:try_start_4e .. :try_end_78} :catch_8d
    .catch Ljavax/net/ssl/SSLException; {:try_start_4e .. :try_end_78} :catch_87
    .catch Ljava/io/IOException; {:try_start_4e .. :try_end_78} :catch_79

    return v1

    :catch_79
    move-exception v2

    .line 439
    sget-object v3, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_CONNECTION:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-direct {p0, v3, v0}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    const/4 v0, 0x5

    .line 440
    invoke-static {v0}, Lcom/criware/filesystem/CriFsWebInstaller;->ErrorEntry(I)Z

    .line 441
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    return v1

    .line 436
    :catch_87
    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_SSL:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-direct {p0, v2, v0}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    return v1

    .line 433
    :catch_8d
    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_HTTP:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-direct {p0, v2, v0}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    return v1

    .line 427
    :catch_93
    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_SSL:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-direct {p0, v2, v0}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    return v1

    .line 424
    :catch_99
    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_CONNECTION:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-direct {p0, v2, v0}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    return v1

    .line 421
    :catch_9f
    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_CONNECTION:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-direct {p0, v2, v0}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    return v1

    .line 418
    :catch_a5
    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_CONNECTION:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-direct {p0, v2, v0}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    return v1
.end method

.method private task_copyfile()Z
    .registers 13

    const/4 v0, 0x0

    const/4 v1, -0x1

    .line 449
    :try_start_2
    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 450
    new-instance v3, Ljava/io/FileOutputStream;

    iget-object v4, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->tmp_file:Ljava/io/File;

    const/4 v5, 0x1

    invoke-direct {v3, v4, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    const/high16 v4, 0x10000

    .line 452
    new-array v4, v4, [B

    .line 454
    :catch_14
    :goto_14
    invoke-virtual {p0}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->isCancelled()Z

    move-result v6
    :try_end_18
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_18} :catch_ef
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_18} :catch_e9
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_18} :catch_e3
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_18} :catch_d5
    .catchall {:try_start_2 .. :try_end_18} :catchall_d3

    if-nez v6, :cond_62

    .line 456
    :try_start_1a
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v6
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_1e} :catch_5d
    .catch Ljava/lang/NullPointerException; {:try_start_1a .. :try_end_1e} :catch_ef
    .catch Ljava/net/SocketTimeoutException; {:try_start_1a .. :try_end_1e} :catch_e9
    .catch Ljava/io/FileNotFoundException; {:try_start_1a .. :try_end_1e} :catch_e3
    .catchall {:try_start_1a .. :try_end_1e} :catchall_d3

    if-ne v6, v1, :cond_21

    goto :goto_62

    :cond_21
    if-nez v6, :cond_29

    const-wide/16 v6, 0xa

    .line 468
    :try_start_25
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_28
    .catch Ljava/lang/InterruptedException; {:try_start_25 .. :try_end_28} :catch_14
    .catch Ljava/lang/NullPointerException; {:try_start_25 .. :try_end_28} :catch_ef
    .catch Ljava/net/SocketTimeoutException; {:try_start_25 .. :try_end_28} :catch_e9
    .catch Ljava/io/FileNotFoundException; {:try_start_25 .. :try_end_28} :catch_e3
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_28} :catch_d5
    .catchall {:try_start_25 .. :try_end_28} :catchall_d3

    goto :goto_14

    .line 473
    :cond_29
    :try_start_29
    invoke-static {}, Lcom/criware/filesystem/CriFsWebInstaller;->access$000()Lcom/criware/filesystem/CriFsWebInstallerManager;

    move-result-object v7

    iget-boolean v7, v7, Lcom/criware/filesystem/CriFsWebInstallerManager;->crc_enabled:Z
    :try_end_2f
    .catch Ljava/lang/NullPointerException; {:try_start_29 .. :try_end_2f} :catch_ef
    .catch Ljava/net/SocketTimeoutException; {:try_start_29 .. :try_end_2f} :catch_e9
    .catch Ljava/io/FileNotFoundException; {:try_start_29 .. :try_end_2f} :catch_e3
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_2f} :catch_d5
    .catchall {:try_start_29 .. :try_end_2f} :catchall_d3

    if-eqz v7, :cond_46

    .line 476
    :try_start_31
    iget-object v7, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->this$0:Lcom/criware/filesystem/CriFsWebInstaller;

    invoke-static {v7}, Lcom/criware/filesystem/CriFsWebInstaller;->access$100(Lcom/criware/filesystem/CriFsWebInstaller;)Ljava/util/zip/CRC32;

    move-result-object v7

    invoke-virtual {v7, v4, v0, v6}, Ljava/util/zip/CRC32;->update([BII)V
    :try_end_3a
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_31 .. :try_end_3a} :catch_3b
    .catch Ljava/lang/NullPointerException; {:try_start_31 .. :try_end_3a} :catch_ef
    .catch Ljava/net/SocketTimeoutException; {:try_start_31 .. :try_end_3a} :catch_e9
    .catch Ljava/io/FileNotFoundException; {:try_start_31 .. :try_end_3a} :catch_e3
    .catch Ljava/io/IOException; {:try_start_31 .. :try_end_3a} :catch_d5
    .catchall {:try_start_31 .. :try_end_3a} :catchall_d3

    goto :goto_46

    .line 478
    :catch_3b
    :try_start_3b
    sget-object v4, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_INTERNAL:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-direct {p0, v4, v1}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    const/16 v4, 0xd

    .line 479
    invoke-static {v4}, Lcom/criware/filesystem/CriFsWebInstaller;->ErrorEntry(I)Z
    :try_end_45
    .catch Ljava/lang/NullPointerException; {:try_start_3b .. :try_end_45} :catch_ef
    .catch Ljava/net/SocketTimeoutException; {:try_start_3b .. :try_end_45} :catch_e9
    .catch Ljava/io/FileNotFoundException; {:try_start_3b .. :try_end_45} :catch_e3
    .catch Ljava/io/IOException; {:try_start_3b .. :try_end_45} :catch_d5
    .catchall {:try_start_3b .. :try_end_45} :catchall_d3

    goto :goto_62

    .line 485
    :cond_46
    :goto_46
    :try_start_46
    invoke-virtual {v3, v4, v0, v6}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_46 .. :try_end_49} :catch_57
    .catch Ljava/lang/NullPointerException; {:try_start_46 .. :try_end_49} :catch_ef
    .catch Ljava/net/SocketTimeoutException; {:try_start_46 .. :try_end_49} :catch_e9
    .catch Ljava/io/FileNotFoundException; {:try_start_46 .. :try_end_49} :catch_e3
    .catchall {:try_start_46 .. :try_end_49} :catchall_d3

    .line 490
    :try_start_49
    monitor-enter p0
    :try_end_4a
    .catch Ljava/lang/NullPointerException; {:try_start_49 .. :try_end_4a} :catch_ef
    .catch Ljava/net/SocketTimeoutException; {:try_start_49 .. :try_end_4a} :catch_e9
    .catch Ljava/io/FileNotFoundException; {:try_start_49 .. :try_end_4a} :catch_e3
    .catch Ljava/io/IOException; {:try_start_49 .. :try_end_4a} :catch_d5
    .catchall {:try_start_49 .. :try_end_4a} :catchall_d3

    .line 491
    :try_start_4a
    iget-object v7, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iget-wide v8, v7, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->received_size:J

    int-to-long v10, v6

    add-long/2addr v8, v10

    iput-wide v8, v7, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->received_size:J

    .line 492
    monitor-exit p0

    goto :goto_14

    :catchall_54
    move-exception v2

    monitor-exit p0
    :try_end_56
    .catchall {:try_start_4a .. :try_end_56} :catchall_54

    :try_start_56
    throw v2

    .line 487
    :catch_57
    sget-object v4, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_LOCALFS:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-direct {p0, v4, v1}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    goto :goto_62

    .line 458
    :catch_5d
    sget-object v4, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_CONNECTION:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-direct {p0, v4, v1}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V
    :try_end_62
    .catch Ljava/lang/NullPointerException; {:try_start_56 .. :try_end_62} :catch_ef
    .catch Ljava/net/SocketTimeoutException; {:try_start_56 .. :try_end_62} :catch_e9
    .catch Ljava/io/FileNotFoundException; {:try_start_56 .. :try_end_62} :catch_e3
    .catch Ljava/io/IOException; {:try_start_56 .. :try_end_62} :catch_d5
    .catchall {:try_start_56 .. :try_end_62} :catchall_d3

    .line 497
    :cond_62
    :goto_62
    :try_start_62
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_65
    .catch Ljava/io/IOException; {:try_start_62 .. :try_end_65} :catch_65
    .catch Ljava/lang/NullPointerException; {:try_start_62 .. :try_end_65} :catch_ef
    .catch Ljava/net/SocketTimeoutException; {:try_start_62 .. :try_end_65} :catch_e9
    .catch Ljava/io/FileNotFoundException; {:try_start_62 .. :try_end_65} :catch_e3
    .catchall {:try_start_62 .. :try_end_65} :catchall_d3

    .line 501
    :catch_65
    :try_start_65
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_68
    .catch Ljava/io/IOException; {:try_start_65 .. :try_end_68} :catch_68
    .catch Ljava/lang/NullPointerException; {:try_start_65 .. :try_end_68} :catch_ef
    .catch Ljava/net/SocketTimeoutException; {:try_start_65 .. :try_end_68} :catch_e9
    .catch Ljava/io/FileNotFoundException; {:try_start_65 .. :try_end_68} :catch_e3
    .catchall {:try_start_65 .. :try_end_68} :catchall_d3

    .line 505
    :catch_68
    :try_start_68
    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 507
    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iget-object v2, v2, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->error:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    sget-object v3, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_NONE:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    if-eq v2, v3, :cond_88

    .line 508
    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iget-object v2, v2, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->error:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    sget-object v3, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_LOCALFS:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    if-ne v2, v3, :cond_82

    .line 509
    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->tmp_file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_82
    .catch Ljava/lang/NullPointerException; {:try_start_68 .. :try_end_82} :catch_ef
    .catch Ljava/net/SocketTimeoutException; {:try_start_68 .. :try_end_82} :catch_e9
    .catch Ljava/io/FileNotFoundException; {:try_start_68 .. :try_end_82} :catch_e3
    .catch Ljava/io/IOException; {:try_start_68 .. :try_end_82} :catch_d5
    .catchall {:try_start_68 .. :try_end_82} :catchall_d3

    .line 548
    :cond_82
    :goto_82
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    return v0

    .line 514
    :cond_88
    :try_start_88
    invoke-virtual {p0}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->isCancelled()Z

    move-result v2

    if-eqz v2, :cond_94

    .line 515
    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->tmp_file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    goto :goto_82

    .line 518
    :cond_94
    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iget-wide v2, v2, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->received_size:J

    iget-object v4, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iget-wide v6, v4, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->contents_size:J

    cmp-long v2, v2, v6

    if-eqz v2, :cond_b0

    .line 519
    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->tmp_file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 520
    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_INTERNAL:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-direct {p0, v2, v1}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    const/16 v2, 0xe

    .line 521
    invoke-static {v2}, Lcom/criware/filesystem/CriFsWebInstaller;->ErrorEntry(I)Z

    goto :goto_82

    .line 525
    :cond_b0
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_dst_path:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 526
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_c8

    .line 527
    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->tmp_file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 528
    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_LOCALFS:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-direct {p0, v2, v1}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    goto :goto_82

    .line 531
    :cond_c8
    iget-object v3, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->tmp_file:Ljava/io/File;

    invoke-virtual {v3, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_cd
    .catch Ljava/lang/NullPointerException; {:try_start_88 .. :try_end_cd} :catch_ef
    .catch Ljava/net/SocketTimeoutException; {:try_start_88 .. :try_end_cd} :catch_e9
    .catch Ljava/io/FileNotFoundException; {:try_start_88 .. :try_end_cd} :catch_e3
    .catch Ljava/io/IOException; {:try_start_88 .. :try_end_cd} :catch_d5
    .catchall {:try_start_88 .. :try_end_cd} :catchall_d3

    .line 548
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    return v5

    :catchall_d3
    move-exception v0

    goto :goto_f5

    :catch_d5
    move-exception v2

    .line 543
    :try_start_d6
    sget-object v3, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_INTERNAL:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-direct {p0, v3, v1}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    const/4 v1, 0x6

    .line 544
    invoke-static {v1}, Lcom/criware/filesystem/CriFsWebInstaller;->ErrorEntry(I)Z

    .line 545
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_82

    .line 540
    :catch_e3
    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_LOCALFS:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-direct {p0, v2, v1}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    goto :goto_82

    .line 537
    :catch_e9
    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_CONNECTION:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-direct {p0, v2, v1}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    goto :goto_82

    .line 534
    :catch_ef
    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_MEMORY:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    invoke-direct {p0, v2, v1}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V
    :try_end_f4
    .catchall {:try_start_d6 .. :try_end_f4} :catchall_d3

    goto :goto_82

    .line 548
    :goto_f5
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 549
    throw v0
.end method

.method private task_setup()Z
    .registers 8

    const/4 v0, 0x0

    .line 277
    :try_start_1
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_src_path:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "https://"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2f

    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_src_path:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "http://"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2f

    .line 278
    sget-object v1, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_INTERNAL:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iget v2, v2, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->http_status_code:I

    invoke-direct {p0, v1, v2}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    const/4 v1, 0x7

    .line 279
    invoke-static {v1}, Lcom/criware/filesystem/CriFsWebInstaller;->ErrorEntry(I)Z

    return v0

    .line 283
    :cond_2f
    new-instance v1, Ljava/net/URL;

    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_src_path:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 284
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_dst_path:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".tmp"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->tmp_file:Ljava/io/File;
    :try_end_52
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_52} :catch_1eb
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_52} :catch_1dd
    .catch Ljava/net/ProtocolException; {:try_start_1 .. :try_end_52} :catch_1cf
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_52} :catch_1bd

    .line 288
    :try_start_52
    invoke-static {}, Lcom/criware/filesystem/CriFsWebInstaller;->access$000()Lcom/criware/filesystem/CriFsWebInstallerManager;

    move-result-object v2

    iget-object v2, v2, Lcom/criware/filesystem/CriFsWebInstallerManager;->proxy_host:Ljava/lang/String;

    if-eqz v2, :cond_83

    invoke-static {}, Lcom/criware/filesystem/CriFsWebInstaller;->access$000()Lcom/criware/filesystem/CriFsWebInstallerManager;

    move-result-object v2

    iget-short v2, v2, Lcom/criware/filesystem/CriFsWebInstallerManager;->proxy_port:S

    if-eqz v2, :cond_83

    .line 289
    new-instance v2, Ljava/net/Proxy;

    sget-object v3, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    new-instance v4, Ljava/net/InetSocketAddress;

    invoke-static {}, Lcom/criware/filesystem/CriFsWebInstaller;->access$000()Lcom/criware/filesystem/CriFsWebInstallerManager;

    move-result-object v5

    iget-object v5, v5, Lcom/criware/filesystem/CriFsWebInstallerManager;->proxy_host:Ljava/lang/String;

    invoke-static {}, Lcom/criware/filesystem/CriFsWebInstaller;->access$000()Lcom/criware/filesystem/CriFsWebInstallerManager;

    move-result-object v6

    iget-short v6, v6, Lcom/criware/filesystem/CriFsWebInstallerManager;->proxy_port:S

    invoke-direct {v4, v5, v6}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-direct {v2, v3, v4}, Ljava/net/Proxy;-><init>(Ljava/net/Proxy$Type;Ljava/net/SocketAddress;)V

    .line 290
    invoke-virtual {v1, v2}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;

    iput-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    goto :goto_cf

    .line 291
    :cond_83
    invoke-static {}, Lcom/criware/filesystem/CriFsWebInstaller;->access$000()Lcom/criware/filesystem/CriFsWebInstallerManager;

    move-result-object v2

    const-string v3, "http.proxyHost"

    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/criware/filesystem/CriFsWebInstallerManager;->proxy_host:Ljava/lang/String;

    if-eqz v3, :cond_c7

    .line 292
    const-string v2, "http.proxyPort"

    invoke-static {v2}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 293
    invoke-static {}, Lcom/criware/filesystem/CriFsWebInstaller;->access$000()Lcom/criware/filesystem/CriFsWebInstallerManager;

    move-result-object v3

    if-eqz v2, :cond_9e

    goto :goto_a0

    :cond_9e
    const-string v2, "-1"

    :goto_a0
    invoke-static {v2}, Ljava/lang/Short;->parseShort(Ljava/lang/String;)S

    move-result v2

    iput-short v2, v3, Lcom/criware/filesystem/CriFsWebInstallerManager;->proxy_port:S

    .line 294
    new-instance v2, Ljava/net/Proxy;

    sget-object v3, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    new-instance v4, Ljava/net/InetSocketAddress;

    invoke-static {}, Lcom/criware/filesystem/CriFsWebInstaller;->access$000()Lcom/criware/filesystem/CriFsWebInstallerManager;

    move-result-object v5

    iget-object v5, v5, Lcom/criware/filesystem/CriFsWebInstallerManager;->proxy_host:Ljava/lang/String;

    invoke-static {}, Lcom/criware/filesystem/CriFsWebInstaller;->access$000()Lcom/criware/filesystem/CriFsWebInstallerManager;

    move-result-object v6

    iget-short v6, v6, Lcom/criware/filesystem/CriFsWebInstallerManager;->proxy_port:S

    invoke-direct {v4, v5, v6}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-direct {v2, v3, v4}, Ljava/net/Proxy;-><init>(Ljava/net/Proxy$Type;Ljava/net/SocketAddress;)V

    .line 295
    invoke-virtual {v1, v2}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;

    iput-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    goto :goto_cf

    .line 297
    :cond_c7
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;

    iput-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;
    :try_end_cf
    .catch Ljava/lang/IllegalArgumentException; {:try_start_52 .. :try_end_cf} :catch_1ae
    .catch Ljava/lang/NullPointerException; {:try_start_52 .. :try_end_cf} :catch_1eb
    .catch Ljava/net/MalformedURLException; {:try_start_52 .. :try_end_cf} :catch_1dd
    .catch Ljava/net/ProtocolException; {:try_start_52 .. :try_end_cf} :catch_1cf
    .catch Ljava/io/IOException; {:try_start_52 .. :try_end_cf} :catch_1bd

    .line 305
    :goto_cf
    :try_start_cf
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    const-string v2, "GET"

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 306
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v1, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 307
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 308
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    const/16 v3, 0x1388

    invoke-virtual {v1, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 309
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v1, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 310
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    const-string v3, "User-Agent"

    invoke-static {}, Lcom/criware/filesystem/CriFsWebInstaller;->access$000()Lcom/criware/filesystem/CriFsWebInstallerManager;

    move-result-object v4

    iget-object v4, v4, Lcom/criware/filesystem/CriFsWebInstallerManager;->user_agent:Ljava/lang/String;

    invoke-virtual {v1, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    const-string v3, "Accept-Encoding"

    const-string v4, "identity"

    invoke-virtual {v1, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_103
    .catch Ljava/lang/NullPointerException; {:try_start_cf .. :try_end_103} :catch_1eb
    .catch Ljava/net/MalformedURLException; {:try_start_cf .. :try_end_103} :catch_1dd
    .catch Ljava/net/ProtocolException; {:try_start_cf .. :try_end_103} :catch_1cf
    .catch Ljava/io/IOException; {:try_start_cf .. :try_end_103} :catch_1bd

    move v1, v0

    .line 313
    :goto_104
    :try_start_104
    invoke-static {}, Lcom/criware/filesystem/CriFsWebInstaller;->access$000()Lcom/criware/filesystem/CriFsWebInstallerManager;

    move-result-object v3

    iget-object v3, v3, Lcom/criware/filesystem/CriFsWebInstallerManager;->request_headers:Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;

    invoke-virtual {v3}, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;->length()I

    move-result v3

    if-ge v1, v3, :cond_12c

    .line 314
    iget-object v3, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    invoke-static {}, Lcom/criware/filesystem/CriFsWebInstaller;->access$000()Lcom/criware/filesystem/CriFsWebInstallerManager;

    move-result-object v4

    iget-object v4, v4, Lcom/criware/filesystem/CriFsWebInstallerManager;->request_headers:Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;

    invoke-virtual {v4, v1}, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;->getFieldName(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Lcom/criware/filesystem/CriFsWebInstaller;->access$000()Lcom/criware/filesystem/CriFsWebInstallerManager;

    move-result-object v5

    iget-object v5, v5, Lcom/criware/filesystem/CriFsWebInstallerManager;->request_headers:Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;

    invoke-virtual {v5, v1}, Lcom/criware/filesystem/CriFsWebInstallerManager$RequestHeaders;->getValue(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_129
    .catch Ljava/lang/IllegalArgumentException; {:try_start_104 .. :try_end_129} :catch_19f
    .catch Ljava/lang/NullPointerException; {:try_start_104 .. :try_end_129} :catch_1eb
    .catch Ljava/net/MalformedURLException; {:try_start_104 .. :try_end_129} :catch_1dd
    .catch Ljava/net/ProtocolException; {:try_start_104 .. :try_end_129} :catch_1cf
    .catch Ljava/io/IOException; {:try_start_104 .. :try_end_129} :catch_1bd

    add-int/lit8 v1, v1, 0x1

    goto :goto_104

    .line 322
    :cond_12c
    :try_start_12c
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iget-wide v3, v1, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->contents_size:J

    const-wide/16 v5, -0x1

    cmp-long v1, v3, v5

    if-eqz v1, :cond_191

    .line 323
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->tmp_file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_14d

    const/16 v1, 0x8

    .line 324
    invoke-static {v1}, Lcom/criware/filesystem/CriFsWebInstaller;->ErrorEntry(I)Z

    .line 325
    sget-object v1, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_LOCALFS:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iget v2, v2, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->http_status_code:I

    invoke-direct {p0, v1, v2}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    return v0

    .line 328
    :cond_14d
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->tmp_file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v3

    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iget-wide v5, v1, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->received_size:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_16a

    const/16 v1, 0x9

    .line 329
    invoke-static {v1}, Lcom/criware/filesystem/CriFsWebInstaller;->ErrorEntry(I)Z

    .line 330
    sget-object v1, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_INTERNAL:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iget v2, v2, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->http_status_code:I

    invoke-direct {p0, v1, v2}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    return v0

    .line 333
    :cond_16a
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    const-string v3, "Range"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bytes="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->tmp_file:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_19e

    .line 335
    :cond_191
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->tmp_file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_19e

    .line 336
    iget-object v1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->tmp_file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_19e
    :goto_19e
    return v2

    .line 317
    :catch_19f
    sget-object v1, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_INTERNAL:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iget v2, v2, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->http_status_code:I

    invoke-direct {p0, v1, v2}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    const/16 v1, 0xc

    .line 318
    invoke-static {v1}, Lcom/criware/filesystem/CriFsWebInstaller;->ErrorEntry(I)Z

    return v0

    .line 300
    :catch_1ae
    sget-object v1, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_INTERNAL:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iget v2, v2, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->http_status_code:I

    invoke-direct {p0, v1, v2}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    const/16 v1, 0xb

    .line 301
    invoke-static {v1}, Lcom/criware/filesystem/CriFsWebInstaller;->ErrorEntry(I)Z
    :try_end_1bc
    .catch Ljava/lang/NullPointerException; {:try_start_12c .. :try_end_1bc} :catch_1eb
    .catch Ljava/net/MalformedURLException; {:try_start_12c .. :try_end_1bc} :catch_1dd
    .catch Ljava/net/ProtocolException; {:try_start_12c .. :try_end_1bc} :catch_1cf
    .catch Ljava/io/IOException; {:try_start_12c .. :try_end_1bc} :catch_1bd

    return v0

    :catch_1bd
    move-exception v1

    .line 362
    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_INTERNAL:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    iget-object v3, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iget v3, v3, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->http_status_code:I

    invoke-direct {p0, v2, v3}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    const/4 v2, 0x4

    .line 363
    invoke-static {v2}, Lcom/criware/filesystem/CriFsWebInstaller;->ErrorEntry(I)Z

    .line 364
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    return v0

    :catch_1cf
    move-exception v1

    .line 358
    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_CONNECTION:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    iget-object v3, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iget v3, v3, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->http_status_code:I

    invoke-direct {p0, v2, v3}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    .line 359
    invoke-virtual {v1}, Ljava/net/ProtocolException;->printStackTrace()V

    return v0

    :catch_1dd
    move-exception v1

    .line 354
    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_DNS:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    iget-object v3, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iget v3, v3, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->http_status_code:I

    invoke-direct {p0, v2, v3}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    .line 355
    invoke-virtual {v1}, Ljava/net/MalformedURLException;->printStackTrace()V

    return v0

    :catch_1eb
    move-exception v1

    .line 350
    sget-object v2, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_MEMORY:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    iget-object v3, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iget v3, v3, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->http_status_code:I

    invoke-direct {p0, v2, v3}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    .line 351
    invoke-virtual {v1}, Ljava/lang/NullPointerException;->printStackTrace()V

    return v0
.end method


# virtual methods
.method public Cancel()V
    .registers 3

    const/4 v0, 0x1

    .line 251
    invoke-virtual {p0, v0}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->cancel(Z)Z

    .line 252
    monitor-enter p0

    .line 253
    :try_start_5
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    sget-object v1, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;->STOPPING:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    iput-object v1, v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->status:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    .line 254
    monitor-exit p0

    return-void

    :catchall_d
    move-exception v0

    monitor-exit p0
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_d

    throw v0
.end method

.method public declared-synchronized GetTaskStatusInfo()Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;
    .registers 2

    monitor-enter p0

    .line 258
    :try_start_1
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method protected varargs doInBackground([Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;)Ljava/lang/Boolean;
    .registers 7

    const/4 v0, 0x0

    .line 208
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 189
    aget-object v2, p1, v0

    iget-object v2, v2, Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;->param_src_path:Ljava/lang/String;

    iput-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_src_path:Ljava/lang/String;

    .line 190
    aget-object v2, p1, v0

    iget-object v2, v2, Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;->param_dst_path:Ljava/lang/String;

    iput-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_dst_path:Ljava/lang/String;

    .line 191
    monitor-enter p0

    .line 192
    :try_start_12
    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    aget-object v3, p1, v0

    iget-wide v3, v3, Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;->param_contents_size:J

    iput-wide v3, v2, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->contents_size:J

    .line 193
    iget-object v2, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    aget-object p1, p1, v0

    iget-wide v3, p1, Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;->param_received_size:J

    iput-wide v3, v2, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->received_size:J

    .line 194
    monitor-exit p0
    :try_end_23
    .catchall {:try_start_12 .. :try_end_23} :catchall_85

    .line 198
    :cond_23
    invoke-direct {p0}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_setup()Z

    move-result p1

    if-nez p1, :cond_31

    .line 199
    iget-object p1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    if-eqz p1, :cond_30

    .line 200
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_30
    return-object v1

    .line 205
    :cond_31
    invoke-virtual {p0}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->isCancelled()Z

    move-result p1

    if-eqz p1, :cond_42

    .line 206
    iget-object p1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->tmp_file:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 207
    iget-object p1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v1

    .line 211
    :cond_42
    invoke-direct {p0}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_connect()I

    move-result p1

    const/4 v2, 0x2

    if-ne p1, v2, :cond_50

    .line 213
    iget-object v3, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    add-int/lit8 v0, v0, 0x1

    :cond_50
    const/16 v3, 0xa

    if-le v0, v3, :cond_63

    .line 217
    sget-object p1, Lcom/criware/filesystem/CriFsWebInstaller$Error;->CRIFSWEBINSTALLER_ERROR_INTERNAL:Lcom/criware/filesystem/CriFsWebInstaller$Error;

    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    iget v0, v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->http_status_code:I

    invoke-direct {p0, p1, v0}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->SetError(Lcom/criware/filesystem/CriFsWebInstaller$Error;I)V

    const/16 p1, 0x10

    .line 218
    invoke-static {p1}, Lcom/criware/filesystem/CriFsWebInstaller;->ErrorEntry(I)Z

    return-object v1

    :cond_63
    if-eq p1, v2, :cond_23

    const/4 v0, 0x1

    if-ne p1, v0, :cond_6e

    .line 224
    iget-object p1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->http_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v1

    .line 228
    :cond_6e
    invoke-direct {p0}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_copyfile()Z

    move-result p1

    if-nez p1, :cond_75

    return-object v1

    .line 231
    :cond_75
    monitor-enter p0

    .line 232
    :try_start_76
    iget-object p1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    sget-object v1, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;->STOP:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    iput-object v1, p1, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->status:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    .line 233
    monitor-exit p0
    :try_end_7d
    .catchall {:try_start_76 .. :try_end_7d} :catchall_82

    .line 234
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :catchall_82
    move-exception p1

    .line 233
    :try_start_83
    monitor-exit p0
    :try_end_84
    .catchall {:try_start_83 .. :try_end_84} :catchall_82

    throw p1

    :catchall_85
    move-exception p1

    .line 194
    :try_start_86
    monitor-exit p0
    :try_end_87
    .catchall {:try_start_86 .. :try_end_87} :catchall_85

    throw p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 168
    check-cast p1, [Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;

    invoke-virtual {p0, p1}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->doInBackground([Lcom/criware/filesystem/CriFsWebInstaller$AsyncTaskParam;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected onCancelled()V
    .registers 3

    .line 245
    monitor-enter p0

    .line 246
    :try_start_1
    iget-object v0, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    sget-object v1, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;->STOP:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    iput-object v1, v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->status:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    .line 247
    monitor-exit p0

    return-void

    :catchall_9
    move-exception v0

    monitor-exit p0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_9

    throw v0
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .registers 3

    .line 239
    monitor-enter p0

    .line 240
    :try_start_1
    iget-object p1, p0, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->task_internal_info:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;

    sget-object v0, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;->STOP:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    iput-object v0, p1, Lcom/criware/filesystem/CriFsWebInstaller$TaskStatusInfo;->status:Lcom/criware/filesystem/CriFsWebInstaller$TaskStatus;

    .line 241
    monitor-exit p0

    return-void

    :catchall_9
    move-exception p1

    monitor-exit p0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_9

    throw p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2

    .line 168
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/criware/filesystem/CriFsWebInstaller$WebInstallerTask;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method
