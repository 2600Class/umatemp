###### Class jp.cygames.omotenashi.core.ApiExecutor (jp.cygames.omotenashi.core.ApiExecutor)
.class Ljp/cygames/omotenashi/core/ApiExecutor;
.super Ljava/lang/Object;
.source "ApiExecutor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/cygames/omotenashi/core/ApiExecutor$ResultCallback;,
        Ljp/cygames/omotenashi/core/ApiExecutor$Task;
    }
.end annotation


# static fields
.field private static final TIMEOUT_CONNECTION_MILLISECONDS:I = 0x1388

.field private static final TIMEOUT_READ_MILLISECONDS:I = 0x7530


# instance fields
.field private final executorService:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Ljp/cygames/omotenashi/core/ApiExecutor;->executorService:Ljava/util/concurrent/ScheduledExecutorService;

    return-void
.end method

.method private static createInputStreamReader(Ljava/io/InputStream;)Ljava/io/InputStreamReader;
    .registers 3

    .line 150
    new-instance v0, Ljava/io/InputStreamReader;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    return-object v0
.end method

.method private static prepareConnection(Ljava/net/URL;Ljava/util/Map;)Ljava/net/HttpURLConnection;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/net/URL;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/net/HttpURLConnection;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 158
    invoke-virtual {p0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 159
    const-string v0, "POST"

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 160
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 161
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const/16 v0, 0x1388

    .line 162
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x7530

    .line 163
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 166
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_24
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_40

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 167
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v1, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_24

    :cond_40
    return-object p0
.end method

.method private static readErrorBody(Ljava/net/HttpURLConnection;)Ljava/lang/String;
    .registers 2

    .line 127
    :try_start_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_1a

    .line 128
    :try_start_4
    invoke-static {p0}, Ljp/cygames/omotenashi/core/ApiExecutor;->readStream(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_e

    if-eqz p0, :cond_d

    .line 129
    :try_start_a
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_d} :catch_1a

    :cond_d
    return-object v0

    :catchall_e
    move-exception v0

    if-eqz p0, :cond_19

    .line 127
    :try_start_11
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_15

    goto :goto_19

    :catchall_15
    move-exception p0

    :try_start_16
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_19
    :goto_19
    throw v0
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_1a} :catch_1a

    :catch_1a
    const/4 p0, 0x0

    return-object p0
.end method

.method private static readResponseBody(Ljava/net/HttpURLConnection;)Ljava/lang/String;
    .registers 2

    .line 118
    :try_start_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_1a

    .line 119
    :try_start_4
    invoke-static {p0}, Ljp/cygames/omotenashi/core/ApiExecutor;->readStream(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_e

    if-eqz p0, :cond_d

    .line 120
    :try_start_a
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_d} :catch_1a

    :cond_d
    return-object v0

    :catchall_e
    move-exception v0

    if-eqz p0, :cond_19

    .line 118
    :try_start_11
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_15

    goto :goto_19

    :catchall_15
    move-exception p0

    :try_start_16
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_19
    :goto_19
    throw v0
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_1a} :catch_1a

    :catch_1a
    const/4 p0, 0x0

    return-object p0
.end method

.method private static readStream(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 137
    invoke-static {p0}, Ljp/cygames/omotenashi/core/ApiExecutor;->createInputStreamReader(Ljava/io/InputStream;)Ljava/io/InputStreamReader;

    move-result-object p0

    if-nez p0, :cond_e

    .line 139
    const-string p0, ""

    return-object p0

    .line 141
    :cond_e
    new-instance v1, Ljava/io/BufferedReader;

    invoke-direct {v1, p0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 142
    :goto_13
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1d

    .line 143
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_13

    .line 145
    :cond_1d
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method synthetic lambda$schedule$0$jp-cygames-omotenashi-core-ApiExecutor(Ljp/cygames/omotenashi/core/ApiExecutor$Task;)V
    .registers 5

    .line 75
    invoke-static {p1}, Ljp/cygames/omotenashi/core/ApiExecutor$Task;->access$000(Ljp/cygames/omotenashi/core/ApiExecutor$Task;)Ljava/util/Map;

    move-result-object v0

    invoke-static {p1}, Ljp/cygames/omotenashi/core/ApiExecutor$Task;->access$100(Ljp/cygames/omotenashi/core/ApiExecutor$Task;)Landroid/net/Uri;

    move-result-object v1

    invoke-static {p1}, Ljp/cygames/omotenashi/core/ApiExecutor$Task;->access$200(Ljp/cygames/omotenashi/core/ApiExecutor$Task;)[B

    move-result-object v2

    invoke-static {p1}, Ljp/cygames/omotenashi/core/ApiExecutor$Task;->access$300(Ljp/cygames/omotenashi/core/ApiExecutor$Task;)Ljp/cygames/omotenashi/core/ApiExecutor$ResultCallback;

    move-result-object p1

    invoke-virtual {p0, v0, v1, v2, p1}, Ljp/cygames/omotenashi/core/ApiExecutor;->send(Ljava/util/Map;Landroid/net/Uri;[BLjp/cygames/omotenashi/core/ApiExecutor$ResultCallback;)V

    return-void
.end method

.method schedule(ILjp/cygames/omotenashi/core/ApiExecutor$Task;)V
    .registers 6

    .line 74
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiExecutor;->executorService:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Ljp/cygames/omotenashi/core/ApiExecutor$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2}, Ljp/cygames/omotenashi/core/ApiExecutor$$ExternalSyntheticLambda0;-><init>(Ljp/cygames/omotenashi/core/ApiExecutor;Ljp/cygames/omotenashi/core/ApiExecutor$Task;)V

    int-to-long p1, p1

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v1, p1, p2, v2}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    return-void
.end method

.method send(Ljava/util/Map;Landroid/net/Uri;[BLjp/cygames/omotenashi/core/ApiExecutor$ResultCallback;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/net/Uri;",
            "[B",
            "Ljp/cygames/omotenashi/core/ApiExecutor$ResultCallback;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 89
    :try_start_1
    new-instance v1, Ljava/net/URL;

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v1, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-static {v1, p1}, Ljp/cygames/omotenashi/core/ApiExecutor;->prepareConnection(Ljava/net/URL;Ljava/util/Map;)Ljava/net/HttpURLConnection;

    move-result-object p1
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_e} :catch_4c
    .catchall {:try_start_1 .. :try_end_e} :catchall_4a

    .line 90
    :try_start_e
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->connect()V

    .line 93
    new-instance p2, Ljava/io/DataOutputStream;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-direct {p2, v1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_1a} :catch_48
    .catchall {:try_start_e .. :try_end_1a} :catchall_58

    .line 94
    :try_start_1a
    invoke-virtual {p2, p3}, Ljava/io/DataOutputStream;->write([B)V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_3e

    .line 95
    :try_start_1d
    invoke-virtual {p2}, Ljava/io/DataOutputStream;->close()V

    .line 98
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2

    .line 99
    invoke-static {p1}, Ljp/cygames/omotenashi/core/ApiExecutor;->readResponseBody(Ljava/net/HttpURLConnection;)Ljava/lang/String;

    move-result-object p3

    .line 100
    div-int/lit8 v1, p2, 0x64

    const/4 v2, 0x2

    if-ne v1, v2, :cond_31

    .line 101
    invoke-interface {p4, p2, p3, v0}, Ljp/cygames/omotenashi/core/ApiExecutor$ResultCallback;->onFinish(ILjava/lang/String;Ljava/lang/Exception;)V

    goto :goto_3b

    .line 104
    :cond_31
    invoke-static {p1}, Ljp/cygames/omotenashi/core/ApiExecutor;->readErrorBody(Ljava/net/HttpURLConnection;)Ljava/lang/String;

    move-result-object v1

    if-nez p3, :cond_38

    move-object p3, v1

    .line 105
    :cond_38
    invoke-interface {p4, p2, p3, v0}, Ljp/cygames/omotenashi/core/ApiExecutor$ResultCallback;->onFinish(ILjava/lang/String;Ljava/lang/Exception;)V
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_3b} :catch_48
    .catchall {:try_start_1d .. :try_end_3b} :catchall_58

    :goto_3b
    if-eqz p1, :cond_57

    goto :goto_54

    :catchall_3e
    move-exception p3

    .line 93
    :try_start_3f
    invoke-virtual {p2}, Ljava/io/DataOutputStream;->close()V
    :try_end_42
    .catchall {:try_start_3f .. :try_end_42} :catchall_43

    goto :goto_47

    :catchall_43
    move-exception p2

    :try_start_44
    invoke-virtual {p3, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_47
    throw p3
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_48} :catch_48
    .catchall {:try_start_44 .. :try_end_48} :catchall_58

    :catch_48
    move-exception p2

    goto :goto_4e

    :catchall_4a
    move-exception p2

    goto :goto_5a

    :catch_4c
    move-exception p2

    move-object p1, v0

    :goto_4e
    const/4 p3, 0x0

    .line 108
    :try_start_4f
    invoke-interface {p4, p3, v0, p2}, Ljp/cygames/omotenashi/core/ApiExecutor$ResultCallback;->onFinish(ILjava/lang/String;Ljava/lang/Exception;)V
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_58

    if-eqz p1, :cond_57

    .line 111
    :goto_54
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_57
    return-void

    :catchall_58
    move-exception p2

    move-object v0, p1

    :goto_5a
    if-eqz v0, :cond_5f

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 113
    :cond_5f
    throw p2
.end method

###### Class jp.cygames.omotenashi.core.ApiExecutor.ResultCallback (jp.cygames.omotenashi.core.ApiExecutor$ResultCallback)
.class interface abstract Ljp/cygames/omotenashi/core/ApiExecutor$ResultCallback;
.super Ljava/lang/Object;
.source "ApiExecutor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/core/ApiExecutor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "ResultCallback"
.end annotation


# static fields
.field public static final STATUS_CODE_NETWORK_ERROR:I


# virtual methods
.method public abstract onFinish(ILjava/lang/String;Ljava/lang/Exception;)V
.end method

###### Class jp.cygames.omotenashi.core.ApiExecutor.Task (jp.cygames.omotenashi.core.ApiExecutor$Task)
.class Ljp/cygames/omotenashi/core/ApiExecutor$Task;
.super Ljava/lang/Object;
.source "ApiExecutor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/core/ApiExecutor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Task"
.end annotation


# instance fields
.field private final body:[B

.field private final callback:Ljp/cygames/omotenashi/core/ApiExecutor$ResultCallback;

.field private final headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Ljava/util/Map;Landroid/net/Uri;[BLjp/cygames/omotenashi/core/ApiExecutor$ResultCallback;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/net/Uri;",
            "[B",
            "Ljp/cygames/omotenashi/core/ApiExecutor$ResultCallback;",
            ")V"
        }
    .end annotation

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Ljp/cygames/omotenashi/core/ApiExecutor$Task;->headers:Ljava/util/Map;

    .line 44
    iput-object p2, p0, Ljp/cygames/omotenashi/core/ApiExecutor$Task;->uri:Landroid/net/Uri;

    .line 45
    iput-object p3, p0, Ljp/cygames/omotenashi/core/ApiExecutor$Task;->body:[B

    .line 46
    iput-object p4, p0, Ljp/cygames/omotenashi/core/ApiExecutor$Task;->callback:Ljp/cygames/omotenashi/core/ApiExecutor$ResultCallback;

    return-void
.end method

.method static synthetic access$000(Ljp/cygames/omotenashi/core/ApiExecutor$Task;)Ljava/util/Map;
    .registers 1

    .line 26
    iget-object p0, p0, Ljp/cygames/omotenashi/core/ApiExecutor$Task;->headers:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$100(Ljp/cygames/omotenashi/core/ApiExecutor$Task;)Landroid/net/Uri;
    .registers 1

    .line 26
    iget-object p0, p0, Ljp/cygames/omotenashi/core/ApiExecutor$Task;->uri:Landroid/net/Uri;

    return-object p0
.end method

.method static synthetic access$200(Ljp/cygames/omotenashi/core/ApiExecutor$Task;)[B
    .registers 1

    .line 26
    iget-object p0, p0, Ljp/cygames/omotenashi/core/ApiExecutor$Task;->body:[B

    return-object p0
.end method

.method static synthetic access$300(Ljp/cygames/omotenashi/core/ApiExecutor$Task;)Ljp/cygames/omotenashi/core/ApiExecutor$ResultCallback;
    .registers 1

    .line 26
    iget-object p0, p0, Ljp/cygames/omotenashi/core/ApiExecutor$Task;->callback:Ljp/cygames/omotenashi/core/ApiExecutor$ResultCallback;

    return-object p0
.end method

###### Class jp.cygames.omotenashi.core.ApiExecutor$$ExternalSyntheticLambda0 (jp.cygames.omotenashi.core.ApiExecutor$$ExternalSyntheticLambda0)
.class public final synthetic Ljp/cygames/omotenashi/core/ApiExecutor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/cygames/omotenashi/core/ApiExecutor;

.field public final synthetic f$1:Ljp/cygames/omotenashi/core/ApiExecutor$Task;


# direct methods
.method public synthetic constructor <init>(Ljp/cygames/omotenashi/core/ApiExecutor;Ljp/cygames/omotenashi/core/ApiExecutor$Task;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/cygames/omotenashi/core/ApiExecutor$$ExternalSyntheticLambda0;->f$0:Ljp/cygames/omotenashi/core/ApiExecutor;

    iput-object p2, p0, Ljp/cygames/omotenashi/core/ApiExecutor$$ExternalSyntheticLambda0;->f$1:Ljp/cygames/omotenashi/core/ApiExecutor$Task;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/cygames/omotenashi/core/ApiExecutor$$ExternalSyntheticLambda0;->f$0:Ljp/cygames/omotenashi/core/ApiExecutor;

    iget-object v1, p0, Ljp/cygames/omotenashi/core/ApiExecutor$$ExternalSyntheticLambda0;->f$1:Ljp/cygames/omotenashi/core/ApiExecutor$Task;

    invoke-virtual {v0, v1}, Ljp/cygames/omotenashi/core/ApiExecutor;->lambda$schedule$0$jp-cygames-omotenashi-core-ApiExecutor(Ljp/cygames/omotenashi/core/ApiExecutor$Task;)V

    return-void
.end method
