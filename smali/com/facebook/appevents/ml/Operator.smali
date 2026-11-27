###### Class com.facebook.appevents.ml.Operator (com.facebook.appevents.ml.Operator)
.class public final Lcom/facebook/appevents/ml/Operator;
.super Ljava/lang/Object;
.source "Operator.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0011\n\u0002\u0008\u0006\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000b\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0006H\u0007J\u001b\u0010\u0008\u001a\u00020\u00062\u000c\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00060\nH\u0007\u00a2\u0006\u0002\u0010\u000bJ\u0018\u0010\u000c\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\r\u001a\u00020\u0006H\u0007J \u0010\u000e\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\r\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0006H\u0007J+\u0010\u000f\u001a\u00020\u00062\u000c\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00110\n2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\r\u001a\u00020\u0006H\u0007\u00a2\u0006\u0002\u0010\u0014J\u0018\u0010\u0015\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0016\u001a\u00020\u0013H\u0007J\u0018\u0010\u0017\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0018\u001a\u00020\u0013H\u0007J\u0018\u0010\u0019\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\r\u001a\u00020\u0006H\u0007J\u0010\u0010\u001a\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0007J\u0010\u0010\u001b\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0007J\u0010\u0010\u001c\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u0006H\u0007J\u0010\u0010\u001d\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u0006H\u0007\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/facebook/appevents/ml/Operator;",
        "",
        "()V",
        "addmv",
        "",
        "x",
        "Lcom/facebook/appevents/ml/MTensor;",
        "b",
        "concatenate",
        "tensors",
        "",
        "([Lcom/facebook/appevents/ml/MTensor;)Lcom/facebook/appevents/ml/MTensor;",
        "conv1D",
        "w",
        "dense",
        "embedding",
        "texts",
        "",
        "seqLength",
        "",
        "([Ljava/lang/String;ILcom/facebook/appevents/ml/MTensor;)Lcom/facebook/appevents/ml/MTensor;",
        "flatten",
        "startDim",
        "maxPool1D",
        "poolSize",
        "mul",
        "relu",
        "softmax",
        "transpose2D",
        "transpose3D",
        "facebook-core_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lcom/facebook/appevents/ml/Operator;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/facebook/appevents/ml/Operator;

    invoke-direct {v0}, Lcom/facebook/appevents/ml/Operator;-><init>()V

    sput-object v0, Lcom/facebook/appevents/ml/Operator;->INSTANCE:Lcom/facebook/appevents/ml/Operator;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final addmv(Lcom/facebook/appevents/ml/MTensor;Lcom/facebook/appevents/ml/MTensor;)V
    .registers 15
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-class v0, Lcom/facebook/appevents/ml/Operator;

    invoke-static {v0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->isObjectCrashing(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    return-void

    :cond_9
    :try_start_9
    const-string v1, "x"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "b"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 19
    invoke-virtual {p0, v1}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v2

    const/4 v3, 0x1

    .line 20
    invoke-virtual {p0, v3}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v3

    const/4 v4, 0x2

    .line 21
    invoke-virtual {p0, v4}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v4

    .line 22
    invoke-virtual {p0}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object p0

    .line 23
    invoke-virtual {p1}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object p1

    if-lez v2, :cond_56

    move v5, v1

    :goto_2d
    add-int/lit8 v6, v5, 0x1

    if-lez v3, :cond_51

    move v7, v1

    :goto_32
    add-int/lit8 v8, v7, 0x1

    if-lez v4, :cond_4c

    move v9, v1

    :goto_37
    add-int/lit8 v10, v9, 0x1

    mul-int v11, v5, v3

    mul-int/2addr v11, v4

    mul-int v12, v7, v4

    add-int/2addr v11, v12

    add-int/2addr v11, v9

    .line 27
    aget v12, p0, v11

    aget v9, p1, v9

    add-float/2addr v12, v9

    aput v12, p0, v11
    :try_end_47
    .catchall {:try_start_9 .. :try_end_47} :catchall_57

    if-lt v10, v4, :cond_4a

    goto :goto_4c

    :cond_4a
    move v9, v10

    goto :goto_37

    :cond_4c
    :goto_4c
    if-lt v8, v3, :cond_4f

    goto :goto_51

    :cond_4f
    move v7, v8

    goto :goto_32

    :cond_51
    :goto_51
    if-lt v6, v2, :cond_54

    goto :goto_56

    :cond_54
    move v5, v6

    goto :goto_2d

    :cond_56
    :goto_56
    return-void

    :catchall_57
    move-exception p0

    .line 31
    invoke-static {p0, v0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->handleThrowable(Ljava/lang/Throwable;Ljava/lang/Object;)V

    return-void
.end method

.method public static final concatenate([Lcom/facebook/appevents/ml/MTensor;)Lcom/facebook/appevents/ml/MTensor;
    .registers 17
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    move-object/from16 v0, p0

    const-class v1, Lcom/facebook/appevents/ml/Operator;

    invoke-static {v1}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->isObjectCrashing(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_c

    return-object v3

    :cond_c
    :try_start_c
    const-string v2, "tensors"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 82
    aget-object v4, v0, v2

    invoke-virtual {v4, v2}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v4

    .line 84
    array-length v5, v0

    add-int/lit8 v5, v5, -0x1

    const/4 v6, 0x1

    if-ltz v5, :cond_2e

    move v7, v2

    move v8, v7

    :goto_20
    add-int/lit8 v9, v7, 0x1

    .line 85
    aget-object v7, v0, v7

    invoke-virtual {v7, v6}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v7

    add-int/2addr v8, v7

    if-le v9, v5, :cond_2c

    goto :goto_2f

    :cond_2c
    move v7, v9

    goto :goto_20

    :cond_2e
    move v8, v2

    .line 87
    :goto_2f
    new-instance v5, Lcom/facebook/appevents/ml/MTensor;

    filled-new-array {v4, v8}, [I

    move-result-object v7

    invoke-direct {v5, v7}, Lcom/facebook/appevents/ml/MTensor;-><init>([I)V

    .line 88
    invoke-virtual {v5}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object v7

    if-lez v4, :cond_69

    move v9, v2

    :goto_3f
    add-int/lit8 v10, v9, 0x1

    mul-int v11, v9, v8

    .line 91
    array-length v12, v0

    add-int/lit8 v12, v12, -0x1

    if-ltz v12, :cond_63

    move v13, v2

    :goto_49
    add-int/lit8 v14, v13, 0x1

    .line 92
    aget-object v15, v0, v13

    invoke-virtual {v15}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object v15

    .line 93
    aget-object v13, v0, v13

    invoke-virtual {v13, v6}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v13

    mul-int v2, v9, v13

    .line 94
    invoke-static {v15, v2, v7, v11, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_5c
    .catchall {:try_start_c .. :try_end_5c} :catchall_6a

    add-int/2addr v11, v13

    if-le v14, v12, :cond_60

    goto :goto_63

    :cond_60
    move v13, v14

    const/4 v2, 0x0

    goto :goto_49

    :cond_63
    :goto_63
    if-lt v10, v4, :cond_66

    goto :goto_69

    :cond_66
    move v9, v10

    const/4 v2, 0x0

    goto :goto_3f

    :cond_69
    :goto_69
    return-object v5

    :catchall_6a
    move-exception v0

    .line 98
    invoke-static {v0, v1}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->handleThrowable(Ljava/lang/Throwable;Ljava/lang/Object;)V

    return-object v3
.end method

.method public static final conv1D(Lcom/facebook/appevents/ml/MTensor;Lcom/facebook/appevents/ml/MTensor;)Lcom/facebook/appevents/ml/MTensor;
    .registers 26
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-class v2, Lcom/facebook/appevents/ml/Operator;

    invoke-static {v2}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->isObjectCrashing(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_e

    return-object v4

    :cond_e
    :try_start_e
    const-string v3, "x"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "w"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 197
    invoke-virtual {v0, v3}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v5

    const/4 v6, 0x1

    .line 198
    invoke-virtual {v0, v6}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v7

    const/4 v8, 0x2

    .line 199
    invoke-virtual {v0, v8}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v9

    .line 200
    invoke-virtual {v1, v3}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v10

    sub-int v11, v7, v10

    add-int/2addr v11, v6

    .line 202
    invoke-virtual {v1, v8}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v6

    .line 203
    new-instance v8, Lcom/facebook/appevents/ml/MTensor;

    filled-new-array {v5, v11, v6}, [I

    move-result-object v12

    invoke-direct {v8, v12}, Lcom/facebook/appevents/ml/MTensor;-><init>([I)V

    .line 204
    invoke-virtual/range {p0 .. p0}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object v0

    .line 205
    invoke-virtual {v8}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object v12

    .line 206
    invoke-virtual/range {p1 .. p1}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object v1
    :try_end_47
    .catchall {:try_start_e .. :try_end_47} :catchall_d6

    if-lez v5, :cond_d3

    move v13, v3

    :goto_4a
    add-int/lit8 v14, v13, 0x1

    if-lez v6, :cond_c3

    move v15, v3

    :goto_4f
    add-int/lit8 v3, v15, 0x1

    if-lez v11, :cond_b4

    const/16 v16, 0x0

    :goto_55
    add-int/lit8 v4, v16, 0x1

    const/16 v17, 0x0

    if-lez v10, :cond_99

    const/16 v18, 0x0

    :goto_5d
    move-object/from16 v19, v2

    add-int/lit8 v2, v18, 0x1

    if-lez v9, :cond_8d

    const/16 v20, 0x0

    :goto_65
    move-object/from16 v21, v8

    add-int/lit8 v8, v20, 0x1

    mul-int v22, v7, v9

    mul-int v22, v22, v13

    add-int v23, v18, v16

    mul-int v23, v23, v9

    add-int v22, v22, v23

    add-int v22, v22, v20

    .line 214
    :try_start_75
    aget v22, v0, v22

    mul-int v23, v18, v9

    add-int v23, v23, v20

    mul-int v23, v23, v6

    add-int v23, v23, v15

    .line 215
    aget v20, v1, v23

    mul-float v22, v22, v20

    add-float v17, v17, v22

    if-lt v8, v9, :cond_88

    goto :goto_8f

    :cond_88
    move/from16 v20, v8

    move-object/from16 v8, v21

    goto :goto_65

    :cond_8d
    move-object/from16 v21, v8

    :goto_8f
    if-lt v2, v10, :cond_92

    goto :goto_9d

    :cond_92
    move/from16 v18, v2

    move-object/from16 v2, v19

    move-object/from16 v8, v21

    goto :goto_5d

    :cond_99
    move-object/from16 v19, v2

    move-object/from16 v21, v8

    :goto_9d
    mul-int v2, v11, v6

    mul-int/2addr v2, v13

    mul-int v16, v16, v6

    add-int v2, v2, v16

    add-int/2addr v2, v15

    .line 218
    aput v17, v12, v2
    :try_end_a7
    .catchall {:try_start_75 .. :try_end_a7} :catchall_b2

    if-lt v4, v11, :cond_aa

    goto :goto_b8

    :cond_aa
    move/from16 v16, v4

    move-object/from16 v2, v19

    move-object/from16 v8, v21

    const/4 v4, 0x0

    goto :goto_55

    :catchall_b2
    move-exception v0

    goto :goto_d9

    :cond_b4
    move-object/from16 v19, v2

    move-object/from16 v21, v8

    :goto_b8
    if-lt v3, v6, :cond_bb

    goto :goto_c7

    :cond_bb
    move v15, v3

    move-object/from16 v2, v19

    move-object/from16 v8, v21

    const/4 v3, 0x0

    const/4 v4, 0x0

    goto :goto_4f

    :cond_c3
    move-object/from16 v19, v2

    move-object/from16 v21, v8

    :goto_c7
    if-lt v14, v5, :cond_ca

    goto :goto_d5

    :cond_ca
    move v13, v14

    move-object/from16 v2, v19

    move-object/from16 v8, v21

    const/4 v3, 0x0

    const/4 v4, 0x0

    goto/16 :goto_4a

    :cond_d3
    move-object/from16 v21, v8

    :goto_d5
    return-object v21

    :catchall_d6
    move-exception v0

    move-object/from16 v19, v2

    :goto_d9
    move-object/from16 v1, v19

    .line 222
    invoke-static {v0, v1}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->handleThrowable(Ljava/lang/Throwable;Ljava/lang/Object;)V

    const/4 v1, 0x0

    return-object v1
.end method

.method public static final dense(Lcom/facebook/appevents/ml/MTensor;Lcom/facebook/appevents/ml/MTensor;Lcom/facebook/appevents/ml/MTensor;)Lcom/facebook/appevents/ml/MTensor;
    .registers 14
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-class v0, Lcom/facebook/appevents/ml/Operator;

    invoke-static {v0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->isObjectCrashing(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    return-object v2

    :cond_a
    :try_start_a
    const-string v1, "x"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "w"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "b"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 128
    invoke-virtual {p0, v1}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v3

    .line 129
    invoke-virtual {p2, v1}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v4

    .line 130
    invoke-static {p0, p1}, Lcom/facebook/appevents/ml/Operator;->mul(Lcom/facebook/appevents/ml/MTensor;Lcom/facebook/appevents/ml/MTensor;)Lcom/facebook/appevents/ml/MTensor;

    move-result-object p0

    .line 131
    invoke-virtual {p2}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object p1

    .line 132
    invoke-virtual {p0}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object p2

    if-lez v3, :cond_4c

    move v5, v1

    :goto_31
    add-int/lit8 v6, v5, 0x1

    if-lez v4, :cond_47

    move v7, v1

    :goto_36
    add-int/lit8 v8, v7, 0x1

    mul-int v9, v5, v4

    add-int/2addr v9, v7

    .line 135
    aget v10, p2, v9

    aget v7, p1, v7

    add-float/2addr v10, v7

    aput v10, p2, v9
    :try_end_42
    .catchall {:try_start_a .. :try_end_42} :catchall_4d

    if-lt v8, v4, :cond_45

    goto :goto_47

    :cond_45
    move v7, v8

    goto :goto_36

    :cond_47
    :goto_47
    if-lt v6, v3, :cond_4a

    goto :goto_4c

    :cond_4a
    move v5, v6

    goto :goto_31

    :cond_4c
    :goto_4c
    return-object p0

    :catchall_4d
    move-exception p0

    .line 138
    invoke-static {p0, v0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->handleThrowable(Ljava/lang/Throwable;Ljava/lang/Object;)V

    return-object v2
.end method

.method public static final embedding([Ljava/lang/String;ILcom/facebook/appevents/ml/MTensor;)Lcom/facebook/appevents/ml/MTensor;
    .registers 20
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    const-class v3, Lcom/facebook/appevents/ml/Operator;

    invoke-static {v3}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->isObjectCrashing(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_10

    return-object v5

    :cond_10
    :try_start_10
    const-string v4, "texts"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "w"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 143
    array-length v4, v0

    const/4 v6, 0x1

    .line 144
    invoke-virtual {v2, v6}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v6

    .line 145
    new-instance v7, Lcom/facebook/appevents/ml/MTensor;

    filled-new-array {v4, v1, v6}, [I

    move-result-object v8

    invoke-direct {v7, v8}, Lcom/facebook/appevents/ml/MTensor;-><init>([I)V

    .line 146
    invoke-virtual {v7}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object v8

    .line 147
    invoke-virtual/range {p2 .. p2}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object v2

    if-lez v4, :cond_5b

    const/4 v9, 0x0

    move v10, v9

    :goto_35
    add-int/lit8 v11, v10, 0x1

    .line 149
    sget-object v12, Lcom/facebook/appevents/ml/Utils;->INSTANCE:Lcom/facebook/appevents/ml/Utils;

    aget-object v13, v0, v10

    invoke-virtual {v12, v13, v1}, Lcom/facebook/appevents/ml/Utils;->vectorize(Ljava/lang/String;I)[I

    move-result-object v12

    if-lez v1, :cond_56

    move v13, v9

    :goto_42
    add-int/lit8 v14, v13, 0x1

    .line 153
    aget v15, v12, v13

    mul-int/2addr v15, v6

    mul-int v16, v6, v1

    mul-int v16, v16, v10

    mul-int/2addr v13, v6

    add-int v13, v16, v13

    .line 151
    invoke-static {v2, v15, v8, v13, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_51
    .catchall {:try_start_10 .. :try_end_51} :catchall_5c

    if-lt v14, v1, :cond_54

    goto :goto_56

    :cond_54
    move v13, v14

    goto :goto_42

    :cond_56
    :goto_56
    if-lt v11, v4, :cond_59

    goto :goto_5b

    :cond_59
    move v10, v11

    goto :goto_35

    :cond_5b
    :goto_5b
    return-object v7

    :catchall_5c
    move-exception v0

    .line 159
    invoke-static {v0, v3}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->handleThrowable(Ljava/lang/Throwable;Ljava/lang/Object;)V

    return-object v5
.end method

.method public static final flatten(Lcom/facebook/appevents/ml/MTensor;I)V
    .registers 8
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-class v0, Lcom/facebook/appevents/ml/Operator;

    invoke-static {v0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->isObjectCrashing(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    return-void

    :cond_9
    :try_start_9
    const-string v1, "x"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    invoke-virtual {p0}, Lcom/facebook/appevents/ml/MTensor;->getShapeSize()I

    move-result v1

    if-lt p1, v1, :cond_15

    return-void

    .line 69
    :cond_15
    invoke-virtual {p0}, Lcom/facebook/appevents/ml/MTensor;->getShapeSize()I

    move-result v1

    const/4 v2, 0x1

    if-ge p1, v1, :cond_29

    move v3, p1

    :goto_1d
    add-int/lit8 v4, v3, 0x1

    .line 70
    invoke-virtual {p0, v3}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v3

    mul-int/2addr v2, v3

    if-lt v4, v1, :cond_27

    goto :goto_29

    :cond_27
    move v3, v4

    goto :goto_1d

    :cond_29
    :goto_29
    add-int/lit8 v1, p1, 0x1

    .line 72
    new-array v1, v1, [I

    if-lez p1, :cond_3d

    const/4 v3, 0x0

    :goto_30
    add-int/lit8 v4, v3, 0x1

    .line 74
    invoke-virtual {p0, v3}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v5

    aput v5, v1, v3

    if-lt v4, p1, :cond_3b

    goto :goto_3d

    :cond_3b
    move v3, v4

    goto :goto_30

    .line 76
    :cond_3d
    :goto_3d
    aput v2, v1, p1

    .line 77
    invoke-virtual {p0, v1}, Lcom/facebook/appevents/ml/MTensor;->reshape([I)V
    :try_end_42
    .catchall {:try_start_9 .. :try_end_42} :catchall_43

    return-void

    :catchall_43
    move-exception p0

    .line 78
    invoke-static {p0, v0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->handleThrowable(Ljava/lang/Throwable;Ljava/lang/Object;)V

    return-void
.end method

.method public static final maxPool1D(Lcom/facebook/appevents/ml/MTensor;I)Lcom/facebook/appevents/ml/MTensor;
    .registers 21
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    const-class v2, Lcom/facebook/appevents/ml/Operator;

    invoke-static {v2}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->isObjectCrashing(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_e

    return-object v4

    :cond_e
    :try_start_e
    const-string v3, "x"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 227
    invoke-virtual {v0, v3}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v5

    const/4 v6, 0x1

    .line 228
    invoke-virtual {v0, v6}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v7

    const/4 v8, 0x2

    .line 229
    invoke-virtual {v0, v8}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v8

    sub-int v9, v7, v1

    add-int/2addr v9, v6

    .line 231
    new-instance v6, Lcom/facebook/appevents/ml/MTensor;

    filled-new-array {v5, v9, v8}, [I

    move-result-object v10

    invoke-direct {v6, v10}, Lcom/facebook/appevents/ml/MTensor;-><init>([I)V

    .line 232
    invoke-virtual/range {p0 .. p0}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object v0

    .line 233
    invoke-virtual {v6}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object v10

    if-lez v5, :cond_96

    move v11, v3

    :goto_39
    add-int/lit8 v12, v11, 0x1

    if-lez v8, :cond_8b

    move v13, v3

    :goto_3e
    add-int/lit8 v14, v13, 0x1

    if-lez v9, :cond_80

    move v15, v3

    :goto_43
    add-int/lit8 v3, v15, 0x1

    mul-int v16, v11, v9

    mul-int v16, v16, v8

    mul-int/2addr v15, v8

    add-int v16, v16, v15

    add-int v16, v16, v13

    mul-int v17, v11, v7

    mul-int v17, v17, v8

    add-int v17, v17, v15

    add-int v17, v17, v13

    const/4 v15, 0x1

    .line 239
    aput v15, v10, v16

    if-lez v1, :cond_75

    const/4 v15, 0x0

    :goto_5c
    add-int/lit8 v4, v15, 0x1

    move/from16 v18, v7

    .line 241
    aget v7, v10, v16

    mul-int/2addr v15, v8

    add-int v15, v17, v15

    aget v15, v0, v15

    invoke-static {v7, v15}, Ljava/lang/Math;->max(FF)F

    move-result v7

    aput v7, v10, v16
    :try_end_6d
    .catchall {:try_start_e .. :try_end_6d} :catchall_97

    if-lt v4, v1, :cond_70

    goto :goto_77

    :cond_70
    move v15, v4

    move/from16 v7, v18

    const/4 v4, 0x0

    goto :goto_5c

    :cond_75
    move/from16 v18, v7

    :goto_77
    if-lt v3, v9, :cond_7a

    goto :goto_82

    :cond_7a
    move v15, v3

    move/from16 v7, v18

    const/4 v3, 0x0

    const/4 v4, 0x0

    goto :goto_43

    :cond_80
    move/from16 v18, v7

    :goto_82
    if-lt v14, v8, :cond_85

    goto :goto_8d

    :cond_85
    move v13, v14

    move/from16 v7, v18

    const/4 v3, 0x0

    const/4 v4, 0x0

    goto :goto_3e

    :cond_8b
    move/from16 v18, v7

    :goto_8d
    if-lt v12, v5, :cond_90

    goto :goto_96

    :cond_90
    move v11, v12

    move/from16 v7, v18

    const/4 v3, 0x0

    const/4 v4, 0x0

    goto :goto_39

    :cond_96
    :goto_96
    return-object v6

    :catchall_97
    move-exception v0

    .line 246
    invoke-static {v0, v2}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->handleThrowable(Ljava/lang/Throwable;Ljava/lang/Object;)V

    const/4 v1, 0x0

    return-object v1
.end method

.method public static final mul(Lcom/facebook/appevents/ml/MTensor;Lcom/facebook/appevents/ml/MTensor;)Lcom/facebook/appevents/ml/MTensor;
    .registers 20
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-class v2, Lcom/facebook/appevents/ml/Operator;

    invoke-static {v2}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->isObjectCrashing(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_e

    return-object v4

    :cond_e
    :try_start_e
    const-string v3, "x"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "w"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 35
    invoke-virtual {v0, v3}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v5

    .line 36
    invoke-virtual {v1, v3}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v6

    const/4 v7, 0x1

    .line 37
    invoke-virtual {v1, v7}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v7

    .line 38
    new-instance v8, Lcom/facebook/appevents/ml/MTensor;

    filled-new-array {v5, v7}, [I

    move-result-object v9

    invoke-direct {v8, v9}, Lcom/facebook/appevents/ml/MTensor;-><init>([I)V

    .line 39
    invoke-virtual/range {p0 .. p0}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object v0

    .line 40
    invoke-virtual/range {p1 .. p1}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object v1

    .line 41
    invoke-virtual {v8}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object v9

    if-lez v5, :cond_74

    move v10, v3

    :goto_3e
    add-int/lit8 v11, v10, 0x1

    if-lez v7, :cond_6e

    move v12, v3

    :goto_43
    add-int/lit8 v13, v12, 0x1

    mul-int v14, v10, v7

    add-int/2addr v14, v12

    const/4 v15, 0x0

    .line 44
    aput v15, v9, v14

    if-lez v6, :cond_68

    move v15, v3

    :goto_4e
    add-int/lit8 v3, v15, 0x1

    .line 46
    aget v16, v9, v14

    mul-int v17, v10, v6

    add-int v17, v17, v15

    aget v17, v0, v17

    mul-int/2addr v15, v7

    add-int/2addr v15, v12

    aget v15, v1, v15

    mul-float v17, v17, v15

    add-float v16, v16, v17

    aput v16, v9, v14
    :try_end_62
    .catchall {:try_start_e .. :try_end_62} :catchall_75

    if-lt v3, v6, :cond_65

    goto :goto_68

    :cond_65
    move v15, v3

    const/4 v3, 0x0

    goto :goto_4e

    :cond_68
    :goto_68
    if-lt v13, v7, :cond_6b

    goto :goto_6e

    :cond_6b
    move v12, v13

    const/4 v3, 0x0

    goto :goto_43

    :cond_6e
    :goto_6e
    if-lt v11, v5, :cond_71

    goto :goto_74

    :cond_71
    move v10, v11

    const/4 v3, 0x0

    goto :goto_3e

    :cond_74
    :goto_74
    return-object v8

    :catchall_75
    move-exception v0

    .line 50
    invoke-static {v0, v2}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->handleThrowable(Ljava/lang/Throwable;Ljava/lang/Object;)V

    return-object v4
.end method

.method public static final relu(Lcom/facebook/appevents/ml/MTensor;)V
    .registers 7
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-class v0, Lcom/facebook/appevents/ml/Operator;

    invoke-static {v0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->isObjectCrashing(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    return-void

    :cond_9
    :try_start_9
    const-string v1, "x"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    invoke-virtual {p0}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object p0

    .line 56
    array-length v1, p0

    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_28

    const/4 v2, 0x0

    :goto_18
    add-int/lit8 v3, v2, 0x1

    .line 57
    aget v4, p0, v2

    const/4 v5, 0x0

    cmpg-float v4, v4, v5

    if-gez v4, :cond_23

    .line 58
    aput v5, p0, v2
    :try_end_23
    .catchall {:try_start_9 .. :try_end_23} :catchall_29

    :cond_23
    if-le v3, v1, :cond_26

    goto :goto_28

    :cond_26
    move v2, v3

    goto :goto_18

    :cond_28
    :goto_28
    return-void

    :catchall_29
    move-exception p0

    .line 61
    invoke-static {p0, v0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->handleThrowable(Ljava/lang/Throwable;Ljava/lang/Object;)V

    return-void
.end method

.method public static final softmax(Lcom/facebook/appevents/ml/MTensor;)V
    .registers 13
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-class v0, Lcom/facebook/appevents/ml/Operator;

    invoke-static {v0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->isObjectCrashing(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    return-void

    :cond_9
    :try_start_9
    const-string v1, "x"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 103
    invoke-virtual {p0, v1}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v2

    const/4 v3, 0x1

    .line 104
    invoke-virtual {p0, v3}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v3

    .line 105
    invoke-virtual {p0}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object p0

    if-lez v2, :cond_5f

    :goto_1e
    add-int/lit8 v4, v1, 0x1

    mul-int/2addr v1, v3

    add-int v5, v1, v3

    const/4 v6, 0x1

    if-ge v1, v5, :cond_35

    move v7, v1

    :goto_27
    add-int/lit8 v8, v7, 0x1

    .line 112
    aget v7, p0, v7

    cmpl-float v9, v7, v6

    if-lez v9, :cond_30

    move v6, v7

    :cond_30
    if-lt v8, v5, :cond_33

    goto :goto_35

    :cond_33
    move v7, v8

    goto :goto_27

    :cond_35
    :goto_35
    const/4 v7, 0x0

    if-ge v1, v5, :cond_4c

    move v8, v1

    :goto_39
    add-int/lit8 v9, v8, 0x1

    .line 117
    aget v10, p0, v8

    sub-float/2addr v10, v6

    float-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->exp(D)D

    move-result-wide v10

    double-to-float v10, v10

    aput v10, p0, v8

    add-float/2addr v7, v10

    if-lt v9, v5, :cond_4a

    goto :goto_4c

    :cond_4a
    move v8, v9

    goto :goto_39

    :cond_4c
    :goto_4c
    if-ge v1, v5, :cond_5a

    :goto_4e
    add-int/lit8 v6, v1, 0x1

    .line 121
    aget v8, p0, v1

    div-float/2addr v8, v7

    aput v8, p0, v1
    :try_end_55
    .catchall {:try_start_9 .. :try_end_55} :catchall_60

    if-lt v6, v5, :cond_58

    goto :goto_5a

    :cond_58
    move v1, v6

    goto :goto_4e

    :cond_5a
    :goto_5a
    if-lt v4, v2, :cond_5d

    goto :goto_5f

    :cond_5d
    move v1, v4

    goto :goto_1e

    :cond_5f
    :goto_5f
    return-void

    :catchall_60
    move-exception p0

    .line 124
    invoke-static {p0, v0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->handleThrowable(Ljava/lang/Throwable;Ljava/lang/Object;)V

    return-void
.end method

.method public static final transpose2D(Lcom/facebook/appevents/ml/MTensor;)Lcom/facebook/appevents/ml/MTensor;
    .registers 14
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-class v0, Lcom/facebook/appevents/ml/Operator;

    invoke-static {v0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->isObjectCrashing(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    return-object v2

    :cond_a
    :try_start_a
    const-string v1, "x"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 164
    invoke-virtual {p0, v1}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v3

    const/4 v4, 0x1

    .line 165
    invoke-virtual {p0, v4}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v4

    .line 166
    new-instance v5, Lcom/facebook/appevents/ml/MTensor;

    filled-new-array {v4, v3}, [I

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/facebook/appevents/ml/MTensor;-><init>([I)V

    .line 167
    invoke-virtual {p0}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object p0

    .line 168
    invoke-virtual {v5}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object v6

    if-lez v3, :cond_48

    move v7, v1

    :goto_2d
    add-int/lit8 v8, v7, 0x1

    if-lez v4, :cond_43

    move v9, v1

    :goto_32
    add-int/lit8 v10, v9, 0x1

    mul-int v11, v9, v3

    add-int/2addr v11, v7

    mul-int v12, v7, v4

    add-int/2addr v12, v9

    .line 171
    aget v9, p0, v12

    aput v9, v6, v11
    :try_end_3e
    .catchall {:try_start_a .. :try_end_3e} :catchall_49

    if-lt v10, v4, :cond_41

    goto :goto_43

    :cond_41
    move v9, v10

    goto :goto_32

    :cond_43
    :goto_43
    if-lt v8, v3, :cond_46

    goto :goto_48

    :cond_46
    move v7, v8

    goto :goto_2d

    :cond_48
    :goto_48
    return-object v5

    :catchall_49
    move-exception p0

    .line 174
    invoke-static {p0, v0}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->handleThrowable(Ljava/lang/Throwable;Ljava/lang/Object;)V

    return-object v2
.end method

.method public static final transpose3D(Lcom/facebook/appevents/ml/MTensor;)Lcom/facebook/appevents/ml/MTensor;
    .registers 19
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    move-object/from16 v0, p0

    const-class v1, Lcom/facebook/appevents/ml/Operator;

    invoke-static {v1}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->isObjectCrashing(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_c

    return-object v3

    :cond_c
    :try_start_c
    const-string v2, "x"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 179
    invoke-virtual {v0, v2}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v4

    const/4 v5, 0x1

    .line 180
    invoke-virtual {v0, v5}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v5

    const/4 v6, 0x2

    .line 181
    invoke-virtual {v0, v6}, Lcom/facebook/appevents/ml/MTensor;->getShape(I)I

    move-result v6

    .line 182
    new-instance v7, Lcom/facebook/appevents/ml/MTensor;

    filled-new-array {v6, v5, v4}, [I

    move-result-object v8

    invoke-direct {v7, v8}, Lcom/facebook/appevents/ml/MTensor;-><init>([I)V

    .line 183
    invoke-virtual/range {p0 .. p0}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object v0

    .line 184
    invoke-virtual {v7}, Lcom/facebook/appevents/ml/MTensor;->getData()[F

    move-result-object v8

    if-lez v4, :cond_65

    move v9, v2

    :goto_34
    add-int/lit8 v10, v9, 0x1

    if-lez v5, :cond_60

    move v11, v2

    :goto_39
    add-int/lit8 v12, v11, 0x1

    if-lez v6, :cond_5b

    move v13, v2

    :goto_3e
    add-int/lit8 v14, v13, 0x1

    mul-int v15, v13, v4

    mul-int/2addr v15, v5

    mul-int v16, v11, v4

    add-int v15, v15, v16

    add-int/2addr v15, v9

    mul-int v16, v9, v5

    mul-int v16, v16, v6

    mul-int v17, v11, v6

    add-int v16, v16, v17

    add-int v16, v16, v13

    .line 188
    aget v13, v0, v16

    aput v13, v8, v15
    :try_end_56
    .catchall {:try_start_c .. :try_end_56} :catchall_66

    if-lt v14, v6, :cond_59

    goto :goto_5b

    :cond_59
    move v13, v14

    goto :goto_3e

    :cond_5b
    :goto_5b
    if-lt v12, v5, :cond_5e

    goto :goto_60

    :cond_5e
    move v11, v12

    goto :goto_39

    :cond_60
    :goto_60
    if-lt v10, v4, :cond_63

    goto :goto_65

    :cond_63
    move v9, v10

    goto :goto_34

    :cond_65
    :goto_65
    return-object v7

    :catchall_66
    move-exception v0

    .line 192
    invoke-static {v0, v1}, Lcom/facebook/internal/instrument/crashshield/CrashShieldHandler;->handleThrowable(Ljava/lang/Throwable;Ljava/lang/Object;)V

    return-object v3
.end method
