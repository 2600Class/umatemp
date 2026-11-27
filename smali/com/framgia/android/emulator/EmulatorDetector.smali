###### Class com.framgia.android.emulator.EmulatorDetector (com.framgia.android.emulator.EmulatorDetector)
.class public final Lcom/framgia/android/emulator/EmulatorDetector;
.super Ljava/lang/Object;
.source "EmulatorDetector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/framgia/android/emulator/EmulatorDetector$OnEmulatorDetectorListener;
    }
.end annotation


# static fields
.field private static final ANDY_FILES:[Ljava/lang/String;

.field private static final DEVICE_IDS:[Ljava/lang/String;

.field private static final GENY_FILES:[Ljava/lang/String;

.field private static final IMSI_IDS:[Ljava/lang/String;

.field private static final IP:Ljava/lang/String; = "10.0.2.15"

.field private static final MIN_PROPERTIES_THRESHOLD:I = 0x5

.field private static final NOX_FILES:[Ljava/lang/String;

.field private static final PHONE_NUMBERS:[Ljava/lang/String;

.field private static final PIPES:[Ljava/lang/String;

.field private static final PROPERTIES:[Lcom/framgia/android/emulator/Property;

.field private static final QEMU_DRIVERS:[Ljava/lang/String;

.field private static final X86_FILES:[Ljava/lang/String;

.field private static mEmulatorDetector:Lcom/framgia/android/emulator/EmulatorDetector;


# instance fields
.field private isCheckPackage:Z

.field private isDebug:Z

.field private isTelephony:Z

.field private final mContext:Landroid/content/Context;

.field private mListPackageName:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 18

    const/16 v0, 0x10

    .line 48
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "15555215554"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "15555215556"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "15555215558"

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const-string v1, "15555215560"

    const/4 v5, 0x3

    aput-object v1, v0, v5

    const-string v1, "15555215562"

    const/4 v6, 0x4

    aput-object v1, v0, v6

    const-string v1, "15555215564"

    const/4 v7, 0x5

    aput-object v1, v0, v7

    const-string v1, "15555215566"

    const/4 v8, 0x6

    aput-object v1, v0, v8

    const-string v1, "15555215568"

    const/4 v9, 0x7

    aput-object v1, v0, v9

    const-string v1, "15555215570"

    const/16 v10, 0x8

    aput-object v1, v0, v10

    const-string v1, "15555215572"

    const/16 v11, 0x9

    aput-object v1, v0, v11

    const-string v1, "15555215574"

    const/16 v12, 0xa

    aput-object v1, v0, v12

    const-string v1, "15555215576"

    const/16 v13, 0xb

    aput-object v1, v0, v13

    const-string v1, "15555215578"

    const/16 v14, 0xc

    aput-object v1, v0, v14

    const-string v1, "15555215580"

    const/16 v15, 0xd

    aput-object v1, v0, v15

    const-string v1, "15555215582"

    const/16 v16, 0xe

    aput-object v1, v0, v16

    const-string v1, "15555215584"

    const/16 v15, 0xf

    aput-object v1, v0, v15

    sput-object v0, Lcom/framgia/android/emulator/EmulatorDetector;->PHONE_NUMBERS:[Ljava/lang/String;

    .line 54
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "000000000000000"

    aput-object v1, v0, v2

    const-string v1, "e21833235b6eef10"

    aput-object v1, v0, v3

    const-string v1, "012345678912345"

    aput-object v1, v0, v4

    sput-object v0, Lcom/framgia/android/emulator/EmulatorDetector;->DEVICE_IDS:[Ljava/lang/String;

    .line 60
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "310260000000000"

    aput-object v1, v0, v2

    sput-object v0, Lcom/framgia/android/emulator/EmulatorDetector;->IMSI_IDS:[Ljava/lang/String;

    .line 64
    new-array v0, v4, [Ljava/lang/String;

    const-string v1, "/dev/socket/genyd"

    aput-object v1, v0, v2

    const-string v1, "/dev/socket/baseband_genyd"

    aput-object v1, v0, v3

    sput-object v0, Lcom/framgia/android/emulator/EmulatorDetector;->GENY_FILES:[Ljava/lang/String;

    .line 69
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "goldfish"

    aput-object v1, v0, v2

    sput-object v0, Lcom/framgia/android/emulator/EmulatorDetector;->QEMU_DRIVERS:[Ljava/lang/String;

    .line 71
    new-array v0, v4, [Ljava/lang/String;

    const-string v17, "/dev/socket/qemud"

    aput-object v17, v0, v2

    const-string v17, "/dev/qemu_pipe"

    aput-object v17, v0, v3

    sput-object v0, Lcom/framgia/android/emulator/EmulatorDetector;->PIPES:[Ljava/lang/String;

    .line 76
    new-array v0, v10, [Ljava/lang/String;

    const-string v17, "ueventd.android_x86.rc"

    aput-object v17, v0, v2

    const-string v17, "x86.prop"

    aput-object v17, v0, v3

    const-string v17, "ueventd.ttVM_x86.rc"

    aput-object v17, v0, v4

    const-string v17, "init.ttVM_x86.rc"

    aput-object v17, v0, v5

    const-string v17, "fstab.ttVM_x86"

    aput-object v17, v0, v6

    const-string v17, "fstab.vbox86"

    aput-object v17, v0, v7

    const-string v17, "init.vbox86.rc"

    aput-object v17, v0, v8

    const-string v17, "ueventd.vbox86.rc"

    aput-object v17, v0, v9

    sput-object v0, Lcom/framgia/android/emulator/EmulatorDetector;->X86_FILES:[Ljava/lang/String;

    .line 87
    new-array v0, v4, [Ljava/lang/String;

    const-string v17, "fstab.andy"

    aput-object v17, v0, v2

    const-string v17, "ueventd.andy.rc"

    aput-object v17, v0, v3

    sput-object v0, Lcom/framgia/android/emulator/EmulatorDetector;->ANDY_FILES:[Ljava/lang/String;

    .line 92
    new-array v0, v5, [Ljava/lang/String;

    const-string v17, "fstab.nox"

    aput-object v17, v0, v2

    const-string v17, "init.nox.rc"

    aput-object v17, v0, v3

    const-string v17, "ueventd.nox.rc"

    aput-object v17, v0, v4

    sput-object v0, Lcom/framgia/android/emulator/EmulatorDetector;->NOX_FILES:[Ljava/lang/String;

    .line 98
    new-array v0, v15, [Lcom/framgia/android/emulator/Property;

    new-instance v15, Lcom/framgia/android/emulator/Property;

    const-string v14, "init.svc.qemud"

    const/4 v13, 0x0

    invoke-direct {v15, v14, v13}, Lcom/framgia/android/emulator/Property;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v15, v0, v2

    new-instance v2, Lcom/framgia/android/emulator/Property;

    const-string v14, "init.svc.qemu-props"

    invoke-direct {v2, v14, v13}, Lcom/framgia/android/emulator/Property;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v3

    new-instance v2, Lcom/framgia/android/emulator/Property;

    const-string v3, "qemu.hw.mainkeys"

    invoke-direct {v2, v3, v13}, Lcom/framgia/android/emulator/Property;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v4

    new-instance v2, Lcom/framgia/android/emulator/Property;

    const-string v3, "qemu.sf.fake_camera"

    invoke-direct {v2, v3, v13}, Lcom/framgia/android/emulator/Property;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v5

    new-instance v2, Lcom/framgia/android/emulator/Property;

    const-string v3, "qemu.sf.lcd_density"

    invoke-direct {v2, v3, v13}, Lcom/framgia/android/emulator/Property;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v6

    new-instance v2, Lcom/framgia/android/emulator/Property;

    const-string v3, "ro.bootloader"

    const-string v4, "unknown"

    invoke-direct {v2, v3, v4}, Lcom/framgia/android/emulator/Property;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v7

    new-instance v2, Lcom/framgia/android/emulator/Property;

    const-string v3, "ro.bootmode"

    invoke-direct {v2, v3, v4}, Lcom/framgia/android/emulator/Property;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v8

    new-instance v2, Lcom/framgia/android/emulator/Property;

    const-string v3, "ro.hardware"

    invoke-direct {v2, v3, v1}, Lcom/framgia/android/emulator/Property;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v9

    new-instance v1, Lcom/framgia/android/emulator/Property;

    const-string v2, "ro.kernel.android.qemud"

    invoke-direct {v1, v2, v13}, Lcom/framgia/android/emulator/Property;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v10

    new-instance v1, Lcom/framgia/android/emulator/Property;

    const-string v2, "ro.kernel.qemu.gles"

    invoke-direct {v1, v2, v13}, Lcom/framgia/android/emulator/Property;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v11

    new-instance v1, Lcom/framgia/android/emulator/Property;

    const-string v2, "ro.kernel.qemu"

    const-string v3, "1"

    invoke-direct {v1, v2, v3}, Lcom/framgia/android/emulator/Property;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/framgia/android/emulator/Property;

    const-string v2, "ro.product.device"

    const-string v3, "generic"

    invoke-direct {v1, v2, v3}, Lcom/framgia/android/emulator/Property;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xb

    aput-object v1, v0, v2

    new-instance v1, Lcom/framgia/android/emulator/Property;

    const-string v2, "ro.product.model"

    const-string v3, "sdk"

    invoke-direct {v1, v2, v3}, Lcom/framgia/android/emulator/Property;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xc

    aput-object v1, v0, v2

    new-instance v1, Lcom/framgia/android/emulator/Property;

    const-string v2, "ro.product.name"

    invoke-direct {v1, v2, v3}, Lcom/framgia/android/emulator/Property;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xd

    aput-object v1, v0, v2

    new-instance v1, Lcom/framgia/android/emulator/Property;

    const-string v2, "ro.serialno"

    invoke-direct {v1, v2, v13}, Lcom/framgia/android/emulator/Property;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v16

    sput-object v0, Lcom/framgia/android/emulator/EmulatorDetector;->PROPERTIES:[Lcom/framgia/android/emulator/Property;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 121
    iput-boolean v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->isDebug:Z

    .line 122
    iput-boolean v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->isTelephony:Z

    const/4 v0, 0x1

    .line 123
    iput-boolean v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->isCheckPackage:Z

    .line 124
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->mListPackageName:Ljava/util/List;

    .line 139
    iput-object p1, p0, Lcom/framgia/android/emulator/EmulatorDetector;->mContext:Landroid/content/Context;

    .line 140
    const-string p1, "com.google.android.launcher.layouts.genymotion"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    iget-object p1, p0, Lcom/framgia/android/emulator/EmulatorDetector;->mListPackageName:Ljava/util/List;

    const-string v0, "com.bluestacks"

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 142
    iget-object p1, p0, Lcom/framgia/android/emulator/EmulatorDetector;->mListPackageName:Ljava/util/List;

    const-string v0, "com.bignox.app"

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic access$000(Lcom/framgia/android/emulator/EmulatorDetector;)Z
    .registers 1

    .line 42
    invoke-direct {p0}, Lcom/framgia/android/emulator/EmulatorDetector;->detect()Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/framgia/android/emulator/EmulatorDetector;Ljava/lang/String;)V
    .registers 2

    .line 42
    invoke-direct {p0, p1}, Lcom/framgia/android/emulator/EmulatorDetector;->log(Ljava/lang/String;)V

    return-void
.end method

.method private checkAdvanced()Z
    .registers 3

    .line 252
    invoke-direct {p0}, Lcom/framgia/android/emulator/EmulatorDetector;->checkTelephony()Z

    move-result v0

    if-nez v0, :cond_4d

    sget-object v0, Lcom/framgia/android/emulator/EmulatorDetector;->GENY_FILES:[Ljava/lang/String;

    const-string v1, "Geny"

    .line 253
    invoke-direct {p0, v0, v1}, Lcom/framgia/android/emulator/EmulatorDetector;->checkFiles([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4d

    sget-object v0, Lcom/framgia/android/emulator/EmulatorDetector;->ANDY_FILES:[Ljava/lang/String;

    const-string v1, "Andy"

    .line 254
    invoke-direct {p0, v0, v1}, Lcom/framgia/android/emulator/EmulatorDetector;->checkFiles([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4d

    sget-object v0, Lcom/framgia/android/emulator/EmulatorDetector;->NOX_FILES:[Ljava/lang/String;

    const-string v1, "Nox"

    .line 255
    invoke-direct {p0, v0, v1}, Lcom/framgia/android/emulator/EmulatorDetector;->checkFiles([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4d

    .line 256
    invoke-direct {p0}, Lcom/framgia/android/emulator/EmulatorDetector;->checkQEmuDrivers()Z

    move-result v0

    if-nez v0, :cond_4d

    sget-object v0, Lcom/framgia/android/emulator/EmulatorDetector;->PIPES:[Ljava/lang/String;

    const-string v1, "Pipes"

    .line 257
    invoke-direct {p0, v0, v1}, Lcom/framgia/android/emulator/EmulatorDetector;->checkFiles([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4d

    .line 258
    invoke-direct {p0}, Lcom/framgia/android/emulator/EmulatorDetector;->checkIp()Z

    move-result v0

    if-nez v0, :cond_4d

    .line 259
    invoke-direct {p0}, Lcom/framgia/android/emulator/EmulatorDetector;->checkQEmuProps()Z

    move-result v0

    if-eqz v0, :cond_4b

    sget-object v0, Lcom/framgia/android/emulator/EmulatorDetector;->X86_FILES:[Ljava/lang/String;

    const-string v1, "X86"

    invoke-direct {p0, v0, v1}, Lcom/framgia/android/emulator/EmulatorDetector;->checkFiles([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4b

    goto :goto_4d

    :cond_4b
    const/4 v0, 0x0

    goto :goto_4e

    :cond_4d
    :goto_4d
    const/4 v0, 0x1

    :goto_4e
    return v0
.end method

.method private checkBasic()Z
    .registers 7

    .line 226
    sget-object v0, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    const-string v1, "generic"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    const-string v3, "google_sdk"

    const/4 v4, 0x1

    if-nez v0, :cond_bd

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 227
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_bd

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 228
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v5, "droid4x"

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_bd

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v5, "Emulator"

    .line 229
    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_bd

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v5, "Android SDK built for x86"

    .line 230
    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_bd

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v5, "Genymotion"

    .line 231
    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_bd

    sget-object v0, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    const-string v5, "goldfish"

    .line 232
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_bd

    sget-object v0, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    const-string v5, "vbox86"

    .line 233
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_bd

    sget-object v0, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    const-string v5, "sdk"

    .line 234
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_bd

    sget-object v0, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    .line 235
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_bd

    sget-object v0, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    const-string v5, "sdk_x86"

    .line 236
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_bd

    sget-object v0, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    const-string v5, "vbox86p"

    .line 237
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_bd

    sget-object v0, Landroid/os/Build;->BOARD:Ljava/lang/String;

    .line 238
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v5, "nox"

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_bd

    sget-object v0, Landroid/os/Build;->BOOTLOADER:Ljava/lang/String;

    .line 239
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_bd

    sget-object v0, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    .line 240
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_bd

    sget-object v0, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    .line 241
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_bd

    sget-object v0, Landroid/os/Build;->SERIAL:Ljava/lang/String;

    .line 242
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_bb

    goto :goto_bd

    :cond_bb
    move v0, v2

    goto :goto_be

    :cond_bd
    :goto_bd
    move v0, v4

    :goto_be
    if-eqz v0, :cond_c1

    return v4

    .line 245
    :cond_c1
    sget-object v5, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v5, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_d2

    sget-object v5, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v5, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d2

    move v2, v4

    :cond_d2
    or-int/2addr v0, v2

    if-eqz v0, :cond_d6

    return v4

    .line 247
    :cond_d6
    sget-object v1, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    return v0
.end method

.method private checkDeviceId()Z
    .registers 7

    .line 308
    iget-object v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->mContext:Landroid/content/Context;

    const-string v1, "phone"

    .line 309
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 311
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    .line 313
    sget-object v1, Lcom/framgia/android/emulator/EmulatorDetector;->DEVICE_IDS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_13
    if-ge v4, v2, :cond_27

    aget-object v5, v1, v4

    .line 314
    invoke-virtual {v5, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_24

    .line 315
    const-string v0, "Check device id is detected"

    invoke-direct {p0, v0}, Lcom/framgia/android/emulator/EmulatorDetector;->log(Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0

    :cond_24
    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    :cond_27
    return v3
.end method

.method private checkFiles([Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8

    .line 373
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_2f

    aget-object v3, p1, v2

    .line 374
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 375
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2c

    .line 376
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Check "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " is detected"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/framgia/android/emulator/EmulatorDetector;->log(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_2f
    return v1
.end method

.method private checkImsi()Z
    .registers 7

    .line 324
    iget-object v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->mContext:Landroid/content/Context;

    const-string v1, "phone"

    .line 325
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 326
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;

    move-result-object v0

    .line 328
    sget-object v1, Lcom/framgia/android/emulator/EmulatorDetector;->IMSI_IDS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_13
    if-ge v4, v2, :cond_27

    aget-object v5, v1, v4

    .line 329
    invoke-virtual {v5, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_24

    .line 330
    const-string v0, "Check imsi is detected"

    invoke-direct {p0, v0}, Lcom/framgia/android/emulator/EmulatorDetector;->log(Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0

    :cond_24
    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    :cond_27
    return v3
.end method

.method private checkIp()Z
    .registers 8

    .line 407
    iget-object v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.INTERNET"

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_9a

    const/4 v0, 0x1

    .line 409
    new-array v2, v0, [Ljava/lang/String;

    const-string v3, "/system/bin/netcfg"

    aput-object v3, v2, v1

    .line 410
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 412
    :try_start_17
    new-instance v4, Ljava/lang/ProcessBuilder;

    invoke-direct {v4, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 413
    new-instance v2, Ljava/io/File;

    const-string v5, "/system/bin/"

    invoke-direct {v2, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    .line 414
    invoke-virtual {v4, v0}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 415
    invoke-virtual {v4}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v2

    .line 416
    invoke-virtual {v2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    const/16 v4, 0x400

    .line 417
    new-array v4, v4, [B

    .line 418
    :goto_35
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_45

    .line 419
    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v4}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_35

    .line 421
    :cond_45
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_48} :catch_48

    .line 427
    :catch_48
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 428
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "netcfg data -> "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/framgia/android/emulator/EmulatorDetector;->log(Ljava/lang/String;)V

    .line 430
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_9a

    .line 431
    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 434
    array-length v3, v2

    move v4, v1

    :goto_6c
    if-ge v4, v3, :cond_9a

    aget-object v5, v2, v4

    .line 435
    const-string v6, "wlan0"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_88

    const-string v6, "tunl0"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_88

    const-string v6, "eth0"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_97

    :cond_88
    const-string v6, "10.0.2.15"

    .line 436
    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_97

    .line 438
    const-string v1, "Check IP is detected"

    invoke-direct {p0, v1}, Lcom/framgia/android/emulator/EmulatorDetector;->log(Ljava/lang/String;)V

    move v1, v0

    goto :goto_9a

    :cond_97
    add-int/lit8 v4, v4, 0x1

    goto :goto_6c

    :cond_9a
    :goto_9a
    return v1
.end method

.method private checkOperatorNameAndroid()Z
    .registers 3

    .line 338
    iget-object v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->mContext:Landroid/content/Context;

    const-string v1, "phone"

    .line 339
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object v0

    .line 340
    const-string v1, "android"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 341
    const-string v0, "Check operator name android is detected"

    invoke-direct {p0, v0}, Lcom/framgia/android/emulator/EmulatorDetector;->log(Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0

    :cond_1d
    const/4 v0, 0x0

    return v0
.end method

.method private checkPackageName()Z
    .registers 6

    .line 264
    iget-boolean v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->isCheckPackage:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->mListPackageName:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_3a

    .line 267
    :cond_e
    iget-object v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 268
    iget-object v2, p0, Lcom/framgia/android/emulator/EmulatorDetector;->mListPackageName:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 269
    invoke-virtual {v0, v3}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    if-eqz v3, :cond_1a

    const/high16 v4, 0x10000

    .line 271
    invoke-virtual {v0, v3, v4}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v3

    .line 272
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1a

    const/4 v0, 0x1

    return v0

    :cond_3a
    :goto_3a
    return v1
.end method

.method private checkPhoneNumber()Z
    .registers 7

    .line 292
    iget-object v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->mContext:Landroid/content/Context;

    const-string v1, "phone"

    .line 293
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 295
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getLine1Number()Ljava/lang/String;

    move-result-object v0

    .line 297
    sget-object v1, Lcom/framgia/android/emulator/EmulatorDetector;->PHONE_NUMBERS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_13
    if-ge v4, v2, :cond_27

    aget-object v5, v1, v4

    .line 298
    invoke-virtual {v5, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_24

    .line 299
    const-string v0, " check phone number is detected"

    invoke-direct {p0, v0}, Lcom/framgia/android/emulator/EmulatorDetector;->log(Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0

    :cond_24
    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    :cond_27
    return v3
.end method

.method private checkQEmuDrivers()Z
    .registers 11

    const/4 v0, 0x2

    .line 348
    new-array v1, v0, [Ljava/io/File;

    new-instance v2, Ljava/io/File;

    const-string v3, "/proc/tty/drivers"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-instance v2, Ljava/io/File;

    const-string v4, "/proc/cpuinfo"

    invoke-direct {v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x1

    aput-object v2, v1, v4

    move v2, v3

    :goto_18
    if-ge v2, v0, :cond_5b

    aget-object v5, v1, v2

    .line 349
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_58

    invoke-virtual {v5}, Ljava/io/File;->canRead()Z

    move-result v6

    if-eqz v6, :cond_58

    const/16 v6, 0x400

    .line 350
    new-array v6, v6, [B

    .line 352
    :try_start_2c
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 353
    invoke-virtual {v7, v6}, Ljava/io/InputStream;->read([B)I

    .line 354
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_37} :catch_38

    goto :goto_3c

    :catch_38
    move-exception v5

    .line 356
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    .line 359
    :goto_3c
    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/lang/String;-><init>([B)V

    .line 360
    sget-object v6, Lcom/framgia/android/emulator/EmulatorDetector;->QEMU_DRIVERS:[Ljava/lang/String;

    array-length v7, v6

    move v8, v3

    :goto_45
    if-ge v8, v7, :cond_58

    aget-object v9, v6, v8

    .line 361
    invoke-virtual {v5, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_55

    .line 362
    const-string v0, "Check QEmuDrivers is detected"

    invoke-direct {p0, v0}, Lcom/framgia/android/emulator/EmulatorDetector;->log(Ljava/lang/String;)V

    return v4

    :cond_55
    add-int/lit8 v8, v8, 0x1

    goto :goto_45

    :cond_58
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    :cond_5b
    return v3
.end method

.method private checkQEmuProps()Z
    .registers 9

    .line 386
    sget-object v0, Lcom/framgia/android/emulator/EmulatorDetector;->PROPERTIES:[Lcom/framgia/android/emulator/Property;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_6
    if-ge v3, v1, :cond_2b

    aget-object v5, v0, v3

    .line 387
    iget-object v6, p0, Lcom/framgia/android/emulator/EmulatorDetector;->mContext:Landroid/content/Context;

    iget-object v7, v5, Lcom/framgia/android/emulator/Property;->name:Ljava/lang/String;

    invoke-direct {p0, v6, v7}, Lcom/framgia/android/emulator/EmulatorDetector;->getProp(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 388
    iget-object v7, v5, Lcom/framgia/android/emulator/Property;->seek_value:Ljava/lang/String;

    if-nez v7, :cond_1a

    if-eqz v6, :cond_1a

    add-int/lit8 v4, v4, 0x1

    .line 391
    :cond_1a
    iget-object v7, v5, Lcom/framgia/android/emulator/Property;->seek_value:Ljava/lang/String;

    if-eqz v7, :cond_28

    iget-object v5, v5, Lcom/framgia/android/emulator/Property;->seek_value:Ljava/lang/String;

    .line 392
    invoke-virtual {v6, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_28

    add-int/lit8 v4, v4, 0x1

    :cond_28
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_2b
    const/4 v0, 0x5

    if-lt v4, v0, :cond_35

    .line 399
    const-string v0, "Check QEmuProps is detected"

    invoke-direct {p0, v0}, Lcom/framgia/android/emulator/EmulatorDetector;->log(Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0

    :cond_35
    return v2
.end method

.method private checkTelephony()Z
    .registers 3

    .line 281
    iget-object v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.READ_PHONE_STATE"

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2e

    iget-boolean v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->isTelephony:Z

    if-eqz v0, :cond_2e

    .line 282
    invoke-direct {p0}, Lcom/framgia/android/emulator/EmulatorDetector;->isSupportTelePhony()Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 283
    invoke-direct {p0}, Lcom/framgia/android/emulator/EmulatorDetector;->checkPhoneNumber()Z

    move-result v0

    if-nez v0, :cond_2d

    .line 284
    invoke-direct {p0}, Lcom/framgia/android/emulator/EmulatorDetector;->checkDeviceId()Z

    move-result v0

    if-nez v0, :cond_2d

    .line 285
    invoke-direct {p0}, Lcom/framgia/android/emulator/EmulatorDetector;->checkImsi()Z

    move-result v0

    if-nez v0, :cond_2d

    .line 286
    invoke-direct {p0}, Lcom/framgia/android/emulator/EmulatorDetector;->checkOperatorNameAndroid()Z

    move-result v0

    if-eqz v0, :cond_2e

    :cond_2d
    const/4 v1, 0x1

    :cond_2e
    return v1
.end method

.method private detect()Z
    .registers 4

    .line 202
    invoke-static {}, Lcom/framgia/android/emulator/EmulatorDetector;->getDeviceInfo()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/framgia/android/emulator/EmulatorDetector;->log(Ljava/lang/String;)V

    .line 206
    invoke-direct {p0}, Lcom/framgia/android/emulator/EmulatorDetector;->checkBasic()Z

    move-result v0

    .line 207
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Check basic "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/framgia/android/emulator/EmulatorDetector;->log(Ljava/lang/String;)V

    if-nez v0, :cond_35

    .line 212
    invoke-direct {p0}, Lcom/framgia/android/emulator/EmulatorDetector;->checkAdvanced()Z

    move-result v0

    .line 213
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Check Advanced "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/framgia/android/emulator/EmulatorDetector;->log(Ljava/lang/String;)V

    :cond_35
    if-nez v0, :cond_4d

    .line 218
    invoke-direct {p0}, Lcom/framgia/android/emulator/EmulatorDetector;->checkPackageName()Z

    move-result v0

    .line 219
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Check Package Name "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/framgia/android/emulator/EmulatorDetector;->log(Ljava/lang/String;)V

    :cond_4d
    return v0
.end method

.method public static getDeviceInfo()Ljava/lang/String;
    .registers 2

    .line 479
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Build.PRODUCT: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nBuild.MANUFACTURER: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nBuild.BRAND: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nBuild.DEVICE: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nBuild.MODEL: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nBuild.HARDWARE: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nBuild.FINGERPRINT: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getProp(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 450
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    .line 451
    const-string v0, "android.os.SystemProperties"

    invoke-virtual {p1, v0}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 453
    const-string v0, "get"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p1, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 456
    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 458
    invoke-virtual {v0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_22} :catch_23

    return-object p1

    :catch_23
    const/4 p1, 0x0

    return-object p1
.end method

.method private isSupportTelePhony()Z
    .registers 4

    .line 466
    iget-object v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 467
    const-string v1, "android.hardware.telephony"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    .line 468
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Supported TelePhony: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/framgia/android/emulator/EmulatorDetector;->log(Ljava/lang/String;)V

    return v0
.end method

.method private log(Ljava/lang/String;)V
    .registers 3

    .line 473
    iget-boolean v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->isDebug:Z

    if-eqz v0, :cond_f

    .line 474
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    return-void
.end method

.method public static with(Landroid/content/Context;)Lcom/framgia/android/emulator/EmulatorDetector;
    .registers 2

    if-eqz p0, :cond_14

    .line 133
    sget-object v0, Lcom/framgia/android/emulator/EmulatorDetector;->mEmulatorDetector:Lcom/framgia/android/emulator/EmulatorDetector;

    if-nez v0, :cond_11

    .line 134
    new-instance v0, Lcom/framgia/android/emulator/EmulatorDetector;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/framgia/android/emulator/EmulatorDetector;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/framgia/android/emulator/EmulatorDetector;->mEmulatorDetector:Lcom/framgia/android/emulator/EmulatorDetector;

    .line 135
    :cond_11
    sget-object p0, Lcom/framgia/android/emulator/EmulatorDetector;->mEmulatorDetector:Lcom/framgia/android/emulator/EmulatorDetector;

    return-object p0

    .line 131
    :cond_14
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Context must not be null."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public addPackageName(Ljava/lang/String;)Lcom/framgia/android/emulator/EmulatorDetector;
    .registers 3

    .line 173
    iget-object v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->mListPackageName:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addPackageName(Ljava/util/List;)Lcom/framgia/android/emulator/EmulatorDetector;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/framgia/android/emulator/EmulatorDetector;"
        }
    .end annotation

    .line 178
    iget-object v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->mListPackageName:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public detect(Lcom/framgia/android/emulator/EmulatorDetector$OnEmulatorDetectorListener;)V
    .registers 4

    .line 187
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/framgia/android/emulator/EmulatorDetector$1;

    invoke-direct {v1, p0, p1}, Lcom/framgia/android/emulator/EmulatorDetector$1;-><init>(Lcom/framgia/android/emulator/EmulatorDetector;Lcom/framgia/android/emulator/EmulatorDetector$OnEmulatorDetectorListener;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 196
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public getPackageNameList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 183
    iget-object v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->mListPackageName:Ljava/util/List;

    return-object v0
.end method

.method public isCheckPackage()Z
    .registers 2

    .line 159
    iget-boolean v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->isCheckPackage:Z

    return v0
.end method

.method public isCheckTelephony()Z
    .registers 2

    .line 155
    iget-boolean v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->isTelephony:Z

    return v0
.end method

.method public isDebug()Z
    .registers 2

    .line 151
    iget-boolean v0, p0, Lcom/framgia/android/emulator/EmulatorDetector;->isDebug:Z

    return v0
.end method

.method public setCheckPackage(Z)Lcom/framgia/android/emulator/EmulatorDetector;
    .registers 2

    .line 168
    iput-boolean p1, p0, Lcom/framgia/android/emulator/EmulatorDetector;->isCheckPackage:Z

    return-object p0
.end method

.method public setCheckTelephony(Z)Lcom/framgia/android/emulator/EmulatorDetector;
    .registers 2

    .line 163
    iput-boolean p1, p0, Lcom/framgia/android/emulator/EmulatorDetector;->isTelephony:Z

    return-object p0
.end method

.method public setDebug(Z)Lcom/framgia/android/emulator/EmulatorDetector;
    .registers 2

    .line 146
    iput-boolean p1, p0, Lcom/framgia/android/emulator/EmulatorDetector;->isDebug:Z

    return-object p0
.end method

###### Class com.framgia.android.emulator.EmulatorDetector.AnonymousClass1 (com.framgia.android.emulator.EmulatorDetector$1)
.class Lcom/framgia/android/emulator/EmulatorDetector$1;
.super Ljava/lang/Object;
.source "EmulatorDetector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/framgia/android/emulator/EmulatorDetector;->detect(Lcom/framgia/android/emulator/EmulatorDetector$OnEmulatorDetectorListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/framgia/android/emulator/EmulatorDetector;

.field final synthetic val$pOnEmulatorDetectorListener:Lcom/framgia/android/emulator/EmulatorDetector$OnEmulatorDetectorListener;


# direct methods
.method constructor <init>(Lcom/framgia/android/emulator/EmulatorDetector;Lcom/framgia/android/emulator/EmulatorDetector$OnEmulatorDetectorListener;)V
    .registers 3

    .line 187
    iput-object p1, p0, Lcom/framgia/android/emulator/EmulatorDetector$1;->this$0:Lcom/framgia/android/emulator/EmulatorDetector;

    iput-object p2, p0, Lcom/framgia/android/emulator/EmulatorDetector$1;->val$pOnEmulatorDetectorListener:Lcom/framgia/android/emulator/EmulatorDetector$OnEmulatorDetectorListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 190
    iget-object v0, p0, Lcom/framgia/android/emulator/EmulatorDetector$1;->this$0:Lcom/framgia/android/emulator/EmulatorDetector;

    invoke-static {v0}, Lcom/framgia/android/emulator/EmulatorDetector;->access$000(Lcom/framgia/android/emulator/EmulatorDetector;)Z

    move-result v0

    .line 191
    iget-object v1, p0, Lcom/framgia/android/emulator/EmulatorDetector$1;->this$0:Lcom/framgia/android/emulator/EmulatorDetector;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "This System is Emulator: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/framgia/android/emulator/EmulatorDetector;->access$100(Lcom/framgia/android/emulator/EmulatorDetector;Ljava/lang/String;)V

    .line 192
    iget-object v1, p0, Lcom/framgia/android/emulator/EmulatorDetector$1;->val$pOnEmulatorDetectorListener:Lcom/framgia/android/emulator/EmulatorDetector$OnEmulatorDetectorListener;

    if-eqz v1, :cond_21

    .line 193
    invoke-interface {v1, v0}, Lcom/framgia/android/emulator/EmulatorDetector$OnEmulatorDetectorListener;->onResult(Z)V

    :cond_21
    return-void
.end method

###### Class com.framgia.android.emulator.EmulatorDetector.OnEmulatorDetectorListener (com.framgia.android.emulator.EmulatorDetector$OnEmulatorDetectorListener)
.class public interface abstract Lcom/framgia/android/emulator/EmulatorDetector$OnEmulatorDetectorListener;
.super Ljava/lang/Object;
.source "EmulatorDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/framgia/android/emulator/EmulatorDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnEmulatorDetectorListener"
.end annotation


# virtual methods
.method public abstract onResult(Z)V
.end method
