###### Class jp.cygames.omotenashi.push.NotifierUtility (jp.cygames.omotenashi.push.NotifierUtility)
.class Ljp/cygames/omotenashi/push/NotifierUtility;
.super Ljava/lang/Object;
.source "NotifierUtility.java"


# static fields
.field static final PRIMARY_CHANNEL:Ljava/lang/String; = "default"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mImagePath:Ljava/lang/String;

.field private mLaunchIntent:Landroid/app/PendingIntent;

.field private final mNotificationId:I

.field private final mText:Ljava/lang/String;

.field private final mTitle:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Landroid/content/Intent;)V
    .registers 7

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Ljp/cygames/omotenashi/push/NotifierUtility;->mContext:Landroid/content/Context;

    .line 55
    iput-object p2, p0, Ljp/cygames/omotenashi/push/NotifierUtility;->mTitle:Ljava/lang/String;

    .line 56
    iput-object p3, p0, Ljp/cygames/omotenashi/push/NotifierUtility;->mText:Ljava/lang/String;

    .line 57
    iput-object p5, p0, Ljp/cygames/omotenashi/push/NotifierUtility;->mImagePath:Ljava/lang/String;

    .line 58
    iput p4, p0, Ljp/cygames/omotenashi/push/NotifierUtility;->mNotificationId:I

    .line 61
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x1f

    if-lt p2, p3, :cond_16

    const/high16 p2, 0x14000000

    goto :goto_18

    :cond_16
    const/high16 p2, 0x10000000

    .line 64
    :goto_18
    invoke-static {p1, p4, p6, p2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    iput-object p1, p0, Ljp/cygames/omotenashi/push/NotifierUtility;->mLaunchIntent:Landroid/app/PendingIntent;

    return-void
.end method


# virtual methods
.method createBuilder()Landroid/app/Notification$Builder;
    .registers 4

    .line 74
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_10

    .line 76
    new-instance v0, Landroid/app/Notification$Builder;

    iget-object v1, p0, Ljp/cygames/omotenashi/push/NotifierUtility;->mContext:Landroid/content/Context;

    const-string v2, "default"

    invoke-direct {v0, v1, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-object v0

    .line 79
    :cond_10
    new-instance v0, Landroid/app/Notification$Builder;

    iget-object v1, p0, Ljp/cygames/omotenashi/push/NotifierUtility;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method getManager()Landroid/app/NotificationManager;
    .registers 3

    .line 176
    iget-object v0, p0, Ljp/cygames/omotenashi/push/NotifierUtility;->mContext:Landroid/content/Context;

    const-string v1, "notification"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    return-object v0
.end method

.method getMessageText()Ljava/lang/String;
    .registers 2

    .line 186
    iget-object v0, p0, Ljp/cygames/omotenashi/push/NotifierUtility;->mText:Ljava/lang/String;

    return-object v0
.end method

.method getNotificationId()I
    .registers 2

    .line 195
    iget v0, p0, Ljp/cygames/omotenashi/push/NotifierUtility;->mNotificationId:I

    return v0
.end method

.method setBigPictureStyle(Landroid/app/Notification$Builder;Landroid/graphics/Bitmap;)V
    .registers 4

    if-eqz p2, :cond_14

    .line 148
    new-instance v0, Landroid/app/Notification$BigPictureStyle;

    invoke-direct {v0}, Landroid/app/Notification$BigPictureStyle;-><init>()V

    .line 149
    invoke-virtual {v0, p2}, Landroid/app/Notification$BigPictureStyle;->bigPicture(Landroid/graphics/Bitmap;)Landroid/app/Notification$BigPictureStyle;

    .line 150
    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/NotifierUtility;->getMessageText()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/app/Notification$BigPictureStyle;->setSummaryText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigPictureStyle;

    .line 151
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    :cond_14
    return-void
.end method

.method setBigTextStyle(Landroid/app/Notification$Builder;)V
    .registers 4

    .line 136
    new-instance v0, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v0}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 137
    iget-object v1, p0, Ljp/cygames/omotenashi/push/NotifierUtility;->mText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    .line 138
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    return-void
.end method

.method setContentIntent(Landroid/app/Notification$Builder;)V
    .registers 3

    .line 124
    iget-object v0, p0, Ljp/cygames/omotenashi/push/NotifierUtility;->mLaunchIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_7

    .line 125
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    :cond_7
    return-void
.end method

.method setDefaults(Ljp/cygames/omotenashi/push/ConfigModel;Landroid/app/Notification$Builder;)V
    .registers 5

    .line 113
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_d

    .line 114
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/ConfigModel;->getDefaultNotificationOptions()I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/app/Notification$Builder;->setDefaults(I)Landroid/app/Notification$Builder;

    :cond_d
    return-void
.end method

.method setLargeIcon(Ljp/cygames/omotenashi/push/ConfigModel;Landroid/app/Notification$Builder;)V
    .registers 6

    .line 88
    iget-object v0, p0, Ljp/cygames/omotenashi/push/NotifierUtility;->mImagePath:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_2b

    .line 90
    iget-object p1, p0, Ljp/cygames/omotenashi/push/NotifierUtility;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x1050005

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    .line 91
    iget-object v1, p0, Ljp/cygames/omotenashi/push/NotifierUtility;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x1050006

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    const/4 v2, 0x1

    .line 92
    invoke-static {v0, p1, v1, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 93
    invoke-virtual {p2, p1}, Landroid/app/Notification$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroid/app/Notification$Builder;

    goto :goto_38

    .line 96
    :cond_2b
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/ConfigModel;->getNotificationLargeIcon()I

    move-result p1

    .line 101
    iget-object v0, p0, Ljp/cygames/omotenashi/push/NotifierUtility;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object p1

    .line 102
    invoke-virtual {p2, p1}, Landroid/app/Notification$Builder;->setLargeIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    :goto_38
    return-void
.end method

.method setMessageTitle(Ljp/cygames/omotenashi/push/ConfigModel;Landroid/app/Notification$Builder;)V
    .registers 4

    .line 162
    iget-object v0, p0, Ljp/cygames/omotenashi/push/NotifierUtility;->mTitle:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 163
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/ConfigModel;->getNotificationTitle()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    goto :goto_15

    .line 165
    :cond_10
    iget-object p1, p0, Ljp/cygames/omotenashi/push/NotifierUtility;->mTitle:Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    :goto_15
    return-void
.end method
