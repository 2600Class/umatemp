###### Class jp.cygames.omotenashi.push.UtilDataModelHelper (jp.cygames.omotenashi.push.UtilDataModelHelper)
.class final Ljp/cygames/omotenashi/push/UtilDataModelHelper;
.super Ljava/lang/Object;
.source "UtilDataModelHelper.java"


# static fields
.field private static final DATE_FORMAT:Ljava/lang/String; = "yyyy-MM-dd\'T\'HH:mm:ssZ"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCreatedAtFromString(Ljava/lang/String;)Ljava/util/Calendar;
    .registers 5

    if-nez p0, :cond_7

    .line 35
    invoke-static {}, Ljp/cygames/omotenashi/push/UtilDataModelHelper;->getEpoch()Ljava/util/Calendar;

    move-result-object p0

    return-object p0

    .line 37
    :cond_7
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 38
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd\'T\'HH:mm:ssZ"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 40
    :try_start_14
    invoke-virtual {v1, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V
    :try_end_1b
    .catch Ljava/text/ParseException; {:try_start_14 .. :try_end_1b} :catch_1c

    return-object v0

    .line 43
    :catch_1c
    const-string v0, "created_at: %s is not valid format."

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Ljp/cygames/omotenashi/core/OmoteLog;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 44
    invoke-static {}, Ljp/cygames/omotenashi/push/UtilDataModelHelper;->getEpoch()Ljava/util/Calendar;

    move-result-object p0

    return-object p0
.end method

.method private static getEpoch()Ljava/util/Calendar;
    .registers 3

    .line 50
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 51
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    return-object v0
.end method

.method static getFormattedDate(Ljava/util/Calendar;)Ljava/lang/String;
    .registers 4

    .line 63
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd\'T\'HH:mm:ssZ"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 64
    invoke-virtual {p0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
