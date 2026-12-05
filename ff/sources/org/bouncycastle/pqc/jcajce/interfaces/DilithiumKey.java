package org.bouncycastle.pqc.jcajce.interfaces;

import java.security.Key;
import org.bouncycastle.pqc.jcajce.spec.DilithiumParameterSpec;

/* JADX INFO: loaded from: classes84.dex */
public interface DilithiumKey extends Key {
    DilithiumParameterSpec getParameterSpec();
}
