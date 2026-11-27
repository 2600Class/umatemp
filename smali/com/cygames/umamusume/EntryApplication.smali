###### Class com.cygames.umamusume.EntryApplication (com.cygames.umamusume.EntryApplication)
.class public Lcom/cygames/umamusume/EntryApplication;
.super Landroid/app/Application;


# static fields
.field public static mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .registers 2

    invoke-super {p0, p1}, Landroid/app/Application;->attachBaseContext(Landroid/content/Context;)V

    sput-object p0, Lcom/cygames/umamusume/EntryApplication;->mContext:Landroid/content/Context;

    invoke-static {}, Lutil001/framework/load;->entry()V

    return-void
.end method

.method public onCreate()V
    .registers 1

    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    return-void
.end method
