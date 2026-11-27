###### Class com.unity3d.player.C0117w (com.unity3d.player.w)
.class public final Lcom/unity3d/player/w;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static B:Landroid/hardware/camera2/CameraManager;

.field private static C:[Ljava/lang/String;

.field private static D:Ljava/util/concurrent/Semaphore;


# instance fields
.field private A:I

.field private a:Lcom/unity3d/player/a/b;

.field private b:Landroid/hardware/camera2/CameraDevice;

.field private c:Landroid/os/HandlerThread;

.field private d:Landroid/os/Handler;

.field private e:Landroid/graphics/Rect;

.field private f:Landroid/graphics/Rect;

.field private g:I

.field private h:I

.field private i:F

.field private j:F

.field private k:I

.field private l:I

.field private m:Z

.field private n:Landroid/util/Range;

.field private o:Landroid/media/ImageReader;

.field private p:Landroid/media/Image;

.field private q:Landroid/hardware/camera2/CaptureRequest$Builder;

.field private r:Landroid/hardware/camera2/CameraCaptureSession;

.field private s:Ljava/lang/Object;

.field private t:I

.field private u:Landroid/graphics/SurfaceTexture;

.field private v:Landroid/view/Surface;

.field private w:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

.field private final x:Landroid/hardware/camera2/CameraDevice$StateCallback;

.field private final y:Landroid/media/ImageReader$OnImageAvailableListener;

.field private final z:Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# direct methods
.method static bridge synthetic -$$Nest$fgeta(Lcom/unity3d/player/w;)Lcom/unity3d/player/a/b;
    .registers 1

    iget-object p0, p0, Lcom/unity3d/player/w;->a:Lcom/unity3d/player/a/b;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetb(Lcom/unity3d/player/w;)Landroid/hardware/camera2/CameraDevice;
    .registers 1

    iget-object p0, p0, Lcom/unity3d/player/w;->b:Landroid/hardware/camera2/CameraDevice;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetn(Lcom/unity3d/player/w;)Landroid/util/Range;
    .registers 1

    iget-object p0, p0, Lcom/unity3d/player/w;->n:Landroid/util/Range;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetp(Lcom/unity3d/player/w;)Landroid/media/Image;
    .registers 1

    iget-object p0, p0, Lcom/unity3d/player/w;->p:Landroid/media/Image;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetq(Lcom/unity3d/player/w;)Landroid/hardware/camera2/CaptureRequest$Builder;
    .registers 1

    iget-object p0, p0, Lcom/unity3d/player/w;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgets(Lcom/unity3d/player/w;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Lcom/unity3d/player/w;->s:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetv(Lcom/unity3d/player/w;)Landroid/view/Surface;
    .registers 1

    iget-object p0, p0, Lcom/unity3d/player/w;->v:Landroid/view/Surface;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputb(Lcom/unity3d/player/w;Landroid/hardware/camera2/CameraDevice;)V
    .registers 2

    iput-object p1, p0, Lcom/unity3d/player/w;->b:Landroid/hardware/camera2/CameraDevice;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputp(Lcom/unity3d/player/w;Landroid/media/Image;)V
    .registers 2

    iput-object p1, p0, Lcom/unity3d/player/w;->p:Landroid/media/Image;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputq(Lcom/unity3d/player/w;Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .registers 2

    iput-object p1, p0, Lcom/unity3d/player/w;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputr(Lcom/unity3d/player/w;Landroid/hardware/camera2/CameraCaptureSession;)V
    .registers 2

    iput-object p1, p0, Lcom/unity3d/player/w;->r:Landroid/hardware/camera2/CameraCaptureSession;

    return-void
.end method

.method static bridge synthetic -$$Nest$ma(Lcom/unity3d/player/w;Landroid/hardware/camera2/CameraDevice;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/unity3d/player/w;->a(Landroid/hardware/camera2/CameraDevice;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$ma(Lcom/unity3d/player/w;Ljava/lang/Object;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/unity3d/player/w;->a(Ljava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mg(Lcom/unity3d/player/w;)V
    .registers 1

    invoke-direct {p0}, Lcom/unity3d/player/w;->g()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetD()Ljava/util/concurrent/Semaphore;
    .registers 1

    sget-object v0, Lcom/unity3d/player/w;->D:Ljava/util/concurrent/Semaphore;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/util/concurrent/Semaphore;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    sput-object v0, Lcom/unity3d/player/w;->D:Ljava/util/concurrent/Semaphore;

    return-void
.end method

.method protected constructor <init>(Lcom/unity3d/player/a/b;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/unity3d/player/w;->a:Lcom/unity3d/player/a/b;

    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lcom/unity3d/player/w;->i:F

    iput v1, p0, Lcom/unity3d/player/w;->j:F

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/unity3d/player/w;->m:Z

    iput-object v0, p0, Lcom/unity3d/player/w;->o:Landroid/media/ImageReader;

    iput-object v0, p0, Lcom/unity3d/player/w;->r:Landroid/hardware/camera2/CameraCaptureSession;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/unity3d/player/w;->s:Ljava/lang/Object;

    iput-object v0, p0, Lcom/unity3d/player/w;->v:Landroid/view/Surface;

    const/4 v0, 0x3

    iput v0, p0, Lcom/unity3d/player/w;->A:I

    new-instance v0, Lcom/unity3d/player/r;

    invoke-direct {v0, p0}, Lcom/unity3d/player/r;-><init>(Lcom/unity3d/player/w;)V

    iput-object v0, p0, Lcom/unity3d/player/w;->w:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    new-instance v0, Lcom/unity3d/player/t;

    invoke-direct {v0, p0}, Lcom/unity3d/player/t;-><init>(Lcom/unity3d/player/w;)V

    iput-object v0, p0, Lcom/unity3d/player/w;->x:Landroid/hardware/camera2/CameraDevice$StateCallback;

    new-instance v0, Lcom/unity3d/player/u;

    invoke-direct {v0, p0}, Lcom/unity3d/player/u;-><init>(Lcom/unity3d/player/w;)V

    iput-object v0, p0, Lcom/unity3d/player/w;->y:Landroid/media/ImageReader$OnImageAvailableListener;

    new-instance v0, Lcom/unity3d/player/v;

    invoke-direct {v0, p0}, Lcom/unity3d/player/v;-><init>(Lcom/unity3d/player/w;)V

    iput-object v0, p0, Lcom/unity3d/player/w;->z:Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;

    iput-object p1, p0, Lcom/unity3d/player/w;->a:Lcom/unity3d/player/a/b;

    invoke-direct {p0}, Lcom/unity3d/player/w;->e()V

    return-void
.end method

.method public static a(Landroid/content/Context;)I
    .registers 1

    invoke-static {p0}, Lcom/unity3d/player/w;->b(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p0

    array-length p0, p0

    return p0
.end method

.method public static a(Landroid/content/Context;I)I
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Lcom/unity3d/player/w;->c(Landroid/content/Context;)Landroid/hardware/camera2/CameraManager;

    move-result-object v1

    invoke-static {p0}, Lcom/unity3d/player/w;->b(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p0

    aget-object p0, p0, p1

    invoke-virtual {v1, p0}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_FOCAL_LENGTHS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PHYSICAL_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/SizeF;

    array-length v1, p1

    if-lez v1, :cond_42

    aget p1, p1, v0

    const/high16 v1, 0x42100000    # 36.0f

    mul-float/2addr p1, v1

    invoke-virtual {p0}, Landroid/util/SizeF;->getWidth()F

    move-result p0
    :try_end_2b
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1 .. :try_end_2b} :catch_2e

    div-float/2addr p1, p0

    float-to-int p0, p1

    return p0

    :catch_2e
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Camera2: CameraAccessException "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x6

    invoke-static {p1, p0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    :cond_42
    return v0
.end method

.method private a(Landroid/hardware/camera2/CameraDevice;)V
    .registers 4

    iget-object v0, p0, Lcom/unity3d/player/w;->s:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_4
    iput-object v1, p0, Lcom/unity3d/player/w;->r:Landroid/hardware/camera2/CameraCaptureSession;

    monitor-exit v0
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_d

    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    iput-object v1, p0, Lcom/unity3d/player/w;->b:Landroid/hardware/camera2/CameraDevice;

    return-void

    :catchall_d
    move-exception p1

    :try_start_e
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    throw p1
.end method

.method private a(Ljava/lang/Object;)V
    .registers 7

    const-string v0, "Camera2: CameraAccessException "

    const-string v1, "Focus"

    if-ne p1, v1, :cond_49

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/unity3d/player/w;->m:Z

    iget-object v1, p0, Lcom/unity3d/player/w;->s:Ljava/lang/Object;

    monitor-enter v1

    :try_start_c
    iget-object v2, p0, Lcom/unity3d/player/w;->r:Landroid/hardware/camera2/CameraCaptureSession;
    :try_end_e
    .catchall {:try_start_c .. :try_end_e} :catchall_46

    if-eqz v2, :cond_44

    :try_start_10
    iget-object v2, p0, Lcom/unity3d/player/w;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, v3, p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/unity3d/player/w;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    const-string v2, "Regular"

    invoke-virtual {p1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/unity3d/player/w;->r:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v2, p0, Lcom/unity3d/player/w;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v2

    iget-object v3, p0, Lcom/unity3d/player/w;->w:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    iget-object v4, p0, Lcom/unity3d/player/w;->d:Landroid/os/Handler;

    invoke-virtual {p1, v2, v3, v4}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    :try_end_31
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_10 .. :try_end_31} :catch_32
    .catchall {:try_start_10 .. :try_end_31} :catchall_46

    goto :goto_44

    :catch_32
    move-exception p1

    :try_start_33
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x6

    invoke-static {v0, p1}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    :cond_44
    :goto_44
    monitor-exit v1

    goto :goto_5c

    :catchall_46
    move-exception p1

    monitor-exit v1
    :try_end_48
    .catchall {:try_start_33 .. :try_end_48} :catchall_46

    throw p1

    :cond_49
    const-string v0, "Cancel focus"

    if-ne p1, v0, :cond_5c

    iget-object p1, p0, Lcom/unity3d/player/w;->s:Ljava/lang/Object;

    monitor-enter p1

    :try_start_50
    iget-object v0, p0, Lcom/unity3d/player/w;->r:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v0, :cond_57

    invoke-direct {p0}, Lcom/unity3d/player/w;->g()V

    :cond_57
    monitor-exit p1

    goto :goto_5c

    :catchall_59
    move-exception v0

    monitor-exit p1
    :try_end_5b
    .catchall {:try_start_50 .. :try_end_5b} :catchall_59

    throw v0

    :cond_5c
    :goto_5c
    return-void
.end method

.method private b()V
    .registers 7

    const/4 v0, 0x6

    :try_start_1
    sget-object v1, Lcom/unity3d/player/w;->D:Ljava/util/concurrent/Semaphore;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x4

    invoke-virtual {v1, v3, v4, v2}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result v1

    const/4 v5, 0x5

    if-nez v1, :cond_14

    const-string v1, "Camera2: Timeout waiting to lock camera for closing."

    invoke-static {v5, v1}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V
    :try_end_13
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_13} :catch_43

    return-void

    :cond_14
    iget-object v1, p0, Lcom/unity3d/player/w;->b:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {v1}, Landroid/hardware/camera2/CameraDevice;->close()V

    :try_start_19
    sget-object v1, Lcom/unity3d/player/w;->D:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v1, v3, v4, v2}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result v1

    if-nez v1, :cond_3a

    const-string v1, "Camera2: Timeout waiting to close camera."

    invoke-static {v5, v1}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V
    :try_end_26
    .catch Ljava/lang/InterruptedException; {:try_start_19 .. :try_end_26} :catch_27

    goto :goto_3a

    :catch_27
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Camera2: Interrupted while waiting to close camera "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    :cond_3a
    :goto_3a
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/unity3d/player/w;->b:Landroid/hardware/camera2/CameraDevice;

    sget-object v0, Lcom/unity3d/player/w;->D:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    return-void

    :catch_43
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Camera2: Interrupted while trying to lock camera for closing "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    return-void
.end method

.method public static b(Landroid/content/Context;I)[I
    .registers 5

    const/4 v0, 0x6

    const/4 v1, 0x0

    :try_start_2
    invoke-static {p0}, Lcom/unity3d/player/w;->c(Landroid/content/Context;)Landroid/hardware/camera2/CameraManager;

    move-result-object v2

    invoke-static {p0}, Lcom/unity3d/player/w;->b(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p0

    aget-object p0, p0, p1

    invoke-virtual {v2, p0}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0
    :try_end_10
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_2 .. :try_end_10} :catch_51

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/params/StreamConfigurationMap;

    if-nez p0, :cond_21

    const-string p0, "Camera2: configuration map is not available."

    invoke-static {v0, p0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    :cond_1f
    :goto_1f
    move-object p0, v1

    goto :goto_2d

    :cond_21
    const/16 p1, 0x23

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    move-result-object p0

    if-eqz p0, :cond_1f

    array-length p1, p0

    if-nez p1, :cond_2d

    goto :goto_1f

    :cond_2d
    :goto_2d
    if-eqz p0, :cond_50

    .line 0
    array-length p1, p0

    mul-int/lit8 p1, p1, 0x2

    new-array p1, p1, [I

    const/4 v0, 0x0

    :goto_35
    array-length v1, p0

    if-ge v0, v1, :cond_4f

    mul-int/lit8 v1, v0, 0x2

    aget-object v2, p0, v0

    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v2

    aput v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    aget-object v2, p0, v0

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    aput v2, p1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_35

    :cond_4f
    return-object p1

    :cond_50
    return-object v1

    :catch_51
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Camera2: CameraAccessException "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    return-object v1
.end method

.method private static b(Landroid/content/Context;)[Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/unity3d/player/w;->C:[Ljava/lang/String;

    if-nez v0, :cond_28

    :try_start_4
    invoke-static {p0}, Lcom/unity3d/player/w;->c(Landroid/content/Context;)Landroid/hardware/camera2/CameraManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/unity3d/player/w;->C:[Ljava/lang/String;
    :try_end_e
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_4 .. :try_end_e} :catch_f

    goto :goto_28

    :catch_f
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Camera2: CameraAccessException "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x6

    invoke-static {v0, p0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/String;

    sput-object p0, Lcom/unity3d/player/w;->C:[Ljava/lang/String;

    :cond_28
    :goto_28
    sget-object p0, Lcom/unity3d/player/w;->C:[Ljava/lang/String;

    return-object p0
.end method

.method public static c(Landroid/content/Context;I)I
    .registers 3

    :try_start_0
    invoke-static {p0}, Lcom/unity3d/player/w;->c(Landroid/content/Context;)Landroid/hardware/camera2/CameraManager;

    move-result-object v0

    invoke-static {p0}, Lcom/unity3d/player/w;->b(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p0

    aget-object p0, p0, p1

    invoke-virtual {v0, p0}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_ORIENTATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_1a
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_1a} :catch_1b

    return p0

    :catch_1b
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Camera2: CameraAccessException "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x6

    invoke-static {p1, p0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private static c(Landroid/content/Context;)Landroid/hardware/camera2/CameraManager;
    .registers 2

    sget-object v0, Lcom/unity3d/player/w;->B:Landroid/hardware/camera2/CameraManager;

    if-nez v0, :cond_e

    const-string v0, "camera"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraManager;

    sput-object p0, Lcom/unity3d/player/w;->B:Landroid/hardware/camera2/CameraManager;

    :cond_e
    sget-object p0, Lcom/unity3d/player/w;->B:Landroid/hardware/camera2/CameraManager;

    return-object p0
.end method

.method public static d(Landroid/content/Context;I)Z
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Lcom/unity3d/player/w;->c(Landroid/content/Context;)Landroid/hardware/camera2/CameraManager;

    move-result-object v1

    invoke-static {p0}, Lcom/unity3d/player/w;->b(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p0

    aget-object p0, p0, p1

    invoke-virtual {v1, p0}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_MAX_REGIONS_AF:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_1b
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1 .. :try_end_1b} :catch_1f

    if-lez p0, :cond_1e

    const/4 v0, 0x1

    :cond_1e
    return v0

    :catch_1f
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Camera2: CameraAccessException "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x6

    invoke-static {p1, p0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    return v0
.end method

.method private e()V
    .registers 3

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "CameraBackground"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/unity3d/player/w;->c:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/unity3d/player/w;->c:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/unity3d/player/w;->d:Landroid/os/Handler;

    return-void
.end method

.method public static e(Landroid/content/Context;I)Z
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Lcom/unity3d/player/w;->c(Landroid/content/Context;)Landroid/hardware/camera2/CameraManager;

    move-result-object v1

    invoke-static {p0}, Lcom/unity3d/player/w;->b(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p0

    aget-object p0, p0, p1

    invoke-virtual {v1, p0}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_1b
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1 .. :try_end_1b} :catch_1f

    if-nez p0, :cond_1e

    const/4 v0, 0x1

    :cond_1e
    return v0

    :catch_1f
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Camera2: CameraAccessException "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x6

    invoke-static {p1, p0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    return v0
.end method

.method private f()V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/unity3d/player/w;->r:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v0, :cond_4a

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCaptureSession;->stopRepeating()V

    iget-object v0, p0, Lcom/unity3d/player/w;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/unity3d/player/w;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/unity3d/player/w;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    const-string v1, "Cancel focus"

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->setTag(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/unity3d/player/w;->r:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v1, p0, Lcom/unity3d/player/w;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v1

    iget-object v2, p0, Lcom/unity3d/player/w;->w:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    iget-object v3, p0, Lcom/unity3d/player/w;->d:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/camera2/CameraCaptureSession;->capture(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    :try_end_35
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_35} :catch_36

    goto :goto_4a

    :catch_36
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Camera2: CameraAccessException "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    invoke-static {v1, v0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    :cond_4a
    :goto_4a
    return-void
.end method

.method private g()V
    .registers 14

    :try_start_0
    iget v0, p0, Lcom/unity3d/player/w;->h:I

    if-eqz v0, :cond_bc

    iget v0, p0, Lcom/unity3d/player/w;->i:F

    const/4 v1, 0x0

    cmpg-float v2, v0, v1

    if-ltz v2, :cond_bc

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_bc

    iget v0, p0, Lcom/unity3d/player/w;->j:F

    cmpg-float v1, v0, v1

    if-ltz v1, :cond_bc

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1d

    goto/16 :goto_bc

    :cond_1d
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/unity3d/player/w;->m:Z

    iget-object v1, p0, Lcom/unity3d/player/w;->f:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget v2, p0, Lcom/unity3d/player/w;->k:I

    mul-int/lit8 v3, v2, 0x2

    sub-int/2addr v1, v3

    int-to-float v1, v1

    iget v3, p0, Lcom/unity3d/player/w;->i:F

    mul-float/2addr v1, v3

    int-to-float v2, v2

    add-float/2addr v1, v2

    float-to-int v1, v1

    iget-object v2, p0, Lcom/unity3d/player/w;->f:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    iget v3, p0, Lcom/unity3d/player/w;->l:I

    mul-int/lit8 v4, v3, 0x2

    sub-int/2addr v2, v4

    int-to-double v4, v2

    iget v2, p0, Lcom/unity3d/player/w;->j:F

    float-to-double v6, v2

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v8, v6

    mul-double/2addr v8, v4

    int-to-double v2, v3

    add-double/2addr v8, v2

    double-to-int v2, v8

    iget v3, p0, Lcom/unity3d/player/w;->g:I

    add-int/2addr v3, v0

    iget-object v4, p0, Lcom/unity3d/player/w;->f:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    iget v5, p0, Lcom/unity3d/player/w;->g:I

    sub-int/2addr v4, v5

    sub-int/2addr v4, v0

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v3, p0, Lcom/unity3d/player/w;->g:I

    add-int/2addr v3, v0

    iget-object v4, p0, Lcom/unity3d/player/w;->f:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    iget v5, p0, Lcom/unity3d/player/w;->g:I

    sub-int/2addr v4, v5

    sub-int/2addr v4, v0

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget-object v3, p0, Lcom/unity3d/player/w;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_REGIONS:Landroid/hardware/camera2/CaptureRequest$Key;

    new-array v5, v0, [Landroid/hardware/camera2/params/MeteringRectangle;

    new-instance v12, Landroid/hardware/camera2/params/MeteringRectangle;

    iget v6, p0, Lcom/unity3d/player/w;->g:I

    sub-int v7, v1, v6

    sub-int v8, v2, v6

    mul-int/lit8 v10, v6, 0x2

    const/16 v11, 0x3e7

    move-object v6, v12

    move v9, v10

    invoke-direct/range {v6 .. v11}, Landroid/hardware/camera2/params/MeteringRectangle;-><init>(IIIII)V

    const/4 v1, 0x0

    aput-object v12, v5, v1

    invoke-virtual {v3, v4, v5}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/unity3d/player/w;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/unity3d/player/w;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/unity3d/player/w;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    const-string v1, "Focus"

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->setTag(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/unity3d/player/w;->r:Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v1, p0, Lcom/unity3d/player/w;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v1

    iget-object v2, p0, Lcom/unity3d/player/w;->w:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    iget-object v3, p0, Lcom/unity3d/player/w;->d:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/camera2/CameraCaptureSession;->capture(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    goto :goto_f5

    :cond_bc
    :goto_bc
    iget-object v0, p0, Lcom/unity3d/player/w;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/unity3d/player/w;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    const-string v1, "Regular"

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->setTag(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/unity3d/player/w;->r:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v0, :cond_f5

    iget-object v1, p0, Lcom/unity3d/player/w;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v1

    iget-object v2, p0, Lcom/unity3d/player/w;->w:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    iget-object v3, p0, Lcom/unity3d/player/w;->d:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    :try_end_e0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_e0} :catch_e1

    goto :goto_f5

    :catch_e1
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Camera2: CameraAccessException "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    invoke-static {v1, v0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    :cond_f5
    :goto_f5
    return-void
.end method


# virtual methods
.method public final a()V
    .registers 5

    iget-object v0, p0, Lcom/unity3d/player/w;->b:Landroid/hardware/camera2/CameraDevice;

    const/4 v1, 0x0

    if-eqz v0, :cond_23

    invoke-virtual {p0}, Lcom/unity3d/player/w;->i()V

    invoke-direct {p0}, Lcom/unity3d/player/w;->b()V

    iput-object v1, p0, Lcom/unity3d/player/w;->w:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    iput-object v1, p0, Lcom/unity3d/player/w;->v:Landroid/view/Surface;

    iput-object v1, p0, Lcom/unity3d/player/w;->u:Landroid/graphics/SurfaceTexture;

    iget-object v0, p0, Lcom/unity3d/player/w;->p:Landroid/media/Image;

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Landroid/media/Image;->close()V

    iput-object v1, p0, Lcom/unity3d/player/w;->p:Landroid/media/Image;

    :cond_1a
    iget-object v0, p0, Lcom/unity3d/player/w;->o:Landroid/media/ImageReader;

    if-eqz v0, :cond_23

    invoke-virtual {v0}, Landroid/media/ImageReader;->close()V

    iput-object v1, p0, Lcom/unity3d/player/w;->o:Landroid/media/ImageReader;

    :cond_23
    iget-object v0, p0, Lcom/unity3d/player/w;->c:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    :try_start_28
    iget-object v0, p0, Lcom/unity3d/player/w;->c:Landroid/os/HandlerThread;

    const-wide/16 v2, 0xfa0

    invoke-virtual {v0, v2, v3}, Ljava/lang/Thread;->join(J)V

    iput-object v1, p0, Lcom/unity3d/player/w;->c:Landroid/os/HandlerThread;

    iput-object v1, p0, Lcom/unity3d/player/w;->d:Landroid/os/Handler;
    :try_end_33
    .catch Ljava/lang/InterruptedException; {:try_start_28 .. :try_end_33} :catch_34

    goto :goto_4d

    :catch_34
    move-exception v0

    iget-object v1, p0, Lcom/unity3d/player/w;->c:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Camera2: Interrupted while waiting for the background thread to finish "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    invoke-static {v1, v0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    :goto_4d
    return-void
.end method

.method public final a(FF)Z
    .registers 4

    iget v0, p0, Lcom/unity3d/player/w;->h:I

    if-lez v0, :cond_27

    iget-boolean v0, p0, Lcom/unity3d/player/w;->m:Z

    if-nez v0, :cond_21

    iput p1, p0, Lcom/unity3d/player/w;->i:F

    iput p2, p0, Lcom/unity3d/player/w;->j:F

    iget-object p1, p0, Lcom/unity3d/player/w;->s:Ljava/lang/Object;

    monitor-enter p1

    :try_start_f
    iget-object p2, p0, Lcom/unity3d/player/w;->r:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz p2, :cond_1b

    iget p2, p0, Lcom/unity3d/player/w;->A:I

    const/4 v0, 0x2

    if-eq p2, v0, :cond_1b

    invoke-direct {p0}, Lcom/unity3d/player/w;->f()V

    :cond_1b
    monitor-exit p1

    const/4 p1, 0x1

    return p1

    :catchall_1e
    move-exception p2

    monitor-exit p1
    :try_end_20
    .catchall {:try_start_f .. :try_end_20} :catchall_1e

    throw p2

    :cond_21
    const/4 p1, 0x5

    const-string p2, "Camera2: Setting manual focus point already started."

    invoke-static {p1, p2}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    :cond_27
    const/4 p1, 0x0

    return p1
.end method

.method public final a(Landroid/content/Context;IIIIILandroid/view/Surface;)Z
    .registers 30

    move-object/from16 v1, p0

    move/from16 v0, p5

    const-string v2, "Camera2: CameraAccessException "

    const/4 v3, 0x6

    :try_start_7
    sget-object v5, Lcom/unity3d/player/w;->B:Landroid/hardware/camera2/CameraManager;

    invoke-static/range {p1 .. p1}, Lcom/unity3d/player/w;->b(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v6

    aget-object v6, v6, p2

    invoke-virtual {v5, v6}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v5
    :try_end_13
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_7 .. :try_end_13} :catch_244

    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->INFO_SUPPORTED_HARDWARE_LEVEL:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v6}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const/4 v7, 0x2

    const/4 v8, 0x5

    if-ne v6, v7, :cond_28

    const-string v6, "Camera2: only LEGACY hardware level is supported."

    invoke-static {v8, v6}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    :cond_28
    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v6}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/hardware/camera2/params/StreamConfigurationMap;

    const/4 v7, 0x0

    if-nez v6, :cond_39

    const-string v6, "Camera2: configuration map is not available."

    invoke-static {v3, v6}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    goto :goto_46

    :cond_39
    const/16 v9, 0x23

    invoke-virtual {v6, v9}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    move-result-object v6

    if-eqz v6, :cond_46

    array-length v9, v6

    if-nez v9, :cond_45

    goto :goto_46

    :cond_45
    move-object v7, v6

    :cond_46
    :goto_46
    if-eqz v7, :cond_242

    .line 0
    array-length v6, v7

    if-nez v6, :cond_4d

    goto/16 :goto_242

    :cond_4d
    move/from16 v6, p3

    int-to-double v9, v6

    move/from16 v6, p4

    int-to-double v11, v6

    const/4 v6, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const-wide v16, 0x7fefffffffffffffL    # Double.MAX_VALUE

    :goto_5b
    array-length v14, v7

    if-ge v6, v14, :cond_96

    aget-object v14, v7, v6

    invoke-virtual {v14}, Landroid/util/Size;->getWidth()I

    move-result v14

    aget-object v18, v7, v6

    invoke-virtual/range {v18 .. v18}, Landroid/util/Size;->getHeight()I

    move-result v3

    move-object/from16 v19, v5

    int-to-double v4, v14

    div-double v4, v9, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->log(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    move-wide/from16 v20, v9

    int-to-double v8, v3

    div-double v8, v11, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->log(D)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    add-double/2addr v8, v4

    cmpg-double v4, v8, v16

    if-gez v4, :cond_8d

    move v13, v3

    move-wide/from16 v16, v8

    move v15, v14

    :cond_8d
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v5, v19

    move-wide/from16 v9, v20

    const/4 v3, 0x6

    const/4 v8, 0x5

    goto :goto_5b

    :cond_96
    move-object/from16 v19, v5

    new-instance v3, Landroid/graphics/Rect;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v4, v15, v13}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v3, v1, Lcom/unity3d/player/w;->e:Landroid/graphics/Rect;

    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    move-object/from16 v4, v19

    invoke-virtual {v4, v3}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Landroid/util/Range;

    if-eqz v3, :cond_23a

    array-length v5, v3

    if-nez v5, :cond_b1

    goto/16 :goto_23a

    :cond_b1
    const/4 v5, -0x1

    const/4 v6, 0x0

    const-wide v13, 0x7fefffffffffffffL    # Double.MAX_VALUE

    :goto_b8
    array-length v7, v3

    if-ge v6, v7, :cond_100

    aget-object v7, v3, v6

    invoke-virtual {v7}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    aget-object v8, v3, v6

    invoke-virtual {v8}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    int-to-float v9, v0

    const v10, 0x3dcccccd    # 0.1f

    add-float v11, v9, v10

    int-to-float v12, v7

    cmpl-float v11, v11, v12

    if-lez v11, :cond_e5

    sub-float/2addr v9, v10

    int-to-float v10, v8

    cmpg-float v9, v9, v10

    if-gez v9, :cond_e5

    goto :goto_121

    :cond_e5
    sub-int v7, v0, v7

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    sub-int v8, v0, v8

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    int-to-float v7, v7

    float-to-double v7, v7

    cmpg-double v9, v7, v13

    if-gez v9, :cond_fd

    move v5, v6

    move-wide v13, v7

    :cond_fd
    add-int/lit8 v6, v6, 0x1

    goto :goto_b8

    :cond_100
    aget-object v6, v3, v5

    invoke-virtual {v6}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-le v0, v6, :cond_115

    aget-object v0, v3, v5

    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    goto :goto_11b

    :cond_115
    aget-object v0, v3, v5

    invoke-virtual {v0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v0

    :goto_11b
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_121
    new-instance v3, Landroid/util/Range;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {v3, v5, v0}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    iput-object v3, v1, Lcom/unity3d/player/w;->n:Landroid/util/Range;

    :try_start_130
    sget-object v0, Lcom/unity3d/player/w;->D:Ljava/util/concurrent/Semaphore;

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x4

    invoke-virtual {v0, v5, v6, v3}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-nez v0, :cond_144

    const-string v0, "Camera2: Timeout waiting to lock camera for opening."

    const/4 v2, 0x5

    invoke-static {v2, v0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V
    :try_end_142
    .catch Ljava/lang/InterruptedException; {:try_start_130 .. :try_end_142} :catch_224

    const/4 v2, 0x0

    return v2

    :cond_144
    :try_start_144
    sget-object v0, Lcom/unity3d/player/w;->B:Landroid/hardware/camera2/CameraManager;

    invoke-static/range {p1 .. p1}, Lcom/unity3d/player/w;->b(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v7

    aget-object v7, v7, p2

    iget-object v8, v1, Lcom/unity3d/player/w;->x:Landroid/hardware/camera2/CameraDevice$StateCallback;

    iget-object v9, v1, Lcom/unity3d/player/w;->d:Landroid/os/Handler;

    invoke-virtual {v0, v7, v8, v9}, Landroid/hardware/camera2/CameraManager;->openCamera(Ljava/lang/String;Landroid/hardware/camera2/CameraDevice$StateCallback;Landroid/os/Handler;)V
    :try_end_153
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_144 .. :try_end_153} :catch_20b

    :try_start_153
    sget-object v0, Lcom/unity3d/player/w;->D:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0, v5, v6, v3}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-nez v0, :cond_163

    const-string v0, "Camera2: Timeout waiting to open camera."

    const/4 v2, 0x5

    invoke-static {v2, v0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    const/4 v2, 0x0

    return v2

    :cond_163
    sget-object v0, Lcom/unity3d/player/w;->D:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V
    :try_end_168
    .catch Ljava/lang/InterruptedException; {:try_start_153 .. :try_end_168} :catch_169

    goto :goto_17d

    :catch_169
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Camera2: Interrupted while waiting to open camera "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x6

    invoke-static {v2, v0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    :goto_17d
    move/from16 v2, p6

    iput v2, v1, Lcom/unity3d/player/w;->t:I

    move-object/from16 v2, p7

    iput-object v2, v1, Lcom/unity3d/player/w;->v:Landroid/view/Surface;

    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_MAX_REGIONS_AF:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v4, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, v1, Lcom/unity3d/player/w;->h:I

    if-lez v0, :cond_203

    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_ACTIVE_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v4, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    iput-object v0, v1, Lcom/unity3d/player/w;->f:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    iget-object v2, v1, Lcom/unity3d/player/w;->f:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    iget-object v2, v1, Lcom/unity3d/player/w;->e:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v1, Lcom/unity3d/player/w;->e:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    cmpl-float v0, v2, v0

    const/high16 v3, 0x40000000    # 2.0f

    const/4 v4, 0x0

    if-lez v0, :cond_1d9

    iput v4, v1, Lcom/unity3d/player/w;->k:I

    iget-object v0, v1, Lcom/unity3d/player/w;->f:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    iget-object v4, v1, Lcom/unity3d/player/w;->f:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v2

    sub-float/2addr v0, v4

    div-float/2addr v0, v3

    float-to-int v0, v0

    iput v0, v1, Lcom/unity3d/player/w;->l:I

    goto :goto_1ef

    :cond_1d9
    iput v4, v1, Lcom/unity3d/player/w;->l:I

    iget-object v0, v1, Lcom/unity3d/player/w;->f:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    iget-object v4, v1, Lcom/unity3d/player/w;->f:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v2

    sub-float/2addr v0, v4

    div-float/2addr v0, v3

    float-to-int v0, v0

    iput v0, v1, Lcom/unity3d/player/w;->k:I

    :goto_1ef
    iget-object v0, v1, Lcom/unity3d/player/w;->f:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget-object v2, v1, Lcom/unity3d/player/w;->f:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    div-int/lit8 v0, v0, 0x14

    iput v0, v1, Lcom/unity3d/player/w;->g:I

    :cond_203
    iget-object v0, v1, Lcom/unity3d/player/w;->b:Landroid/hardware/camera2/CameraDevice;

    if-eqz v0, :cond_209

    const/4 v4, 0x1

    goto :goto_20a

    :cond_209
    const/4 v4, 0x0

    :goto_20a
    return v4

    :catch_20b
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x6

    invoke-static {v2, v0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    sget-object v0, Lcom/unity3d/player/w;->D:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    :goto_222
    const/4 v2, 0x0

    return v2

    :catch_224
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Camera2: Interrupted while trying to lock camera for opening "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x6

    invoke-static {v2, v0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    const/4 v3, 0x0

    return v3

    :cond_23a
    :goto_23a
    const/4 v2, 0x6

    const/4 v3, 0x0

    const-string v0, "Camera2: target FPS ranges are not avialable."

    invoke-static {v2, v0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    return v3

    :cond_242
    :goto_242
    const/4 v3, 0x0

    return v3

    :catch_244
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x6

    invoke-static {v2, v0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    goto :goto_222
.end method

.method public final c()Landroid/graphics/Rect;
    .registers 2

    iget-object v0, p0, Lcom/unity3d/player/w;->e:Landroid/graphics/Rect;

    return-object v0
.end method

.method public final d()V
    .registers 5

    const-string v0, "Camera2: CameraAccessException "

    iget-object v1, p0, Lcom/unity3d/player/w;->s:Ljava/lang/Object;

    monitor-enter v1

    :try_start_5
    iget-object v2, p0, Lcom/unity3d/player/w;->r:Landroid/hardware/camera2/CameraCaptureSession;
    :try_end_7
    .catchall {:try_start_5 .. :try_end_7} :catchall_24

    if-eqz v2, :cond_22

    :try_start_9
    invoke-virtual {v2}, Landroid/hardware/camera2/CameraCaptureSession;->stopRepeating()V

    const/4 v2, 0x2

    iput v2, p0, Lcom/unity3d/player/w;->A:I
    :try_end_f
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_9 .. :try_end_f} :catch_10
    .catchall {:try_start_9 .. :try_end_f} :catchall_24

    goto :goto_22

    :catch_10
    move-exception v2

    :try_start_11
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x6

    invoke-static {v2, v0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    :cond_22
    :goto_22
    monitor-exit v1

    return-void

    :catchall_24
    move-exception v0

    monitor-exit v1
    :try_end_26
    .catchall {:try_start_11 .. :try_end_26} :catchall_24

    throw v0
.end method

.method public h()V
    .registers 6

    iget v0, p0, Lcom/unity3d/player/w;->t:I

    const/4 v1, 0x2

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/unity3d/player/w;->v:Landroid/view/Surface;

    if-nez v0, :cond_61

    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget v2, p0, Lcom/unity3d/player/w;->t:I

    invoke-direct {v0, v2}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/unity3d/player/w;->u:Landroid/graphics/SurfaceTexture;

    iget-object v2, p0, Lcom/unity3d/player/w;->e:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    iget-object v3, p0, Lcom/unity3d/player/w;->e:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    iget-object v0, p0, Lcom/unity3d/player/w;->u:Landroid/graphics/SurfaceTexture;

    iget-object v2, p0, Lcom/unity3d/player/w;->z:Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;

    iget-object v3, p0, Lcom/unity3d/player/w;->d:Landroid/os/Handler;

    invoke-virtual {v0, v2, v3}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;Landroid/os/Handler;)V

    new-instance v0, Landroid/view/Surface;

    iget-object v2, p0, Lcom/unity3d/player/w;->u:Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, v2}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    :goto_31
    iput-object v0, p0, Lcom/unity3d/player/w;->v:Landroid/view/Surface;

    goto :goto_61

    :cond_34
    iget-object v0, p0, Lcom/unity3d/player/w;->v:Landroid/view/Surface;

    if-nez v0, :cond_61

    iget-object v0, p0, Lcom/unity3d/player/w;->o:Landroid/media/ImageReader;

    if-nez v0, :cond_61

    iget-object v0, p0, Lcom/unity3d/player/w;->e:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget-object v2, p0, Lcom/unity3d/player/w;->e:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    const/16 v3, 0x23

    invoke-static {v0, v2, v3, v1}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v0

    iput-object v0, p0, Lcom/unity3d/player/w;->o:Landroid/media/ImageReader;

    iget-object v2, p0, Lcom/unity3d/player/w;->y:Landroid/media/ImageReader$OnImageAvailableListener;

    iget-object v3, p0, Lcom/unity3d/player/w;->d:Landroid/os/Handler;

    invoke-virtual {v0, v2, v3}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/unity3d/player/w;->p:Landroid/media/Image;

    iget-object v0, p0, Lcom/unity3d/player/w;->o:Landroid/media/ImageReader;

    invoke-virtual {v0}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v0

    goto :goto_31

    :cond_61
    :goto_61
    :try_start_61
    iget-object v0, p0, Lcom/unity3d/player/w;->r:Landroid/hardware/camera2/CameraCaptureSession;

    const/4 v2, 0x1

    if-eqz v0, :cond_78

    iget v3, p0, Lcom/unity3d/player/w;->A:I

    if-ne v3, v1, :cond_8f

    iget-object v1, p0, Lcom/unity3d/player/w;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v1

    iget-object v3, p0, Lcom/unity3d/player/w;->w:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    iget-object v4, p0, Lcom/unity3d/player/w;->d:Landroid/os/Handler;

    invoke-virtual {v0, v1, v3, v4}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    goto :goto_8f

    :cond_78
    iget-object v0, p0, Lcom/unity3d/player/w;->b:Landroid/hardware/camera2/CameraDevice;

    new-array v1, v2, [Landroid/view/Surface;

    iget-object v3, p0, Lcom/unity3d/player/w;->v:Landroid/view/Surface;

    const/4 v4, 0x0

    aput-object v3, v1, v4

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    new-instance v3, Lcom/unity3d/player/s;

    invoke-direct {v3, p0}, Lcom/unity3d/player/s;-><init>(Lcom/unity3d/player/w;)V

    iget-object v4, p0, Lcom/unity3d/player/w;->d:Landroid/os/Handler;

    invoke-virtual {v0, v1, v3, v4}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V

    :cond_8f
    :goto_8f
    iput v2, p0, Lcom/unity3d/player/w;->A:I
    :try_end_91
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_61 .. :try_end_91} :catch_92

    goto :goto_a6

    :catch_92
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Camera2: CameraAccessException "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    invoke-static {v1, v0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    :goto_a6
    return-void
.end method

.method public final i()V
    .registers 5

    const-string v0, "Camera2: CameraAccessException "

    iget-object v1, p0, Lcom/unity3d/player/w;->s:Ljava/lang/Object;

    monitor-enter v1

    :try_start_5
    iget-object v2, p0, Lcom/unity3d/player/w;->r:Landroid/hardware/camera2/CameraCaptureSession;
    :try_end_7
    .catchall {:try_start_5 .. :try_end_7} :catchall_2c

    if-eqz v2, :cond_2a

    :try_start_9
    invoke-virtual {v2}, Landroid/hardware/camera2/CameraCaptureSession;->abortCaptures()V
    :try_end_c
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_9 .. :try_end_c} :catch_d
    .catchall {:try_start_9 .. :try_end_c} :catchall_2c

    goto :goto_1f

    :catch_d
    move-exception v2

    :try_start_e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x6

    invoke-static {v2, v0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    :goto_1f
    iget-object v0, p0, Lcom/unity3d/player/w;->r:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/unity3d/player/w;->r:Landroid/hardware/camera2/CameraCaptureSession;

    const/4 v0, 0x3

    iput v0, p0, Lcom/unity3d/player/w;->A:I

    :cond_2a
    monitor-exit v1

    return-void

    :catchall_2c
    move-exception v0

    monitor-exit v1
    :try_end_2e
    .catchall {:try_start_e .. :try_end_2e} :catchall_2c

    throw v0
.end method
