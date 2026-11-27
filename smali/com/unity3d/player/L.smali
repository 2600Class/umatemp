###### Class com.unity3d.player.L (com.unity3d.player.L)
.class final Lcom/unity3d/player/L;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# instance fields
.field private a:Ljava/lang/Runnable;

.field private b:Lcom/unity3d/player/UnityPlayer;

.field private c:J

.field final synthetic d:J


# direct methods
.method constructor <init>(Lcom/unity3d/player/UnityPlayer;J)V
    .registers 7

    iput-wide p2, p0, Lcom/unity3d/player/L;->d:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/unity3d/player/O;

    invoke-static {}, Lcom/unity3d/player/ReflectionHelper;->-$$Nest$sfgetb()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, p2, p3}, Lcom/unity3d/player/O;-><init>(JJ)V

    iput-object v0, p0, Lcom/unity3d/player/L;->a:Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/unity3d/player/L;->b:Lcom/unity3d/player/UnityPlayer;

    iput-wide v1, p0, Lcom/unity3d/player/L;->c:J

    return-void
.end method

.method private static a(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;Lcom/unity3d/player/N;)Ljava/lang/Object;
    .registers 13

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    if-nez p2, :cond_7

    :try_start_5
    new-array p2, v2, [Ljava/lang/Object;

    :cond_7
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v3

    const-class v4, Ljava/lang/invoke/MethodHandles$Lookup;

    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Ljava/lang/Class;

    aput-object v7, v6, v2

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x1

    aput-object v7, v6, v8

    invoke-virtual {v4, v6}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v3, v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/invoke/MethodHandles$Lookup;

    invoke-virtual {v4, v3}, Ljava/lang/invoke/MethodHandles$Lookup;->in(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandles$Lookup;

    move-result-object v4

    invoke-virtual {v4, p1, v3}, Ljava/lang/invoke/MethodHandles$Lookup;->unreflectSpecial(Ljava/lang/reflect/Method;Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/invoke/MethodHandle;->bindTo(Ljava/lang/Object;)Ljava/lang/invoke/MethodHandle;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/invoke/MethodHandle;->invokeWithArguments([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_3e
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_5 .. :try_end_3e} :catch_4c
    .catchall {:try_start_5 .. :try_end_3e} :catchall_4a

    invoke-static {p3}, Lcom/unity3d/player/N;->-$$Nest$fgeta(Lcom/unity3d/player/N;)J

    move-result-wide p1

    cmp-long p3, p1, v0

    if-eqz p3, :cond_49

    .line 0
    invoke-static {p1, p2}, Lcom/unity3d/player/ReflectionHelper;->-$$Nest$smnativeProxyJNIFreeGCHandle(J)V

    :cond_49
    return-object p0

    :catchall_4a
    move-exception p0

    goto :goto_64

    :catch_4c
    :try_start_4c
    const-string p0, "Java interface default methods are only supported since Android Oreo"

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x6

    invoke-static {p1, p0}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    invoke-static {p3}, Lcom/unity3d/player/N;->-$$Nest$fgeta(Lcom/unity3d/player/N;)J

    move-result-wide p0

    invoke-static {p0, p1}, Lcom/unity3d/player/ReflectionHelper;->-$$Nest$smnativeProxyLogJNIInvokeException(J)V

    invoke-static {p3, v0, v1}, Lcom/unity3d/player/N;->-$$Nest$fputa(Lcom/unity3d/player/N;J)V
    :try_end_62
    .catchall {:try_start_4c .. :try_end_62} :catchall_4a

    const/4 p0, 0x0

    return-object p0

    :goto_64
    invoke-static {p3}, Lcom/unity3d/player/N;->-$$Nest$fgeta(Lcom/unity3d/player/N;)J

    move-result-wide p1

    cmp-long p3, p1, v0

    if-eqz p3, :cond_6f

    invoke-static {p1, p2}, Lcom/unity3d/player/ReflectionHelper;->-$$Nest$smnativeProxyJNIFreeGCHandle(J)V

    :cond_6f
    throw p0
.end method


# virtual methods
.method protected finalize()V
    .registers 3

    iget-object v0, p0, Lcom/unity3d/player/L;->b:Lcom/unity3d/player/UnityPlayer;

    iget-object v1, p0, Lcom/unity3d/player/L;->a:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/unity3d/player/UnityPlayer;->queueGLThreadEvent(Ljava/lang/Runnable;)V

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget-wide v0, p0, Lcom/unity3d/player/L;->c:J

    invoke-static {v0, v1}, Lcom/unity3d/player/ReflectionHelper;->beginProxyCall(J)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_10

    const/4 p1, 0x6

    const-string p2, "Scripting proxy object was destroyed, because Unity player was unloaded."

    invoke-static {p1, p2}, Lcom/unity3d/player/z;->Log(ILjava/lang/String;)V

    return-object v1

    :cond_10
    :try_start_10
    iget-wide v2, p0, Lcom/unity3d/player/L;->d:J

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v3, v0, p3}, Lcom/unity3d/player/ReflectionHelper;->-$$Nest$smnativeProxyInvoke(JLjava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, Lcom/unity3d/player/N;

    if-eqz v2, :cond_41

    check-cast v0, Lcom/unity3d/player/N;

    invoke-static {v0}, Lcom/unity3d/player/N;->-$$Nest$fgetb(Lcom/unity3d/player/N;)Z

    move-result v2

    if-eqz v2, :cond_36

    .line 0
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v2

    and-int/lit16 v2, v2, 0x400

    if-nez v2, :cond_36

    invoke-static {p1, p2, p3, v0}, Lcom/unity3d/player/L;->a(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;Lcom/unity3d/player/N;)Ljava/lang/Object;

    move-result-object p1
    :try_end_32
    .catchall {:try_start_10 .. :try_end_32} :catchall_45

    invoke-static {}, Lcom/unity3d/player/ReflectionHelper;->endProxyCall()V

    return-object p1

    :cond_36
    :try_start_36
    invoke-static {v0}, Lcom/unity3d/player/N;->-$$Nest$fgeta(Lcom/unity3d/player/N;)J

    move-result-wide p1

    invoke-static {p1, p2}, Lcom/unity3d/player/ReflectionHelper;->-$$Nest$smnativeProxyLogJNIInvokeException(J)V
    :try_end_3d
    .catchall {:try_start_36 .. :try_end_3d} :catchall_45

    invoke-static {}, Lcom/unity3d/player/ReflectionHelper;->endProxyCall()V

    return-object v1

    :cond_41
    invoke-static {}, Lcom/unity3d/player/ReflectionHelper;->endProxyCall()V

    return-object v0

    :catchall_45
    move-exception p1

    invoke-static {}, Lcom/unity3d/player/ReflectionHelper;->endProxyCall()V

    throw p1
.end method
