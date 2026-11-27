package jp.co.cygames.iabplugin;

import android.app.Activity;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import com.android.billingclient.api.AccountIdentifiers;
import com.android.billingclient.api.AcknowledgePurchaseParams;
import com.android.billingclient.api.AcknowledgePurchaseResponseListener;
import com.android.billingclient.api.BillingClient;
import com.android.billingclient.api.BillingClientStateListener;
import com.android.billingclient.api.BillingFlowParams;
import com.android.billingclient.api.BillingResult;
import com.android.billingclient.api.ConsumeParams;
import com.android.billingclient.api.ConsumeResponseListener;
import com.android.billingclient.api.PendingPurchasesParams;
import com.android.billingclient.api.ProductDetails;
import com.android.billingclient.api.ProductDetailsResponseListener;
import com.android.billingclient.api.Purchase;
import com.android.billingclient.api.PurchasesResponseListener;
import com.android.billingclient.api.PurchasesUpdatedListener;
import com.android.billingclient.api.QueryProductDetailsParams;
import com.android.billingclient.api.QueryProductDetailsResult;
import com.android.billingclient.api.QueryPurchasesParams;
import com.facebook.gamingservices.cloudgaming.internal.SDKConstants;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.DebugProbesKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CancellableContinuation;
import kotlinx.coroutines.CancellableContinuationImpl;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.JobKt__JobKt;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: IABPlugin.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000ä\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0010\u0011\n\u0002\b\u0005\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\u000f\n\u0002\u0018\u0002\n\u0002\u0010\"\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0012\u0018\u0000 \u009d\u00012\u00020\u00012\u00020\u0002:\u0002\u009d\u0001B\t\b\u0002¢\u0006\u0004\b\u0003\u0010\u0004J\u0006\u0010\u001f\u001a\u00020\u0000J\u001e\u00102\u001a\u0002032\u0006\u00104\u001a\u0002052\u0006\u0010\u0011\u001a\u00020\u00102\u0006\u00106\u001a\u00020\u0018J\b\u00107\u001a\u000203H\u0002J\b\u00108\u001a\u00020\u0010H\u0002J\u0010\u00109\u001a\u0002032\u0006\u0010:\u001a\u00020;H\u0016J\b\u0010<\u001a\u000203H\u0002J\u0010\u0010=\u001a\u0002032\u0006\u0010>\u001a\u000205H\u0002J\u0018\u0010?\u001a\u0002032\u0006\u0010@\u001a\u00020&2\u0006\u0010>\u001a\u000205H\u0002J\u001a\u0010A\u001a\u0002032\u0006\u0010B\u001a\u0002052\b\u0010C\u001a\u0004\u0018\u000105H\u0002J\b\u0010D\u001a\u000203H\u0016J\b\u0010E\u001a\u000203H\u0002J!\u0010F\u001a\u0002032\f\u0010G\u001a\b\u0012\u0004\u0012\u0002050H2\u0006\u00106\u001a\u00020\u001a¢\u0006\u0002\u0010IJ\u0016\u0010J\u001a\u0002032\f\u0010K\u001a\b\u0012\u0004\u0012\u0002050\u0013H\u0002J0\u0010L\u001a\u0002032\f\u0010M\u001a\b\u0012\u0004\u0012\u00020O0N2\u0018\u00106\u001a\u0014\u0012\u0004\u0012\u00020;\u0012\u0004\u0012\u00020Q\u0012\u0004\u0012\u0002030PH\u0002J,\u0010R\u001a\u0002032\u0006\u0010:\u001a\u00020;2\f\u0010S\u001a\b\u0012\u0004\u0012\u00020\u00140\u00132\f\u0010K\u001a\b\u0012\u0004\u0012\u0002050\u0013H\u0002J\u0016\u0010T\u001a\u0002032\f\u0010K\u001a\b\u0012\u0004\u0012\u0002050\u0013H\u0002J\u0010\u0010U\u001a\u0002032\u0006\u0010:\u001a\u00020;H\u0002J$\u0010V\u001a\b\u0012\u0004\u0012\u00020O0N2\f\u0010K\u001a\b\u0012\u0004\u0012\u0002050\u00132\u0006\u0010W\u001a\u000205H\u0002J\u001e\u0010X\u001a\u0002032\u0006\u0010:\u001a\u00020;2\f\u0010Y\u001a\b\u0012\u0004\u0012\u00020\u00140\u0013H\u0002J\u0010\u0010Z\u001a\u0002032\u0006\u0010:\u001a\u00020;H\u0002J\b\u0010[\u001a\u000203H\u0002J*\u0010\\\u001a\u0002032\u0006\u0010]\u001a\u00020\u00102\b\b\u0002\u0010^\u001a\u00020\u00102\u000e\b\u0002\u0010_\u001a\b\u0012\u0004\u0012\u0002030`H\u0002J\u001c\u0010a\u001a\b\u0012\u0004\u0012\u00020\t0\u00132\u0006\u0010W\u001a\u000205H\u0082@¢\u0006\u0002\u0010bJ\u000e\u0010c\u001a\u0002032\u0006\u00106\u001a\u00020\u001cJ\u001e\u0010d\u001a\u0002032\u0006\u0010e\u001a\u0002052\u0006\u0010f\u001a\u0002052\u0006\u00106\u001a\u00020\u001cJ \u0010g\u001a\u0002032\u0006\u0010:\u001a\u00020;2\u000e\u0010h\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010NH\u0016J\u0010\u0010i\u001a\u00020\u00102\u0006\u0010j\u001a\u00020\"H\u0002J\u0018\u0010k\u001a\u0002032\u000e\u0010h\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010NH\u0002J\b\u0010l\u001a\u000203H\u0002J\u0010\u0010m\u001a\u0002032\u0006\u0010>\u001a\u000205H\u0002J\u0010\u0010n\u001a\u0002032\u0006\u0010:\u001a\u00020;H\u0002J.\u0010o\u001a\u00020p2\f\u0010h\u001a\b\u0012\u0004\u0012\u00020\t0q2\u0006\u0010]\u001a\u00020\u00102\u000e\b\u0002\u0010r\u001a\b\u0012\u0004\u0012\u0002050qH\u0002J\u001a\u0010s\u001a\u0002032\u0006\u0010t\u001a\u00020u2\b\u0010v\u001a\u0004\u0018\u00010\tH\u0002J\u0010\u0010w\u001a\u0002032\u0006\u0010t\u001a\u00020uH\u0002J\u0010\u0010x\u001a\u0002032\u0006\u0010v\u001a\u00020\tH\u0002J\b\u0010y\u001a\u000203H\u0002J\u0010\u0010z\u001a\u0002032\u0006\u0010{\u001a\u00020|H\u0002J\u0010\u0010}\u001a\u00020u2\u0006\u0010~\u001a\u00020\u0014H\u0002J\u0010\u0010\u007f\u001a\u00020u2\u0006\u0010~\u001a\u00020\u0014H\u0002J<\u0010\u0080\u0001\u001a\u0011\u0012\u0004\u0012\u00020u\u0012\u0006\u0012\u0004\u0018\u00010\t0\u0081\u00012\f\u0010h\u001a\b\u0012\u0004\u0012\u00020\t0q2\u0006\u0010{\u001a\u00020|2\f\u0010r\u001a\b\u0012\u0004\u0012\u0002050qH\u0002J\u0014\u0010\u0082\u0001\u001a\u0004\u0018\u00010\t2\u0007\u0010\u0083\u0001\u001a\u00020\tH\u0002J\u001a\u0010\u0084\u0001\u001a\u00020u2\u0007\u0010\u0083\u0001\u001a\u00020\t2\u0006\u0010{\u001a\u00020|H\u0002J\u0012\u0010\u0085\u0001\u001a\u00020\u00102\u0007\u0010\u0083\u0001\u001a\u00020\tH\u0002J\t\u0010\u0086\u0001\u001a\u00020\u0010H\u0002J,\u0010\u0087\u0001\u001a\u0002032\u0006\u0010/\u001a\u00020$2\u0006\u0010~\u001a\u00020\u00142\t\u0010\u0088\u0001\u001a\u0004\u0018\u0001052\u0006\u0010f\u001a\u000205H\u0002J\u001e\u0010\u0089\u0001\u001a\u0004\u0018\u0001052\u0006\u0010~\u001a\u00020\u00142\t\u0010\u0088\u0001\u001a\u0004\u0018\u000105H\u0002J\t\u0010\u008a\u0001\u001a\u000203H\u0002J#\u0010\u008b\u0001\u001a\t\u0012\u0005\u0012\u00030\u008c\u00010\u00132\u0006\u0010~\u001a\u00020\u00142\t\u0010\u008d\u0001\u001a\u0004\u0018\u000105H\u0002J\u0013\u0010\u008e\u0001\u001a\u0004\u0018\u00010\t2\u0006\u0010e\u001a\u000205H\u0002J\u0017\u0010\u008f\u0001\u001a\u0002032\u0006\u0010e\u001a\u0002052\u0006\u00106\u001a\u00020\u001eJ\u0012\u0010\u0090\u0001\u001a\u0002032\u0007\u0010\u0091\u0001\u001a\u000205H\u0002J\u0018\u0010\u0092\u0001\u001a\u0002032\r\u0010\u0093\u0001\u001a\b\u0012\u0004\u0012\u00020\t0\u0013H\u0002J\u001a\u0010\u0094\u0001\u001a\u0002032\u0006\u0010:\u001a\u00020;2\u0007\u0010\u0083\u0001\u001a\u00020\tH\u0002J\u0012\u0010\u0095\u0001\u001a\u0002032\u0007\u0010\u0083\u0001\u001a\u00020\tH\u0002J\u0012\u0010\u0096\u0001\u001a\u0002032\u0007\u0010\u0083\u0001\u001a\u00020\tH\u0002J\u001a\u0010\u0097\u0001\u001a\u0002032\u0006\u0010:\u001a\u00020;2\u0007\u0010\u0083\u0001\u001a\u00020\tH\u0002J\u0012\u0010\u0098\u0001\u001a\u0002032\u0007\u0010\u0099\u0001\u001a\u00020\tH\u0002J\u0011\u0010\u009a\u0001\u001a\u0002032\u0006\u0010:\u001a\u00020;H\u0002J\u0010\u0010\u009b\u0001\u001a\u0002032\u0007\u0010\u009c\u0001\u001a\u00020\u0010R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.¢\u0006\u0002\n\u0000R\u001e\u0010\u0007\u001a\u0012\u0012\u0004\u0012\u00020\t0\bj\b\u0012\u0004\u0012\u00020\t`\nX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\b\u0012\u0002\b\u0003\u0018\u00010\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00140\u0013X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0018X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u001cX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u001eX\u0082\u000e¢\u0006\u0002\n\u0000R\u0012\u0010\u001f\u001a\u0004\u0018\u00010\u0000X\u0082\u000e¢\u0006\u0004\n\u0002\b R\u000e\u0010!\u001a\u00020\"X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010#\u001a\u0004\u0018\u00010$X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020&X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010'\u001a\u00020&X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020&X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020&X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020&X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020&X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010,\u001a\u00020-X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\"X\u0082\u000e¢\u0006\u0002\n\u0000R\u0016\u0010/\u001a\u0004\u0018\u00010$8BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b0\u00101¨\u0006\u009e\u0001"}, d2 = {"Ljp/co/cygames/iabplugin/IABPlugin;", "Lcom/android/billingclient/api/PurchasesUpdatedListener;", "Lcom/android/billingclient/api/BillingClientStateListener;", "<init>", "()V", "playStoreBillingClient", "Lcom/android/billingclient/api/BillingClient;", "purchasesResult", "Ljava/util/LinkedHashSet;", "Lcom/android/billingclient/api/Purchase;", "Lkotlin/collections/LinkedHashSet;", "unityPlayerClass", "Ljava/lang/Class;", "unityPlayerActivityField", "Ljava/lang/reflect/Field;", "hasQueriedInventory", "", "useSendMessage", "products", "", "Lcom/android/billingclient/api/ProductDetails;", "pluginLogger", "Ljp/co/cygames/iabplugin/IABPluginLogger;", "initializeCallback", "Ljp/co/cygames/iabplugin/InitializeCallback;", "queryInventoryCallback", "Ljp/co/cygames/iabplugin/QueryInventoryCallback;", "purchaseCallback", "Ljp/co/cygames/iabplugin/PurchaseCallback;", "consumeCallback", "Ljp/co/cygames/iabplugin/ConsumeCallback;", "instance", "instance$1", "beginTime", "", "appActivity", "Landroid/app/Activity;", "CAN_NOT_CONSUME_WITHOUT_PURCHASED", "", "PENDING_PURCHASE_RECEIVED", "NO_OFFER_TOKEN", "SIGNATURE_IS_NOT_VALID", "PRODUCT_LIST_EMPTY", "NO_PURCHASED_ITEM", "handler", "Landroid/os/Handler;", "reconnectMilliseconds", "activity", "getActivity", "()Landroid/app/Activity;", "init", "", "publicKey", "", "callback", "instantiateAndConnectToPlayBillingService", "connectToPlayBillingService", "onBillingSetupFinished", "billingResult", "Lcom/android/billingclient/api/BillingResult;", "handleBillingSetupSuccess", "handleBillingUnavailable", "debugMessage", "handleBillingError", "responseCode", "UnitySendMessage", FirebaseAnalytics.Param.METHOD, "parameter", "onBillingServiceDisconnected", "retryBillingServiceConnectionWithExponentialBackoff", "queryInventory", "skus", "", "([Ljava/lang/String;Ljp/co/cygames/iabplugin/QueryInventoryCallback;)V", "querySkuDetailsAsync", "skuList", "queryProductDetailsAsync", "productList", "", "Lcom/android/billingclient/api/QueryProductDetailsParams$Product;", "Lkotlin/Function2;", "Lcom/android/billingclient/api/QueryProductDetailsResult;", "handleSkuDetailsResponse", "skuDetailsList", "querySubscriptionDetailsIfSupported", "handleQuerySkuDetailsError", "buildProductList", "productType", "handleSubscriptionDetailsResponse", "productDetailsList", "handleSkuDetailError", "handleProductListEmptyError", "queryPurchasesAsync", "fromQuerySkuDetail", "processPurchase", "consumePurchase", "Lkotlin/Function0;", "billingClientQueryPurchasesAsync", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "queryPurchases", "purchaseProduct", "sku", SDKConstants.PARAM_DEVELOPER_PAYLOAD, "onPurchasesUpdated", "purchases", "isTimeElapsed", SDKConstants.PARAM_END_TIME, "handlePurchaseSuccess", "handleUserCanceled", "handleItemAlreadyOwned", "handlePurchaseFailed", "processPurchases", "Lkotlinx/coroutines/Job;", "", "inappPurchaseSkus", "handlePurchasesCallback", "lastPurchasedJsonObject", "Lorg/json/JSONObject;", "lastPendingPurchase", "handlePurchaseSucceeded", "handlePendingPurchase", "handleNoPurchasedItem", "handleSkuDetails", "skuDetailPurchasedJsonArray", "Lorg/json/JSONArray;", "createSubscriptionOfferDetails", "productDetails", "createOneTimePurchaseOfferDetails", "handlePurchases", "Lkotlin/Pair;", "handlePendingState", FirebaseAnalytics.Event.PURCHASE, "handlePurchasedState", "isSignatureValid", "isSubscriptionSupported", "launchBillingFlow", "offerId", "getOfferToken", "handleNoOfferToken", "buildProductDetailsParamsList", "Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams;", "offerToken", "getPurchasedProductForSku", "consumeProduct", "notifyErrorMessage", "errorMessage", "handleConsumablePurchasesAsync", "consumables", "handleConsumeAsyncResult", "processSuccessfulConsumption", "acknowledgeNonConsumablePurchasesAsync", "handleAcknowledgeAsyncResult", "processSuccessfulAcknowledgement", "it", "processFailedAcknowledgement", "useDebugLog", "isUseDebugLog", "Companion", "iabplugin_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class IABPlugin implements PurchasesUpdatedListener, BillingClientStateListener {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final String LOG_TAG = "BillingRepositoryForUnity";
    private static IABPlugin instance;
    private final int CAN_NOT_CONSUME_WITHOUT_PURCHASED;
    private final int NO_OFFER_TOKEN;
    private final int NO_PURCHASED_ITEM;
    private final int PENDING_PURCHASE_RECEIVED;
    private final int PRODUCT_LIST_EMPTY;
    private final int SIGNATURE_IS_NOT_VALID;
    private Activity appActivity;
    private long beginTime;
    private ConsumeCallback consumeCallback;
    private final Handler handler;
    private boolean hasQueriedInventory;
    private InitializeCallback initializeCallback;

    /* JADX INFO: renamed from: instance$1, reason: from kotlin metadata */
    private IABPlugin instance;
    private BillingClient playStoreBillingClient;
    private IABPluginLogger pluginLogger;
    private List<ProductDetails> products;
    private PurchaseCallback purchaseCallback;
    private final LinkedHashSet<Purchase> purchasesResult;
    private QueryInventoryCallback queryInventoryCallback;
    private long reconnectMilliseconds;
    private Field unityPlayerActivityField;
    private Class<?> unityPlayerClass;
    private boolean useSendMessage;

    public /* synthetic */ IABPlugin(DefaultConstructorMarker defaultConstructorMarker) {
        this();
    }

    private IABPlugin() {
        this.purchasesResult = new LinkedHashSet<>();
        this.products = CollectionsKt.emptyList();
        this.pluginLogger = new IABPluginLogger();
        this.CAN_NOT_CONSUME_WITHOUT_PURCHASED = 11030001;
        this.PENDING_PURCHASE_RECEIVED = 11030002;
        this.NO_OFFER_TOKEN = 11020003;
        this.SIGNATURE_IS_NOT_VALID = 11040004;
        this.PRODUCT_LIST_EMPTY = 11020005;
        this.NO_PURCHASED_ITEM = 11030006;
        this.handler = new Handler(Looper.getMainLooper());
        this.reconnectMilliseconds = 1000L;
        try {
            Class<?> cls = Class.forName("com.unity3d.player.UnityPlayer");
            this.unityPlayerClass = cls;
            this.unityPlayerActivityField = cls != null ? cls.getField("currentActivity") : null;
        } catch (ClassNotFoundException e) {
            this.pluginLogger.infomation(LOG_TAG, "could not find UnityPlayer class: " + e.getMessage());
        } catch (NoSuchFieldException e2) {
            this.pluginLogger.infomation(LOG_TAG, "No such field : " + e2.getMessage());
        }
    }

    public final IABPlugin instance() {
        if (this.instance == null) {
            this.instance = new IABPlugin();
            Log.i("ContentValues", "instance created");
        }
        IABPlugin iABPlugin = this.instance;
        Intrinsics.checkNotNull(iABPlugin, "null cannot be cast to non-null type jp.co.cygames.iabplugin.IABPlugin");
        return iABPlugin;
    }

    private final Activity getActivity() {
        try {
            Activity activity = this.appActivity;
            if (activity != null) {
                return activity;
            }
            Field field = this.unityPlayerActivityField;
            Object obj = field != null ? field.get(null) : null;
            Activity activity2 = obj instanceof Activity ? (Activity) obj : null;
            if (activity2 == null) {
                this.pluginLogger.error(LOG_TAG, "Something has gone terribly wrong. The Unity Activity does not exist. This could be due to onSuccess low memory situation");
            }
            return activity2;
        } catch (Exception e) {
            this.pluginLogger.error(LOG_TAG, "error getting currentActivity: " + e.getMessage());
            return null;
        }
    }

    public final void init(String publicKey, boolean useSendMessage, InitializeCallback callback) {
        Intrinsics.checkNotNullParameter(publicKey, "publicKey");
        Intrinsics.checkNotNullParameter(callback, "callback");
        this.useSendMessage = useSendMessage;
        this.initializeCallback = callback;
        Security.INSTANCE.setBASE_64_ENCODED_PUBLIC_KEY(publicKey);
        this.pluginLogger.debug(LOG_TAG, "start instantiateAndConnectToPlayBillingService");
        instantiateAndConnectToPlayBillingService();
    }

    private final void instantiateAndConnectToPlayBillingService() {
        Activity activity = getActivity();
        Intrinsics.checkNotNull(activity);
        BillingClient billingClientBuild = BillingClient.newBuilder(activity.getApplicationContext()).enablePendingPurchases(PendingPurchasesParams.newBuilder().enableOneTimeProducts().enablePrepaidPlans().build()).enableAutoServiceReconnection().setListener(this).build();
        this.playStoreBillingClient = billingClientBuild;
        if (billingClientBuild == null) {
            Intrinsics.throwUninitializedPropertyAccessException("playStoreBillingClient");
            billingClientBuild = null;
        }
        billingClientBuild.startConnection(this);
    }

    private final boolean connectToPlayBillingService() {
        this.pluginLogger.debug(LOG_TAG, "connectToPlayBillingService");
        BillingClient billingClient = this.playStoreBillingClient;
        BillingClient billingClient2 = null;
        if (billingClient == null) {
            Intrinsics.throwUninitializedPropertyAccessException("playStoreBillingClient");
            billingClient = null;
        }
        if (billingClient.isReady()) {
            return false;
        }
        BillingClient billingClient3 = this.playStoreBillingClient;
        if (billingClient3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("playStoreBillingClient");
        } else {
            billingClient2 = billingClient3;
        }
        billingClient2.startConnection(this);
        return true;
    }

    @Override // com.android.billingclient.api.BillingClientStateListener
    public void onBillingSetupFinished(BillingResult billingResult) {
        Intrinsics.checkNotNullParameter(billingResult, "billingResult");
        int responseCode = billingResult.getResponseCode();
        String debugMessage = billingResult.getDebugMessage();
        Intrinsics.checkNotNullExpressionValue(debugMessage, "getDebugMessage(...)");
        this.pluginLogger.debug(LOG_TAG, "onBillingSetupFinished: " + debugMessage);
        if (responseCode == 0) {
            handleBillingSetupSuccess();
        } else if (responseCode == 3) {
            handleBillingUnavailable(debugMessage);
        } else {
            handleBillingError(responseCode, debugMessage);
        }
    }

    private final void handleBillingSetupSuccess() {
        this.pluginLogger.debug(LOG_TAG, "onBillingSetupFinished successfully");
        if (this.useSendMessage) {
            UnitySendMessage("BillingSupported", "");
            return;
        }
        InitializeCallback initializeCallback = this.initializeCallback;
        if (initializeCallback != null) {
            initializeCallback.onSuccess();
        }
    }

    private final void handleBillingUnavailable(String debugMessage) {
        this.pluginLogger.debug(LOG_TAG, debugMessage);
        if (this.useSendMessage) {
            UnitySendMessage("BillingNotSupported", "[3]" + debugMessage);
            return;
        }
        InitializeCallback initializeCallback = this.initializeCallback;
        if (initializeCallback != null) {
            initializeCallback.onError(3, debugMessage);
        }
    }

    private final void handleBillingError(int responseCode, String debugMessage) {
        this.pluginLogger.debug(LOG_TAG, debugMessage);
        if (this.useSendMessage) {
            UnitySendMessage("BillingNotSupported", "[" + responseCode + ']' + debugMessage);
            return;
        }
        InitializeCallback initializeCallback = this.initializeCallback;
        if (initializeCallback != null) {
            initializeCallback.onError(responseCode, debugMessage);
        }
    }

    private final void UnitySendMessage(String method, String parameter) {
        if (parameter == null) {
            parameter = "";
        }
        try {
            Class.forName("com.unity3d.player.UnityPlayer").getMethod("UnitySendMessage", String.class, String.class, String.class).invoke(this.unityPlayerClass, "IABManager", method, parameter);
        } catch (Exception e) {
            this.pluginLogger.infomation(LOG_TAG, "Could not find UnitySendMessage method. " + e.getMessage());
        }
    }

    @Override // com.android.billingclient.api.BillingClientStateListener
    public void onBillingServiceDisconnected() {
        this.pluginLogger.debug(LOG_TAG, "onBillingServiceDisconnected");
        retryBillingServiceConnectionWithExponentialBackoff();
    }

    private final void retryBillingServiceConnectionWithExponentialBackoff() {
        this.pluginLogger.debug(LOG_TAG, "retryBillingServiceConnectionWithExponentialBackoff, reconnectTime:" + this.reconnectMilliseconds);
        this.handler.postDelayed(new Runnable() { // from class: jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                IABPlugin.retryBillingServiceConnectionWithExponentialBackoff$lambda$0(this.f$0);
            }
        }, this.reconnectMilliseconds);
        this.reconnectMilliseconds = Math.min(this.reconnectMilliseconds * ((long) 2), 900000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void retryBillingServiceConnectionWithExponentialBackoff$lambda$0(IABPlugin iABPlugin) {
        BillingClient billingClient = iABPlugin.playStoreBillingClient;
        if (billingClient == null) {
            Intrinsics.throwUninitializedPropertyAccessException("playStoreBillingClient");
            billingClient = null;
        }
        billingClient.startConnection(iABPlugin);
    }

    public final void queryInventory(String[] skus, QueryInventoryCallback callback) {
        Intrinsics.checkNotNullParameter(skus, "skus");
        Intrinsics.checkNotNullParameter(callback, "callback");
        this.queryInventoryCallback = callback;
        this.pluginLogger.infomation(LOG_TAG, "queryInventory:" + ArraysKt.joinToString$default(skus, (CharSequence) null, (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, (Function1) null, 63, (Object) null));
        querySkuDetailsAsync(ArraysKt.toList(skus));
    }

    private final void querySkuDetailsAsync(final List<String> skuList) {
        if (this.playStoreBillingClient == null) {
            this.pluginLogger.warn(LOG_TAG, "PlayStoreBillingClient Is Not Initialized.");
            return;
        }
        this.pluginLogger.debug(LOG_TAG, "querySkuDetailsAsync skuList[" + CollectionsKt.joinToString$default(skuList, null, null, null, 0, null, null, 63, null) + ']');
        List<QueryProductDetailsParams.Product> listBuildProductList = buildProductList(skuList, "inapp");
        if (listBuildProductList.isEmpty()) {
            handleProductListEmptyError();
        } else {
            queryProductDetailsAsync(listBuildProductList, new Function2() { // from class: jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda7
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return IABPlugin.querySkuDetailsAsync$lambda$1(this.f$0, skuList, (BillingResult) obj, (QueryProductDetailsResult) obj2);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit querySkuDetailsAsync$lambda$1(IABPlugin iABPlugin, List list, BillingResult billingResult, QueryProductDetailsResult skuDetailsResult) {
        Intrinsics.checkNotNullParameter(billingResult, "billingResult");
        Intrinsics.checkNotNullParameter(skuDetailsResult, "skuDetailsResult");
        iABPlugin.pluginLogger.debug(LOG_TAG, "queryProductDetailsAsync details size:" + skuDetailsResult.getProductDetailsList().size() + " unfetched size:" + skuDetailsResult.getUnfetchedProductList().size());
        List<ProductDetails> productDetailsList = skuDetailsResult.getProductDetailsList();
        Intrinsics.checkNotNullExpressionValue(productDetailsList, "getProductDetailsList(...)");
        iABPlugin.handleSkuDetailsResponse(billingResult, productDetailsList, list);
        return Unit.INSTANCE;
    }

    private final void queryProductDetailsAsync(List<QueryProductDetailsParams.Product> productList, final Function2<? super BillingResult, ? super QueryProductDetailsResult, Unit> callback) {
        QueryProductDetailsParams.Builder productList2 = QueryProductDetailsParams.newBuilder().setProductList(productList);
        Intrinsics.checkNotNullExpressionValue(productList2, "setProductList(...)");
        BillingClient billingClient = this.playStoreBillingClient;
        if (billingClient == null) {
            Intrinsics.throwUninitializedPropertyAccessException("playStoreBillingClient");
            billingClient = null;
        }
        billingClient.queryProductDetailsAsync(productList2.build(), new ProductDetailsResponseListener() { // from class: jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda1
            @Override // com.android.billingclient.api.ProductDetailsResponseListener
            public final void onProductDetailsResponse(BillingResult billingResult, QueryProductDetailsResult queryProductDetailsResult) {
                IABPlugin.queryProductDetailsAsync$lambda$2(callback, billingResult, queryProductDetailsResult);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void queryProductDetailsAsync$lambda$2(Function2 function2, BillingResult p0, QueryProductDetailsResult p1) {
        Intrinsics.checkNotNullParameter(p0, "p0");
        Intrinsics.checkNotNullParameter(p1, "p1");
        function2.invoke(p0, p1);
    }

    private final void handleSkuDetailsResponse(BillingResult billingResult, List<ProductDetails> skuDetailsList, List<String> skuList) {
        this.pluginLogger.debug(LOG_TAG, "querySkuDetailsAsync SkuType.INAPP billingResult:" + billingResult.getResponseCode() + ". skuDetailsList:" + skuDetailsList);
        this.hasQueriedInventory = true;
        this.products = skuDetailsList;
        if (billingResult.getResponseCode() == 0) {
            querySubscriptionDetailsIfSupported(skuList);
        } else {
            handleQuerySkuDetailsError(billingResult);
        }
    }

    private final void querySubscriptionDetailsIfSupported(List<String> skuList) {
        if (isSubscriptionSupported()) {
            queryProductDetailsAsync(buildProductList(skuList, "subs"), new Function2() { // from class: jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda2
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return IABPlugin.querySubscriptionDetailsIfSupported$lambda$3(this.f$0, (BillingResult) obj, (QueryProductDetailsResult) obj2);
                }
            });
        } else {
            queryPurchasesAsync$default(this, true, false, null, 6, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit querySubscriptionDetailsIfSupported$lambda$3(IABPlugin iABPlugin, BillingResult billingResult, QueryProductDetailsResult skuDetailsResult) {
        Intrinsics.checkNotNullParameter(billingResult, "billingResult");
        Intrinsics.checkNotNullParameter(skuDetailsResult, "skuDetailsResult");
        iABPlugin.pluginLogger.debug(LOG_TAG, "queryProductDetailsAsync details size:" + skuDetailsResult.getProductDetailsList().size() + " unfetched size:" + skuDetailsResult.getUnfetchedProductList().size());
        List<ProductDetails> productDetailsList = skuDetailsResult.getProductDetailsList();
        Intrinsics.checkNotNullExpressionValue(productDetailsList, "getProductDetailsList(...)");
        iABPlugin.handleSubscriptionDetailsResponse(billingResult, productDetailsList);
        return Unit.INSTANCE;
    }

    private final void handleQuerySkuDetailsError(BillingResult billingResult) {
        this.pluginLogger.debug(LOG_TAG, "querySkuDetailsAsync for BillingClient.失敗");
        handleSkuDetailError(billingResult);
    }

    private final List<QueryProductDetailsParams.Product> buildProductList(List<String> skuList, String productType) {
        ArrayList arrayList = new ArrayList();
        Iterator<String> it = skuList.iterator();
        while (it.hasNext()) {
            QueryProductDetailsParams.Product productBuild = QueryProductDetailsParams.Product.newBuilder().setProductId(it.next()).setProductType(productType).build();
            Intrinsics.checkNotNullExpressionValue(productBuild, "build(...)");
            arrayList.add(productBuild);
        }
        return arrayList;
    }

    private final void handleSubscriptionDetailsResponse(BillingResult billingResult, List<ProductDetails> productDetailsList) {
        this.pluginLogger.debug(LOG_TAG, "querySkuDetailsAsync SkuType.SUBS billingResult:" + billingResult.getResponseCode() + ", productDetailsList:" + productDetailsList);
        this.hasQueriedInventory = true;
        this.products = CollectionsKt.plus((Collection) this.products, (Iterable) productDetailsList);
        if (billingResult.getResponseCode() == 0) {
            queryPurchasesAsync$default(this, true, false, null, 6, null);
        } else {
            handleSkuDetailError(billingResult);
        }
    }

    private final void handleSkuDetailError(BillingResult billingResult) {
        if (this.useSendMessage) {
            UnitySendMessage("QueryInventoryFailed", "[" + billingResult.getResponseCode() + ']' + billingResult.getDebugMessage());
        } else {
            QueryInventoryCallback queryInventoryCallback = this.queryInventoryCallback;
            if (queryInventoryCallback != null) {
                int responseCode = billingResult.getResponseCode();
                String debugMessage = billingResult.getDebugMessage();
                Intrinsics.checkNotNullExpressionValue(debugMessage, "getDebugMessage(...)");
                queryInventoryCallback.onError(responseCode, debugMessage);
            }
        }
        IABPluginLogger iABPluginLogger = this.pluginLogger;
        String debugMessage2 = billingResult.getDebugMessage();
        Intrinsics.checkNotNullExpressionValue(debugMessage2, "getDebugMessage(...)");
        iABPluginLogger.error(LOG_TAG, debugMessage2);
    }

    private final void handleProductListEmptyError() {
        if (this.useSendMessage) {
            UnitySendMessage("QueryInventoryFailed", "product list is empty.");
            return;
        }
        QueryInventoryCallback queryInventoryCallback = this.queryInventoryCallback;
        if (queryInventoryCallback != null) {
            queryInventoryCallback.onError(this.PRODUCT_LIST_EMPTY, "product list is empty.");
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    static /* synthetic */ void queryPurchasesAsync$default(IABPlugin iABPlugin, boolean z, boolean z2, Function0 function0, int i, Object obj) {
        if ((i & 2) != 0) {
            z2 = true;
        }
        if ((i & 4) != 0) {
            function0 = new Function0() { // from class: jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda4
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return Unit.INSTANCE;
                }
            };
        }
        iABPlugin.queryPurchasesAsync(z, z2, function0);
    }

    private final void queryPurchasesAsync(boolean fromQuerySkuDetail, boolean processPurchase, Function0<Unit> consumePurchase) {
        this.pluginLogger.debug(LOG_TAG, "queryPurchasesAsync called");
        if (this.playStoreBillingClient == null) {
            this.pluginLogger.warn(LOG_TAG, "PlayStoreBillingClient Is Not Initialized.");
        } else {
            this.purchasesResult.clear();
            BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(JobKt__JobKt.Job$default((Job) null, 1, (Object) null).plus(Dispatchers.getIO())), null, null, new AnonymousClass2(processPurchase, fromQuerySkuDetail, consumePurchase, null), 3, null);
        }
    }

    /* JADX INFO: renamed from: jp.co.cygames.iabplugin.IABPlugin$queryPurchasesAsync$2, reason: invalid class name */
    /* JADX INFO: compiled from: IABPlugin.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "jp.co.cygames.iabplugin.IABPlugin$queryPurchasesAsync$2", f = "IABPlugin.kt", i = {1}, l = {409, 415}, m = "invokeSuspend", n = {"inappPurchaseSkus"}, s = {"L$0"})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Function0<Unit> $consumePurchase;
        final /* synthetic */ boolean $fromQuerySkuDetail;
        final /* synthetic */ boolean $processPurchase;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(boolean z, boolean z2, Function0<Unit> function0, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$processPurchase = z;
            this.$fromQuerySkuDetail = z2;
            this.$consumePurchase = function0;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return IABPlugin.this.new AnonymousClass2(this.$processPurchase, this.$fromQuerySkuDetail, this.$consumePurchase, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:26:0x00b9  */
        /* JADX WARN: Code duplicated, block: B:27:0x00c7  */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            Set set;
            Set set2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = IABPlugin.this.billingClientQueryPurchasesAsync("inapp", this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i == 1) {
                    ResultKt.throwOnFailure(obj);
                } else {
                    if (i != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    set2 = (Set) this.L$0;
                    ResultKt.throwOnFailure(obj);
                }
                IABPlugin.this.purchasesResult.addAll((List) obj);
                set = set2;
                if (this.$processPurchase) {
                    IABPlugin.this.pluginLogger.debug(IABPlugin.LOG_TAG, "withConsume() called");
                    this.$consumePurchase.invoke();
                } else {
                    IABPlugin iABPlugin = IABPlugin.this;
                    iABPlugin.processPurchases(iABPlugin.purchasesResult, this.$fromQuerySkuDetail, set);
                }
                return Unit.INSTANCE;
            }
            List list = (List) obj;
            IABPlugin.this.purchasesResult.addAll(list);
            List list2 = list;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
            Iterator it = list2.iterator();
            while (it.hasNext()) {
                List<String> products = ((Purchase) it.next()).getProducts();
                Intrinsics.checkNotNullExpressionValue(products, "getProducts(...)");
                arrayList.add((String) CollectionsKt.first((List) products));
            }
            set = CollectionsKt.toSet(arrayList);
            if (IABPlugin.this.isSubscriptionSupported()) {
                IABPlugin.this.pluginLogger.debug(IABPlugin.LOG_TAG, "isSubscriptionSupported true");
                this.L$0 = set;
                this.label = 2;
                Object objBillingClientQueryPurchasesAsync = IABPlugin.this.billingClientQueryPurchasesAsync("subs", this);
                if (objBillingClientQueryPurchasesAsync == coroutine_suspended) {
                    return coroutine_suspended;
                }
                set2 = set;
                obj = objBillingClientQueryPurchasesAsync;
                IABPlugin.this.purchasesResult.addAll((List) obj);
                set = set2;
            }
            if (this.$processPurchase) {
                IABPlugin.this.pluginLogger.debug(IABPlugin.LOG_TAG, "withConsume() called");
                this.$consumePurchase.invoke();
            } else {
                IABPlugin iABPlugin2 = IABPlugin.this;
                iABPlugin2.processPurchases(iABPlugin2.purchasesResult, this.$fromQuerySkuDetail, set);
            }
            return Unit.INSTANCE;
        }
    }

    public final void queryPurchases(PurchaseCallback callback) {
        Intrinsics.checkNotNullParameter(callback, "callback");
        this.purchaseCallback = callback;
        queryPurchasesAsync$default(this, false, false, null, 6, null);
    }

    public final void purchaseProduct(String sku, String developerPayload, PurchaseCallback callback) {
        String purchaseOptionId;
        Object next;
        List<ProductDetails.OneTimePurchaseOfferDetails> oneTimePurchaseOfferDetailsList;
        Object next2;
        Intrinsics.checkNotNullParameter(sku, "sku");
        Intrinsics.checkNotNullParameter(developerPayload, "developerPayload");
        Intrinsics.checkNotNullParameter(callback, "callback");
        this.purchaseCallback = callback;
        if (!this.hasQueriedInventory) {
            this.pluginLogger.warn(LOG_TAG, IABConstants.INSTANCE.getNOT_QUERY_INVENTORY_ERROR());
            this.pluginLogger.warn(LOG_TAG, "CANNOT fetch sku type due to inventory not being queried.");
            return;
        }
        if (getPurchasedProductForSku(sku) != null) {
            this.pluginLogger.infomation(LOG_TAG, "Attempting to purchase an item that has already been purchased. That is probably not a good idea: " + sku);
        }
        Iterator<T> it = this.products.iterator();
        do {
            purchaseOptionId = null;
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!StringsKt.equals(((ProductDetails) next).getProductId(), sku, true));
        ProductDetails productDetails = (ProductDetails) next;
        if (productDetails != null) {
            if (Intrinsics.areEqual(productDetails.getProductType(), "inapp") && (oneTimePurchaseOfferDetailsList = productDetails.getOneTimePurchaseOfferDetailsList()) != null) {
                Iterator<T> it2 = oneTimePurchaseOfferDetailsList.iterator();
                do {
                    if (!it2.hasNext()) {
                        next2 = null;
                        break;
                    }
                    next2 = it2.next();
                } while (((ProductDetails.OneTimePurchaseOfferDetails) next2).getOfferId() != null);
                ProductDetails.OneTimePurchaseOfferDetails oneTimePurchaseOfferDetails = (ProductDetails.OneTimePurchaseOfferDetails) next2;
                if (oneTimePurchaseOfferDetails != null) {
                    purchaseOptionId = oneTimePurchaseOfferDetails.getPurchaseOptionId();
                }
            }
            Activity activity = getActivity();
            Intrinsics.checkNotNull(activity);
            launchBillingFlow(activity, productDetails, purchaseOptionId, developerPayload);
            return;
        }
        this.pluginLogger.warn(LOG_TAG, "CANNOT fetch sku type due to inventory returned no valid skus.");
    }

    @Override // com.android.billingclient.api.PurchasesUpdatedListener
    public void onPurchasesUpdated(BillingResult billingResult, List<Purchase> purchases) {
        Intrinsics.checkNotNullParameter(billingResult, "billingResult");
        this.pluginLogger.debug(LOG_TAG, "onPurchasesUpdated called:responseCode:" + billingResult.getResponseCode());
        long jCurrentTimeMillis = System.currentTimeMillis();
        this.pluginLogger.debug(LOG_TAG, "onPurchasesUpdated endTime - beginTime:" + (jCurrentTimeMillis - this.beginTime));
        if (isTimeElapsed(jCurrentTimeMillis)) {
            int responseCode = billingResult.getResponseCode();
            if (responseCode == -1) {
                connectToPlayBillingService();
                return;
            }
            if (responseCode == 0) {
                handlePurchaseSuccess(purchases);
                return;
            }
            if (responseCode == 1) {
                handleUserCanceled();
            } else {
                if (responseCode == 7) {
                    String debugMessage = billingResult.getDebugMessage();
                    Intrinsics.checkNotNullExpressionValue(debugMessage, "getDebugMessage(...)");
                    handleItemAlreadyOwned(debugMessage);
                    return;
                }
                handlePurchaseFailed(billingResult);
            }
        }
    }

    private final boolean isTimeElapsed(long endTime) {
        if (endTime - this.beginTime <= 100) {
            return false;
        }
        this.beginTime = endTime;
        return true;
    }

    private final void handlePurchaseSuccess(List<Purchase> purchases) {
        if (purchases != null) {
            processPurchases$default(this, CollectionsKt.toSet(purchases), false, null, 4, null);
        }
    }

    private final void handleUserCanceled() {
        if (this.useSendMessage) {
            UnitySendMessage("PurchaseCancelled", null);
            return;
        }
        PurchaseCallback purchaseCallback = this.purchaseCallback;
        if (purchaseCallback != null) {
            purchaseCallback.onCancel();
        }
    }

    private final void handleItemAlreadyOwned(String debugMessage) {
        this.pluginLogger.debug(LOG_TAG, debugMessage);
        queryPurchasesAsync$default(this, false, false, null, 6, null);
    }

    private final void handlePurchaseFailed(BillingResult billingResult) {
        this.pluginLogger.infomation(LOG_TAG, "handlePurchaseFailed:" + billingResult.getDebugMessage());
        if (this.useSendMessage) {
            UnitySendMessage("PurchaseFailed", "[" + billingResult.getResponseCode() + ']' + billingResult.getDebugMessage());
            return;
        }
        PurchaseCallback purchaseCallback = this.purchaseCallback;
        if (purchaseCallback != null) {
            int responseCode = billingResult.getResponseCode();
            String debugMessage = billingResult.getDebugMessage();
            Intrinsics.checkNotNullExpressionValue(debugMessage, "getDebugMessage(...)");
            purchaseCallback.onError(responseCode, debugMessage);
        }
    }

    /* JADX INFO: renamed from: jp.co.cygames.iabplugin.IABPlugin$processPurchases$1, reason: invalid class name */
    /* JADX INFO: compiled from: IABPlugin.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "jp.co.cygames.iabplugin.IABPlugin$processPurchases$1", f = "IABPlugin.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ boolean $fromQuerySkuDetail;
        final /* synthetic */ Set<String> $inappPurchaseSkus;
        final /* synthetic */ Set<Purchase> $purchases;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        AnonymousClass1(Set<? extends Purchase> set, Set<String> set2, boolean z, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$purchases = set;
            this.$inappPurchaseSkus = set2;
            this.$fromQuerySkuDetail = z;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return IABPlugin.this.new AnonymousClass1(this.$purchases, this.$inappPurchaseSkus, this.$fromQuerySkuDetail, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            Purchase purchase;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label == 0) {
                ResultKt.throwOnFailure(obj);
                IABPlugin.this.pluginLogger.debug(IABPlugin.LOG_TAG, "processPurchases called");
                IABPlugin.this.pluginLogger.debug(IABPlugin.LOG_TAG, "processPurchases purchasesResult " + this.$purchases);
                JSONArray jSONArray = new JSONArray();
                JSONObject jSONObject = new JSONObject();
                if (this.$purchases.isEmpty()) {
                    purchase = null;
                } else {
                    Pair pairHandlePurchases = IABPlugin.this.handlePurchases(this.$purchases, jSONArray, this.$inappPurchaseSkus);
                    JSONObject jSONObject2 = (JSONObject) pairHandlePurchases.getFirst();
                    purchase = (Purchase) pairHandlePurchases.getSecond();
                    jSONObject = jSONObject2;
                }
                if (this.$fromQuerySkuDetail) {
                    IABPlugin.this.handleSkuDetails(jSONArray);
                } else {
                    IABPlugin.this.handlePurchasesCallback(jSONObject, purchase);
                }
                return Unit.INSTANCE;
            }
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    static /* synthetic */ Job processPurchases$default(IABPlugin iABPlugin, Set set, boolean z, Set set2, int i, Object obj) {
        if ((i & 4) != 0) {
            set2 = SetsKt.emptySet();
        }
        return iABPlugin.processPurchases(set, z, set2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Job processPurchases(Set<? extends Purchase> purchases, boolean fromQuerySkuDetail, Set<String> inappPurchaseSkus) {
        return BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(JobKt__JobKt.Job$default((Job) null, 1, (Object) null).plus(Dispatchers.getIO())), null, null, new AnonymousClass1(purchases, inappPurchaseSkus, fromQuerySkuDetail, null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void handlePurchasesCallback(JSONObject lastPurchasedJsonObject, Purchase lastPendingPurchase) {
        this.pluginLogger.debug(LOG_TAG, "purchaseCallback: " + this.purchaseCallback);
        if (lastPurchasedJsonObject.length() > 0) {
            handlePurchaseSucceeded(lastPurchasedJsonObject);
        } else if (lastPendingPurchase != null) {
            handlePendingPurchase(lastPendingPurchase);
        } else {
            handleNoPurchasedItem();
        }
    }

    private final void handlePurchaseSucceeded(JSONObject lastPurchasedJsonObject) {
        if (this.useSendMessage) {
            UnitySendMessage("PurchaseSucceeded", lastPurchasedJsonObject.toString());
            return;
        }
        PurchaseCallback purchaseCallback = this.purchaseCallback;
        if (purchaseCallback != null) {
            String string = lastPurchasedJsonObject.toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            purchaseCallback.onSuccess(string);
        }
    }

    private final void handlePendingPurchase(Purchase lastPendingPurchase) {
        StringBuilder sb = new StringBuilder("Received a pending purchase of SKU:");
        List<String> products = lastPendingPurchase.getProducts();
        Intrinsics.checkNotNullExpressionValue(products, "getProducts(...)");
        String string = sb.append((String) CollectionsKt.first((List) products)).toString();
        if (this.useSendMessage) {
            UnitySendMessage("PurchaseFailed", string);
            return;
        }
        PurchaseCallback purchaseCallback = this.purchaseCallback;
        if (purchaseCallback != null) {
            purchaseCallback.onError(this.PENDING_PURCHASE_RECEIVED, string);
        }
    }

    private final void handleNoPurchasedItem() {
        if (this.useSendMessage) {
            UnitySendMessage("PurchaseFailed", "There is no purchased item");
            return;
        }
        PurchaseCallback purchaseCallback = this.purchaseCallback;
        if (purchaseCallback != null) {
            purchaseCallback.onError(this.NO_PURCHASED_ITEM, "There is no purchased item");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void handleSkuDetails(JSONArray skuDetailPurchasedJsonArray) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        if (skuDetailPurchasedJsonArray.length() > 0) {
            jSONObject.put("purchases", skuDetailPurchasedJsonArray);
        }
        JSONArray jSONArray = new JSONArray();
        for (ProductDetails productDetails : this.products) {
            this.pluginLogger.infomation(LOG_TAG, "商品詳細：" + productDetails);
            String productType = productDetails.getProductType();
            if (productType.hashCode() == 3541555 && productType.equals("subs")) {
                jSONArray.put(createSubscriptionOfferDetails(productDetails));
            } else {
                jSONArray.put(createOneTimePurchaseOfferDetails(productDetails));
            }
        }
        jSONObject.put("skus", jSONArray);
        if (this.useSendMessage) {
            UnitySendMessage("QueryInventorySucceeded", jSONObject.toString());
            return;
        }
        QueryInventoryCallback queryInventoryCallback = this.queryInventoryCallback;
        if (queryInventoryCallback != null) {
            String string = jSONObject.toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            queryInventoryCallback.onSuccess(string);
        }
    }

    private final JSONObject createSubscriptionOfferDetails(ProductDetails productDetails) throws JSONException {
        ProductDetails.SubscriptionOfferDetails subscriptionOfferDetails;
        ProductDetails.PricingPhases pricingPhases;
        List<ProductDetails.PricingPhase> pricingPhaseList;
        Object next;
        List<ProductDetails.SubscriptionOfferDetails> subscriptionOfferDetails2 = productDetails.getSubscriptionOfferDetails();
        if (subscriptionOfferDetails2 != null) {
            Iterator<T> it = subscriptionOfferDetails2.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (((ProductDetails.SubscriptionOfferDetails) next).getOfferId() != null);
            subscriptionOfferDetails = (ProductDetails.SubscriptionOfferDetails) next;
        } else {
            subscriptionOfferDetails = null;
        }
        ProductDetails.PricingPhase pricingPhase = (subscriptionOfferDetails == null || (pricingPhases = subscriptionOfferDetails.getPricingPhases()) == null || (pricingPhaseList = pricingPhases.getPricingPhaseList()) == null) ? null : (ProductDetails.PricingPhase) CollectionsKt.firstOrNull((List) pricingPhaseList);
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("productId", productDetails.getProductId());
        jSONObject.put("type", productDetails.getProductType());
        jSONObject.put(FirebaseAnalytics.Param.PRICE, pricingPhase != null ? pricingPhase.getFormattedPrice() : null);
        jSONObject.put("price_currency_code", pricingPhase != null ? pricingPhase.getPriceCurrencyCode() : null);
        jSONObject.put("title", productDetails.getTitle());
        jSONObject.put("price_amount_micros", pricingPhase != null ? Long.valueOf(pricingPhase.getPriceAmountMicros()) : null);
        jSONObject.put("description", productDetails.getDescription());
        return jSONObject;
    }

    private final JSONObject createOneTimePurchaseOfferDetails(ProductDetails productDetails) throws JSONException {
        ProductDetails.OneTimePurchaseOfferDetails oneTimePurchaseOfferDetails;
        String offerId;
        Object next;
        List<ProductDetails.OneTimePurchaseOfferDetails> oneTimePurchaseOfferDetailsList = productDetails.getOneTimePurchaseOfferDetailsList();
        String purchaseOptionId = null;
        if (oneTimePurchaseOfferDetailsList != null) {
            Iterator<T> it = oneTimePurchaseOfferDetailsList.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (((ProductDetails.OneTimePurchaseOfferDetails) next).getOfferId() != null);
            oneTimePurchaseOfferDetails = (ProductDetails.OneTimePurchaseOfferDetails) next;
        } else {
            oneTimePurchaseOfferDetails = null;
        }
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("productId", productDetails.getProductId());
        jSONObject.put("type", productDetails.getProductType());
        jSONObject.put(FirebaseAnalytics.Param.PRICE, oneTimePurchaseOfferDetails != null ? oneTimePurchaseOfferDetails.getFormattedPrice() : null);
        jSONObject.put("price_currency_code", oneTimePurchaseOfferDetails != null ? oneTimePurchaseOfferDetails.getPriceCurrencyCode() : null);
        jSONObject.put("title", productDetails.getTitle());
        jSONObject.put("price_amount_micros", oneTimePurchaseOfferDetails != null ? Long.valueOf(oneTimePurchaseOfferDetails.getPriceAmountMicros()) : null);
        if (oneTimePurchaseOfferDetails != null && (offerId = oneTimePurchaseOfferDetails.getOfferId()) != null) {
            purchaseOptionId = offerId;
        } else if (oneTimePurchaseOfferDetails != null) {
            purchaseOptionId = oneTimePurchaseOfferDetails.getPurchaseOptionId();
        }
        jSONObject.put("offerId", purchaseOptionId);
        jSONObject.put("description", productDetails.getDescription());
        return jSONObject;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Pair<JSONObject, Purchase> handlePurchases(Set<? extends Purchase> purchases, JSONArray skuDetailPurchasedJsonArray, Set<String> inappPurchaseSkus) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        Purchase purchaseHandlePendingState = null;
        for (Purchase purchase : purchases) {
            IABPluginLogger iABPluginLogger = this.pluginLogger;
            StringBuilder sb = new StringBuilder("processPurchases obfuscatedAccountId ");
            AccountIdentifiers accountIdentifiers = purchase.getAccountIdentifiers();
            StringBuilder sbAppend = sb.append(accountIdentifiers != null ? accountIdentifiers.getObfuscatedAccountId() : null).append(" obfuscatedProfileId ");
            AccountIdentifiers accountIdentifiers2 = purchase.getAccountIdentifiers();
            iABPluginLogger.debug(LOG_TAG, sbAppend.append(accountIdentifiers2 != null ? accountIdentifiers2.getObfuscatedProfileId() : null).toString());
            IABPluginLogger iABPluginLogger2 = this.pluginLogger;
            StringBuilder sbAppend2 = new StringBuilder("processPurchases purchaseState ").append(purchase.getPurchaseState()).append(". SKU:");
            List<String> products = purchase.getProducts();
            Intrinsics.checkNotNullExpressionValue(products, "getProducts(...)");
            iABPluginLogger2.debug(LOG_TAG, sbAppend2.append((String) CollectionsKt.first((List) products)).toString());
            int purchaseState = purchase.getPurchaseState();
            if (purchaseState == 1) {
                JSONObject jSONObjectHandlePurchasedState = handlePurchasedState(purchase, skuDetailPurchasedJsonArray);
                if (!inappPurchaseSkus.isEmpty()) {
                    List<String> products2 = purchase.getProducts();
                    Intrinsics.checkNotNullExpressionValue(products2, "getProducts(...)");
                    if (inappPurchaseSkus.contains(CollectionsKt.first((List) products2))) {
                    }
                }
                jSONObject = jSONObjectHandlePurchasedState;
            } else if (purchaseState == 2) {
                purchaseHandlePendingState = handlePendingState(purchase);
            }
        }
        return TuplesKt.to(jSONObject, purchaseHandlePendingState);
    }

    private final Purchase handlePendingState(Purchase purchase) {
        this.purchasesResult.add(purchase);
        IABPluginLogger iABPluginLogger = this.pluginLogger;
        StringBuilder sb = new StringBuilder("Received a pending purchase of SKU: ");
        List<String> products = purchase.getProducts();
        Intrinsics.checkNotNullExpressionValue(products, "getProducts(...)");
        iABPluginLogger.debug(LOG_TAG, sb.append((String) CollectionsKt.first((List) products)).toString());
        return purchase;
    }

    private final JSONObject handlePurchasedState(Purchase purchase, JSONArray skuDetailPurchasedJsonArray) throws JSONException {
        if (!isSignatureValid(purchase)) {
            if (this.useSendMessage) {
                UnitySendMessage("PurchaseFailed", "Signature is not Valid.");
            } else {
                PurchaseCallback purchaseCallback = this.purchaseCallback;
                if (purchaseCallback != null) {
                    purchaseCallback.onError(this.SIGNATURE_IS_NOT_VALID, "Signature is not Valid.");
                }
            }
            return new JSONObject();
        }
        this.purchasesResult.add(purchase);
        JSONObject jSONObject = new JSONObject(purchase.getOriginalJson());
        jSONObject.put("originalJson", purchase.getOriginalJson());
        jSONObject.put("signature", purchase.getSignature());
        skuDetailPurchasedJsonArray.put(jSONObject);
        return jSONObject;
    }

    private final boolean isSignatureValid(Purchase purchase) {
        Security security = Security.INSTANCE;
        String base_64_encoded_public_key = Security.INSTANCE.getBASE_64_ENCODED_PUBLIC_KEY();
        String originalJson = purchase.getOriginalJson();
        Intrinsics.checkNotNullExpressionValue(originalJson, "getOriginalJson(...)");
        String signature = purchase.getSignature();
        Intrinsics.checkNotNullExpressionValue(signature, "getSignature(...)");
        return security.verifyPurchase(base_64_encoded_public_key, originalJson, signature);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isSubscriptionSupported() {
        BillingClient billingClient = this.playStoreBillingClient;
        if (billingClient == null) {
            Intrinsics.throwUninitializedPropertyAccessException("playStoreBillingClient");
            billingClient = null;
        }
        BillingResult billingResultIsFeatureSupported = billingClient.isFeatureSupported(BillingClient.FeatureType.SUBSCRIPTIONS);
        Intrinsics.checkNotNullExpressionValue(billingResultIsFeatureSupported, "isFeatureSupported(...)");
        int responseCode = billingResultIsFeatureSupported.getResponseCode();
        if (responseCode == -1) {
            connectToPlayBillingService();
        } else {
            if (responseCode == 0) {
                return true;
            }
            this.pluginLogger.warn(LOG_TAG, "isSubscriptionSupported() error: " + billingResultIsFeatureSupported.getDebugMessage());
        }
        return false;
    }

    private final void launchBillingFlow(Activity activity, ProductDetails productDetails, String offerId, String developerPayload) {
        this.pluginLogger.infomation(LOG_TAG, "productDetails,productId：" + productDetails.getProductId());
        String offerToken = getOfferToken(productDetails, offerId);
        if (offerToken == null) {
            handleNoOfferToken();
            return;
        }
        BillingFlowParams billingFlowParamsBuild = BillingFlowParams.newBuilder().setObfuscatedAccountId(developerPayload).setProductDetailsParamsList(buildProductDetailsParamsList(productDetails, offerToken)).build();
        Intrinsics.checkNotNullExpressionValue(billingFlowParamsBuild, "build(...)");
        BillingClient billingClient = this.playStoreBillingClient;
        if (billingClient == null) {
            Intrinsics.throwUninitializedPropertyAccessException("playStoreBillingClient");
            billingClient = null;
        }
        billingClient.launchBillingFlow(activity, billingFlowParamsBuild);
    }

    private final String getOfferToken(ProductDetails productDetails, String offerId) {
        ProductDetails.SubscriptionOfferDetails subscriptionOfferDetails;
        ProductDetails.SubscriptionOfferDetails subscriptionOfferDetails2;
        String offerToken;
        Object next;
        Object next2;
        ProductDetails.OneTimePurchaseOfferDetails oneTimePurchaseOfferDetails;
        ProductDetails.OneTimePurchaseOfferDetails oneTimePurchaseOfferDetails2;
        String offerToken2;
        Object next3;
        Object next4;
        if (Intrinsics.areEqual(productDetails.getProductType(), "inapp")) {
            String str = offerId;
            if (str == null || str.length() == 0) {
                return null;
            }
            List<ProductDetails.OneTimePurchaseOfferDetails> oneTimePurchaseOfferDetailsList = productDetails.getOneTimePurchaseOfferDetailsList();
            if (oneTimePurchaseOfferDetailsList != null) {
                Iterator<T> it = oneTimePurchaseOfferDetailsList.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        next4 = null;
                        break;
                    }
                    next4 = it.next();
                    ProductDetails.OneTimePurchaseOfferDetails oneTimePurchaseOfferDetails3 = (ProductDetails.OneTimePurchaseOfferDetails) next4;
                    if (oneTimePurchaseOfferDetails3.getOfferId() != null && Intrinsics.areEqual(oneTimePurchaseOfferDetails3.getOfferId(), offerId)) {
                        break;
                    }
                }
                oneTimePurchaseOfferDetails = (ProductDetails.OneTimePurchaseOfferDetails) next4;
            } else {
                oneTimePurchaseOfferDetails = null;
            }
            List<ProductDetails.OneTimePurchaseOfferDetails> oneTimePurchaseOfferDetailsList2 = productDetails.getOneTimePurchaseOfferDetailsList();
            if (oneTimePurchaseOfferDetailsList2 != null) {
                Iterator<T> it2 = oneTimePurchaseOfferDetailsList2.iterator();
                while (true) {
                    if (!it2.hasNext()) {
                        next3 = null;
                        break;
                    }
                    next3 = it2.next();
                    ProductDetails.OneTimePurchaseOfferDetails oneTimePurchaseOfferDetails4 = (ProductDetails.OneTimePurchaseOfferDetails) next3;
                    if (oneTimePurchaseOfferDetails4.getOfferId() == null && Intrinsics.areEqual(oneTimePurchaseOfferDetails4.getPurchaseOptionId(), offerId)) {
                        break;
                    }
                }
                oneTimePurchaseOfferDetails2 = (ProductDetails.OneTimePurchaseOfferDetails) next3;
            } else {
                oneTimePurchaseOfferDetails2 = null;
            }
            if (oneTimePurchaseOfferDetails != null && (offerToken2 = oneTimePurchaseOfferDetails.getOfferToken()) != null) {
                return offerToken2;
            }
            if (oneTimePurchaseOfferDetails2 != null) {
                return oneTimePurchaseOfferDetails2.getOfferToken();
            }
            return null;
        }
        List<ProductDetails.SubscriptionOfferDetails> subscriptionOfferDetails3 = productDetails.getSubscriptionOfferDetails();
        if (subscriptionOfferDetails3 != null) {
            Iterator<T> it3 = subscriptionOfferDetails3.iterator();
            do {
                if (!it3.hasNext()) {
                    next2 = null;
                    break;
                }
                next2 = it3.next();
            } while (((ProductDetails.SubscriptionOfferDetails) next2).getOfferId() == null);
            subscriptionOfferDetails = (ProductDetails.SubscriptionOfferDetails) next2;
        } else {
            subscriptionOfferDetails = null;
        }
        List<ProductDetails.SubscriptionOfferDetails> subscriptionOfferDetails4 = productDetails.getSubscriptionOfferDetails();
        if (subscriptionOfferDetails4 != null) {
            Iterator<T> it4 = subscriptionOfferDetails4.iterator();
            do {
                if (!it4.hasNext()) {
                    next = null;
                    break;
                }
                next = it4.next();
            } while (((ProductDetails.SubscriptionOfferDetails) next).getOfferId() != null);
            subscriptionOfferDetails2 = (ProductDetails.SubscriptionOfferDetails) next;
        } else {
            subscriptionOfferDetails2 = null;
        }
        if (subscriptionOfferDetails != null && (offerToken = subscriptionOfferDetails.getOfferToken()) != null) {
            return offerToken;
        }
        if (subscriptionOfferDetails2 != null) {
            return subscriptionOfferDetails2.getOfferToken();
        }
        return null;
    }

    private final void handleNoOfferToken() {
        if (this.useSendMessage) {
            UnitySendMessage("PurchaseFailed", "offerToken is null");
            return;
        }
        PurchaseCallback purchaseCallback = this.purchaseCallback;
        if (purchaseCallback != null) {
            purchaseCallback.onError(this.NO_OFFER_TOKEN, "offerToken is null");
        }
    }

    private final List<BillingFlowParams.ProductDetailsParams> buildProductDetailsParamsList(ProductDetails productDetails, String offerToken) {
        if (offerToken != null) {
            this.pluginLogger.infomation(LOG_TAG, "productType：" + productDetails.getProductType() + ", OfferToken：" + offerToken);
            List<BillingFlowParams.ProductDetailsParams> listListOf = CollectionsKt.listOf(BillingFlowParams.ProductDetailsParams.newBuilder().setProductDetails(productDetails).setOfferToken(offerToken).build());
            if (listListOf != null) {
                return listListOf;
            }
        }
        return CollectionsKt.emptyList();
    }

    private final Purchase getPurchasedProductForSku(String sku) {
        Iterator<Purchase> it = this.purchasesResult.iterator();
        Intrinsics.checkNotNullExpressionValue(it, "iterator(...)");
        while (it.hasNext()) {
            Purchase next = it.next();
            Intrinsics.checkNotNullExpressionValue(next, "next(...)");
            Purchase purchase = next;
            List<String> products = purchase.getProducts();
            Intrinsics.checkNotNullExpressionValue(products, "getProducts(...)");
            if (StringsKt.equals((String) CollectionsKt.first((List) products), sku, true)) {
                return purchase;
            }
        }
        return null;
    }

    public final void consumeProduct(final String sku, ConsumeCallback callback) {
        Intrinsics.checkNotNullParameter(sku, "sku");
        Intrinsics.checkNotNullParameter(callback, "callback");
        this.consumeCallback = callback;
        this.pluginLogger.debug(LOG_TAG, "consumeProduct");
        if (this.playStoreBillingClient == null) {
            this.pluginLogger.warn(LOG_TAG, "PlayStoreBillingClient Is Not Initialized.");
        } else {
            queryPurchasesAsync(false, false, new Function0() { // from class: jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda0
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return IABPlugin.consumeProduct$lambda$19(this.f$0, sku);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit consumeProduct$lambda$19(IABPlugin iABPlugin, String str) {
        Purchase purchasedProductForSku = iABPlugin.getPurchasedProductForSku(str);
        if (purchasedProductForSku == null || purchasedProductForSku.getPurchaseState() != 1) {
            iABPlugin.notifyErrorMessage(str + ": you cannot consume product that has not been purchased or if you have not first queried your inventory to retrieve the purchases.");
        } else {
            iABPlugin.handleConsumablePurchasesAsync(CollectionsKt.mutableListOf(purchasedProductForSku));
        }
        return Unit.INSTANCE;
    }

    private final void notifyErrorMessage(String errorMessage) {
        if (this.useSendMessage) {
            UnitySendMessage("ConsumePurchaseFailed", errorMessage);
            return;
        }
        ConsumeCallback consumeCallback = this.consumeCallback;
        if (consumeCallback != null) {
            consumeCallback.onError(this.CAN_NOT_CONSUME_WITHOUT_PURCHASED, errorMessage);
        }
    }

    private final void handleConsumablePurchasesAsync(List<? extends Purchase> consumables) {
        this.pluginLogger.debug(LOG_TAG, "handleConsumablePurchasesAsync called");
        for (final Purchase purchase : consumables) {
            IABPluginLogger iABPluginLogger = this.pluginLogger;
            StringBuilder sb = new StringBuilder("handleConsumablePurchasesAsync ");
            List<String> products = purchase.getProducts();
            Intrinsics.checkNotNullExpressionValue(products, "getProducts(...)");
            iABPluginLogger.debug(LOG_TAG, sb.append((String) CollectionsKt.first((List) products)).append(":purchaseState:").append(purchase.getPurchaseState()).toString());
            ConsumeParams consumeParamsBuild = ConsumeParams.newBuilder().setPurchaseToken(purchase.getPurchaseToken()).build();
            Intrinsics.checkNotNullExpressionValue(consumeParamsBuild, "build(...)");
            BillingClient billingClient = this.playStoreBillingClient;
            if (billingClient == null) {
                Intrinsics.throwUninitializedPropertyAccessException("playStoreBillingClient");
                billingClient = null;
            }
            billingClient.consumeAsync(consumeParamsBuild, new ConsumeResponseListener() { // from class: jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda6
                @Override // com.android.billingclient.api.ConsumeResponseListener
                public final void onConsumeResponse(BillingResult billingResult, String str) {
                    IABPlugin.handleConsumablePurchasesAsync$lambda$20(this.f$0, purchase, billingResult, str);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleConsumablePurchasesAsync$lambda$20(IABPlugin iABPlugin, Purchase purchase, BillingResult billingResult, String str) {
        Intrinsics.checkNotNullParameter(billingResult, "billingResult");
        Intrinsics.checkNotNullParameter(str, "<unused var>");
        iABPlugin.handleConsumeAsyncResult(billingResult, purchase);
    }

    private final void handleConsumeAsyncResult(BillingResult billingResult, Purchase purchase) {
        this.pluginLogger.debug(LOG_TAG, "responseCode:" + billingResult.getResponseCode() + ",debugMessage:" + billingResult.getDebugMessage());
        if (billingResult.getResponseCode() == 0) {
            processSuccessfulConsumption(purchase);
        } else {
            acknowledgeNonConsumablePurchasesAsync(purchase);
        }
    }

    private final void processSuccessfulConsumption(Purchase purchase) {
        if (this.purchasesResult.contains(purchase)) {
            IABPluginLogger iABPluginLogger = this.pluginLogger;
            StringBuilder sb = new StringBuilder("handleConsumablePurchasesAsync:contains:remove:sku: ");
            List<String> products = purchase.getProducts();
            Intrinsics.checkNotNullExpressionValue(products, "getProducts(...)");
            iABPluginLogger.debug(LOG_TAG, sb.append((String) CollectionsKt.first((List) products)).append(",orderId: ").append(purchase.getOrderId()).toString());
            this.purchasesResult.remove(purchase);
        }
        if (this.useSendMessage) {
            UnitySendMessage("ConsumePurchaseSucceeded", new JSONObject(purchase.getOriginalJson()).toString());
            return;
        }
        ConsumeCallback consumeCallback = this.consumeCallback;
        if (consumeCallback != null) {
            String string = new JSONObject(purchase.getOriginalJson()).toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            consumeCallback.onSuccess(string);
        }
    }

    private final void acknowledgeNonConsumablePurchasesAsync(final Purchase purchase) {
        IABPluginLogger iABPluginLogger = this.pluginLogger;
        StringBuilder sb = new StringBuilder("acknowledgeNonConsumablePurchasesAsync ");
        List<String> products = purchase.getProducts();
        Intrinsics.checkNotNullExpressionValue(products, "getProducts(...)");
        iABPluginLogger.debug(LOG_TAG, sb.append((String) CollectionsKt.first((List) products)).append(":purchaseState:").append(purchase.getPurchaseState()).toString());
        AcknowledgePurchaseParams acknowledgePurchaseParamsBuild = AcknowledgePurchaseParams.newBuilder().setPurchaseToken(purchase.getPurchaseToken()).build();
        Intrinsics.checkNotNullExpressionValue(acknowledgePurchaseParamsBuild, "build(...)");
        BillingClient billingClient = this.playStoreBillingClient;
        if (billingClient == null) {
            Intrinsics.throwUninitializedPropertyAccessException("playStoreBillingClient");
            billingClient = null;
        }
        billingClient.acknowledgePurchase(acknowledgePurchaseParamsBuild, new AcknowledgePurchaseResponseListener() { // from class: jp.co.cygames.iabplugin.IABPlugin$$ExternalSyntheticLambda5
            @Override // com.android.billingclient.api.AcknowledgePurchaseResponseListener
            public final void onAcknowledgePurchaseResponse(BillingResult billingResult) {
                IABPlugin.acknowledgeNonConsumablePurchasesAsync$lambda$21(this.f$0, purchase, billingResult);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void acknowledgeNonConsumablePurchasesAsync$lambda$21(IABPlugin iABPlugin, Purchase purchase, BillingResult billingResult) {
        Intrinsics.checkNotNullParameter(billingResult, "billingResult");
        iABPlugin.handleAcknowledgeAsyncResult(billingResult, purchase);
    }

    private final void handleAcknowledgeAsyncResult(BillingResult billingResult, Purchase purchase) {
        this.pluginLogger.debug(LOG_TAG, "responseCode:" + billingResult.getResponseCode() + ",debugMessage:" + billingResult.getDebugMessage());
        if (billingResult.getResponseCode() == 0) {
            processSuccessfulAcknowledgement(purchase);
        } else {
            processFailedAcknowledgement(billingResult);
        }
    }

    private final void processSuccessfulAcknowledgement(Purchase it) {
        if (this.purchasesResult.contains(it)) {
            this.purchasesResult.remove(it);
        }
        if (this.useSendMessage) {
            UnitySendMessage("ConsumePurchaseSucceeded", new JSONObject(it.getOriginalJson()).toString());
            return;
        }
        ConsumeCallback consumeCallback = this.consumeCallback;
        if (consumeCallback != null) {
            String string = new JSONObject(it.getOriginalJson()).toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            consumeCallback.onSuccess(string);
        }
    }

    private final void processFailedAcknowledgement(BillingResult billingResult) {
        this.pluginLogger.debug(LOG_TAG, "acknowledgeNonConsumablePurchasesAsync response is " + billingResult.getResponseCode() + ", " + billingResult.getDebugMessage());
        if (this.useSendMessage) {
            UnitySendMessage("ConsumePurchaseFailed", "[" + billingResult.getResponseCode() + ']' + billingResult.getDebugMessage());
            return;
        }
        ConsumeCallback consumeCallback = this.consumeCallback;
        if (consumeCallback != null) {
            int responseCode = billingResult.getResponseCode();
            String debugMessage = billingResult.getDebugMessage();
            Intrinsics.checkNotNullExpressionValue(debugMessage, "getDebugMessage(...)");
            consumeCallback.onError(responseCode, debugMessage);
        }
    }

    public final void useDebugLog(boolean isUseDebugLog) {
        IABPluginLogger.INSTANCE.setDebug(isUseDebugLog);
    }

    /* JADX INFO: compiled from: IABPlugin.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000eR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R \u0010\b\u001a\u00020\u00072\u0006\u0010\u0006\u001a\u00020\u00078\u0006@BX\u0087.¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\n¨\u0006\u000f"}, d2 = {"Ljp/co/cygames/iabplugin/IABPlugin$Companion;", "", "<init>", "()V", "LOG_TAG", "", "value", "Ljp/co/cygames/iabplugin/IABPlugin;", "instance", "getInstance", "()Ljp/co/cygames/iabplugin/IABPlugin;", "create", "", "activity", "Landroid/app/Activity;", "iabplugin_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final IABPlugin getInstance() {
            IABPlugin iABPlugin = IABPlugin.instance;
            if (iABPlugin != null) {
                return iABPlugin;
            }
            Intrinsics.throwUninitializedPropertyAccessException("instance");
            return null;
        }

        public final void create(Activity activity) {
            Intrinsics.checkNotNullParameter(activity, "activity");
            if (IABPlugin.instance != null) {
                return;
            }
            IABPlugin.instance = new IABPlugin(null);
            getInstance().appActivity = activity;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object billingClientQueryPurchasesAsync(final String str, Continuation<? super List<? extends Purchase>> continuation) {
        CancellableContinuationImpl cancellableContinuationImpl = new CancellableContinuationImpl(IntrinsicsKt.intercepted(continuation), 1);
        cancellableContinuationImpl.initCancellability();
        final CancellableContinuationImpl cancellableContinuationImpl2 = cancellableContinuationImpl;
        BillingClient billingClient = this.playStoreBillingClient;
        if (billingClient == null) {
            Intrinsics.throwUninitializedPropertyAccessException("playStoreBillingClient");
            billingClient = null;
        }
        billingClient.queryPurchasesAsync(QueryPurchasesParams.newBuilder().setProductType(str).build(), new PurchasesResponseListener() { // from class: jp.co.cygames.iabplugin.IABPlugin$billingClientQueryPurchasesAsync$2$1
            @Override // com.android.billingclient.api.PurchasesResponseListener
            public final void onQueryPurchasesResponse(BillingResult billingResult, List<Purchase> purchaseList) {
                Intrinsics.checkNotNullParameter(billingResult, "<unused var>");
                Intrinsics.checkNotNullParameter(purchaseList, "purchaseList");
                this.this$0.pluginLogger.debug("BillingRepositoryForUnity", "queryPurchasesAsync " + str + " purchaseList.size: " + purchaseList.size());
                CancellableContinuation<List<? extends Purchase>> cancellableContinuation = cancellableContinuationImpl2;
                final CancellableContinuation<List<? extends Purchase>> cancellableContinuation2 = cancellableContinuationImpl2;
                final IABPlugin iABPlugin = this.this$0;
                cancellableContinuation.resume(purchaseList, new Function1<Throwable, Unit>() { // from class: jp.co.cygames.iabplugin.IABPlugin$billingClientQueryPurchasesAsync$2$1.1
                    @Override // kotlin.jvm.functions.Function1
                    public /* bridge */ /* synthetic */ Unit invoke(Throwable th) {
                        invoke2(th);
                        return Unit.INSTANCE;
                    }

                    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                    public final void invoke2(Throwable throwable) {
                        Intrinsics.checkNotNullParameter(throwable, "throwable");
                        cancellableContinuation2.cancel(throwable);
                        iABPlugin.pluginLogger.error("BillingRepositoryForUnity", "Coroutine was cancelled");
                    }
                });
            }
        });
        Object result = cancellableContinuationImpl.getResult();
        if (result == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
            DebugProbesKt.probeCoroutineSuspended(continuation);
        }
        return result;
    }
}
