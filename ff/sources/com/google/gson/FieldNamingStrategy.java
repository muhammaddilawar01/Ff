package com.google.gson;

import com.android.tools.r8.annotations.SynthesizedClassV2;
import java.lang.reflect.Field;
import java.util.List;

/* JADX INFO: loaded from: classes63.dex */
public interface FieldNamingStrategy {
    List<String> alternateNames(Field field);

    String translateName(Field field);

    /* JADX INFO: renamed from: com.google.gson.FieldNamingStrategy$-CC, reason: invalid class name */
    @SynthesizedClassV2(apiLevel = -2, kind = 10, versionHash = "a094cd79adefa6fbf3669589d7b19cca3f0130aceb9197528bed23802e4572c4")
    public final /* synthetic */ class CC {
    }
}
