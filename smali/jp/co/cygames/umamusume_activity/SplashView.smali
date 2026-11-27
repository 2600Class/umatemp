###### Class jp.co.cygames.umamusume_activity.SplashView (jp.co.cygames.umamusume_activity.SplashView)
.class public Ljp/co/cygames/umamusume_activity/SplashView;
.super Landroid/view/View;
.source "SplashView.java"


# static fields
.field private static final layerDrawableBitmapIndex:I = 0x1

.field private static final unityCanvasHeight:I = 0x780

.field private static final unityCanvasWidth:I = 0x438

.field private static final unityImageHeight:I = 0x9d8

.field private static final unityImageWidth:I = 0x5a0


# instance fields
.field bitmap1:Landroid/graphics/Bitmap;

.field bitmap2:Landroid/graphics/Bitmap;

.field imageIdentifier:I

.field layerDrawable:Landroid/graphics/drawable/LayerDrawable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 29
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 30
    invoke-virtual {p0}, Ljp/co/cygames/umamusume_activity/SplashView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p0}, Ljp/co/cygames/umamusume_activity/SplashView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "unity_static_splash"

    const-string v2, "drawable"

    invoke-virtual {p1, v1, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Ljp/co/cygames/umamusume_activity/SplashView;->imageIdentifier:I

    if-eqz p1, :cond_1e

    .line 32
    invoke-virtual {p0}, Ljp/co/cygames/umamusume_activity/SplashView;->forceLayout()V

    :cond_1e
    return-void
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .registers 3

    .line 90
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 91
    iget-object v0, p0, Ljp/co/cygames/umamusume_activity/SplashView;->layerDrawable:Landroid/graphics/drawable/LayerDrawable;

    if-eqz v0, :cond_15

    const/4 v1, 0x1

    .line 92
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 95
    :cond_15
    iget-object v0, p0, Ljp/co/cygames/umamusume_activity/SplashView;->bitmap1:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_1f

    .line 96
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 97
    iput-object v1, p0, Ljp/co/cygames/umamusume_activity/SplashView;->bitmap1:Landroid/graphics/Bitmap;

    .line 99
    :cond_1f
    iget-object v0, p0, Ljp/co/cygames/umamusume_activity/SplashView;->bitmap2:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_28

    .line 100
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 101
    iput-object v1, p0, Ljp/co/cygames/umamusume_activity/SplashView;->bitmap2:Landroid/graphics/Bitmap;

    :cond_28
    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 7

    .line 38
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    .line 39
    iget p1, p0, Ljp/co/cygames/umamusume_activity/SplashView;->imageIdentifier:I

    if-nez p1, :cond_8

    return-void

    .line 42
    :cond_8
    iget-object p1, p0, Ljp/co/cygames/umamusume_activity/SplashView;->bitmap1:Landroid/graphics/Bitmap;

    const/4 p2, 0x0

    if-nez p1, :cond_20

    .line 43
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 44
    iput-boolean p2, p1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 45
    invoke-virtual {p0}, Ljp/co/cygames/umamusume_activity/SplashView;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    iget p4, p0, Ljp/co/cygames/umamusume_activity/SplashView;->imageIdentifier:I

    invoke-static {p3, p4, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Ljp/co/cygames/umamusume_activity/SplashView;->bitmap1:Landroid/graphics/Bitmap;

    .line 47
    :cond_20
    iget-object p1, p0, Ljp/co/cygames/umamusume_activity/SplashView;->bitmap1:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    .line 48
    iget-object p3, p0, Ljp/co/cygames/umamusume_activity/SplashView;->bitmap1:Landroid/graphics/Bitmap;

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    .line 49
    invoke-virtual {p0}, Ljp/co/cygames/umamusume_activity/SplashView;->getWidth()I

    move-result p4

    .line 50
    invoke-virtual {p0}, Ljp/co/cygames/umamusume_activity/SplashView;->getHeight()I

    move-result p5

    if-eqz p4, :cond_b3

    if-nez p5, :cond_3a

    goto/16 :goto_b3

    :cond_3a
    int-to-float p1, p1

    int-to-float p3, p3

    div-float/2addr p1, p3

    int-to-float p3, p4

    int-to-float v0, p5

    div-float/2addr p3, v0

    const/high16 v0, 0x3f100000    # 0.5625f

    cmpg-float p3, p3, v0

    if-gtz p3, :cond_4e

    mul-int/lit16 p4, p4, 0x5a0

    .line 61
    div-int/lit16 p4, p4, 0x438

    int-to-float p3, p4

    div-float/2addr p3, p1

    float-to-int p1, p3

    goto :goto_56

    :cond_4e
    mul-int/lit16 p5, p5, 0x9d8

    .line 66
    div-int/lit16 p3, p5, 0x780

    int-to-float p4, p3

    mul-float/2addr p4, p1

    float-to-int p4, p4

    move p1, p3

    .line 70
    :goto_56
    iget-object p3, p0, Ljp/co/cygames/umamusume_activity/SplashView;->bitmap2:Landroid/graphics/Bitmap;

    if-eqz p3, :cond_75

    .line 71
    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    if-ne p3, p4, :cond_69

    iget-object p3, p0, Ljp/co/cygames/umamusume_activity/SplashView;->bitmap2:Landroid/graphics/Bitmap;

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    if-ne p3, p1, :cond_69

    return-void

    .line 74
    :cond_69
    iget-object p3, p0, Ljp/co/cygames/umamusume_activity/SplashView;->bitmap2:Landroid/graphics/Bitmap;

    iget-object p5, p0, Ljp/co/cygames/umamusume_activity/SplashView;->bitmap1:Landroid/graphics/Bitmap;

    if-eq p3, p5, :cond_75

    .line 75
    invoke-virtual {p3}, Landroid/graphics/Bitmap;->recycle()V

    const/4 p3, 0x0

    .line 76
    iput-object p3, p0, Ljp/co/cygames/umamusume_activity/SplashView;->bitmap2:Landroid/graphics/Bitmap;

    .line 79
    :cond_75
    iget-object p3, p0, Ljp/co/cygames/umamusume_activity/SplashView;->bitmap1:Landroid/graphics/Bitmap;

    const/4 p5, 0x1

    invoke-static {p3, p4, p1, p5}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Ljp/co/cygames/umamusume_activity/SplashView;->bitmap2:Landroid/graphics/Bitmap;

    .line 80
    invoke-virtual {p0}, Ljp/co/cygames/umamusume_activity/SplashView;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    iget p3, p3, Landroid/util/DisplayMetrics;->densityDpi:I

    invoke-virtual {p1, p3}, Landroid/graphics/Bitmap;->setDensity(I)V

    .line 81
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    const/high16 p3, -0x1000000

    invoke-direct {p1, p3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 82
    new-instance p3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Ljp/co/cygames/umamusume_activity/SplashView;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    iget-object v0, p0, Ljp/co/cygames/umamusume_activity/SplashView;->bitmap2:Landroid/graphics/Bitmap;

    invoke-direct {p3, p4, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    const/16 p4, 0x11

    .line 83
    invoke-virtual {p3, p4}, Landroid/graphics/drawable/BitmapDrawable;->setGravity(I)V

    .line 84
    new-instance p4, Landroid/graphics/drawable/LayerDrawable;

    const/4 v0, 0x2

    new-array v0, v0, [Landroid/graphics/drawable/Drawable;

    aput-object p1, v0, p2

    aput-object p3, v0, p5

    invoke-direct {p4, v0}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    iput-object p4, p0, Ljp/co/cygames/umamusume_activity/SplashView;->layerDrawable:Landroid/graphics/drawable/LayerDrawable;

    .line 85
    invoke-virtual {p0, p4}, Ljp/co/cygames/umamusume_activity/SplashView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_b3
    :goto_b3
    return-void
.end method
