package com.x4d.magisk;

import android.os.Bundle;
import moe.shizuku.api.BinderContainer;
import rikka.shizuku.Shizuku;
import rikka.shizuku.ShizukuProvider;

/* JADX INFO: loaded from: classes12.dex */
public class X4dShizukuProvider extends ShizukuProvider {
    private static final String BINDER = "moe.shizuku.privileged.api.intent.extra.BINDER";
    private static final String TOKEN = "shizuku:user-service-arg-token";

    @Override // rikka.shizuku.ShizukuProvider, android.content.ContentProvider
    public Bundle call(String str, String str2, Bundle bundle) {
        if (ShizukuProvider.METHOD_SEND_BINDER.equals(str)) {
            X4dBridge.auto(getContext());
        }
        if (bundle == null || !"sendUserService".equals(str)) {
            return super.call(str, str2, bundle);
        }
        try {
            bundle.setClassLoader(BinderContainer.class.getClassLoader());
            String string = bundle.getString("shizuku:user-service-arg-token");
            BinderContainer binderContainer = (BinderContainer) bundle.getParcelable(BINDER);
            if (string != null && binderContainer != null && binderContainer.binder != null) {
                for (int i = 0; i < 50 && !Shizuku.pingBinder(); i++) {
                    Thread.sleep(100L);
                }
                if (!Shizuku.pingBinder()) {
                    return null;
                }
                Bundle bundle2 = new Bundle();
                bundle2.putString("shizuku:user-service-arg-token", string);
                Shizuku.attachUserService(binderContainer.binder, bundle2);
                Bundle bundle3 = new Bundle();
                bundle3.putParcelable(BINDER, new BinderContainer(Shizuku.getBinder()));
                return bundle3;
            }
        } catch (Throwable unused) {
        }
        return null;
    }
}
