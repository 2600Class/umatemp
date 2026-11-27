###### Class jp.co.cygames.emulatordetector.AndroidEmulatorDetectorWrapper (jp.co.cygames.emulatordetector.AndroidEmulatorDetectorWrapper)
.class public Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectorWrapper;
.super Ljava/lang/Object;
.source "AndroidEmulatorDetectorWrapper.java"


# instance fields
.field detectCallback:Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectCallback;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public IsEmulator(Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectCallback;)V
    .registers 5

    .line 18
    iput-object p1, p0, Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectorWrapper;->detectCallback:Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectCallback;

    .line 20
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/framgia/android/emulator/EmulatorDetector;->with(Landroid/content/Context;)Lcom/framgia/android/emulator/EmulatorDetector;

    move-result-object v0

    const/4 v1, 0x0

    .line 21
    invoke-virtual {v0, v1}, Lcom/framgia/android/emulator/EmulatorDetector;->setCheckTelephony(Z)Lcom/framgia/android/emulator/EmulatorDetector;

    move-result-object v0

    const-string v2, "com.bluestacks"

    .line 22
    invoke-virtual {v0, v2}, Lcom/framgia/android/emulator/EmulatorDetector;->addPackageName(Ljava/lang/String;)Lcom/framgia/android/emulator/EmulatorDetector;

    move-result-object v0

    .line 23
    invoke-virtual {v0, v1}, Lcom/framgia/android/emulator/EmulatorDetector;->setDebug(Z)Lcom/framgia/android/emulator/EmulatorDetector;

    move-result-object v0

    new-instance v1, Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectorWrapper$1;

    invoke-direct {v1, p0, p1}, Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectorWrapper$1;-><init>(Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectorWrapper;Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectCallback;)V

    .line 24
    invoke-virtual {v0, v1}, Lcom/framgia/android/emulator/EmulatorDetector;->detect(Lcom/framgia/android/emulator/EmulatorDetector$OnEmulatorDetectorListener;)V

    return-void
.end method

###### Class jp.co.cygames.emulatordetector.AndroidEmulatorDetectorWrapper.AnonymousClass1 (jp.co.cygames.emulatordetector.AndroidEmulatorDetectorWrapper$1)
.class Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectorWrapper$1;
.super Ljava/lang/Object;
.source "AndroidEmulatorDetectorWrapper.java"

# interfaces
.implements Lcom/framgia/android/emulator/EmulatorDetector$OnEmulatorDetectorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectorWrapper;->IsEmulator(Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectorWrapper;

.field final synthetic val$callback:Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectCallback;


# direct methods
.method constructor <init>(Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectorWrapper;Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectCallback;)V
    .registers 3

    .line 24
    iput-object p1, p0, Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectorWrapper$1;->this$0:Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectorWrapper;

    iput-object p2, p0, Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectorWrapper$1;->val$callback:Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Z)V
    .registers 3

    .line 28
    iget-object v0, p0, Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectorWrapper$1;->val$callback:Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectCallback;

    if-eqz v0, :cond_7

    .line 29
    invoke-interface {v0, p1}, Ljp/co/cygames/emulatordetector/AndroidEmulatorDetectCallback;->onReceiveResult(Z)V

    :cond_7
    return-void
.end method
