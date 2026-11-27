###### Class com.framgia.android.emulator.Property (com.framgia.android.emulator.Property)
.class Lcom/framgia/android/emulator/Property;
.super Ljava/lang/Object;
.source "Property.java"


# instance fields
.field public name:Ljava/lang/String;

.field public seek_value:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/framgia/android/emulator/Property;->name:Ljava/lang/String;

    .line 12
    iput-object p2, p0, Lcom/framgia/android/emulator/Property;->seek_value:Ljava/lang/String;

    return-void
.end method
