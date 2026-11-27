###### Class jp.co.cygames.iabplugin.Security (jp.co.cygames.iabplugin.Security)
.class public final Ljp/co/cygames/iabplugin/Security;
.super Ljava/lang/Object;
.source "Security.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0008\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001e\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00052\u0006\u0010\u0010\u001a\u00020\u00052\u0006\u0010\u0011\u001a\u00020\u0005J\u0010\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0005H\u0002J \u0010\u0015\u001a\u00020\u000e2\u0006\u0010\u0016\u001a\u00020\u00132\u0006\u0010\u0010\u001a\u00020\u00052\u0006\u0010\u0011\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082D\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0008\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u0017"
    }
    d2 = {
        "Ljp/co/cygames/iabplugin/Security;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "KEY_FACTORY_ALGORITHM",
        "SIGNATURE_ALGORITHM",
        "BASE_64_ENCODED_PUBLIC_KEY",
        "getBASE_64_ENCODED_PUBLIC_KEY",
        "()Ljava/lang/String;",
        "setBASE_64_ENCODED_PUBLIC_KEY",
        "(Ljava/lang/String;)V",
        "verifyPurchase",
        "",
        "base64PublicKey",
        "signedData",
        "signature",
        "generatePublicKey",
        "Ljava/security/PublicKey;",
        "encodedPublicKey",
        "verify",
        "publicKey",
        "iabplugin_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static BASE_64_ENCODED_PUBLIC_KEY:Ljava/lang/String;

.field public static final INSTANCE:Ljp/co/cygames/iabplugin/Security;

.field private static final KEY_FACTORY_ALGORITHM:Ljava/lang/String;

.field private static final SIGNATURE_ALGORITHM:Ljava/lang/String;

.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljp/co/cygames/iabplugin/Security;

    invoke-direct {v0}, Ljp/co/cygames/iabplugin/Security;-><init>()V

    sput-object v0, Ljp/co/cygames/iabplugin/Security;->INSTANCE:Ljp/co/cygames/iabplugin/Security;

    .line 52
    const-string v0, "IABUtil/Security"

    sput-object v0, Ljp/co/cygames/iabplugin/Security;->TAG:Ljava/lang/String;

    .line 53
    const-string v0, "RSA"

    sput-object v0, Ljp/co/cygames/iabplugin/Security;->KEY_FACTORY_ALGORITHM:Ljava/lang/String;

    .line 54
    const-string v0, "SHA1withRSA"

    sput-object v0, Ljp/co/cygames/iabplugin/Security;->SIGNATURE_ALGORITHM:Ljava/lang/String;

    .line 71
    const-string v0, ""

    sput-object v0, Ljp/co/cygames/iabplugin/Security;->BASE_64_ENCODED_PUBLIC_KEY:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final generatePublicKey(Ljava/lang/String;)Ljava/security/PublicKey;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 106
    :try_start_1
    invoke-static {p1, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    .line 107
    sget-object v0, Ljp/co/cygames/iabplugin/Security;->KEY_FACTORY_ALGORITHM:Ljava/lang/String;

    invoke-static {v0}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v0

    .line 108
    new-instance v1, Ljava/security/spec/X509EncodedKeySpec;

    invoke-direct {v1, p1}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    check-cast v1, Ljava/security/spec/KeySpec;

    invoke-virtual {v0, v1}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object p1

    const-string v0, "generatePublic(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_1b
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1b} :catch_37
    .catch Ljava/security/spec/InvalidKeySpecException; {:try_start_1 .. :try_end_1b} :catch_1c

    return-object p1

    :catch_1c
    move-exception p1

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid key specification: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 114
    sget-object v0, Ljp/co/cygames/iabplugin/Security;->TAG:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_37
    move-exception p1

    .line 111
    new-instance v0, Ljava/lang/RuntimeException;

    check-cast p1, Ljava/lang/Throwable;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private final verify(Ljava/security/PublicKey;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    const/4 v0, 0x0

    .line 131
    :try_start_1
    invoke-static {p3, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p3

    const-string v1, "decode(...)"

    invoke-static {p3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_a} :catch_4a

    .line 137
    :try_start_a
    sget-object v1, Ljp/co/cygames/iabplugin/Security;->SIGNATURE_ALGORITHM:Ljava/lang/String;

    invoke-static {v1}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v1

    .line 138
    invoke-virtual {v1, p1}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    .line 139
    sget-object p1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const-string p2, "getBytes(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/security/Signature;->update([B)V

    .line 140
    invoke-virtual {v1, p3}, Ljava/security/Signature;->verify([B)Z

    move-result p1

    if-nez p1, :cond_2f

    .line 141
    sget-object p1, Ljp/co/cygames/iabplugin/Security;->TAG:Ljava/lang/String;

    const-string p2, "Signature verification failed..."

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2e
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_a .. :try_end_2e} :catch_41
    .catch Ljava/security/InvalidKeyException; {:try_start_a .. :try_end_2e} :catch_39
    .catch Ljava/security/SignatureException; {:try_start_a .. :try_end_2e} :catch_31

    return v0

    :cond_2f
    const/4 p1, 0x1

    return p1

    .line 151
    :catch_31
    sget-object p1, Ljp/co/cygames/iabplugin/Security;->TAG:Ljava/lang/String;

    const-string p2, "Signature exception."

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_40

    .line 149
    :catch_39
    sget-object p1, Ljp/co/cygames/iabplugin/Security;->TAG:Ljava/lang/String;

    const-string p2, "Invalid key specification."

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_40
    return v0

    :catch_41
    move-exception p1

    .line 147
    new-instance p2, Ljava/lang/RuntimeException;

    check-cast p1, Ljava/lang/Throwable;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 133
    :catch_4a
    sget-object p1, Ljp/co/cygames/iabplugin/Security;->TAG:Ljava/lang/String;

    const-string p2, "Base64 decoding failed."

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method


# virtual methods
.method public final getBASE_64_ENCODED_PUBLIC_KEY()Ljava/lang/String;
    .registers 2

    .line 71
    sget-object v0, Ljp/co/cygames/iabplugin/Security;->BASE_64_ENCODED_PUBLIC_KEY:Ljava/lang/String;

    return-object v0
.end method

.method public final setBASE_64_ENCODED_PUBLIC_KEY(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    sput-object p1, Ljp/co/cygames/iabplugin/Security;->BASE_64_ENCODED_PUBLIC_KEY:Ljava/lang/String;

    return-void
.end method

.method public final verifyPurchase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "base64PublicKey"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "signedData"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "signature"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 85
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_34

    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_34

    .line 86
    move-object v0, p3

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2b

    goto :goto_34

    .line 92
    :cond_2b
    invoke-direct {p0, p1}, Ljp/co/cygames/iabplugin/Security;->generatePublicKey(Ljava/lang/String;)Ljava/security/PublicKey;

    move-result-object p1

    .line 93
    invoke-direct {p0, p1, p2, p3}, Ljp/co/cygames/iabplugin/Security;->verify(Ljava/security/PublicKey;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 89
    :cond_34
    :goto_34
    sget-object p1, Ljp/co/cygames/iabplugin/Security;->TAG:Ljava/lang/String;

    const-string p2, "Purchase verification failed: missing data."

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return p1
.end method
