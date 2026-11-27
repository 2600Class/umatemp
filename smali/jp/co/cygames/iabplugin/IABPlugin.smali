###### Class jp.co.cygames.iabplugin.IABPlugin (jp.co.cygames.iabplugin.IABPlugin)
.class public final Ljp/co/cygames/iabplugin/IABPlugin;
.super Ljava/lang/Object;
.source "IABPlugin.kt"

# interfaces
.implements Lcom/android/billingclient/api/PurchasesUpdatedListener;
.implements Lcom/android/billingclient/api/BillingClientStateListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/co/cygames/iabplugin/IABPlugin$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nIABPlugin.kt\nKotlin\n*S Kotlin\n*F\n+ 1 IABPlugin.kt\njp/co/cygames/iabplugin/IABPlugin\n+ 2 CancellableContinuation.kt\nkotlinx/coroutines/CancellableContinuationKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,983:1\n314#2,11:984\n1#3:995\n295#4,2:996\n295#4,2:998\n295#4,2:1000\n295#4,2:1002\n295#4,2:1004\n295#4,2:1006\n295#4,2:1008\n*S KotlinDebug\n*F\n+ 1 IABPlugin.kt\njp/co/cygames/iabplugin/IABPlugin\n*L\n431#1:984,11\n481#1:996,2\n643#1:998,2\n659#1:1000,2\n789#1:1002,2\n791#1:1004,2\n796#1:1006,2\n799#1:1008,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00e4\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0010\u0011\n\u0002\u0008\u0005\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u000f\n\u0002\u0018\u0002\n\u0002\u0010\"\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u0012\u0018\u0000 \u009d\u00012\u00020\u00012\u00020\u0002:\u0002\u009d\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0006\u0010\u001f\u001a\u00020\u0000J\u001e\u00102\u001a\u0002032\u0006\u00104\u001a\u0002052\u0006\u0010\u0011\u001a\u00020\u00102\u0006\u00106\u001a\u00020\u0018J\u0008\u00107\u001a\u000203H\u0002J\u0008\u00108\u001a\u00020\u0010H\u0002J\u0010\u00109\u001a\u0002032\u0006\u0010:\u001a\u00020;H\u0016J\u0008\u0010<\u001a\u000203H\u0002J\u0010\u0010=\u001a\u0002032\u0006\u0010>\u001a\u000205H\u0002J\u0018\u0010?\u001a\u0002032\u0006\u0010@\u001a\u00020&2\u0006\u0010>\u001a\u000205H\u0002J\u001a\u0010A\u001a\u0002032\u0006\u0010B\u001a\u0002052\u0008\u0010C\u001a\u0004\u0018\u000105H\u0002J\u0008\u0010D\u001a\u000203H\u0016J\u0008\u0010E\u001a\u000203H\u0002J!\u0010F\u001a\u0002032\u000c\u0010G\u001a\u0008\u0012\u0004\u0012\u0002050H2\u0006\u00106\u001a\u00020\u001a\u00a2\u0006\u0002\u0010IJ\u0016\u0010J\u001a\u0002032\u000c\u0010K\u001a\u0008\u0012\u0004\u0012\u0002050\u0013H\u0002J0\u0010L\u001a\u0002032\u000c\u0010M\u001a\u0008\u0012\u0004\u0012\u00020O0N2\u0018\u00106\u001a\u0014\u0012\u0004\u0012\u00020;\u0012\u0004\u0012\u00020Q\u0012\u0004\u0012\u0002030PH\u0002J,\u0010R\u001a\u0002032\u0006\u0010:\u001a\u00020;2\u000c\u0010S\u001a\u0008\u0012\u0004\u0012\u00020\u00140\u00132\u000c\u0010K\u001a\u0008\u0012\u0004\u0012\u0002050\u0013H\u0002J\u0016\u0010T\u001a\u0002032\u000c\u0010K\u001a\u0008\u0012\u0004\u0012\u0002050\u0013H\u0002J\u0010\u0010U\u001a\u0002032\u0006\u0010:\u001a\u00020;H\u0002J$\u0010V\u001a\u0008\u0012\u0004\u0012\u00020O0N2\u000c\u0010K\u001a\u0008\u0012\u0004\u0012\u0002050\u00132\u0006\u0010W\u001a\u000205H\u0002J\u001e\u0010X\u001a\u0002032\u0006\u0010:\u001a\u00020;2\u000c\u0010Y\u001a\u0008\u0012\u0004\u0012\u00020\u00140\u0013H\u0002J\u0010\u0010Z\u001a\u0002032\u0006\u0010:\u001a\u00020;H\u0002J\u0008\u0010[\u001a\u000203H\u0002J*\u0010\\\u001a\u0002032\u0006\u0010]\u001a\u00020\u00102\u0008\u0008\u0002\u0010^\u001a\u00020\u00102\u000e\u0008\u0002\u0010_\u001a\u0008\u0012\u0004\u0012\u0002030`H\u0002J\u001c\u0010a\u001a\u0008\u0012\u0004\u0012\u00020\t0\u00132\u0006\u0010W\u001a\u000205H\u0082@\u00a2\u0006\u0002\u0010bJ\u000e\u0010c\u001a\u0002032\u0006\u00106\u001a\u00020\u001cJ\u001e\u0010d\u001a\u0002032\u0006\u0010e\u001a\u0002052\u0006\u0010f\u001a\u0002052\u0006\u00106\u001a\u00020\u001cJ \u0010g\u001a\u0002032\u0006\u0010:\u001a\u00020;2\u000e\u0010h\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010NH\u0016J\u0010\u0010i\u001a\u00020\u00102\u0006\u0010j\u001a\u00020\"H\u0002J\u0018\u0010k\u001a\u0002032\u000e\u0010h\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010NH\u0002J\u0008\u0010l\u001a\u000203H\u0002J\u0010\u0010m\u001a\u0002032\u0006\u0010>\u001a\u000205H\u0002J\u0010\u0010n\u001a\u0002032\u0006\u0010:\u001a\u00020;H\u0002J.\u0010o\u001a\u00020p2\u000c\u0010h\u001a\u0008\u0012\u0004\u0012\u00020\t0q2\u0006\u0010]\u001a\u00020\u00102\u000e\u0008\u0002\u0010r\u001a\u0008\u0012\u0004\u0012\u0002050qH\u0002J\u001a\u0010s\u001a\u0002032\u0006\u0010t\u001a\u00020u2\u0008\u0010v\u001a\u0004\u0018\u00010\tH\u0002J\u0010\u0010w\u001a\u0002032\u0006\u0010t\u001a\u00020uH\u0002J\u0010\u0010x\u001a\u0002032\u0006\u0010v\u001a\u00020\tH\u0002J\u0008\u0010y\u001a\u000203H\u0002J\u0010\u0010z\u001a\u0002032\u0006\u0010{\u001a\u00020|H\u0002J\u0010\u0010}\u001a\u00020u2\u0006\u0010~\u001a\u00020\u0014H\u0002J\u0010\u0010\u007f\u001a\u00020u2\u0006\u0010~\u001a\u00020\u0014H\u0002J<\u0010\u0080\u0001\u001a\u0011\u0012\u0004\u0012\u00020u\u0012\u0006\u0012\u0004\u0018\u00010\t0\u0081\u00012\u000c\u0010h\u001a\u0008\u0012\u0004\u0012\u00020\t0q2\u0006\u0010{\u001a\u00020|2\u000c\u0010r\u001a\u0008\u0012\u0004\u0012\u0002050qH\u0002J\u0014\u0010\u0082\u0001\u001a\u0004\u0018\u00010\t2\u0007\u0010\u0083\u0001\u001a\u00020\tH\u0002J\u001a\u0010\u0084\u0001\u001a\u00020u2\u0007\u0010\u0083\u0001\u001a\u00020\t2\u0006\u0010{\u001a\u00020|H\u0002J\u0012\u0010\u0085\u0001\u001a\u00020\u00102\u0007\u0010\u0083\u0001\u001a\u00020\tH\u0002J\t\u0010\u0086\u0001\u001a\u00020\u0010H\u0002J,\u0010\u0087\u0001\u001a\u0002032\u0006\u0010/\u001a\u00020$2\u0006\u0010~\u001a\u00020\u00142\t\u0010\u0088\u0001\u001a\u0004\u0018\u0001052\u0006\u0010f\u001a\u000205H\u0002J\u001e\u0010\u0089\u0001\u001a\u0004\u0018\u0001052\u0006\u0010~\u001a\u00020\u00142\t\u0010\u0088\u0001\u001a\u0004\u0018\u000105H\u0002J\t\u0010\u008a\u0001\u001a\u000203H\u0002J#\u0010\u008b\u0001\u001a\t\u0012\u0005\u0012\u00030\u008c\u00010\u00132\u0006\u0010~\u001a\u00020\u00142\t\u0010\u008d\u0001\u001a\u0004\u0018\u000105H\u0002J\u0013\u0010\u008e\u0001\u001a\u0004\u0018\u00010\t2\u0006\u0010e\u001a\u000205H\u0002J\u0017\u0010\u008f\u0001\u001a\u0002032\u0006\u0010e\u001a\u0002052\u0006\u00106\u001a\u00020\u001eJ\u0012\u0010\u0090\u0001\u001a\u0002032\u0007\u0010\u0091\u0001\u001a\u000205H\u0002J\u0018\u0010\u0092\u0001\u001a\u0002032\r\u0010\u0093\u0001\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0013H\u0002J\u001a\u0010\u0094\u0001\u001a\u0002032\u0006\u0010:\u001a\u00020;2\u0007\u0010\u0083\u0001\u001a\u00020\tH\u0002J\u0012\u0010\u0095\u0001\u001a\u0002032\u0007\u0010\u0083\u0001\u001a\u00020\tH\u0002J\u0012\u0010\u0096\u0001\u001a\u0002032\u0007\u0010\u0083\u0001\u001a\u00020\tH\u0002J\u001a\u0010\u0097\u0001\u001a\u0002032\u0006\u0010:\u001a\u00020;2\u0007\u0010\u0083\u0001\u001a\u00020\tH\u0002J\u0012\u0010\u0098\u0001\u001a\u0002032\u0007\u0010\u0099\u0001\u001a\u00020\tH\u0002J\u0011\u0010\u009a\u0001\u001a\u0002032\u0006\u0010:\u001a\u00020;H\u0002J\u0010\u0010\u009b\u0001\u001a\u0002032\u0007\u0010\u009c\u0001\u001a\u00020\u0010R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0007\u001a\u0012\u0012\u0004\u0012\u00020\t0\u0008j\u0008\u0012\u0004\u0012\u00020\t`\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00140\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u001cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u001f\u001a\u0004\u0018\u00010\u0000X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0008 R\u000e\u0010!\u001a\u00020\"X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010#\u001a\u0004\u0018\u00010$X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020&X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\'\u001a\u00020&X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020&X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020&X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020&X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020&X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010,\u001a\u00020-X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\"X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010/\u001a\u0004\u0018\u00010$8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u00080\u00101\u00a8\u0006\u009e\u0001"
    }
    d2 = {
        "Ljp/co/cygames/iabplugin/IABPlugin;",
        "Lcom/android/billingclient/api/PurchasesUpdatedListener;",
        "Lcom/android/billingclient/api/BillingClientStateListener;",
        "<init>",
        "()V",
        "playStoreBillingClient",
        "Lcom/android/billingclient/api/BillingClient;",
        "purchasesResult",
        "Ljava/util/LinkedHashSet;",
        "Lcom/android/billingclient/api/Purchase;",
        "Lkotlin/collections/LinkedHashSet;",
        "unityPlayerClass",
        "Ljava/lang/Class;",
        "unityPlayerActivityField",
        "Ljava/lang/reflect/Field;",
        "hasQueriedInventory",
        "",
        "useSendMessage",
        "products",
        "",
        "Lcom/android/billingclient/api/ProductDetails;",
        "pluginLogger",
        "Ljp/co/cygames/iabplugin/IABPluginLogger;",
        "initializeCallback",
        "Ljp/co/cygames/iabplugin/InitializeCallback;",
        "queryInventoryCallback",
        "Ljp/co/cygames/iabplugin/QueryInventoryCallback;",
        "purchaseCallback",
        "Ljp/co/cygames/iabplugin/PurchaseCallback;",
        "consumeCallback",
        "Ljp/co/cygames/iabplugin/ConsumeCallback;",
        "instance",
        "instance$1",
        "beginTime",
        "",
        "appActivity",
        "Landroid/app/Activity;",
        "CAN_NOT_CONSUME_WITHOUT_PURCHASED",
        "",
        "PENDING_PURCHASE_RECEIVED",
        "NO_OFFER_TOKEN",
        "SIGNATURE_IS_NOT_VALID",
        "PRODUCT_LIST_EMPTY",
        "NO_PURCHASED_ITEM",
        "handler",
        "Landroid/os/Handler;",
        "reconnectMilliseconds",
        "activity",
        "getActivity",
        "()Landroid/app/Activity;",
        "init",
        "",
        "publicKey",
        "",
        "callback",
        "instantiateAndConnectToPlayBillingService",
        "connectToPlayBillingService",
        "onBillingSetupFinished",
        "billingResult",
        "Lcom/android/billingclient/api/BillingResult;",
        "handleBillingSetupSuccess",
        "handleBillingUnavailable",
        "debugMessage",
        "handleBillingError",
        "responseCode",
        "UnitySendMessage",
        "method",
        "parameter",
        "onBillingServiceDisconnected",
        "retryBillingServiceConnectionWithExponentialBackoff",
        "queryInventory",
        "skus",
        "",
        "([Ljava/lang/String;Ljp/co/cygames/iabplugin/QueryInventoryCallback;)V",
        "querySkuDetailsAsync",
        "skuList",
        "queryProductDetailsAsync",
        "productList",
        "",
        "Lcom/android/billingclient/api/QueryProductDetailsParams$Product;",
        "Lkotlin/Function2;",
        "Lcom/android/billingclient/api/QueryProductDetailsResult;",
        "handleSkuDetailsResponse",
        "skuDetailsList",
        "querySubscriptionDetailsIfSupported",
        "handleQuerySkuDetailsError",
        "buildProductList",
        "productType",
        "handleSubscriptionDetailsResponse",
        "productDetailsList",
        "handleSkuDetailError",
        "handleProductListEmptyError",
        "queryPurchasesAsync",
        "fromQuerySkuDetail",
        "processPurchase",
        "consumePurchase",
        "Lkotlin/Function0;",
        "billingClientQueryPurchasesAsync",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "queryPurchases",
        "purchaseProduct",
        "sku",
        "developerPayload",
        "onPurchasesUpdated",
        "purchases",
        "isTimeElapsed",
        "endTime",
        "handlePurchaseSuccess",
        "handleUserCanceled",
        "handleItemAlreadyOwned",
        "handlePurchaseFailed",
        "processPurchases",
        "Lkotlinx/coroutines/Job;",
        "",
        "inappPurchaseSkus",
        "handlePurchasesCallback",
        "lastPurchasedJsonObject",
        "Lorg/json/JSONObject;",
        "lastPendingPurchase",
        "handlePurchaseSucceeded",
        "handlePendingPurchase",
        "handleNoPurchasedItem",
        "handleSkuDetails",
        "skuDetailPurchasedJsonArray",
        "Lorg/json/JSONArray;",
        "createSubscriptionOfferDetails",
        "productDetails",
        "createOneTimePurchaseOfferDetails",
        "handlePurchases",
        "Lkotlin/Pair;",
        "handlePendingState",
        "purchase",
        "handlePurchasedState",
        "isSignatureValid",
        "isSubscriptionSupported",
        "launchBillingFlow",
        "offerId",
        "getOfferToken",
        "handleNoOfferToken",
        "buildProductDetailsParamsList",
        "Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams;",
        "offerToken",
        "getPurchasedProductForSku",
        "consumeProduct",
        "notifyErrorMessage",
        "errorMessage",
        "handleConsumablePurchasesAsync",
        "consumables",
        "handleConsumeAsyncResult",
        "processSuccessfulConsumption",
        "acknowledgeNonConsumablePurchasesAsync",
        "handleAcknowledgeAsyncResult",
        "processSuccessfulAcknowledgement",
        "it",
        "processFailedAcknowledgement",
        "useDebugLog",
        "isUseDebugLog",
        "Companion",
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
.field public static final Companion:Ljp/co/cygames/iabplugin/IABPlugin$Companion;

.field private static final LOG_TAG:Ljava/lang/String; = "BillingRepositoryForUnity"

.field private static instance:Ljp/co/cygames/iabplugin/IABPlugin;


# instance fields
.field private final CAN_NOT_CONSUME_WITHOUT_PURCHASED:I

.field private final NO_OFFER_TOKEN:I

.field private final NO_PURCHASED_ITEM:I

.field private final PENDING_PURCHASE_RECEIVED:I

.field private final PRODUCT_LIST_EMPTY:I

.field private final SIGNATURE_IS_NOT_VALID:I

.field private appActivity:Landroid/app/Activity;

.field private beginTime:J

.field private consumeCallback:Ljp/co/cygames/iabplugin/ConsumeCallback;

.field private final handler:Landroid/os/Handler;

.field private hasQueriedInventory:Z

.field private initializeCallback:Ljp/co/cygames/iabplugin/InitializeCallback;

.field private instance$1:Ljp/co/cygames/iabplugin/IABPlugin;

.field private playStoreBillingClient:Lcom/android/billingclient/api/BillingClient;

.field private pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

.field private products:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/ProductDetails;",
            ">;"
        }
    .end annotation
.end field

.field private purchaseCallback:Ljp/co/cygames/iabplugin/PurchaseCallback;

.field private final purchasesResult:Ljava/util/LinkedHashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashSet<",
            "Lcom/android/billingclient/api/Purchase;",
            ">;"
        }
    .end annotation
.end field

.field private queryInventoryCallback:Ljp/co/cygames/iabplugin/QueryInventoryCallback;

.field private reconnectMilliseconds:J

.field private unityPlayerActivityField:Ljava/lang/reflect/Field;

.field private unityPlayerClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private useSendMessage:Z


# direct methods
.method public static synthetic $r8$lambda$0V6L_y29G5ASv7CFNrYD3-BZQkE(Lkotlin/jvm/functions/Function2;Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/QueryProductDetailsResult;)V
    .registers 3

    invoke-static {p0, p1, p2}, Ljp/co/cygames/iabplugin/IABPlugin;->queryProductDetailsAsync$lambda$2(Lkotlin/jvm/functions/Function2;Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/QueryProductDetailsResult;)V

    return-void
.end method

.method public static synthetic $r8$lambda$2FjfpBo3BoGLGEWymm1ULnYkiZo()Lkotlin/Unit;
    .registers 1

    invoke-static {}, Ljp/co/cygames/iabplugin/IABPlugin;->queryPurchasesAsync$lambda$4()Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$3eU5U1eQcEqToBWC0YYSke8lvnA(Ljp/co/cygames/iabplugin/IABPlugin;Lcom/android/billingclient/api/Purchase;Lcom/android/billingclient/api/BillingResult;)V
    .registers 3

    invoke-static {p0, p1, p2}, Ljp/co/cygames/iabplugin/IABPlugin;->acknowledgeNonConsumablePurchasesAsync$lambda$21(Ljp/co/cygames/iabplugin/IABPlugin;Lcom/android/billingclient/api/Purchase;Lcom/android/billingclient/api/BillingResult;)V

    return-void
.end method

.method public static synthetic $r8$lambda$5SQjyJOdB8J1eqpVC7D6CB8rT3s(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/lang/String;)Lkotlin/Unit;
    .registers 2

    invoke-static {p0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->consumeProduct$lambda$19(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$DD0Ss0hAXQvnhoMMnSYETmJVsEU(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/util/List;Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/QueryProductDetailsResult;)Lkotlin/Unit;
    .registers 4

    invoke-static {p0, p1, p2, p3}, Ljp/co/cygames/iabplugin/IABPlugin;->querySkuDetailsAsync$lambda$1(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/util/List;Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/QueryProductDetailsResult;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$pIwYjeDR68MRGd7zRQowcXuza5I(Ljp/co/cygames/iabplugin/IABPlugin;Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/QueryProductDetailsResult;)Lkotlin/Unit;
    .registers 3

    invoke-static {p0, p1, p2}, Ljp/co/cygames/iabplugin/IABPlugin;->querySubscriptionDetailsIfSupported$lambda$3(Ljp/co/cygames/iabplugin/IABPlugin;Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/QueryProductDetailsResult;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$wWK5adzYKEEGubHCDyHU3iSNwzI(Ljp/co/cygames/iabplugin/IABPlugin;Lcom/android/billingclient/api/Purchase;Lcom/android/billingclient/api/BillingResult;Ljava/lang/String;)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Ljp/co/cygames/iabplugin/IABPlugin;->handleConsumablePurchasesAsync$lambda$20(Ljp/co/cygames/iabplugin/IABPlugin;Lcom/android/billingclient/api/Purchase;Lcom/android/billingclient/api/BillingResult;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xn_LAO6srdd0BovyxRmNXB-uHqo(Ljp/co/cygames/iabplugin/IABPlugin;)V
    .registers 1

    invoke-static {p0}, Ljp/co/cygames/iabplugin/IABPlugin;->retryBillingServiceConnectionWithExponentialBackoff$lambda$0(Ljp/co/cygames/iabplugin/IABPlugin;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljp/co/cygames/iabplugin/IABPlugin$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljp/co/cygames/iabplugin/IABPlugin$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Ljp/co/cygames/iabplugin/IABPlugin;->Companion:Ljp/co/cygames/iabplugin/IABPlugin$Companion;

    return-void
.end method

.method private constructor <init>()V
    .registers 6

    .line 45
    const-string v0, "BillingRepositoryForUnity"

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->purchasesResult:Ljava/util/LinkedHashSet;

    .line 58
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->products:Ljava/util/List;

    .line 59
    new-instance v1, Ljp/co/cygames/iabplugin/IABPluginLogger;

    invoke-direct {v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;-><init>()V

    iput-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    const v1, 0xa84df1

    .line 84
    iput v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->CAN_NOT_CONSUME_WITHOUT_PURCHASED:I

    const v1, 0xa84df2

    .line 85
    iput v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->PENDING_PURCHASE_RECEIVED:I

    const v1, 0xa826e3

    .line 86
    iput v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->NO_OFFER_TOKEN:I

    const v1, 0xa87504

    .line 87
    iput v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->SIGNATURE_IS_NOT_VALID:I

    const v1, 0xa826e5

    .line 88
    iput v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->PRODUCT_LIST_EMPTY:I

    const v1, 0xa84df6

    .line 89
    iput v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->NO_PURCHASED_ITEM:I

    .line 90
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x3e8

    .line 93
    iput-wide v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->reconnectMilliseconds:J

    .line 108
    :try_start_46
    const-string v1, "com.unity3d.player.UnityPlayer"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    iput-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->unityPlayerClass:Ljava/lang/Class;

    if-eqz v1, :cond_57

    .line 109
    const-string v2, "currentActivity"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    goto :goto_58

    :cond_57
    const/4 v1, 0x0

    :goto_58
    iput-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->unityPlayerActivityField:Ljava/lang/reflect/Field;
    :try_end_5a
    .catch Ljava/lang/ClassNotFoundException; {:try_start_46 .. :try_end_5a} :catch_75
    .catch Ljava/lang/NoSuchFieldException; {:try_start_46 .. :try_end_5a} :catch_5b

    goto :goto_8e

    :catch_5b
    move-exception v1

    .line 113
    iget-object v2, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "No such field : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/NoSuchFieldException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->infomation(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8e

    :catch_75
    move-exception v1

    .line 111
    iget-object v2, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "could not find UnityPlayer class: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/ClassNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->infomation(Ljava/lang/String;Ljava/lang/String;)V

    :goto_8e
    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Ljp/co/cygames/iabplugin/IABPlugin;-><init>()V

    return-void
.end method

.method private final UnitySendMessage(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    if-nez p2, :cond_4

    .line 214
    const-string p2, ""

    .line 216
    :cond_4
    :try_start_4
    const-string v0, "com.unity3d.player.UnityPlayer"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "UnitySendMessage"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x2

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 217
    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->unityPlayerClass:Ljava/lang/Class;

    const-string v2, "IABManager"

    filled-new-array {v2, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_2d} :catch_2e

    goto :goto_49

    :catch_2e
    move-exception p1

    .line 219
    iget-object p2, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Could not find UnitySendMessage method. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BillingRepositoryForUnity"

    invoke-virtual {p2, v0, p1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->infomation(Ljava/lang/String;Ljava/lang/String;)V

    :goto_49
    return-void
.end method

.method public static final synthetic access$billingClientQueryPurchasesAsync(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3

    .line 45
    invoke-direct {p0, p1, p2}, Ljp/co/cygames/iabplugin/IABPlugin;->billingClientQueryPurchasesAsync(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getInstance$cp()Ljp/co/cygames/iabplugin/IABPlugin;
    .registers 1

    .line 45
    sget-object v0, Ljp/co/cygames/iabplugin/IABPlugin;->instance:Ljp/co/cygames/iabplugin/IABPlugin;

    return-object v0
.end method

.method public static final synthetic access$getPlayStoreBillingClient$p(Ljp/co/cygames/iabplugin/IABPlugin;)Lcom/android/billingclient/api/BillingClient;
    .registers 1

    .line 45
    iget-object p0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->playStoreBillingClient:Lcom/android/billingclient/api/BillingClient;

    return-object p0
.end method

.method public static final synthetic access$getPluginLogger$p(Ljp/co/cygames/iabplugin/IABPlugin;)Ljp/co/cygames/iabplugin/IABPluginLogger;
    .registers 1

    .line 45
    iget-object p0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    return-object p0
.end method

.method public static final synthetic access$getPurchasesResult$p(Ljp/co/cygames/iabplugin/IABPlugin;)Ljava/util/LinkedHashSet;
    .registers 1

    .line 45
    iget-object p0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->purchasesResult:Ljava/util/LinkedHashSet;

    return-object p0
.end method

.method public static final synthetic access$handlePurchases(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/util/Set;Lorg/json/JSONArray;Ljava/util/Set;)Lkotlin/Pair;
    .registers 4

    .line 45
    invoke-direct {p0, p1, p2, p3}, Ljp/co/cygames/iabplugin/IABPlugin;->handlePurchases(Ljava/util/Set;Lorg/json/JSONArray;Ljava/util/Set;)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$handlePurchasesCallback(Ljp/co/cygames/iabplugin/IABPlugin;Lorg/json/JSONObject;Lcom/android/billingclient/api/Purchase;)V
    .registers 3

    .line 45
    invoke-direct {p0, p1, p2}, Ljp/co/cygames/iabplugin/IABPlugin;->handlePurchasesCallback(Lorg/json/JSONObject;Lcom/android/billingclient/api/Purchase;)V

    return-void
.end method

.method public static final synthetic access$handleSkuDetails(Ljp/co/cygames/iabplugin/IABPlugin;Lorg/json/JSONArray;)V
    .registers 2

    .line 45
    invoke-direct {p0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->handleSkuDetails(Lorg/json/JSONArray;)V

    return-void
.end method

.method public static final synthetic access$isSubscriptionSupported(Ljp/co/cygames/iabplugin/IABPlugin;)Z
    .registers 1

    .line 45
    invoke-direct {p0}, Ljp/co/cygames/iabplugin/IABPlugin;->isSubscriptionSupported()Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$processPurchases(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/util/Set;ZLjava/util/Set;)Lkotlinx/coroutines/Job;
    .registers 4

    .line 45
    invoke-direct {p0, p1, p2, p3}, Ljp/co/cygames/iabplugin/IABPlugin;->processPurchases(Ljava/util/Set;ZLjava/util/Set;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$setAppActivity$p(Ljp/co/cygames/iabplugin/IABPlugin;Landroid/app/Activity;)V
    .registers 2

    .line 45
    iput-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->appActivity:Landroid/app/Activity;

    return-void
.end method

.method public static final synthetic access$setInstance$cp(Ljp/co/cygames/iabplugin/IABPlugin;)V
    .registers 1

    .line 45
    sput-object p0, Ljp/co/cygames/iabplugin/IABPlugin;->instance:Ljp/co/cygames/iabplugin/IABPlugin;

    return-void
.end method

.method private final acknowledgeNonConsumablePurchasesAsync(Lcom/android/billingclient/api/Purchase;)V
    .registers 6

    .line 921
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "acknowledgeNonConsumablePurchasesAsync "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getProducts()Ljava/util/List;

    move-result-object v2

    const-string v3, "getProducts(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":purchaseState:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getPurchaseState()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BillingRepositoryForUnity"

    invoke-virtual {v0, v2, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 922
    invoke-static {}, Lcom/android/billingclient/api/AcknowledgePurchaseParams;->newBuilder()Lcom/android/billingclient/api/AcknowledgePurchaseParams$Builder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getPurchaseToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/AcknowledgePurchaseParams$Builder;->setPurchaseToken(Ljava/lang/String;)Lcom/android/billingclient/api/AcknowledgePurchaseParams$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/billingclient/api/AcknowledgePurchaseParams$Builder;->build()Lcom/android/billingclient/api/AcknowledgePurchaseParams;

    move-result-object v0

    const-string v1, "build(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 923
    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->playStoreBillingClient:Lcom/android/billingclient/api/BillingClient;

    if-nez v1, :cond_52

    const-string v1, "playStoreBillingClient"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_52
    new-instance v2, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, p1}, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda5;-><init>(Ljp/co/cygames/iabplugin/IABPlugin;Lcom/android/billingclient/api/Purchase;)V

    invoke-virtual {v1, v0, v2}, Lcom/android/billingclient/api/BillingClient;->acknowledgePurchase(Lcom/android/billingclient/api/AcknowledgePurchaseParams;Lcom/android/billingclient/api/AcknowledgePurchaseResponseListener;)V

    return-void
.end method

.method private static final acknowledgeNonConsumablePurchasesAsync$lambda$21(Ljp/co/cygames/iabplugin/IABPlugin;Lcom/android/billingclient/api/Purchase;Lcom/android/billingclient/api/BillingResult;)V
    .registers 4

    const-string v0, "billingResult"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 923
    invoke-direct {p0, p2, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->handleAcknowledgeAsyncResult(Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/Purchase;)V

    return-void
.end method

.method private final billingClientQueryPurchasesAsync(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "+",
            "Lcom/android/billingclient/api/Purchase;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 985
    new-instance v0, Lkotlinx/coroutines/CancellableContinuationImpl;

    invoke-static {p2}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->intercepted(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lkotlinx/coroutines/CancellableContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;I)V

    .line 991
    invoke-virtual {v0}, Lkotlinx/coroutines/CancellableContinuationImpl;->initCancellability()V

    .line 992
    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CancellableContinuation;

    .line 432
    invoke-static {p0}, Ljp/co/cygames/iabplugin/IABPlugin;->access$getPlayStoreBillingClient$p(Ljp/co/cygames/iabplugin/IABPlugin;)Lcom/android/billingclient/api/BillingClient;

    move-result-object v2

    if-nez v2, :cond_1c

    const-string v2, "playStoreBillingClient"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 433
    :cond_1c
    invoke-static {}, Lcom/android/billingclient/api/QueryPurchasesParams;->newBuilder()Lcom/android/billingclient/api/QueryPurchasesParams$Builder;

    move-result-object v3

    invoke-virtual {v3, p1}, Lcom/android/billingclient/api/QueryPurchasesParams$Builder;->setProductType(Ljava/lang/String;)Lcom/android/billingclient/api/QueryPurchasesParams$Builder;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/billingclient/api/QueryPurchasesParams$Builder;->build()Lcom/android/billingclient/api/QueryPurchasesParams;

    move-result-object v3

    .line 432
    new-instance v4, Ljp/co/cygames/iabplugin/IABPlugin$billingClientQueryPurchasesAsync$2$1;

    invoke-direct {v4, p0, p1, v1}, Ljp/co/cygames/iabplugin/IABPlugin$billingClientQueryPurchasesAsync$2$1;-><init>(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/lang/String;Lkotlinx/coroutines/CancellableContinuation;)V

    check-cast v4, Lcom/android/billingclient/api/PurchasesResponseListener;

    invoke-virtual {v2, v3, v4}, Lcom/android/billingclient/api/BillingClient;->queryPurchasesAsync(Lcom/android/billingclient/api/QueryPurchasesParams;Lcom/android/billingclient/api/PurchasesResponseListener;)V

    .line 993
    invoke-virtual {v0}, Lkotlinx/coroutines/CancellableContinuationImpl;->getResult()Ljava/lang/Object;

    move-result-object p1

    .line 984
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    if-ne p1, v0, :cond_3f

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/DebugProbesKt;->probeCoroutineSuspended(Lkotlin/coroutines/Continuation;)V

    :cond_3f
    return-object p1
.end method

.method private final buildProductDetailsParamsList(Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/billingclient/api/ProductDetails;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams;",
            ">;"
        }
    .end annotation

    if-eqz p2, :cond_3c

    .line 818
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "productType\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/billingclient/api/ProductDetails;->getProductType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", OfferToken\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BillingRepositoryForUnity"

    invoke-virtual {v0, v2, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->infomation(Ljava/lang/String;Ljava/lang/String;)V

    .line 819
    invoke-static {}, Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams;->newBuilder()Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder;->setProductDetails(Lcom/android/billingclient/api/ProductDetails;)Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder;->setOfferToken(Ljava/lang/String;)Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder;->build()Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams;

    move-result-object p1

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_40

    .line 820
    :cond_3c
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    :cond_40
    return-object p1
.end method

.method private final buildProductList(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/QueryProductDetailsParams$Product;",
            ">;"
        }
    .end annotation

    .line 331
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 332
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 333
    invoke-static {}, Lcom/android/billingclient/api/QueryProductDetailsParams$Product;->newBuilder()Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;->setProductId(Ljava/lang/String;)Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;

    move-result-object v1

    invoke-virtual {v1, p2}, Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;->setProductType(Ljava/lang/String;)Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;->build()Lcom/android/billingclient/api/QueryProductDetailsParams$Product;

    move-result-object v1

    const-string v2, "build(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_30
    return-object v0
.end method

.method private final connectToPlayBillingService()Z
    .registers 4

    .line 160
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    const-string v1, "BillingRepositoryForUnity"

    const-string v2, "connectToPlayBillingService"

    invoke-virtual {v0, v1, v2}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->playStoreBillingClient:Lcom/android/billingclient/api/BillingClient;

    const/4 v1, 0x0

    const-string v2, "playStoreBillingClient"

    if-nez v0, :cond_14

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_14
    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingClient;->isReady()Z

    move-result v0

    if-nez v0, :cond_2b

    .line 162
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->playStoreBillingClient:Lcom/android/billingclient/api/BillingClient;

    if-nez v0, :cond_22

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_23

    :cond_22
    move-object v1, v0

    :goto_23
    move-object v0, p0

    check-cast v0, Lcom/android/billingclient/api/BillingClientStateListener;

    invoke-virtual {v1, v0}, Lcom/android/billingclient/api/BillingClient;->startConnection(Lcom/android/billingclient/api/BillingClientStateListener;)V

    const/4 v0, 0x1

    return v0

    :cond_2b
    const/4 v0, 0x0

    return v0
.end method

.method private static final consumeProduct$lambda$19(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/lang/String;)Lkotlin/Unit;
    .registers 5

    .line 846
    invoke-direct {p0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->getPurchasedProductForSku(Ljava/lang/String;)Lcom/android/billingclient/api/Purchase;

    move-result-object v0

    if-eqz v0, :cond_1b

    .line 847
    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getPurchaseState()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_e

    goto :goto_1b

    .line 853
    :cond_e
    new-array p1, v2, [Lcom/android/billingclient/api/Purchase;

    const/4 v1, 0x0

    aput-object v0, p1, v1

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->mutableListOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->handleConsumablePurchasesAsync(Ljava/util/List;)V

    goto :goto_31

    .line 849
    :cond_1b
    :goto_1b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ": you cannot consume product that has not been purchased or if you have not first queried your inventory to retrieve the purchases."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 850
    invoke-direct {p0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->notifyErrorMessage(Ljava/lang/String;)V

    .line 855
    :goto_31
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final createOneTimePurchaseOfferDetails(Lcom/android/billingclient/api/ProductDetails;)Lorg/json/JSONObject;
    .registers 7

    .line 659
    invoke-virtual {p1}, Lcom/android/billingclient/api/ProductDetails;->getOneTimePurchaseOfferDetailsList()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_25

    check-cast v0, Ljava/lang/Iterable;

    .line 1000
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;

    .line 659
    invoke-virtual {v3}, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;->getOfferId()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_d

    goto :goto_22

    :cond_21
    move-object v2, v1

    .line 1001
    :goto_22
    check-cast v2, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;

    goto :goto_26

    :cond_25
    move-object v2, v1

    .line 661
    :goto_26
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 662
    const-string v3, "productId"

    invoke-virtual {p1}, Lcom/android/billingclient/api/ProductDetails;->getProductId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 663
    const-string v3, "type"

    invoke-virtual {p1}, Lcom/android/billingclient/api/ProductDetails;->getProductType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v2, :cond_44

    .line 664
    invoke-virtual {v2}, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;->getFormattedPrice()Ljava/lang/String;

    move-result-object v3

    goto :goto_45

    :cond_44
    move-object v3, v1

    :goto_45
    const-string v4, "price"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v2, :cond_51

    .line 665
    invoke-virtual {v2}, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;->getPriceCurrencyCode()Ljava/lang/String;

    move-result-object v3

    goto :goto_52

    :cond_51
    move-object v3, v1

    :goto_52
    const-string v4, "price_currency_code"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 666
    const-string v3, "title"

    invoke-virtual {p1}, Lcom/android/billingclient/api/ProductDetails;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v2, :cond_6b

    .line 667
    invoke-virtual {v2}, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;->getPriceAmountMicros()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    goto :goto_6c

    :cond_6b
    move-object v3, v1

    :goto_6c
    const-string v4, "price_amount_micros"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v2, :cond_7c

    .line 668
    invoke-virtual {v2}, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;->getOfferId()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_7a

    goto :goto_7c

    :cond_7a
    move-object v1, v3

    goto :goto_82

    :cond_7c
    :goto_7c
    if-eqz v2, :cond_82

    invoke-virtual {v2}, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;->getPurchaseOptionId()Ljava/lang/String;

    move-result-object v1

    :cond_82
    :goto_82
    const-string v2, "offerId"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 669
    const-string v1, "description"

    invoke-virtual {p1}, Lcom/android/billingclient/api/ProductDetails;->getDescription()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method

.method private final createSubscriptionOfferDetails(Lcom/android/billingclient/api/ProductDetails;)Lorg/json/JSONObject;
    .registers 7

    .line 643
    invoke-virtual {p1}, Lcom/android/billingclient/api/ProductDetails;->getSubscriptionOfferDetails()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_25

    check-cast v0, Ljava/lang/Iterable;

    .line 998
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/android/billingclient/api/ProductDetails$SubscriptionOfferDetails;

    .line 643
    invoke-virtual {v3}, Lcom/android/billingclient/api/ProductDetails$SubscriptionOfferDetails;->getOfferId()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_d

    goto :goto_22

    :cond_21
    move-object v2, v1

    .line 999
    :goto_22
    check-cast v2, Lcom/android/billingclient/api/ProductDetails$SubscriptionOfferDetails;

    goto :goto_26

    :cond_25
    move-object v2, v1

    :goto_26
    if-eqz v2, :cond_3b

    .line 644
    invoke-virtual {v2}, Lcom/android/billingclient/api/ProductDetails$SubscriptionOfferDetails;->getPricingPhases()Lcom/android/billingclient/api/ProductDetails$PricingPhases;

    move-result-object v0

    if-eqz v0, :cond_3b

    invoke-virtual {v0}, Lcom/android/billingclient/api/ProductDetails$PricingPhases;->getPricingPhaseList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3b

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/billingclient/api/ProductDetails$PricingPhase;

    goto :goto_3c

    :cond_3b
    move-object v0, v1

    .line 646
    :goto_3c
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 647
    const-string v3, "productId"

    invoke-virtual {p1}, Lcom/android/billingclient/api/ProductDetails;->getProductId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 648
    const-string v3, "type"

    invoke-virtual {p1}, Lcom/android/billingclient/api/ProductDetails;->getProductType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v0, :cond_5a

    .line 649
    invoke-virtual {v0}, Lcom/android/billingclient/api/ProductDetails$PricingPhase;->getFormattedPrice()Ljava/lang/String;

    move-result-object v3

    goto :goto_5b

    :cond_5a
    move-object v3, v1

    :goto_5b
    const-string v4, "price"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v0, :cond_67

    .line 650
    invoke-virtual {v0}, Lcom/android/billingclient/api/ProductDetails$PricingPhase;->getPriceCurrencyCode()Ljava/lang/String;

    move-result-object v3

    goto :goto_68

    :cond_67
    move-object v3, v1

    :goto_68
    const-string v4, "price_currency_code"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 651
    const-string v3, "title"

    invoke-virtual {p1}, Lcom/android/billingclient/api/ProductDetails;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v0, :cond_80

    .line 652
    invoke-virtual {v0}, Lcom/android/billingclient/api/ProductDetails$PricingPhase;->getPriceAmountMicros()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    :cond_80
    const-string v0, "price_amount_micros"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 653
    const-string v0, "description"

    invoke-virtual {p1}, Lcom/android/billingclient/api/ProductDetails;->getDescription()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v2
.end method

.method private final getActivity()Landroid/app/Activity;
    .registers 7

    .line 119
    const-string v0, "BillingRepositoryForUnity"

    const/4 v1, 0x0

    .line 120
    :try_start_3
    iget-object v2, p0, Ljp/co/cygames/iabplugin/IABPlugin;->appActivity:Landroid/app/Activity;

    if-eqz v2, :cond_8

    return-object v2

    .line 124
    :cond_8
    iget-object v2, p0, Ljp/co/cygames/iabplugin/IABPlugin;->unityPlayerActivityField:Ljava/lang/reflect/Field;

    if-eqz v2, :cond_11

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_12

    :cond_11
    move-object v2, v1

    :goto_12
    instance-of v3, v2, Landroid/app/Activity;

    if-eqz v3, :cond_19

    check-cast v2, Landroid/app/Activity;

    goto :goto_1a

    :cond_19
    move-object v2, v1

    :goto_1a
    if-nez v2, :cond_23

    .line 126
    iget-object v3, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    const-string v4, "Something has gone terribly wrong. The Unity Activity does not exist. This could be due to onSuccess low memory situation"

    invoke-virtual {v3, v0, v4}, Ljp/co/cygames/iabplugin/IABPluginLogger;->error(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_23} :catch_24

    :cond_23
    return-object v2

    :catch_24
    move-exception v2

    .line 130
    iget-object v3, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "error getting currentActivity: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v0, v2}, Ljp/co/cygames/iabplugin/IABPluginLogger;->error(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method private final getOfferToken(Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 786
    invoke-virtual {p1}, Lcom/android/billingclient/api/ProductDetails;->getProductType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "inapp"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8a

    .line 787
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_89

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_1a

    goto/16 :goto_89

    .line 789
    :cond_1a
    invoke-virtual {p1}, Lcom/android/billingclient/api/ProductDetails;->getOneTimePurchaseOfferDetailsList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_48

    check-cast v0, Ljava/lang/Iterable;

    .line 1002
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_26
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_44

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;

    .line 789
    invoke-virtual {v3}, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;->getOfferId()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_26

    invoke-virtual {v3}, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;->getOfferId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    goto :goto_45

    :cond_44
    move-object v2, v1

    .line 1003
    :goto_45
    check-cast v2, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;

    goto :goto_49

    :cond_48
    move-object v2, v1

    .line 791
    :goto_49
    invoke-virtual {p1}, Lcom/android/billingclient/api/ProductDetails;->getOneTimePurchaseOfferDetailsList()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_77

    check-cast p1, Ljava/lang/Iterable;

    .line 1004
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_55
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_73

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;

    .line 791
    invoke-virtual {v3}, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;->getOfferId()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_55

    invoke-virtual {v3}, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;->getPurchaseOptionId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_55

    goto :goto_74

    :cond_73
    move-object v0, v1

    .line 1005
    :goto_74
    check-cast v0, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;

    goto :goto_78

    :cond_77
    move-object v0, v1

    :goto_78
    if-eqz v2, :cond_83

    .line 792
    invoke-virtual {v2}, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;->getOfferToken()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_81

    goto :goto_83

    :cond_81
    move-object v1, p1

    goto :goto_89

    :cond_83
    :goto_83
    if-eqz v0, :cond_89

    invoke-virtual {v0}, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;->getOfferToken()Ljava/lang/String;

    move-result-object v1

    :cond_89
    :goto_89
    return-object v1

    .line 796
    :cond_8a
    invoke-virtual {p1}, Lcom/android/billingclient/api/ProductDetails;->getSubscriptionOfferDetails()Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_ae

    check-cast p2, Ljava/lang/Iterable;

    .line 1006
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_96
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_aa

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/android/billingclient/api/ProductDetails$SubscriptionOfferDetails;

    .line 797
    invoke-virtual {v2}, Lcom/android/billingclient/api/ProductDetails$SubscriptionOfferDetails;->getOfferId()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_96

    goto :goto_ab

    :cond_aa
    move-object v0, v1

    .line 1007
    :goto_ab
    check-cast v0, Lcom/android/billingclient/api/ProductDetails$SubscriptionOfferDetails;

    goto :goto_af

    :cond_ae
    move-object v0, v1

    .line 799
    :goto_af
    invoke-virtual {p1}, Lcom/android/billingclient/api/ProductDetails;->getSubscriptionOfferDetails()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_d3

    check-cast p1, Ljava/lang/Iterable;

    .line 1008
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_bb
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_cf

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Lcom/android/billingclient/api/ProductDetails$SubscriptionOfferDetails;

    .line 800
    invoke-virtual {v2}, Lcom/android/billingclient/api/ProductDetails$SubscriptionOfferDetails;->getOfferId()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_bb

    goto :goto_d0

    :cond_cf
    move-object p2, v1

    .line 1009
    :goto_d0
    check-cast p2, Lcom/android/billingclient/api/ProductDetails$SubscriptionOfferDetails;

    goto :goto_d4

    :cond_d3
    move-object p2, v1

    :goto_d4
    if-eqz v0, :cond_df

    .line 802
    invoke-virtual {v0}, Lcom/android/billingclient/api/ProductDetails$SubscriptionOfferDetails;->getOfferToken()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_dd

    goto :goto_df

    :cond_dd
    move-object v1, p1

    goto :goto_e5

    :cond_df
    :goto_df
    if-eqz p2, :cond_e5

    invoke-virtual {p2}, Lcom/android/billingclient/api/ProductDetails$SubscriptionOfferDetails;->getOfferToken()Ljava/lang/String;

    move-result-object v1

    :cond_e5
    :goto_e5
    return-object v1
.end method

.method private final getPurchasedProductForSku(Ljava/lang/String;)Lcom/android/billingclient/api/Purchase;
    .registers 6

    .line 824
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->purchasesResult:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-string v1, "iterator(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "next(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/android/billingclient/api/Purchase;

    .line 825
    invoke-virtual {v1}, Lcom/android/billingclient/api/Purchase;->getProducts()Ljava/util/List;

    move-result-object v2

    const-string v3, "getProducts(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/4 v3, 0x1

    invoke-static {v2, p1, v3}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_b

    return-object v1

    :cond_33
    const/4 p1, 0x0

    return-object p1
.end method

.method private final handleAcknowledgeAsyncResult(Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/Purchase;)V
    .registers 6

    .line 930
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "responseCode:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",debugMessage:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getDebugMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BillingRepositoryForUnity"

    invoke-virtual {v0, v2, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 931
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    if-nez v0, :cond_32

    .line 932
    invoke-direct {p0, p2}, Ljp/co/cygames/iabplugin/IABPlugin;->processSuccessfulAcknowledgement(Lcom/android/billingclient/api/Purchase;)V

    goto :goto_35

    .line 933
    :cond_32
    invoke-direct {p0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->processFailedAcknowledgement(Lcom/android/billingclient/api/BillingResult;)V

    :goto_35
    return-void
.end method

.method private final handleBillingError(ILjava/lang/String;)V
    .registers 5

    .line 205
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    const-string v1, "BillingRepositoryForUnity"

    invoke-virtual {v0, v1, p2}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    iget-boolean v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->useSendMessage:Z

    if-eqz v0, :cond_2a

    .line 207
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0x5d

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "BillingNotSupported"

    invoke-direct {p0, p2, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_31

    .line 209
    :cond_2a
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->initializeCallback:Ljp/co/cygames/iabplugin/InitializeCallback;

    if-eqz v0, :cond_31

    invoke-interface {v0, p1, p2}, Ljp/co/cygames/iabplugin/InitializeCallback;->onError(ILjava/lang/String;)V

    :cond_31
    :goto_31
    return-void
.end method

.method private final handleBillingSetupSuccess()V
    .registers 4

    .line 187
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    const-string v1, "BillingRepositoryForUnity"

    const-string v2, "onBillingSetupFinished successfully"

    invoke-virtual {v0, v1, v2}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    iget-boolean v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->useSendMessage:Z

    if-eqz v0, :cond_15

    .line 189
    const-string v0, "BillingSupported"

    const-string v1, ""

    invoke-direct {p0, v0, v1}, Ljp/co/cygames/iabplugin/IABPlugin;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1c

    .line 191
    :cond_15
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->initializeCallback:Ljp/co/cygames/iabplugin/InitializeCallback;

    if-eqz v0, :cond_1c

    invoke-interface {v0}, Ljp/co/cygames/iabplugin/InitializeCallback;->onSuccess()V

    :cond_1c
    :goto_1c
    return-void
.end method

.method private final handleBillingUnavailable(Ljava/lang/String;)V
    .registers 4

    .line 196
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    const-string v1, "BillingRepositoryForUnity"

    invoke-virtual {v0, v1, p1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    iget-boolean v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->useSendMessage:Z

    if-eqz v0, :cond_20

    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[3]"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BillingNotSupported"

    invoke-direct {p0, v0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_28

    .line 200
    :cond_20
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->initializeCallback:Ljp/co/cygames/iabplugin/InitializeCallback;

    if-eqz v0, :cond_28

    const/4 v1, 0x3

    invoke-interface {v0, v1, p1}, Ljp/co/cygames/iabplugin/InitializeCallback;->onError(ILjava/lang/String;)V

    :cond_28
    :goto_28
    return-void
.end method

.method private final handleConsumablePurchasesAsync(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/android/billingclient/api/Purchase;",
            ">;)V"
        }
    .end annotation

    .line 885
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    const-string v1, "handleConsumablePurchasesAsync called"

    const-string v2, "BillingRepositoryForUnity"

    invoke-virtual {v0, v2, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 886
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_72

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/billingclient/api/Purchase;

    .line 887
    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "handleConsumablePurchasesAsync "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getProducts()Ljava/util/List;

    move-result-object v4

    const-string v5, "getProducts(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":purchaseState:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getPurchaseState()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 888
    invoke-static {}, Lcom/android/billingclient/api/ConsumeParams;->newBuilder()Lcom/android/billingclient/api/ConsumeParams$Builder;

    move-result-object v1

    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getPurchaseToken()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/billingclient/api/ConsumeParams$Builder;->setPurchaseToken(Ljava/lang/String;)Lcom/android/billingclient/api/ConsumeParams$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/billingclient/api/ConsumeParams$Builder;->build()Lcom/android/billingclient/api/ConsumeParams;

    move-result-object v1

    const-string v3, "build(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 889
    iget-object v3, p0, Ljp/co/cygames/iabplugin/IABPlugin;->playStoreBillingClient:Lcom/android/billingclient/api/BillingClient;

    if-nez v3, :cond_69

    const-string v3, "playStoreBillingClient"

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_69
    new-instance v4, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda6;

    invoke-direct {v4, p0, v0}, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda6;-><init>(Ljp/co/cygames/iabplugin/IABPlugin;Lcom/android/billingclient/api/Purchase;)V

    invoke-virtual {v3, v1, v4}, Lcom/android/billingclient/api/BillingClient;->consumeAsync(Lcom/android/billingclient/api/ConsumeParams;Lcom/android/billingclient/api/ConsumeResponseListener;)V

    goto :goto_d

    :cond_72
    return-void
.end method

.method private static final handleConsumablePurchasesAsync$lambda$20(Ljp/co/cygames/iabplugin/IABPlugin;Lcom/android/billingclient/api/Purchase;Lcom/android/billingclient/api/BillingResult;Ljava/lang/String;)V
    .registers 5

    const-string v0, "billingResult"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "<unused var>"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 890
    invoke-direct {p0, p2, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->handleConsumeAsyncResult(Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/Purchase;)V

    return-void
.end method

.method private final handleConsumeAsyncResult(Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/Purchase;)V
    .registers 6

    .line 899
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "responseCode:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",debugMessage:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getDebugMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BillingRepositoryForUnity"

    invoke-virtual {v0, v2, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 900
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p1

    if-nez p1, :cond_32

    .line 901
    invoke-direct {p0, p2}, Ljp/co/cygames/iabplugin/IABPlugin;->processSuccessfulConsumption(Lcom/android/billingclient/api/Purchase;)V

    goto :goto_35

    .line 902
    :cond_32
    invoke-direct {p0, p2}, Ljp/co/cygames/iabplugin/IABPlugin;->acknowledgeNonConsumablePurchasesAsync(Lcom/android/billingclient/api/Purchase;)V

    :goto_35
    return-void
.end method

.method private final handleItemAlreadyOwned(Ljava/lang/String;)V
    .registers 10

    .line 544
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    const-string v1, "BillingRepositoryForUnity"

    invoke-virtual {v0, v1, p1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v2, p0

    .line 545
    invoke-static/range {v2 .. v7}, Ljp/co/cygames/iabplugin/IABPlugin;->queryPurchasesAsync$default(Ljp/co/cygames/iabplugin/IABPlugin;ZZLkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    return-void
.end method

.method private final handleNoOfferToken()V
    .registers 4

    .line 806
    iget-boolean v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->useSendMessage:Z

    const-string v1, "offerToken is null"

    if-eqz v0, :cond_c

    .line 807
    const-string v0, "PurchaseFailed"

    invoke-direct {p0, v0, v1}, Ljp/co/cygames/iabplugin/IABPlugin;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_15

    .line 809
    :cond_c
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->purchaseCallback:Ljp/co/cygames/iabplugin/PurchaseCallback;

    if-eqz v0, :cond_15

    iget v2, p0, Ljp/co/cygames/iabplugin/IABPlugin;->NO_OFFER_TOKEN:I

    invoke-interface {v0, v2, v1}, Ljp/co/cygames/iabplugin/PurchaseCallback;->onError(ILjava/lang/String;)V

    :cond_15
    :goto_15
    return-void
.end method

.method private final handleNoPurchasedItem()V
    .registers 4

    .line 611
    iget-boolean v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->useSendMessage:Z

    const-string v1, "There is no purchased item"

    if-eqz v0, :cond_c

    .line 612
    const-string v0, "PurchaseFailed"

    invoke-direct {p0, v0, v1}, Ljp/co/cygames/iabplugin/IABPlugin;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_15

    .line 614
    :cond_c
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->purchaseCallback:Ljp/co/cygames/iabplugin/PurchaseCallback;

    if-eqz v0, :cond_15

    iget v2, p0, Ljp/co/cygames/iabplugin/IABPlugin;->NO_PURCHASED_ITEM:I

    invoke-interface {v0, v2, v1}, Ljp/co/cygames/iabplugin/PurchaseCallback;->onError(ILjava/lang/String;)V

    :cond_15
    :goto_15
    return-void
.end method

.method private final handlePendingPurchase(Lcom/android/billingclient/api/Purchase;)V
    .registers 4

    .line 601
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Received a pending purchase of SKU:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getProducts()Ljava/util/List;

    move-result-object p1

    const-string v1, "getProducts(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 602
    iget-boolean v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->useSendMessage:Z

    if-eqz v0, :cond_28

    .line 603
    const-string v0, "PurchaseFailed"

    invoke-direct {p0, v0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_31

    .line 605
    :cond_28
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->purchaseCallback:Ljp/co/cygames/iabplugin/PurchaseCallback;

    if-eqz v0, :cond_31

    iget v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->PENDING_PURCHASE_RECEIVED:I

    invoke-interface {v0, v1, p1}, Ljp/co/cygames/iabplugin/PurchaseCallback;->onError(ILjava/lang/String;)V

    :cond_31
    :goto_31
    return-void
.end method

.method private final handlePendingState(Lcom/android/billingclient/api/Purchase;)Lcom/android/billingclient/api/Purchase;
    .registers 6

    .line 707
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->purchasesResult:Ljava/util/LinkedHashSet;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 708
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Received a pending purchase of SKU: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getProducts()Ljava/util/List;

    move-result-object v2

    const-string v3, "getProducts(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BillingRepositoryForUnity"

    invoke-virtual {v0, v2, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method

.method private final handleProductListEmptyError()V
    .registers 4

    .line 363
    iget-boolean v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->useSendMessage:Z

    const-string v1, "product list is empty."

    if-eqz v0, :cond_c

    .line 364
    const-string v0, "QueryInventoryFailed"

    invoke-direct {p0, v0, v1}, Ljp/co/cygames/iabplugin/IABPlugin;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_15

    .line 366
    :cond_c
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->queryInventoryCallback:Ljp/co/cygames/iabplugin/QueryInventoryCallback;

    if-eqz v0, :cond_15

    iget v2, p0, Ljp/co/cygames/iabplugin/IABPlugin;->PRODUCT_LIST_EMPTY:I

    invoke-interface {v0, v2, v1}, Ljp/co/cygames/iabplugin/QueryInventoryCallback;->onError(ILjava/lang/String;)V

    :cond_15
    :goto_15
    return-void
.end method

.method private final handlePurchaseFailed(Lcom/android/billingclient/api/BillingResult;)V
    .registers 5

    .line 549
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "handlePurchaseFailed:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getDebugMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BillingRepositoryForUnity"

    invoke-virtual {v0, v2, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->infomation(Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    iget-boolean v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->useSendMessage:Z

    if-eqz v0, :cond_45

    .line 551
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getDebugMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PurchaseFailed"

    invoke-direct {p0, v0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_59

    .line 553
    :cond_45
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->purchaseCallback:Ljp/co/cygames/iabplugin/PurchaseCallback;

    if-eqz v0, :cond_59

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v1

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getDebugMessage()Ljava/lang/String;

    move-result-object p1

    const-string v2, "getDebugMessage(...)"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1, p1}, Ljp/co/cygames/iabplugin/PurchaseCallback;->onError(ILjava/lang/String;)V

    :cond_59
    :goto_59
    return-void
.end method

.method private final handlePurchaseSucceeded(Lorg/json/JSONObject;)V
    .registers 4

    .line 593
    iget-boolean v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->useSendMessage:Z

    if-eqz v0, :cond_e

    .line 594
    const-string v0, "PurchaseSucceeded"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1e

    .line 596
    :cond_e
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->purchaseCallback:Ljp/co/cygames/iabplugin/PurchaseCallback;

    if-eqz v0, :cond_1e

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "toString(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljp/co/cygames/iabplugin/PurchaseCallback;->onSuccess(Ljava/lang/String;)V

    :cond_1e
    :goto_1e
    return-void
.end method

.method private final handlePurchaseSuccess(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/Purchase;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_10

    .line 532
    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v1

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Ljp/co/cygames/iabplugin/IABPlugin;->processPurchases$default(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/util/Set;ZLjava/util/Set;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_10
    return-void
.end method

.method private final handlePurchasedState(Lcom/android/billingclient/api/Purchase;Lorg/json/JSONArray;)Lorg/json/JSONObject;
    .registers 6

    .line 716
    invoke-direct {p0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->isSignatureValid(Lcom/android/billingclient/api/Purchase;)Z

    move-result v0

    if-nez v0, :cond_21

    .line 717
    iget-boolean p1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->useSendMessage:Z

    const-string p2, "Signature is not Valid."

    if-eqz p1, :cond_12

    .line 718
    const-string p1, "PurchaseFailed"

    invoke-direct {p0, p1, p2}, Ljp/co/cygames/iabplugin/IABPlugin;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1b

    .line 720
    :cond_12
    iget-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->purchaseCallback:Ljp/co/cygames/iabplugin/PurchaseCallback;

    if-eqz p1, :cond_1b

    iget v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->SIGNATURE_IS_NOT_VALID:I

    invoke-interface {p1, v0, p2}, Ljp/co/cygames/iabplugin/PurchaseCallback;->onError(ILjava/lang/String;)V

    .line 722
    :cond_1b
    :goto_1b
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    return-object p1

    .line 724
    :cond_21
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->purchasesResult:Ljava/util/LinkedHashSet;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 725
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getOriginalJson()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 726
    const-string v1, "originalJson"

    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getOriginalJson()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 727
    const-string v1, "signature"

    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getSignature()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 729
    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    return-object v0
.end method

.method private final handlePurchases(Ljava/util/Set;Lorg/json/JSONArray;Ljava/util/Set;)Lkotlin/Pair;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "+",
            "Lcom/android/billingclient/api/Purchase;",
            ">;",
            "Lorg/json/JSONArray;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Lkotlin/Pair<",
            "Lorg/json/JSONObject;",
            "Lcom/android/billingclient/api/Purchase;",
            ">;"
        }
    .end annotation

    .line 678
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 680
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    move-object v2, v1

    :cond_b
    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_af

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/billingclient/api/Purchase;

    .line 681
    iget-object v4, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "processPurchases obfuscatedAccountId "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/android/billingclient/api/Purchase;->getAccountIdentifiers()Lcom/android/billingclient/api/AccountIdentifiers;

    move-result-object v6

    if-eqz v6, :cond_2b

    invoke-virtual {v6}, Lcom/android/billingclient/api/AccountIdentifiers;->getObfuscatedAccountId()Ljava/lang/String;

    move-result-object v6

    goto :goto_2c

    :cond_2b
    move-object v6, v1

    :goto_2c
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " obfuscatedProfileId "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Lcom/android/billingclient/api/Purchase;->getAccountIdentifiers()Lcom/android/billingclient/api/AccountIdentifiers;

    move-result-object v6

    if-eqz v6, :cond_41

    invoke-virtual {v6}, Lcom/android/billingclient/api/AccountIdentifiers;->getObfuscatedProfileId()Ljava/lang/String;

    move-result-object v6

    goto :goto_42

    :cond_41
    move-object v6, v1

    :goto_42
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "BillingRepositoryForUnity"

    invoke-virtual {v4, v6, v5}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 682
    iget-object v4, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "processPurchases purchaseState "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/android/billingclient/api/Purchase;->getPurchaseState()I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ". SKU:"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Lcom/android/billingclient/api/Purchase;->getProducts()Ljava/util/List;

    move-result-object v7

    const-string v8, "getProducts(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v6, v5}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 683
    invoke-virtual {v3}, Lcom/android/billingclient/api/Purchase;->getPurchaseState()I

    move-result v4

    const/4 v5, 0x1

    if-eq v4, v5, :cond_91

    const/4 v5, 0x2

    if-eq v4, v5, :cond_8b

    goto :goto_b

    .line 691
    :cond_8b
    invoke-direct {p0, v3}, Ljp/co/cygames/iabplugin/IABPlugin;->handlePendingState(Lcom/android/billingclient/api/Purchase;)Lcom/android/billingclient/api/Purchase;

    move-result-object v2

    goto/16 :goto_b

    .line 685
    :cond_91
    invoke-direct {p0, v3, p2}, Ljp/co/cygames/iabplugin/IABPlugin;->handlePurchasedState(Lcom/android/billingclient/api/Purchase;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    move-result-object v4

    .line 686
    invoke-interface {p3}, Ljava/util/Set;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_ac

    invoke-virtual {v3}, Lcom/android/billingclient/api/Purchase;->getProducts()Ljava/util/List;

    move-result-object v3

    invoke-static {v3, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p3, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    :cond_ac
    move-object v0, v4

    goto/16 :goto_b

    .line 694
    :cond_af
    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    return-object p1
.end method

.method private final handlePurchasesCallback(Lorg/json/JSONObject;Lcom/android/billingclient/api/Purchase;)V
    .registers 6

    .line 583
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "purchaseCallback: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Ljp/co/cygames/iabplugin/IABPlugin;->purchaseCallback:Ljp/co/cygames/iabplugin/PurchaseCallback;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BillingRepositoryForUnity"

    invoke-virtual {v0, v2, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 586
    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-lez v0, :cond_22

    invoke-direct {p0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->handlePurchaseSucceeded(Lorg/json/JSONObject;)V

    goto :goto_2b

    :cond_22
    if-eqz p2, :cond_28

    .line 587
    invoke-direct {p0, p2}, Ljp/co/cygames/iabplugin/IABPlugin;->handlePendingPurchase(Lcom/android/billingclient/api/Purchase;)V

    goto :goto_2b

    .line 588
    :cond_28
    invoke-direct {p0}, Ljp/co/cygames/iabplugin/IABPlugin;->handleNoPurchasedItem()V

    :goto_2b
    return-void
.end method

.method private final handleQuerySkuDetailsError(Lcom/android/billingclient/api/BillingResult;)V
    .registers 5

    .line 326
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    const-string v1, "BillingRepositoryForUnity"

    const-string v2, "querySkuDetailsAsync for BillingClient.\u5931\u6557"

    invoke-virtual {v0, v1, v2}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 327
    invoke-direct {p0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->handleSkuDetailError(Lcom/android/billingclient/api/BillingResult;)V

    return-void
.end method

.method private final handleSkuDetailError(Lcom/android/billingclient/api/BillingResult;)V
    .registers 6

    .line 354
    iget-boolean v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->useSendMessage:Z

    const-string v1, "getDebugMessage(...)"

    if-eqz v0, :cond_2d

    .line 355
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0x5d

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getDebugMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "QueryInventoryFailed"

    invoke-direct {p0, v2, v0}, Ljp/co/cygames/iabplugin/IABPlugin;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3f

    .line 357
    :cond_2d
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->queryInventoryCallback:Ljp/co/cygames/iabplugin/QueryInventoryCallback;

    if-eqz v0, :cond_3f

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v2

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getDebugMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v2, v3}, Ljp/co/cygames/iabplugin/QueryInventoryCallback;->onError(ILjava/lang/String;)V

    .line 359
    :cond_3f
    :goto_3f
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getDebugMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "BillingRepositoryForUnity"

    invoke-virtual {v0, v1, p1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->error(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private final handleSkuDetails(Lorg/json/JSONArray;)V
    .registers 8

    .line 621
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 622
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_10

    .line 623
    const-string v1, "purchases"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 625
    :cond_10
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 626
    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->products:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_63

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/billingclient/api/ProductDetails;

    .line 627
    iget-object v3, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u5546\u54c1\u8a73\u7d30\uff1a"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "BillingRepositoryForUnity"

    invoke-virtual {v3, v5, v4}, Ljp/co/cygames/iabplugin/IABPluginLogger;->infomation(Ljava/lang/String;Ljava/lang/String;)V

    .line 628
    invoke-virtual {v2}, Lcom/android/billingclient/api/ProductDetails;->getProductType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    const v5, 0x360a33

    if-eq v4, v5, :cond_4b

    goto :goto_5b

    :cond_4b
    const-string v4, "subs"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5b

    .line 629
    invoke-direct {p0, v2}, Ljp/co/cygames/iabplugin/IABPlugin;->createSubscriptionOfferDetails(Lcom/android/billingclient/api/ProductDetails;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1b

    .line 630
    :cond_5b
    :goto_5b
    invoke-direct {p0, v2}, Ljp/co/cygames/iabplugin/IABPlugin;->createOneTimePurchaseOfferDetails(Lcom/android/billingclient/api/ProductDetails;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1b

    .line 633
    :cond_63
    const-string v1, "skus"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 634
    iget-boolean p1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->useSendMessage:Z

    if-eqz p1, :cond_76

    .line 635
    const-string p1, "QueryInventorySucceeded"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Ljp/co/cygames/iabplugin/IABPlugin;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_86

    .line 637
    :cond_76
    iget-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->queryInventoryCallback:Ljp/co/cygames/iabplugin/QueryInventoryCallback;

    if-eqz p1, :cond_86

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "toString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljp/co/cygames/iabplugin/QueryInventoryCallback;->onSuccess(Ljava/lang/String;)V

    :cond_86
    :goto_86
    return-void
.end method

.method private final handleSkuDetailsResponse(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/billingclient/api/BillingResult;",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/ProductDetails;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 302
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "querySkuDetailsAsync SkuType.INAPP billingResult:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". skuDetailsList:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BillingRepositoryForUnity"

    invoke-virtual {v0, v2, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 303
    iput-boolean v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->hasQueriedInventory:Z

    .line 304
    iput-object p2, p0, Ljp/co/cygames/iabplugin/IABPlugin;->products:Ljava/util/List;

    .line 305
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p2

    if-nez p2, :cond_33

    .line 306
    invoke-direct {p0, p3}, Ljp/co/cygames/iabplugin/IABPlugin;->querySubscriptionDetailsIfSupported(Ljava/util/List;)V

    goto :goto_36

    .line 307
    :cond_33
    invoke-direct {p0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->handleQuerySkuDetailsError(Lcom/android/billingclient/api/BillingResult;)V

    :goto_36
    return-void
.end method

.method private final handleSubscriptionDetailsResponse(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/billingclient/api/BillingResult;",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/ProductDetails;",
            ">;)V"
        }
    .end annotation

    .line 342
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "querySkuDetailsAsync SkuType.SUBS billingResult:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", productDetailsList:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BillingRepositoryForUnity"

    invoke-virtual {v0, v2, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 343
    iput-boolean v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->hasQueriedInventory:Z

    .line 345
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->products:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    check-cast p2, Ljava/lang/Iterable;

    invoke-static {v0, p2}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Ljp/co/cygames/iabplugin/IABPlugin;->products:Ljava/util/List;

    .line 347
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p2

    if-nez p2, :cond_43

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    .line 348
    invoke-static/range {v0 .. v5}, Ljp/co/cygames/iabplugin/IABPlugin;->queryPurchasesAsync$default(Ljp/co/cygames/iabplugin/IABPlugin;ZZLkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    goto :goto_46

    .line 349
    :cond_43
    invoke-direct {p0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->handleSkuDetailError(Lcom/android/billingclient/api/BillingResult;)V

    :goto_46
    return-void
.end method

.method private final handleUserCanceled()V
    .registers 3

    .line 536
    iget-boolean v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->useSendMessage:Z

    if-eqz v0, :cond_b

    .line 537
    const-string v0, "PurchaseCancelled"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ljp/co/cygames/iabplugin/IABPlugin;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_12

    .line 539
    :cond_b
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->purchaseCallback:Ljp/co/cygames/iabplugin/PurchaseCallback;

    if-eqz v0, :cond_12

    invoke-interface {v0}, Ljp/co/cygames/iabplugin/PurchaseCallback;->onCancel()V

    :cond_12
    :goto_12
    return-void
.end method

.method private final instantiateAndConnectToPlayBillingService()V
    .registers 3

    .line 147
    invoke-direct {p0}, Ljp/co/cygames/iabplugin/IABPlugin;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/billingclient/api/BillingClient;->newBuilder(Landroid/content/Context;)Lcom/android/billingclient/api/BillingClient$Builder;

    move-result-object v0

    .line 148
    invoke-static {}, Lcom/android/billingclient/api/PendingPurchasesParams;->newBuilder()Lcom/android/billingclient/api/PendingPurchasesParams$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/billingclient/api/PendingPurchasesParams$Builder;->enableOneTimeProducts()Lcom/android/billingclient/api/PendingPurchasesParams$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/billingclient/api/PendingPurchasesParams$Builder;->enablePrepaidPlans()Lcom/android/billingclient/api/PendingPurchasesParams$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/billingclient/api/PendingPurchasesParams$Builder;->build()Lcom/android/billingclient/api/PendingPurchasesParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingClient$Builder;->enablePendingPurchases(Lcom/android/billingclient/api/PendingPurchasesParams;)Lcom/android/billingclient/api/BillingClient$Builder;

    move-result-object v0

    .line 149
    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingClient$Builder;->enableAutoServiceReconnection()Lcom/android/billingclient/api/BillingClient$Builder;

    move-result-object v0

    .line 150
    move-object v1, p0

    check-cast v1, Lcom/android/billingclient/api/PurchasesUpdatedListener;

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingClient$Builder;->setListener(Lcom/android/billingclient/api/PurchasesUpdatedListener;)Lcom/android/billingclient/api/BillingClient$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingClient$Builder;->build()Lcom/android/billingclient/api/BillingClient;

    move-result-object v0

    .line 147
    iput-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->playStoreBillingClient:Lcom/android/billingclient/api/BillingClient;

    if-nez v0, :cond_3c

    .line 151
    const-string v0, "playStoreBillingClient"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_3c
    move-object v1, p0

    check-cast v1, Lcom/android/billingclient/api/BillingClientStateListener;

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingClient;->startConnection(Lcom/android/billingclient/api/BillingClientStateListener;)V

    return-void
.end method

.method private final isSignatureValid(Lcom/android/billingclient/api/Purchase;)Z
    .registers 6

    .line 738
    sget-object v0, Ljp/co/cygames/iabplugin/Security;->INSTANCE:Ljp/co/cygames/iabplugin/Security;

    .line 739
    sget-object v1, Ljp/co/cygames/iabplugin/Security;->INSTANCE:Ljp/co/cygames/iabplugin/Security;

    invoke-virtual {v1}, Ljp/co/cygames/iabplugin/Security;->getBASE_64_ENCODED_PUBLIC_KEY()Ljava/lang/String;

    move-result-object v1

    .line 740
    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getOriginalJson()Ljava/lang/String;

    move-result-object v2

    const-string v3, "getOriginalJson(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 741
    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getSignature()Ljava/lang/String;

    move-result-object p1

    const-string v3, "getSignature(...)"

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 738
    invoke-virtual {v0, v1, v2, p1}, Ljp/co/cygames/iabplugin/Security;->verifyPurchase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private final isSubscriptionSupported()Z
    .registers 5

    .line 750
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->playStoreBillingClient:Lcom/android/billingclient/api/BillingClient;

    if-nez v0, :cond_a

    const-string v0, "playStoreBillingClient"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_a
    const-string v1, "subscriptions"

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingClient;->isFeatureSupported(Ljava/lang/String;)Lcom/android/billingclient/api/BillingResult;

    move-result-object v0

    const-string v1, "isFeatureSupported(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 752
    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_3b

    if-eqz v1, :cond_39

    .line 755
    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "isSubscriptionSupported() error: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingResult;->getDebugMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "BillingRepositoryForUnity"

    invoke-virtual {v1, v2, v0}, Ljp/co/cygames/iabplugin/IABPluginLogger;->warn(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3e

    :cond_39
    const/4 v0, 0x1

    goto :goto_3f

    .line 753
    :cond_3b
    invoke-direct {p0}, Ljp/co/cygames/iabplugin/IABPlugin;->connectToPlayBillingService()Z

    :goto_3e
    const/4 v0, 0x0

    :goto_3f
    return v0
.end method

.method private final isTimeElapsed(J)Z
    .registers 7

    .line 523
    iget-wide v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->beginTime:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x64

    cmp-long v0, v0, v2

    if-lez v0, :cond_e

    .line 524
    iput-wide p1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->beginTime:J

    const/4 p1, 0x1

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    :goto_f
    return p1
.end method

.method private final launchBillingFlow(Landroid/app/Activity;Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 772
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "productDetails,productId\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/android/billingclient/api/ProductDetails;->getProductId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BillingRepositoryForUnity"

    invoke-virtual {v0, v2, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->infomation(Ljava/lang/String;Ljava/lang/String;)V

    .line 773
    invoke-direct {p0, p2, p3}, Ljp/co/cygames/iabplugin/IABPlugin;->getOfferToken(Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_24

    .line 775
    invoke-direct {p0}, Ljp/co/cygames/iabplugin/IABPlugin;->handleNoOfferToken()V

    return-void

    .line 778
    :cond_24
    invoke-direct {p0, p2, p3}, Ljp/co/cygames/iabplugin/IABPlugin;->buildProductDetailsParamsList(Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    .line 779
    invoke-static {}, Lcom/android/billingclient/api/BillingFlowParams;->newBuilder()Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object p3

    invoke-virtual {p3, p4}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->setObfuscatedAccountId(Ljava/lang/String;)Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object p3

    invoke-virtual {p3, p2}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->setProductDetailsParamsList(Ljava/util/List;)Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->build()Lcom/android/billingclient/api/BillingFlowParams;

    move-result-object p2

    const-string p3, "build(...)"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 781
    iget-object p3, p0, Ljp/co/cygames/iabplugin/IABPlugin;->playStoreBillingClient:Lcom/android/billingclient/api/BillingClient;

    if-nez p3, :cond_47

    const-string p3, "playStoreBillingClient"

    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p3, 0x0

    :cond_47
    invoke-virtual {p3, p1, p2}, Lcom/android/billingclient/api/BillingClient;->launchBillingFlow(Landroid/app/Activity;Lcom/android/billingclient/api/BillingFlowParams;)Lcom/android/billingclient/api/BillingResult;

    return-void
.end method

.method private final notifyErrorMessage(Ljava/lang/String;)V
    .registers 4

    .line 859
    iget-boolean v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->useSendMessage:Z

    if-eqz v0, :cond_a

    .line 860
    const-string v0, "ConsumePurchaseFailed"

    invoke-direct {p0, v0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_13

    .line 862
    :cond_a
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->consumeCallback:Ljp/co/cygames/iabplugin/ConsumeCallback;

    if-eqz v0, :cond_13

    iget v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->CAN_NOT_CONSUME_WITHOUT_PURCHASED:I

    invoke-interface {v0, v1, p1}, Ljp/co/cygames/iabplugin/ConsumeCallback;->onError(ILjava/lang/String;)V

    :cond_13
    :goto_13
    return-void
.end method

.method private final processFailedAcknowledgement(Lcom/android/billingclient/api/BillingResult;)V
    .registers 5

    .line 949
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "acknowledgeNonConsumablePurchasesAsync response is "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getDebugMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BillingRepositoryForUnity"

    invoke-virtual {v0, v2, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 950
    iget-boolean v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->useSendMessage:Z

    if-eqz v0, :cond_53

    .line 951
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getDebugMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ConsumePurchaseFailed"

    invoke-direct {p0, v0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_67

    .line 953
    :cond_53
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->consumeCallback:Ljp/co/cygames/iabplugin/ConsumeCallback;

    if-eqz v0, :cond_67

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v1

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getDebugMessage()Ljava/lang/String;

    move-result-object p1

    const-string v2, "getDebugMessage(...)"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1, p1}, Ljp/co/cygames/iabplugin/ConsumeCallback;->onError(ILjava/lang/String;)V

    :cond_67
    :goto_67
    return-void
.end method

.method private final processPurchases(Ljava/util/Set;ZLjava/util/Set;)Lkotlinx/coroutines/Job;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "+",
            "Lcom/android/billingclient/api/Purchase;",
            ">;Z",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Lkotlinx/coroutines/Job;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 561
    invoke-static {v0, v1, v0}, Lkotlinx/coroutines/JobKt;->Job$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    invoke-interface {v0, v1}, Lkotlinx/coroutines/CompletableJob;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;

    const/4 v7, 0x0

    move-object v2, v0

    move-object v3, p0

    move-object v4, p1

    move-object v5, p3

    move v6, p2

    invoke-direct/range {v2 .. v7}, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;-><init>(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/util/Set;Ljava/util/Set;ZLkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    return-object p1
.end method

.method static synthetic processPurchases$default(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/util/Set;ZLjava/util/Set;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    .registers 6

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_8

    .line 560
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object p3

    :cond_8
    invoke-direct {p0, p1, p2, p3}, Ljp/co/cygames/iabplugin/IABPlugin;->processPurchases(Ljava/util/Set;ZLjava/util/Set;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method private final processSuccessfulAcknowledgement(Lcom/android/billingclient/api/Purchase;)V
    .registers 4

    .line 938
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->purchasesResult:Ljava/util/LinkedHashSet;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 939
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->purchasesResult:Ljava/util/LinkedHashSet;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    .line 941
    :cond_d
    iget-boolean v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->useSendMessage:Z

    if-eqz v0, :cond_24

    .line 942
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getOriginalJson()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ConsumePurchaseSucceeded"

    invoke-direct {p0, v0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3d

    .line 944
    :cond_24
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->consumeCallback:Ljp/co/cygames/iabplugin/ConsumeCallback;

    if-eqz v0, :cond_3d

    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getOriginalJson()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "toString(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljp/co/cygames/iabplugin/ConsumeCallback;->onSuccess(Ljava/lang/String;)V

    :cond_3d
    :goto_3d
    return-void
.end method

.method private final processSuccessfulConsumption(Lcom/android/billingclient/api/Purchase;)V
    .registers 6

    .line 908
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->purchasesResult:Ljava/util/LinkedHashSet;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    .line 909
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "handleConsumablePurchasesAsync:contains:remove:sku: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getProducts()Ljava/util/List;

    move-result-object v2

    const-string v3, "getProducts(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",orderId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getOrderId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BillingRepositoryForUnity"

    invoke-virtual {v0, v2, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 910
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->purchasesResult:Ljava/util/LinkedHashSet;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    .line 912
    :cond_40
    iget-boolean v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->useSendMessage:Z

    if-eqz v0, :cond_57

    .line 913
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getOriginalJson()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ConsumePurchaseSucceeded"

    invoke-direct {p0, v0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_70

    .line 915
    :cond_57
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->consumeCallback:Ljp/co/cygames/iabplugin/ConsumeCallback;

    if-eqz v0, :cond_70

    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getOriginalJson()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "toString(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljp/co/cygames/iabplugin/ConsumeCallback;->onSuccess(Ljava/lang/String;)V

    :cond_70
    :goto_70
    return-void
.end method

.method private final queryProductDetailsAsync(Ljava/util/List;Lkotlin/jvm/functions/Function2;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/QueryProductDetailsParams$Product;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lcom/android/billingclient/api/BillingResult;",
            "-",
            "Lcom/android/billingclient/api/QueryProductDetailsResult;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 292
    invoke-static {}, Lcom/android/billingclient/api/QueryProductDetailsParams;->newBuilder()Lcom/android/billingclient/api/QueryProductDetailsParams$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/billingclient/api/QueryProductDetailsParams$Builder;->setProductList(Ljava/util/List;)Lcom/android/billingclient/api/QueryProductDetailsParams$Builder;

    move-result-object p1

    const-string v0, "setProductList(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 293
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->playStoreBillingClient:Lcom/android/billingclient/api/BillingClient;

    if-nez v0, :cond_17

    const-string v0, "playStoreBillingClient"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_17
    invoke-virtual {p1}, Lcom/android/billingclient/api/QueryProductDetailsParams$Builder;->build()Lcom/android/billingclient/api/QueryProductDetailsParams;

    move-result-object p1

    new-instance v1, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda1;

    invoke-direct {v1, p2}, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda1;-><init>(Lkotlin/jvm/functions/Function2;)V

    invoke-virtual {v0, p1, v1}, Lcom/android/billingclient/api/BillingClient;->queryProductDetailsAsync(Lcom/android/billingclient/api/QueryProductDetailsParams;Lcom/android/billingclient/api/ProductDetailsResponseListener;)V

    return-void
.end method

.method private static final queryProductDetailsAsync$lambda$2(Lkotlin/jvm/functions/Function2;Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/QueryProductDetailsResult;)V
    .registers 4

    const-string v0, "p0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "p1"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 293
    invoke-interface {p0, p1, p2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final queryPurchasesAsync(ZZLkotlin/jvm/functions/Function0;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 401
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    const-string v1, "queryPurchasesAsync called"

    const-string v2, "BillingRepositoryForUnity"

    invoke-virtual {v0, v2, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 402
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->playStoreBillingClient:Lcom/android/billingclient/api/BillingClient;

    if-nez v0, :cond_15

    .line 403
    iget-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    const-string p2, "PlayStoreBillingClient Is Not Initialized."

    invoke-virtual {p1, v2, p2}, Ljp/co/cygames/iabplugin/IABPluginLogger;->warn(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 406
    :cond_15
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->purchasesResult:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->clear()V

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 408
    invoke-static {v1, v0, v1}, Lkotlinx/coroutines/JobKt;->Job$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    invoke-interface {v0, v1}, Lkotlinx/coroutines/CompletableJob;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;

    const/4 v7, 0x0

    move-object v2, v0

    move-object v3, p0

    move v4, p2

    move v5, p1

    move-object v6, p3

    invoke-direct/range {v2 .. v7}, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;-><init>(Ljp/co/cygames/iabplugin/IABPlugin;ZZLkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method static synthetic queryPurchasesAsync$default(Ljp/co/cygames/iabplugin/IABPlugin;ZZLkotlin/jvm/functions/Function0;ILjava/lang/Object;)V
    .registers 6

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_5

    const/4 p2, 0x1

    :cond_5
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_e

    .line 399
    new-instance p3, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda4;

    invoke-direct {p3}, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda4;-><init>()V

    .line 396
    :cond_e
    invoke-direct {p0, p1, p2, p3}, Ljp/co/cygames/iabplugin/IABPlugin;->queryPurchasesAsync(ZZLkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private static final queryPurchasesAsync$lambda$4()Lkotlin/Unit;
    .registers 1

    .line 399
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private final querySkuDetailsAsync(Ljava/util/List;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 271
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->playStoreBillingClient:Lcom/android/billingclient/api/BillingClient;

    const-string v1, "BillingRepositoryForUnity"

    if-nez v0, :cond_e

    .line 272
    iget-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    const-string v0, "PlayStoreBillingClient Is Not Initialized."

    invoke-virtual {p1, v1, v0}, Ljp/co/cygames/iabplugin/IABPluginLogger;->warn(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 275
    :cond_e
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "querySkuDetailsAsync skuList["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v4, p1

    check-cast v4, Ljava/lang/Iterable;

    const/16 v11, 0x3f

    const/4 v12, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v4 .. v12}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x5d

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    const-string v0, "inapp"

    invoke-direct {p0, p1, v0}, Ljp/co/cygames/iabplugin/IABPlugin;->buildProductList(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 277
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_48

    .line 278
    invoke-direct {p0}, Ljp/co/cygames/iabplugin/IABPlugin;->handleProductListEmptyError()V

    return-void

    .line 281
    :cond_48
    new-instance v1, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda7;-><init>(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/util/List;)V

    invoke-direct {p0, v0, v1}, Ljp/co/cygames/iabplugin/IABPlugin;->queryProductDetailsAsync(Ljava/util/List;Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

.method private static final querySkuDetailsAsync$lambda$1(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/util/List;Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/QueryProductDetailsResult;)Lkotlin/Unit;
    .registers 7

    const-string v0, "billingResult"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "skuDetailsResult"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 282
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "queryProductDetailsAsync details size:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/android/billingclient/api/QueryProductDetailsResult;->getProductDetailsList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " unfetched size:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p3}, Lcom/android/billingclient/api/QueryProductDetailsResult;->getUnfetchedProductList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BillingRepositoryForUnity"

    invoke-virtual {v0, v2, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 283
    invoke-virtual {p3}, Lcom/android/billingclient/api/QueryProductDetailsResult;->getProductDetailsList()Ljava/util/List;

    move-result-object p3

    const-string v0, "getProductDetailsList(...)"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 284
    invoke-direct {p0, p2, p3, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->handleSkuDetailsResponse(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;Ljava/util/List;)V

    .line 285
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final querySubscriptionDetailsIfSupported(Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 312
    invoke-direct {p0}, Ljp/co/cygames/iabplugin/IABPlugin;->isSubscriptionSupported()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 314
    const-string v0, "subs"

    invoke-direct {p0, p1, v0}, Ljp/co/cygames/iabplugin/IABPlugin;->buildProductList(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 315
    new-instance v0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda2;-><init>(Ljp/co/cygames/iabplugin/IABPlugin;)V

    invoke-direct {p0, p1, v0}, Ljp/co/cygames/iabplugin/IABPlugin;->queryProductDetailsAsync(Ljava/util/List;Lkotlin/jvm/functions/Function2;)V

    goto :goto_1e

    :cond_15
    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    .line 321
    invoke-static/range {v1 .. v6}, Ljp/co/cygames/iabplugin/IABPlugin;->queryPurchasesAsync$default(Ljp/co/cygames/iabplugin/IABPlugin;ZZLkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    :goto_1e
    return-void
.end method

.method private static final querySubscriptionDetailsIfSupported$lambda$3(Ljp/co/cygames/iabplugin/IABPlugin;Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/QueryProductDetailsResult;)Lkotlin/Unit;
    .registers 6

    const-string v0, "billingResult"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "skuDetailsResult"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 316
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "queryProductDetailsAsync details size:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/android/billingclient/api/QueryProductDetailsResult;->getProductDetailsList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " unfetched size:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Lcom/android/billingclient/api/QueryProductDetailsResult;->getUnfetchedProductList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BillingRepositoryForUnity"

    invoke-virtual {v0, v2, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 317
    invoke-virtual {p2}, Lcom/android/billingclient/api/QueryProductDetailsResult;->getProductDetailsList()Ljava/util/List;

    move-result-object p2

    const-string v0, "getProductDetailsList(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 318
    invoke-direct {p0, p1, p2}, Ljp/co/cygames/iabplugin/IABPlugin;->handleSubscriptionDetailsResponse(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V

    .line 319
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final retryBillingServiceConnectionWithExponentialBackoff()V
    .registers 5

    .line 242
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "retryBillingServiceConnectionWithExponentialBackoff, reconnectTime:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Ljp/co/cygames/iabplugin/IABPlugin;->reconnectMilliseconds:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BillingRepositoryForUnity"

    invoke-virtual {v0, v2, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 243
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->handler:Landroid/os/Handler;

    new-instance v1, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda3;-><init>(Ljp/co/cygames/iabplugin/IABPlugin;)V

    iget-wide v2, p0, Ljp/co/cygames/iabplugin/IABPlugin;->reconnectMilliseconds:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 244
    iget-wide v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->reconnectMilliseconds:J

    const/4 v2, 0x2

    int-to-long v2, v2

    mul-long/2addr v0, v2

    const-wide/32 v2, 0xdbba0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->reconnectMilliseconds:J

    return-void
.end method

.method private static final retryBillingServiceConnectionWithExponentialBackoff$lambda$0(Ljp/co/cygames/iabplugin/IABPlugin;)V
    .registers 2

    .line 243
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->playStoreBillingClient:Lcom/android/billingclient/api/BillingClient;

    if-nez v0, :cond_a

    const-string v0, "playStoreBillingClient"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_a
    check-cast p0, Lcom/android/billingclient/api/BillingClientStateListener;

    invoke-virtual {v0, p0}, Lcom/android/billingclient/api/BillingClient;->startConnection(Lcom/android/billingclient/api/BillingClientStateListener;)V

    return-void
.end method


# virtual methods
.method public final consumeProduct(Ljava/lang/String;Ljp/co/cygames/iabplugin/ConsumeCallback;)V
    .registers 5

    const-string v0, "sku"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callback"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 835
    iput-object p2, p0, Ljp/co/cygames/iabplugin/IABPlugin;->consumeCallback:Ljp/co/cygames/iabplugin/ConsumeCallback;

    .line 836
    iget-object p2, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    const-string v0, "consumeProduct"

    const-string v1, "BillingRepositoryForUnity"

    invoke-virtual {p2, v1, v0}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 839
    iget-object p2, p0, Ljp/co/cygames/iabplugin/IABPlugin;->playStoreBillingClient:Lcom/android/billingclient/api/BillingClient;

    if-nez p2, :cond_21

    .line 840
    iget-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    const-string p2, "PlayStoreBillingClient Is Not Initialized."

    invoke-virtual {p1, v1, p2}, Ljp/co/cygames/iabplugin/IABPluginLogger;->warn(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 845
    :cond_21
    new-instance p2, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p1}, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda0;-><init>(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-direct {p0, p1, p1, p2}, Ljp/co/cygames/iabplugin/IABPlugin;->queryPurchasesAsync(ZZLkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method public final init(Ljava/lang/String;ZLjp/co/cygames/iabplugin/InitializeCallback;)V
    .registers 5

    const-string v0, "publicKey"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callback"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 139
    iput-boolean p2, p0, Ljp/co/cygames/iabplugin/IABPlugin;->useSendMessage:Z

    .line 140
    iput-object p3, p0, Ljp/co/cygames/iabplugin/IABPlugin;->initializeCallback:Ljp/co/cygames/iabplugin/InitializeCallback;

    .line 141
    sget-object p2, Ljp/co/cygames/iabplugin/Security;->INSTANCE:Ljp/co/cygames/iabplugin/Security;

    invoke-virtual {p2, p1}, Ljp/co/cygames/iabplugin/Security;->setBASE_64_ENCODED_PUBLIC_KEY(Ljava/lang/String;)V

    .line 142
    iget-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    const-string p2, "BillingRepositoryForUnity"

    const-string p3, "start instantiateAndConnectToPlayBillingService"

    invoke-virtual {p1, p2, p3}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    invoke-direct {p0}, Ljp/co/cygames/iabplugin/IABPlugin;->instantiateAndConnectToPlayBillingService()V

    return-void
.end method

.method public final instance()Ljp/co/cygames/iabplugin/IABPlugin;
    .registers 3

    .line 99
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->instance$1:Ljp/co/cygames/iabplugin/IABPlugin;

    if-nez v0, :cond_12

    .line 100
    new-instance v0, Ljp/co/cygames/iabplugin/IABPlugin;

    invoke-direct {v0}, Ljp/co/cygames/iabplugin/IABPlugin;-><init>()V

    iput-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->instance$1:Ljp/co/cygames/iabplugin/IABPlugin;

    .line 101
    const-string v0, "ContentValues"

    const-string v1, "instance created"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    :cond_12
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->instance$1:Ljp/co/cygames/iabplugin/IABPlugin;

    const-string v1, "null cannot be cast to non-null type jp.co.cygames.iabplugin.IABPlugin"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public onBillingServiceDisconnected()V
    .registers 4

    .line 233
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    const-string v1, "BillingRepositoryForUnity"

    const-string v2, "onBillingServiceDisconnected"

    invoke-virtual {v0, v1, v2}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 234
    invoke-direct {p0}, Ljp/co/cygames/iabplugin/IABPlugin;->retryBillingServiceConnectionWithExponentialBackoff()V

    return-void
.end method

.method public onBillingSetupFinished(Lcom/android/billingclient/api/BillingResult;)V
    .registers 6

    const-string v0, "billingResult"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 174
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    .line 175
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getDebugMessage()Ljava/lang/String;

    move-result-object p1

    const-string v1, "getDebugMessage(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 177
    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onBillingSetupFinished: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "BillingRepositoryForUnity"

    invoke-virtual {v1, v3, v2}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_35

    const/4 v1, 0x3

    if-eq v0, v1, :cond_31

    .line 182
    invoke-direct {p0, v0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->handleBillingError(ILjava/lang/String;)V

    goto :goto_38

    .line 181
    :cond_31
    invoke-direct {p0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->handleBillingUnavailable(Ljava/lang/String;)V

    goto :goto_38

    .line 180
    :cond_35
    invoke-direct {p0}, Ljp/co/cygames/iabplugin/IABPlugin;->handleBillingSetupSuccess()V

    :goto_38
    return-void
.end method

.method public onPurchasesUpdated(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/billingclient/api/BillingResult;",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/Purchase;",
            ">;)V"
        }
    .end annotation

    const-string v0, "billingResult"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 506
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onPurchasesUpdated called:responseCode:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BillingRepositoryForUnity"

    invoke-virtual {v0, v2, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 509
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 510
    iget-object v3, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "onPurchasesUpdated endTime - beginTime:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v5, p0, Ljp/co/cygames/iabplugin/IABPlugin;->beginTime:J

    sub-long v5, v0, v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 511
    invoke-direct {p0, v0, v1}, Ljp/co/cygames/iabplugin/IABPlugin;->isTimeElapsed(J)Z

    move-result v0

    if-nez v0, :cond_42

    return-void

    .line 513
    :cond_42
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_6a

    if-eqz v0, :cond_66

    const/4 p2, 0x1

    if-eq v0, p2, :cond_62

    const/4 p2, 0x7

    if-eq v0, p2, :cond_55

    .line 518
    invoke-direct {p0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->handlePurchaseFailed(Lcom/android/billingclient/api/BillingResult;)V

    goto :goto_6d

    .line 516
    :cond_55
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getDebugMessage()Ljava/lang/String;

    move-result-object p1

    const-string p2, "getDebugMessage(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->handleItemAlreadyOwned(Ljava/lang/String;)V

    goto :goto_6d

    .line 515
    :cond_62
    invoke-direct {p0}, Ljp/co/cygames/iabplugin/IABPlugin;->handleUserCanceled()V

    goto :goto_6d

    .line 514
    :cond_66
    invoke-direct {p0, p2}, Ljp/co/cygames/iabplugin/IABPlugin;->handlePurchaseSuccess(Ljava/util/List;)V

    goto :goto_6d

    .line 517
    :cond_6a
    invoke-direct {p0}, Ljp/co/cygames/iabplugin/IABPlugin;->connectToPlayBillingService()Z

    :goto_6d
    return-void
.end method

.method public final purchaseProduct(Ljava/lang/String;Ljava/lang/String;Ljp/co/cygames/iabplugin/PurchaseCallback;)V
    .registers 9

    const-string v0, "sku"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "developerPayload"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callback"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 462
    iput-object p3, p0, Ljp/co/cygames/iabplugin/IABPlugin;->purchaseCallback:Ljp/co/cygames/iabplugin/PurchaseCallback;

    .line 464
    iget-boolean p3, p0, Ljp/co/cygames/iabplugin/IABPlugin;->hasQueriedInventory:Z

    const-string v0, "BillingRepositoryForUnity"

    if-nez p3, :cond_2a

    .line 465
    iget-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    sget-object p2, Ljp/co/cygames/iabplugin/IABConstants;->INSTANCE:Ljp/co/cygames/iabplugin/IABConstants;

    invoke-virtual {p2}, Ljp/co/cygames/iabplugin/IABConstants;->getNOT_QUERY_INVENTORY_ERROR()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Ljp/co/cygames/iabplugin/IABPluginLogger;->warn(Ljava/lang/String;Ljava/lang/String;)V

    .line 466
    iget-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    const-string p2, "CANNOT fetch sku type due to inventory not being queried."

    invoke-virtual {p1, v0, p2}, Ljp/co/cygames/iabplugin/IABPluginLogger;->warn(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 470
    :cond_2a
    invoke-direct {p0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->getPurchasedProductForSku(Ljava/lang/String;)Lcom/android/billingclient/api/Purchase;

    move-result-object p3

    if-eqz p3, :cond_44

    .line 472
    iget-object p3, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Attempting to purchase an item that has already been purchased. That is probably not a good idea: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v0, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->infomation(Ljava/lang/String;Ljava/lang/String;)V

    .line 477
    :cond_44
    iget-object p3, p0, Ljp/co/cygames/iabplugin/IABPlugin;->products:Ljava/util/List;

    check-cast p3, Ljava/lang/Iterable;

    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_4c
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_66

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/android/billingclient/api/ProductDetails;

    invoke-virtual {v3}, Lcom/android/billingclient/api/ProductDetails;->getProductId()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-static {v3, p1, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_4c

    goto :goto_67

    :cond_66
    move-object v1, v2

    :goto_67
    check-cast v1, Lcom/android/billingclient/api/ProductDetails;

    if-eqz v1, :cond_ab

    .line 479
    invoke-virtual {v1}, Lcom/android/billingclient/api/ProductDetails;->getProductType()Ljava/lang/String;

    move-result-object p1

    const-string p3, "inapp"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a0

    .line 481
    invoke-virtual {v1}, Lcom/android/billingclient/api/ProductDetails;->getOneTimePurchaseOfferDetailsList()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_a0

    check-cast p1, Ljava/lang/Iterable;

    .line 996
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_83
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_97

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    move-object v0, p3

    check-cast v0, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;

    .line 481
    invoke-virtual {v0}, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;->getOfferId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_83

    goto :goto_98

    :cond_97
    move-object p3, v2

    :goto_98
    check-cast p3, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;

    if-eqz p3, :cond_a0

    invoke-virtual {p3}, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;->getPurchaseOptionId()Ljava/lang/String;

    move-result-object v2

    .line 483
    :cond_a0
    invoke-direct {p0}, Ljp/co/cygames/iabplugin/IABPlugin;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p1, v1, v2, p2}, Ljp/co/cygames/iabplugin/IABPlugin;->launchBillingFlow(Landroid/app/Activity;Lcom/android/billingclient/api/ProductDetails;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_b2

    .line 485
    :cond_ab
    iget-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    const-string p2, "CANNOT fetch sku type due to inventory returned no valid skus."

    invoke-virtual {p1, v0, p2}, Ljp/co/cygames/iabplugin/IABPluginLogger;->warn(Ljava/lang/String;Ljava/lang/String;)V

    :goto_b2
    return-void
.end method

.method public final queryInventory([Ljava/lang/String;Ljp/co/cygames/iabplugin/QueryInventoryCallback;)V
    .registers 14

    const-string v0, "skus"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callback"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 254
    iput-object p2, p0, Ljp/co/cygames/iabplugin/IABPlugin;->queryInventoryCallback:Ljp/co/cygames/iabplugin/QueryInventoryCallback;

    .line 255
    iget-object p2, p0, Ljp/co/cygames/iabplugin/IABPlugin;->pluginLogger:Ljp/co/cygames/iabplugin/IABPluginLogger;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "queryInventory:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v9, 0x3f

    const/4 v10, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v2, p1

    invoke-static/range {v2 .. v10}, Lkotlin/collections/ArraysKt;->joinToString$default([Ljava/lang/Object;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BillingRepositoryForUnity"

    invoke-virtual {p2, v1, v0}, Ljp/co/cygames/iabplugin/IABPluginLogger;->infomation(Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    invoke-static {p1}, Lkotlin/collections/ArraysKt;->toList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->querySkuDetailsAsync(Ljava/util/List;)V

    return-void
.end method

.method public final queryPurchases(Ljp/co/cygames/iabplugin/PurchaseCallback;)V
    .registers 9

    const-string v0, "callback"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 450
    iput-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin;->purchaseCallback:Ljp/co/cygames/iabplugin/PurchaseCallback;

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    .line 451
    invoke-static/range {v1 .. v6}, Ljp/co/cygames/iabplugin/IABPlugin;->queryPurchasesAsync$default(Ljp/co/cygames/iabplugin/IABPlugin;ZZLkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    return-void
.end method

.method public final useDebugLog(Z)V
    .registers 3

    .line 961
    sget-object v0, Ljp/co/cygames/iabplugin/IABPluginLogger;->Companion:Ljp/co/cygames/iabplugin/IABPluginLogger$Companion;

    invoke-virtual {v0, p1}, Ljp/co/cygames/iabplugin/IABPluginLogger$Companion;->setDebug(Z)V

    return-void
.end method

###### Class jp.co.cygames.iabplugin.IABPlugin.Companion (jp.co.cygames.iabplugin.IABPlugin$Companion)
.class public final Ljp/co/cygames/iabplugin/IABPlugin$Companion;
.super Ljava/lang/Object;
.source "IABPlugin.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/co/cygames/iabplugin/IABPlugin;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R \u0010\u0008\u001a\u00020\u00072\u0006\u0010\u0006\u001a\u00020\u00078\u0006@BX\u0087.\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\n\u00a8\u0006\u000f"
    }
    d2 = {
        "Ljp/co/cygames/iabplugin/IABPlugin$Companion;",
        "",
        "<init>",
        "()V",
        "LOG_TAG",
        "",
        "value",
        "Ljp/co/cygames/iabplugin/IABPlugin;",
        "instance",
        "getInstance",
        "()Ljp/co/cygames/iabplugin/IABPlugin;",
        "create",
        "",
        "activity",
        "Landroid/app/Activity;",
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


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 964
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Ljp/co/cygames/iabplugin/IABPlugin$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final create(Landroid/app/Activity;)V
    .registers 4

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 975
    invoke-static {}, Ljp/co/cygames/iabplugin/IABPlugin;->access$getInstance$cp()Ljp/co/cygames/iabplugin/IABPlugin;

    move-result-object v0

    if-eqz v0, :cond_c

    return-void

    .line 978
    :cond_c
    new-instance v0, Ljp/co/cygames/iabplugin/IABPlugin;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljp/co/cygames/iabplugin/IABPlugin;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static {v0}, Ljp/co/cygames/iabplugin/IABPlugin;->access$setInstance$cp(Ljp/co/cygames/iabplugin/IABPlugin;)V

    .line 979
    invoke-virtual {p0}, Ljp/co/cygames/iabplugin/IABPlugin$Companion;->getInstance()Ljp/co/cygames/iabplugin/IABPlugin;

    move-result-object v0

    invoke-static {v0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->access$setAppActivity$p(Ljp/co/cygames/iabplugin/IABPlugin;Landroid/app/Activity;)V

    return-void
.end method

.method public final getInstance()Ljp/co/cygames/iabplugin/IABPlugin;
    .registers 2

    .line 967
    invoke-static {}, Ljp/co/cygames/iabplugin/IABPlugin;->access$getInstance$cp()Ljp/co/cygames/iabplugin/IABPlugin;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    :cond_7
    const-string v0, "instance"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

###### Class jp.co.cygames.iabplugin.IABPlugin.AnonymousClass1 (jp.co.cygames.iabplugin.IABPlugin$processPurchases$1)
.class final Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "IABPlugin.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/co/cygames/iabplugin/IABPlugin;->processPurchases(Ljava/util/Set;ZLjava/util/Set;)Lkotlinx/coroutines/Job;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "jp.co.cygames.iabplugin.IABPlugin$processPurchases$1"
    f = "IABPlugin.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $fromQuerySkuDetail:Z

.field final synthetic $inappPurchaseSkus:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $purchases:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/android/billingclient/api/Purchase;",
            ">;"
        }
    .end annotation
.end field

.field label:I

.field final synthetic this$0:Ljp/co/cygames/iabplugin/IABPlugin;


# direct methods
.method constructor <init>(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/util/Set;Ljava/util/Set;ZLkotlin/coroutines/Continuation;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljp/co/cygames/iabplugin/IABPlugin;",
            "Ljava/util/Set<",
            "+",
            "Lcom/android/billingclient/api/Purchase;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    iput-object p2, p0, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->$purchases:Ljava/util/Set;

    iput-object p3, p0, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->$inappPurchaseSkus:Ljava/util/Set;

    iput-boolean p4, p0, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->$fromQuerySkuDetail:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance p1, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;

    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    iget-object v2, p0, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->$purchases:Ljava/util/Set;

    iget-object v3, p0, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->$inappPurchaseSkus:Ljava/util/Set;

    iget-boolean v4, p0, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->$fromQuerySkuDetail:Z

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;-><init>(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/util/Set;Ljava/util/Set;ZLkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 561
    iget v0, p0, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->label:I

    if-nez v0, :cond_72

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 562
    iget-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    invoke-static {p1}, Ljp/co/cygames/iabplugin/IABPlugin;->access$getPluginLogger$p(Ljp/co/cygames/iabplugin/IABPlugin;)Ljp/co/cygames/iabplugin/IABPluginLogger;

    move-result-object p1

    const-string v0, "processPurchases called"

    const-string v1, "BillingRepositoryForUnity"

    invoke-virtual {p1, v1, v0}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 563
    iget-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    invoke-static {p1}, Ljp/co/cygames/iabplugin/IABPlugin;->access$getPluginLogger$p(Ljp/co/cygames/iabplugin/IABPlugin;)Ljp/co/cygames/iabplugin/IABPluginLogger;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "processPurchases purchasesResult "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->$purchases:Ljava/util/Set;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 564
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 565
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 567
    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->$purchases:Ljava/util/Set;

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5f

    .line 568
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->$purchases:Ljava/util/Set;

    iget-object v2, p0, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->$inappPurchaseSkus:Ljava/util/Set;

    invoke-static {v0, v1, p1, v2}, Ljp/co/cygames/iabplugin/IABPlugin;->access$handlePurchases(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/util/Set;Lorg/json/JSONArray;Ljava/util/Set;)Lkotlin/Pair;

    move-result-object v0

    .line 569
    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    .line 570
    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/billingclient/api/Purchase;

    move-object v3, v1

    move-object v1, v0

    move-object v0, v3

    goto :goto_60

    :cond_5f
    const/4 v1, 0x0

    .line 572
    :goto_60
    iget-boolean v2, p0, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->$fromQuerySkuDetail:Z

    if-eqz v2, :cond_6a

    .line 573
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    invoke-static {v0, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->access$handleSkuDetails(Ljp/co/cygames/iabplugin/IABPlugin;Lorg/json/JSONArray;)V

    goto :goto_6f

    .line 575
    :cond_6a
    iget-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$processPurchases$1;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    invoke-static {p1, v0, v1}, Ljp/co/cygames/iabplugin/IABPlugin;->access$handlePurchasesCallback(Ljp/co/cygames/iabplugin/IABPlugin;Lorg/json/JSONObject;Lcom/android/billingclient/api/Purchase;)V

    .line 577
    :goto_6f
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 561
    :cond_72
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class jp.co.cygames.iabplugin.IABPlugin.AnonymousClass2 (jp.co.cygames.iabplugin.IABPlugin$queryPurchasesAsync$2)
.class final Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "IABPlugin.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/co/cygames/iabplugin/IABPlugin;->queryPurchasesAsync(ZZLkotlin/jvm/functions/Function0;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nIABPlugin.kt\nKotlin\n*S Kotlin\n*F\n+ 1 IABPlugin.kt\njp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,983:1\n1563#2:984\n1634#2,3:985\n*S KotlinDebug\n*F\n+ 1 IABPlugin.kt\njp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2\n*L\n411#1:984\n411#1:985,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "jp.co.cygames.iabplugin.IABPlugin$queryPurchasesAsync$2"
    f = "IABPlugin.kt"
    i = {
        0x1
    }
    l = {
        0x199,
        0x19f
    }
    m = "invokeSuspend"
    n = {
        "inappPurchaseSkus"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $consumePurchase:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $fromQuerySkuDetail:Z

.field final synthetic $processPurchase:Z

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Ljp/co/cygames/iabplugin/IABPlugin;


# direct methods
.method constructor <init>(Ljp/co/cygames/iabplugin/IABPlugin;ZZLkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljp/co/cygames/iabplugin/IABPlugin;",
            "ZZ",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    iput-boolean p2, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->$processPurchase:Z

    iput-boolean p3, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->$fromQuerySkuDetail:Z

    iput-object p4, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->$consumePurchase:Lkotlin/jvm/functions/Function0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance p1, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;

    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    iget-boolean v2, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->$processPurchase:Z

    iget-boolean v3, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->$fromQuerySkuDetail:Z

    iget-object v4, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->$consumePurchase:Lkotlin/jvm/functions/Function0;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;-><init>(Ljp/co/cygames/iabplugin/IABPlugin;ZZLkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 408
    iget v1, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->label:I

    const-string v2, "BillingRepositoryForUnity"

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_25

    if-eq v1, v4, :cond_21

    if-ne v1, v3, :cond_19

    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/util/Set;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_a7

    :cond_19
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_21
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_38

    :cond_25
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 409
    iget-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    iput v4, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->label:I

    const-string v4, "inapp"

    invoke-static {p1, v4, v1}, Ljp/co/cygames/iabplugin/IABPlugin;->access$billingClientQueryPurchasesAsync(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_38

    return-object v0

    .line 408
    :cond_38
    :goto_38
    check-cast p1, Ljava/util/List;

    .line 410
    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    invoke-static {v1}, Ljp/co/cygames/iabplugin/IABPlugin;->access$getPurchasesResult$p(Ljp/co/cygames/iabplugin/IABPlugin;)Ljava/util/LinkedHashSet;

    move-result-object v1

    move-object v4, p1

    check-cast v4, Ljava/util/Collection;

    invoke-virtual {v1, v4}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    .line 411
    check-cast p1, Ljava/lang/Iterable;

    .line 984
    new-instance v1, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {p1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 985
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_59
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_78

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 986
    check-cast v4, Lcom/android/billingclient/api/Purchase;

    .line 411
    invoke-virtual {v4}, Lcom/android/billingclient/api/Purchase;->getProducts()Ljava/util/List;

    move-result-object v4

    const-string v5, "getProducts(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 986
    invoke-interface {v1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_59

    .line 987
    :cond_78
    check-cast v1, Ljava/util/List;

    .line 984
    check-cast v1, Ljava/lang/Iterable;

    .line 411
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    .line 413
    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    invoke-static {v1}, Ljp/co/cygames/iabplugin/IABPlugin;->access$isSubscriptionSupported(Ljp/co/cygames/iabplugin/IABPlugin;)Z

    move-result v1

    if-eqz v1, :cond_b5

    .line 414
    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    invoke-static {v1}, Ljp/co/cygames/iabplugin/IABPlugin;->access$getPluginLogger$p(Ljp/co/cygames/iabplugin/IABPlugin;)Ljp/co/cygames/iabplugin/IABPluginLogger;

    move-result-object v1

    const-string v4, "isSubscriptionSupported true"

    invoke-virtual {v1, v2, v4}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 415
    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->L$0:Ljava/lang/Object;

    iput v3, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->label:I

    const-string v3, "subs"

    invoke-static {v1, v3, v4}, Ljp/co/cygames/iabplugin/IABPlugin;->access$billingClientQueryPurchasesAsync(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_a5

    return-object v0

    :cond_a5
    move-object v0, p1

    move-object p1, v1

    .line 408
    :goto_a7
    check-cast p1, Ljava/util/List;

    .line 416
    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    invoke-static {v1}, Ljp/co/cygames/iabplugin/IABPlugin;->access$getPurchasesResult$p(Ljp/co/cygames/iabplugin/IABPlugin;)Ljava/util/LinkedHashSet;

    move-result-object v1

    check-cast p1, Ljava/util/Collection;

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    move-object p1, v0

    .line 419
    :cond_b5
    iget-boolean v0, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->$processPurchase:Z

    if-eqz v0, :cond_c7

    .line 420
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    invoke-static {v0}, Ljp/co/cygames/iabplugin/IABPlugin;->access$getPurchasesResult$p(Ljp/co/cygames/iabplugin/IABPlugin;)Ljava/util/LinkedHashSet;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    iget-boolean v2, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->$fromQuerySkuDetail:Z

    invoke-static {v0, v1, v2, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->access$processPurchases(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/util/Set;ZLjava/util/Set;)Lkotlinx/coroutines/Job;

    goto :goto_d7

    .line 423
    :cond_c7
    iget-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    invoke-static {p1}, Ljp/co/cygames/iabplugin/IABPlugin;->access$getPluginLogger$p(Ljp/co/cygames/iabplugin/IABPlugin;)Ljp/co/cygames/iabplugin/IABPluginLogger;

    move-result-object p1

    const-string v0, "withConsume() called"

    invoke-virtual {p1, v2, v0}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 424
    iget-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$queryPurchasesAsync$2;->$consumePurchase:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 426
    :goto_d7
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

###### Class jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda0 (jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda0)
.class public final synthetic Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Ljp/co/cygames/iabplugin/IABPlugin;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda0;->f$0:Ljp/co/cygames/iabplugin/IABPlugin;

    iput-object p2, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda0;->f$0:Ljp/co/cygames/iabplugin/IABPlugin;

    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Ljp/co/cygames/iabplugin/IABPlugin;->$r8$lambda$5SQjyJOdB8J1eqpVC7D6CB8rT3s(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

###### Class jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda1 (jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda1)
.class public final synthetic Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/billingclient/api/ProductDetailsResponseListener;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function2;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function2;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda1;->f$0:Lkotlin/jvm/functions/Function2;

    return-void
.end method


# virtual methods
.method public final onProductDetailsResponse(Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/QueryProductDetailsResult;)V
    .registers 4

    .line 0
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda1;->f$0:Lkotlin/jvm/functions/Function2;

    invoke-static {v0, p1, p2}, Ljp/co/cygames/iabplugin/IABPlugin;->$r8$lambda$0V6L_y29G5ASv7CFNrYD3-BZQkE(Lkotlin/jvm/functions/Function2;Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/QueryProductDetailsResult;)V

    return-void
.end method

###### Class jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda2 (jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda2)
.class public final synthetic Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Ljp/co/cygames/iabplugin/IABPlugin;


# direct methods
.method public synthetic constructor <init>(Ljp/co/cygames/iabplugin/IABPlugin;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda2;->f$0:Ljp/co/cygames/iabplugin/IABPlugin;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda2;->f$0:Ljp/co/cygames/iabplugin/IABPlugin;

    check-cast p1, Lcom/android/billingclient/api/BillingResult;

    check-cast p2, Lcom/android/billingclient/api/QueryProductDetailsResult;

    invoke-static {v0, p1, p2}, Ljp/co/cygames/iabplugin/IABPlugin;->$r8$lambda$pIwYjeDR68MRGd7zRQowcXuza5I(Ljp/co/cygames/iabplugin/IABPlugin;Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/QueryProductDetailsResult;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

###### Class jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda3 (jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda3)
.class public final synthetic Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/co/cygames/iabplugin/IABPlugin;


# direct methods
.method public synthetic constructor <init>(Ljp/co/cygames/iabplugin/IABPlugin;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda3;->f$0:Ljp/co/cygames/iabplugin/IABPlugin;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda3;->f$0:Ljp/co/cygames/iabplugin/IABPlugin;

    invoke-static {v0}, Ljp/co/cygames/iabplugin/IABPlugin;->$r8$lambda$xn_LAO6srdd0BovyxRmNXB-uHqo(Ljp/co/cygames/iabplugin/IABPlugin;)V

    return-void
.end method

###### Class jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda4 (jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda4)
.class public final synthetic Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    .line 0
    invoke-static {}, Ljp/co/cygames/iabplugin/IABPlugin;->$r8$lambda$2FjfpBo3BoGLGEWymm1ULnYkiZo()Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

###### Class jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda5 (jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda5)
.class public final synthetic Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/billingclient/api/AcknowledgePurchaseResponseListener;


# instance fields
.field public final synthetic f$0:Ljp/co/cygames/iabplugin/IABPlugin;

.field public final synthetic f$1:Lcom/android/billingclient/api/Purchase;


# direct methods
.method public synthetic constructor <init>(Ljp/co/cygames/iabplugin/IABPlugin;Lcom/android/billingclient/api/Purchase;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda5;->f$0:Ljp/co/cygames/iabplugin/IABPlugin;

    iput-object p2, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda5;->f$1:Lcom/android/billingclient/api/Purchase;

    return-void
.end method


# virtual methods
.method public final onAcknowledgePurchaseResponse(Lcom/android/billingclient/api/BillingResult;)V
    .registers 4

    .line 0
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda5;->f$0:Ljp/co/cygames/iabplugin/IABPlugin;

    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda5;->f$1:Lcom/android/billingclient/api/Purchase;

    invoke-static {v0, v1, p1}, Ljp/co/cygames/iabplugin/IABPlugin;->$r8$lambda$3eU5U1eQcEqToBWC0YYSke8lvnA(Ljp/co/cygames/iabplugin/IABPlugin;Lcom/android/billingclient/api/Purchase;Lcom/android/billingclient/api/BillingResult;)V

    return-void
.end method

###### Class jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda6 (jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda6)
.class public final synthetic Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/billingclient/api/ConsumeResponseListener;


# instance fields
.field public final synthetic f$0:Ljp/co/cygames/iabplugin/IABPlugin;

.field public final synthetic f$1:Lcom/android/billingclient/api/Purchase;


# direct methods
.method public synthetic constructor <init>(Ljp/co/cygames/iabplugin/IABPlugin;Lcom/android/billingclient/api/Purchase;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda6;->f$0:Ljp/co/cygames/iabplugin/IABPlugin;

    iput-object p2, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda6;->f$1:Lcom/android/billingclient/api/Purchase;

    return-void
.end method


# virtual methods
.method public final onConsumeResponse(Lcom/android/billingclient/api/BillingResult;Ljava/lang/String;)V
    .registers 5

    .line 0
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda6;->f$0:Ljp/co/cygames/iabplugin/IABPlugin;

    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda6;->f$1:Lcom/android/billingclient/api/Purchase;

    invoke-static {v0, v1, p1, p2}, Ljp/co/cygames/iabplugin/IABPlugin;->$r8$lambda$wWK5adzYKEEGubHCDyHU3iSNwzI(Ljp/co/cygames/iabplugin/IABPlugin;Lcom/android/billingclient/api/Purchase;Lcom/android/billingclient/api/BillingResult;Ljava/lang/String;)V

    return-void
.end method

###### Class jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda7 (jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda7)
.class public final synthetic Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Ljp/co/cygames/iabplugin/IABPlugin;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda7;->f$0:Ljp/co/cygames/iabplugin/IABPlugin;

    iput-object p2, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda7;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda7;->f$0:Ljp/co/cygames/iabplugin/IABPlugin;

    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin$$ExternalSyntheticLambda7;->f$1:Ljava/util/List;

    check-cast p1, Lcom/android/billingclient/api/BillingResult;

    check-cast p2, Lcom/android/billingclient/api/QueryProductDetailsResult;

    invoke-static {v0, v1, p1, p2}, Ljp/co/cygames/iabplugin/IABPlugin;->$r8$lambda$DD0Ss0hAXQvnhoMMnSYETmJVsEU(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/util/List;Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/QueryProductDetailsResult;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

###### Class jp.co.cygames.iabplugin.IABPlugin$billingClientQueryPurchasesAsync$2$1 (jp.co.cygames.iabplugin.IABPlugin$billingClientQueryPurchasesAsync$2$1)
.class final Ljp/co/cygames/iabplugin/IABPlugin$billingClientQueryPurchasesAsync$2$1;
.super Ljava/lang/Object;
.source "IABPlugin.kt"

# interfaces
.implements Lcom/android/billingclient/api/PurchasesResponseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/co/cygames/iabplugin/IABPlugin;->billingClientQueryPurchasesAsync(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $continuation:Lkotlinx/coroutines/CancellableContinuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/CancellableContinuation<",
            "Ljava/util/List<",
            "+",
            "Lcom/android/billingclient/api/Purchase;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $productType:Ljava/lang/String;

.field final synthetic this$0:Ljp/co/cygames/iabplugin/IABPlugin;


# direct methods
.method constructor <init>(Ljp/co/cygames/iabplugin/IABPlugin;Ljava/lang/String;Lkotlinx/coroutines/CancellableContinuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljp/co/cygames/iabplugin/IABPlugin;",
            "Ljava/lang/String;",
            "Lkotlinx/coroutines/CancellableContinuation<",
            "-",
            "Ljava/util/List<",
            "+",
            "Lcom/android/billingclient/api/Purchase;",
            ">;>;)V"
        }
    .end annotation

    iput-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$billingClientQueryPurchasesAsync$2$1;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    iput-object p2, p0, Ljp/co/cygames/iabplugin/IABPlugin$billingClientQueryPurchasesAsync$2$1;->$productType:Ljava/lang/String;

    iput-object p3, p0, Ljp/co/cygames/iabplugin/IABPlugin$billingClientQueryPurchasesAsync$2$1;->$continuation:Lkotlinx/coroutines/CancellableContinuation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onQueryPurchasesResponse(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/billingclient/api/BillingResult;",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/Purchase;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<unused var>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "purchaseList"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 435
    iget-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$billingClientQueryPurchasesAsync$2$1;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    invoke-static {p1}, Ljp/co/cygames/iabplugin/IABPlugin;->access$getPluginLogger$p(Ljp/co/cygames/iabplugin/IABPlugin;)Ljp/co/cygames/iabplugin/IABPluginLogger;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "queryPurchasesAsync "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin$billingClientQueryPurchasesAsync$2$1;->$productType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " purchaseList.size: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BillingRepositoryForUnity"

    invoke-virtual {p1, v1, v0}, Ljp/co/cygames/iabplugin/IABPluginLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    .line 436
    iget-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$billingClientQueryPurchasesAsync$2$1;->$continuation:Lkotlinx/coroutines/CancellableContinuation;

    new-instance v0, Ljp/co/cygames/iabplugin/IABPlugin$billingClientQueryPurchasesAsync$2$1$1;

    iget-object v1, p0, Ljp/co/cygames/iabplugin/IABPlugin$billingClientQueryPurchasesAsync$2$1;->$continuation:Lkotlinx/coroutines/CancellableContinuation;

    iget-object v2, p0, Ljp/co/cygames/iabplugin/IABPlugin$billingClientQueryPurchasesAsync$2$1;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    invoke-direct {v0, v1, v2}, Ljp/co/cygames/iabplugin/IABPlugin$billingClientQueryPurchasesAsync$2$1$1;-><init>(Lkotlinx/coroutines/CancellableContinuation;Ljp/co/cygames/iabplugin/IABPlugin;)V

    check-cast v0, Lkotlin/jvm/functions/Function1;

    invoke-interface {p1, p2, v0}, Lkotlinx/coroutines/CancellableContinuation;->resume(Ljava/lang/Object;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

###### Class jp.co.cygames.iabplugin.IABPlugin$billingClientQueryPurchasesAsync$2$1.AnonymousClass1 (jp.co.cygames.iabplugin.IABPlugin$billingClientQueryPurchasesAsync$2$1$1)
.class final Ljp/co/cygames/iabplugin/IABPlugin$billingClientQueryPurchasesAsync$2$1$1;
.super Ljava/lang/Object;
.source "IABPlugin.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/co/cygames/iabplugin/IABPlugin$billingClientQueryPurchasesAsync$2$1;->onQueryPurchasesResponse(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Throwable;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $continuation:Lkotlinx/coroutines/CancellableContinuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/CancellableContinuation<",
            "Ljava/util/List<",
            "+",
            "Lcom/android/billingclient/api/Purchase;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic this$0:Ljp/co/cygames/iabplugin/IABPlugin;


# direct methods
.method constructor <init>(Lkotlinx/coroutines/CancellableContinuation;Ljp/co/cygames/iabplugin/IABPlugin;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CancellableContinuation<",
            "-",
            "Ljava/util/List<",
            "+",
            "Lcom/android/billingclient/api/Purchase;",
            ">;>;",
            "Ljp/co/cygames/iabplugin/IABPlugin;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$billingClientQueryPurchasesAsync$2$1$1;->$continuation:Lkotlinx/coroutines/CancellableContinuation;

    iput-object p2, p0, Ljp/co/cygames/iabplugin/IABPlugin$billingClientQueryPurchasesAsync$2$1$1;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 436
    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Ljp/co/cygames/iabplugin/IABPlugin$billingClientQueryPurchasesAsync$2$1$1;->invoke(Ljava/lang/Throwable;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Throwable;)V
    .registers 4

    const-string v0, "throwable"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 437
    iget-object v0, p0, Ljp/co/cygames/iabplugin/IABPlugin$billingClientQueryPurchasesAsync$2$1$1;->$continuation:Lkotlinx/coroutines/CancellableContinuation;

    invoke-interface {v0, p1}, Lkotlinx/coroutines/CancellableContinuation;->cancel(Ljava/lang/Throwable;)Z

    .line 438
    iget-object p1, p0, Ljp/co/cygames/iabplugin/IABPlugin$billingClientQueryPurchasesAsync$2$1$1;->this$0:Ljp/co/cygames/iabplugin/IABPlugin;

    invoke-static {p1}, Ljp/co/cygames/iabplugin/IABPlugin;->access$getPluginLogger$p(Ljp/co/cygames/iabplugin/IABPlugin;)Ljp/co/cygames/iabplugin/IABPluginLogger;

    move-result-object p1

    const-string v0, "BillingRepositoryForUnity"

    const-string v1, "Coroutine was cancelled"

    invoke-virtual {p1, v0, v1}, Ljp/co/cygames/iabplugin/IABPluginLogger;->error(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
