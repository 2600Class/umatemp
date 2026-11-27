package jp.cygames.omotenashi.core;

/* JADX INFO: loaded from: classes5.dex */
class ApiContext {
    private String appViewerId;
    private String country;
    private String token;

    ApiContext() {
    }

    public String getAppViewerId() {
        return this.appViewerId;
    }

    public String getToken() {
        return this.token;
    }

    public String getCountry() {
        return this.country;
    }

    static class Editor {
        private final ApiContext context;

        Editor(ApiContext apiContext) {
            this.context = apiContext;
        }

        Editor setAppViewerId(String str) {
            this.context.appViewerId = str;
            return this;
        }

        Editor setToken(String str) {
            this.context.token = str;
            return this;
        }

        Editor setCountry(String str) {
            this.context.country = str;
            return this;
        }

        Editor clear() {
            this.context.appViewerId = null;
            this.context.token = null;
            this.context.country = null;
            return this;
        }

        ApiContext build() {
            return this.context;
        }
    }
}
