###### Class bitter.jnibridge.a (bitter.jnibridge.a)
.class final Lbitter/jnibridge/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# instance fields
.field private a:[Ljava/lang/Object;

.field private b:J

.field private c:Ljava/lang/reflect/Constructor;


# direct methods
.method static bridge synthetic -$$Nest$fgeta(Lbitter/jnibridge/a;)[Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Lbitter/jnibridge/a;->a:[Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputb(Lbitter/jnibridge/a;J)V
    .registers 3

    iput-wide p1, p0, Lbitter/jnibridge/a;->b:J

    return-void
.end method

.method public constructor <init>(J)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    iput-object v1, p0, Lbitter/jnibridge/a;->a:[Ljava/lang/Object;

    iput-wide p1, p0, Lbitter/jnibridge/a;->b:J

    :try_start_a
    const-class p1, Ljava/lang/invoke/MethodHandles$Lookup;

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Class;

    const-class v1, Ljava/lang/Class;

    aput-object v1, p2, v0

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v1, 0x1

    aput-object v0, p2, v1

    invoke-virtual {p1, p2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    iput-object p1, p0, Lbitter/jnibridge/a;->c:Ljava/lang/reflect/Constructor;

    invoke-virtual {p1, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_21
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_a .. :try_end_21} :catch_22
    .catch Ljava/lang/NoSuchMethodException; {:try_start_a .. :try_end_21} :catch_22

    goto :goto_25

    :catch_22
    const/4 p1, 0x0

    iput-object p1, p0, Lbitter/jnibridge/a;->c:Ljava/lang/reflect/Constructor;

    :goto_25
    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iget-object v0, p0, Lbitter/jnibridge/a;->a:[Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-wide v1, p0, Lbitter/jnibridge/a;->b:J

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-nez v3, :cond_e

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_5a

    const/4 p1, 0x0

    return-object p1

    :cond_e
    :try_start_e
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v3

    invoke-static {v1, v2, v3, p2, p3}, Lbitter/jnibridge/JNIBridge;->invoke(JLjava/lang/Class;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_16
    .catch Ljava/lang/NoSuchMethodError; {:try_start_e .. :try_end_16} :catch_18
    .catchall {:try_start_e .. :try_end_16} :catchall_5a

    :try_start_16
    monitor-exit v0

    return-object p1

    :catch_18
    move-exception v1

    iget-object v2, p0, Lbitter/jnibridge/a;->c:Ljava/lang/reflect/Constructor;

    if-eqz v2, :cond_52

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v2

    and-int/lit16 v2, v2, 0x400

    if-nez v2, :cond_51

    if-nez p3, :cond_2a

    const/4 p3, 0x0

    new-array p3, p3, [Ljava/lang/Object;

    :cond_2a
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v1

    iget-object v2, p0, Lbitter/jnibridge/a;->c:Ljava/lang/reflect/Constructor;

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/invoke/MethodHandles$Lookup;

    invoke-virtual {v2, v1}, Ljava/lang/invoke/MethodHandles$Lookup;->in(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandles$Lookup;

    move-result-object v2

    invoke-virtual {v2, p2, v1}, Ljava/lang/invoke/MethodHandles$Lookup;->unreflectSpecial(Ljava/lang/reflect/Method;Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/invoke/MethodHandle;->bindTo(Ljava/lang/Object;)Ljava/lang/invoke/MethodHandle;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/invoke/MethodHandle;->invokeWithArguments([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 0
    monitor-exit v0

    return-object p1

    :cond_51
    throw v1

    :cond_52
    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string p2, "JNIBridge error: Java interface default methods are only supported since Android Oreo"

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    throw v1

    :catchall_5a
    move-exception p1

    monitor-exit v0
    :try_end_5c
    .catchall {:try_start_16 .. :try_end_5c} :catchall_5a

    throw p1
.end method
