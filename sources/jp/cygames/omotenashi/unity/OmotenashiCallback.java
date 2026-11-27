package jp.cygames.omotenashi.unity;

import com.facebook.appevents.AppEventsConstants;
import com.facebook.gamingservices.cloudgaming.internal.SDKConstants;
import com.unity3d.player.UnityPlayer;
import java.util.HashMap;
import java.util.Map;
import jp.cygames.omotenashi.core.CallbackBlock;
import jp.cygames.omotenashi.core.OmoteLog;
import jp.cygames.omotenashi.core.RequestResponse;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes5.dex */
class OmotenashiCallback implements CallbackBlock {
    private static final String CALLBACK_METHOD_REQUEST_RESULT = "CallbackOnRequestResult";
    private static final String SEND_GAME_OBJECT = "OmotePlugin";

    OmotenashiCallback() {
    }

    private String createJson(Map<String, String> map) {
        JSONObject jSONObject = new JSONObject();
        for (Map.Entry<String, String> entry : map.entrySet()) {
            try {
                jSONObject.put(entry.getKey(), entry.getValue());
            } catch (JSONException unused) {
                OmoteLog.e("Cannot append JSON element: %s = %s", entry.getKey(), entry.getValue());
            }
        }
        return jSONObject.toString();
    }

    @Override // jp.cygames.omotenashi.core.CallbackBlock
    public void onRequestResult(RequestResponse requestResponse) {
        HashMap map = new HashMap();
        map.put("type", String.valueOf(requestResponse.getRequestType().ordinal()));
        map.put("result", requestResponse.getIsSuceess() ? AppEventsConstants.EVENT_PARAM_VALUE_YES : AppEventsConstants.EVENT_PARAM_VALUE_NO);
        map.put(SDKConstants.PARAM_A2U_BODY, requestResponse.getBody().toString());
        map.put("endpoint", requestResponse.getEndpoint());
        map.put("statusCode", String.valueOf(requestResponse.getResponseCode()));
        map.put("reason", "");
        UnityPlayer.UnitySendMessage(SEND_GAME_OBJECT, CALLBACK_METHOD_REQUEST_RESULT, createJson(map));
    }
}
