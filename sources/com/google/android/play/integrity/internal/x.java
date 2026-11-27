package com.google.android.play.integrity.internal;

/* JADX INFO: compiled from: com.google.android.play:integrity@@1.3.0 */
/* JADX INFO: loaded from: classes4.dex */
final class x extends t {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ ae f180a;

    x(ae aeVar) {
        this.f180a = aeVar;
    }

    @Override // com.google.android.play.integrity.internal.t
    public final void b() {
        synchronized (this.f180a.g) {
            if (this.f180a.m.get() > 0 && this.f180a.m.decrementAndGet() > 0) {
                this.f180a.c.d("Leaving the connection open for other ongoing calls.", new Object[0]);
                return;
            }
            ae aeVar = this.f180a;
            if (aeVar.o != null) {
                aeVar.c.d("Unbind from service.", new Object[0]);
                ae aeVar2 = this.f180a;
                aeVar2.b.unbindService(aeVar2.n);
                this.f180a.h = false;
                this.f180a.o = null;
                this.f180a.n = null;
            }
            this.f180a.x();
        }
    }
}
