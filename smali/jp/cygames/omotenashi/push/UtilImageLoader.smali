###### Class jp.cygames.omotenashi.push.UtilImageLoader (jp.cygames.omotenashi.push.UtilImageLoader)
.class Ljp/cygames/omotenashi/push/UtilImageLoader;
.super Ljava/lang/Object;
.source "UtilImageLoader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/cygames/omotenashi/push/UtilImageLoader$LoadCallable;,
        Ljp/cygames/omotenashi/push/UtilImageLoader$CyPushImageLoaderCallback;
    }
.end annotation


# instance fields
.field final _callback:Ljp/cygames/omotenashi/push/UtilImageLoader$CyPushImageLoaderCallback;

.field private final executorService:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>(Ljp/cygames/omotenashi/push/UtilImageLoader$CyPushImageLoaderCallback;)V
    .registers 3

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Ljp/cygames/omotenashi/push/UtilImageLoader;->executorService:Ljava/util/concurrent/ExecutorService;

    .line 47
    iput-object p1, p0, Ljp/cygames/omotenashi/push/UtilImageLoader;->_callback:Ljp/cygames/omotenashi/push/UtilImageLoader$CyPushImageLoaderCallback;

    return-void
.end method

.method public static getBitmapFromURL(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 3

    .line 94
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 95
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    const/4 v1, 0x1

    .line 96
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 97
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->connect()V

    .line 98
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 99
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1a} :catch_1b

    return-object p0

    .line 101
    :catch_1b
    const-string v0, "Invalid image URL: %s"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Ljp/cygames/omotenashi/core/OmoteLog;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public varargs loadAsync([Ljava/lang/String;)V
    .registers 3

    .line 64
    new-instance v0, Ljp/cygames/omotenashi/push/UtilImageLoader$LoadCallable;

    invoke-direct {v0, p1}, Ljp/cygames/omotenashi/push/UtilImageLoader$LoadCallable;-><init>([Ljava/lang/String;)V

    .line 65
    new-instance p1, Ljp/cygames/omotenashi/push/UtilImageLoader$1;

    invoke-direct {p1, p0, v0}, Ljp/cygames/omotenashi/push/UtilImageLoader$1;-><init>(Ljp/cygames/omotenashi/push/UtilImageLoader;Ljava/util/concurrent/Callable;)V

    .line 81
    iget-object v0, p0, Ljp/cygames/omotenashi/push/UtilImageLoader;->executorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 82
    iget-object p1, p0, Ljp/cygames/omotenashi/push/UtilImageLoader;->executorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.UtilImageLoader.AnonymousClass1 (jp.cygames.omotenashi.push.UtilImageLoader$1)
.class Ljp/cygames/omotenashi/push/UtilImageLoader$1;
.super Ljava/util/concurrent/FutureTask;
.source "UtilImageLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/cygames/omotenashi/push/UtilImageLoader;->loadAsync([Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/concurrent/FutureTask<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Ljp/cygames/omotenashi/push/UtilImageLoader;


# direct methods
.method constructor <init>(Ljp/cygames/omotenashi/push/UtilImageLoader;Ljava/util/concurrent/Callable;)V
    .registers 3

    .line 65
    iput-object p1, p0, Ljp/cygames/omotenashi/push/UtilImageLoader$1;->this$0:Ljp/cygames/omotenashi/push/UtilImageLoader;

    invoke-direct {p0, p2}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    return-void
.end method


# virtual methods
.method public done()V
    .registers 4

    .line 68
    iget-object v0, p0, Ljp/cygames/omotenashi/push/UtilImageLoader$1;->this$0:Ljp/cygames/omotenashi/push/UtilImageLoader;

    iget-object v0, v0, Ljp/cygames/omotenashi/push/UtilImageLoader;->_callback:Ljp/cygames/omotenashi/push/UtilImageLoader$CyPushImageLoaderCallback;

    if-eqz v0, :cond_27

    .line 70
    :try_start_6
    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/UtilImageLoader$1;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 71
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 72
    new-instance v2, Ljp/cygames/omotenashi/push/UtilImageLoader$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Ljp/cygames/omotenashi/push/UtilImageLoader$1$$ExternalSyntheticLambda0;-><init>(Ljp/cygames/omotenashi/push/UtilImageLoader$1;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1d
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_6 .. :try_end_1d} :catch_23
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_1d} :catch_1e

    goto :goto_27

    :catch_1e
    move-exception v0

    .line 76
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_27

    :catch_23
    move-exception v0

    .line 74
    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    :cond_27
    :goto_27
    return-void
.end method

.method synthetic lambda$done$0$jp-cygames-omotenashi-push-UtilImageLoader$1(Landroid/graphics/Bitmap;)V
    .registers 3

    .line 72
    iget-object v0, p0, Ljp/cygames/omotenashi/push/UtilImageLoader$1;->this$0:Ljp/cygames/omotenashi/push/UtilImageLoader;

    iget-object v0, v0, Ljp/cygames/omotenashi/push/UtilImageLoader;->_callback:Ljp/cygames/omotenashi/push/UtilImageLoader$CyPushImageLoaderCallback;

    invoke-interface {v0, p1}, Ljp/cygames/omotenashi/push/UtilImageLoader$CyPushImageLoaderCallback;->callback(Landroid/graphics/Bitmap;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.UtilImageLoader$1$$ExternalSyntheticLambda0 (jp.cygames.omotenashi.push.UtilImageLoader$1$$ExternalSyntheticLambda0)
.class public final synthetic Ljp/cygames/omotenashi/push/UtilImageLoader$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/push/UtilImageLoader$1;

.field public final synthetic f$1:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/push/UtilImageLoader$1;Landroid/graphics/Bitmap;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/push/UtilImageLoader$1$$ExternalSyntheticLambda0;->f$0:Ljp/cygames/omotenashi/push/UtilImageLoader$1;

    iput-object p2, p0, Ljp/cygames/omotenashi/push/UtilImageLoader$1$$ExternalSyntheticLambda0;->f$1:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/push/UtilImageLoader$1$$ExternalSyntheticLambda0;->f$0:Ljp/cygames/omotenashi/push/UtilImageLoader$1;

    iget-object v1, p0, Ljp/cygames/omotenashi/push/UtilImageLoader$1$$ExternalSyntheticLambda0;->f$1:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Ljp/cygames/omotenashi/push/UtilImageLoader$1;->lambda$done$0$jp-cygames-omotenashi-push-UtilImageLoader$1(Landroid/graphics/Bitmap;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.UtilImageLoader.CyPushImageLoaderCallback (jp.cygames.omotenashi.push.UtilImageLoader$CyPushImageLoaderCallback)
.class public interface abstract Ljp/cygames/omotenashi/push/UtilImageLoader$CyPushImageLoaderCallback;
.super Ljava/lang/Object;
.source "UtilImageLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/push/UtilImageLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "CyPushImageLoaderCallback"
.end annotation


# virtual methods
.method public abstract callback(Landroid/graphics/Bitmap;)V
.end method

###### Class jp.cygames.omotenashi.push.UtilImageLoader.LoadCallable (jp.cygames.omotenashi.push.UtilImageLoader$LoadCallable)
.class Ljp/cygames/omotenashi/push/UtilImageLoader$LoadCallable;
.super Ljava/lang/Object;
.source "UtilImageLoader.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/push/UtilImageLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LoadCallable"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field imageUrl:Ljava/lang/String;


# direct methods
.method varargs constructor <init>([Ljava/lang/String;)V
    .registers 3

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 54
    aget-object p1, p1, v0

    iput-object p1, p0, Ljp/cygames/omotenashi/push/UtilImageLoader$LoadCallable;->imageUrl:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public call()Landroid/graphics/Bitmap;
    .registers 2

    .line 59
    iget-object v0, p0, Ljp/cygames/omotenashi/push/UtilImageLoader$LoadCallable;->imageUrl:Ljava/lang/String;

    invoke-static {v0}, Ljp/cygames/omotenashi/push/UtilImageLoader;->getBitmapFromURL(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 50
    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/UtilImageLoader$LoadCallable;->call()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method
