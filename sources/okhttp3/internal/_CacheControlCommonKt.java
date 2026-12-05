package okhttp3.internal;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlin.text.Typography;
import kotlin.time.Duration;
import kotlin.time.DurationKt;
import kotlin.time.DurationUnit;
import okhttp3.CacheControl;
import okhttp3.Headers;
import org.apache.http.cookie.ClientCookie;
import org.jetbrains.annotations.NotNull;

/* JADX INFO: compiled from: -CacheControlCommon.kt */
/* JADX INFO: loaded from: classes69.dex */
@Metadata(d1 = {"\u0000.\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0004\u001a\f\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\f\u0010\u0003\u001a\u00020\u0004*\u00020\u0005H\u0000\u001a\f\u0010\u0006\u001a\u00020\u0002*\u00020\u0007H\u0000\u001a\f\u0010\b\u001a\u00020\u0002*\u00020\u0007H\u0000\u001a\f\u0010\t\u001a\u00020\u0002*\u00020\nH\u0000\u001a\f\u0010\u000b\u001a\u00020\n*\u00020\nH\u0000\u001a\f\u0010\f\u001a\u00020\n*\u00020\nH\u0000\u001a\f\u0010\r\u001a\u00020\n*\u00020\nH\u0000\u001a\f\u0010\u000e\u001a\u00020\n*\u00020\nH\u0000\u001a\f\u0010\u000f\u001a\u00020\n*\u00020\nH\u0000\u001a\u0014\u0010\u0010\u001a\u00020\u0002*\u00020\u00072\u0006\u0010\u0011\u001a\u00020\u0012H\u0000\u001a\u001e\u0010\u0013\u001a\u00020\u0004*\u00020\u00012\u0006\u0010\u0014\u001a\u00020\u00012\b\b\u0002\u0010\u0015\u001a\u00020\u0004H\u0002¨\u0006\u0016"}, d2 = {"commonToString", "", "Lokhttp3/CacheControl;", "commonClampToInt", "", "", "commonForceNetwork", "Lokhttp3/CacheControl$Companion;", "commonForceCache", "commonBuild", "Lokhttp3/CacheControl$Builder;", "commonNoCache", "commonNoStore", "commonOnlyIfCached", "commonNoTransform", "commonImmutable", "commonParse", "headers", "Lokhttp3/Headers;", "indexOfElement", "characters", "startIndex", "okhttp"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class _CacheControlCommonKt {
    public static final int commonClampToInt(long j) {
        if (j > 2147483647L) {
            return Integer.MAX_VALUE;
        }
        return (int) j;
    }

    @NotNull
    public static final String commonToString(@NotNull CacheControl cacheControl) {
        Intrinsics.checkNotNullParameter(cacheControl, "<this>");
        String headerValue = cacheControl.getHeaderValue();
        if (headerValue != null) {
            return headerValue;
        }
        StringBuilder sb = new StringBuilder();
        if (cacheControl.noCache()) {
            sb.append("no-cache, ");
        }
        if (cacheControl.noStore()) {
            sb.append("no-store, ");
        }
        if (cacheControl.maxAgeSeconds() != -1) {
            sb.append("max-age=");
            sb.append(cacheControl.maxAgeSeconds());
            sb.append(", ");
        }
        if (cacheControl.sMaxAgeSeconds() != -1) {
            sb.append("s-maxage=");
            sb.append(cacheControl.sMaxAgeSeconds());
            sb.append(", ");
        }
        if (cacheControl.getIsPrivate()) {
            sb.append("private, ");
        }
        if (cacheControl.getIsPublic()) {
            sb.append("public, ");
        }
        if (cacheControl.mustRevalidate()) {
            sb.append("must-revalidate, ");
        }
        if (cacheControl.maxStaleSeconds() != -1) {
            sb.append("max-stale=");
            sb.append(cacheControl.maxStaleSeconds());
            sb.append(", ");
        }
        if (cacheControl.minFreshSeconds() != -1) {
            sb.append("min-fresh=");
            sb.append(cacheControl.minFreshSeconds());
            sb.append(", ");
        }
        if (cacheControl.onlyIfCached()) {
            sb.append("only-if-cached, ");
        }
        if (cacheControl.noTransform()) {
            sb.append("no-transform, ");
        }
        if (cacheControl.immutable()) {
            sb.append("immutable, ");
        }
        if (sb.length() == 0) {
            return "";
        }
        Intrinsics.checkNotNullExpressionValue(sb.delete(sb.length() - 2, sb.length()), "delete(...)");
        String string = sb.toString();
        cacheControl.setHeaderValue$okhttp(string);
        return string;
    }

    @NotNull
    public static final CacheControl commonForceNetwork(@NotNull CacheControl.Companion companion) {
        Intrinsics.checkNotNullParameter(companion, "<this>");
        return new CacheControl.Builder().noCache().build();
    }

    @NotNull
    public static final CacheControl commonForceCache(@NotNull CacheControl.Companion companion) {
        Intrinsics.checkNotNullParameter(companion, "<this>");
        CacheControl.Builder builderOnlyIfCached = new CacheControl.Builder().onlyIfCached();
        Duration.Companion companion2 = Duration.INSTANCE;
        return builderOnlyIfCached.m1885maxStaleLRDsOJo(DurationKt.toDuration(Integer.MAX_VALUE, DurationUnit.SECONDS)).build();
    }

    @NotNull
    public static final CacheControl commonBuild(@NotNull CacheControl.Builder builder) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        return new CacheControl(builder.getNoCache(), builder.getNoStore(), builder.getMaxAgeSeconds(), -1, false, false, false, builder.getMaxStaleSeconds(), builder.getMinFreshSeconds(), builder.getOnlyIfCached(), builder.getNoTransform(), builder.getImmutable(), null);
    }

    @NotNull
    public static final CacheControl.Builder commonNoCache(@NotNull CacheControl.Builder builder) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        builder.setNoCache$okhttp(true);
        return builder;
    }

    @NotNull
    public static final CacheControl.Builder commonNoStore(@NotNull CacheControl.Builder builder) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        builder.setNoStore$okhttp(true);
        return builder;
    }

    @NotNull
    public static final CacheControl.Builder commonOnlyIfCached(@NotNull CacheControl.Builder builder) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        builder.setOnlyIfCached$okhttp(true);
        return builder;
    }

    @NotNull
    public static final CacheControl.Builder commonNoTransform(@NotNull CacheControl.Builder builder) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        builder.setNoTransform$okhttp(true);
        return builder;
    }

    @NotNull
    public static final CacheControl.Builder commonImmutable(@NotNull CacheControl.Builder builder) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        builder.setImmutable$okhttp(true);
        return builder;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x004e  */
    /* JADX WARN: Code duplicated, block: B:17:0x006f  */
    /* JADX WARN: Code duplicated, block: B:28:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:32:0x00e0  */
    /* JADX WARN: Code duplicated, block: B:34:0x00e8  */
    /* JADX WARN: Code duplicated, block: B:36:0x00f0  */
    /* JADX WARN: Code duplicated, block: B:37:0x00f5  */
    /* JADX WARN: Code duplicated, block: B:39:0x00fd  */
    /* JADX WARN: Code duplicated, block: B:41:0x0103 A[PHI: r2 r11 r12 r16 r17
      0x0103: PHI (r2v16 int) = (r2v9 int), (r2v17 int) binds: [B:67:0x017f, B:40:0x0102] A[DONT_GENERATE, DONT_INLINE]
      0x0103: PHI (r11v4 int) = (r11v3 int), (r11v5 int) binds: [B:67:0x017f, B:40:0x0102] A[DONT_GENERATE, DONT_INLINE]
      0x0103: PHI (r12v5 int) = (r12v3 int), (r12v6 int) binds: [B:67:0x017f, B:40:0x0102] A[DONT_GENERATE, DONT_INLINE]
      0x0103: PHI (r16v5 int) = (r16v3 int), (r16v6 int) binds: [B:67:0x017f, B:40:0x0102] A[DONT_GENERATE, DONT_INLINE]
      0x0103: PHI (r17v5 int) = (r17v3 int), (r17v6 int) binds: [B:67:0x017f, B:40:0x0102] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:42:0x0106  */
    /* JADX WARN: Code duplicated, block: B:44:0x010e  */
    /* JADX WARN: Code duplicated, block: B:45:0x0114  */
    /* JADX WARN: Code duplicated, block: B:47:0x011c  */
    /* JADX WARN: Code duplicated, block: B:48:0x0121  */
    /* JADX WARN: Code duplicated, block: B:50:0x0129  */
    /* JADX WARN: Code duplicated, block: B:51:0x012e  */
    /* JADX WARN: Code duplicated, block: B:53:0x0136  */
    /* JADX WARN: Code duplicated, block: B:54:0x013b  */
    /* JADX WARN: Code duplicated, block: B:56:0x0143  */
    /* JADX WARN: Code duplicated, block: B:57:0x014b  */
    /* JADX WARN: Code duplicated, block: B:59:0x0153  */
    /* JADX WARN: Code duplicated, block: B:60:0x0159  */
    /* JADX WARN: Code duplicated, block: B:62:0x0162  */
    /* JADX WARN: Code duplicated, block: B:63:0x0169  */
    /* JADX WARN: Code duplicated, block: B:65:0x0171  */
    /* JADX WARN: Code duplicated, block: B:66:0x0178  */
    /* JADX WARN: Code duplicated, block: B:68:0x0181  */
    @NotNull
    public static final CacheControl commonParse(@NotNull CacheControl.Companion companion, @NotNull Headers headers) {
        int i;
        int iIndexOfElement;
        String string;
        int i2;
        String string2;
        boolean zEquals;
        Headers headers2 = headers;
        Intrinsics.checkNotNullParameter(companion, "<this>");
        Intrinsics.checkNotNullParameter(headers2, "headers");
        int size = headers2.size();
        boolean z = true;
        int i3 = 0;
        boolean z2 = true;
        String str = null;
        boolean z3 = false;
        boolean z4 = false;
        int nonNegativeInt = -1;
        int nonNegativeInt2 = -1;
        boolean z5 = false;
        boolean z6 = false;
        boolean z7 = false;
        int nonNegativeInt3 = -1;
        int nonNegativeInt4 = -1;
        boolean z8 = false;
        boolean z9 = false;
        boolean z10 = false;
        while (i3 < size) {
            String strName = headers2.name(i3);
            String strValue = headers2.value(i3);
            if (!StringsKt.equals(strName, "Cache-Control", z)) {
                if (StringsKt.equals(strName, "Pragma", z)) {
                }
                i3++;
                headers2 = headers;
                size = size;
            } else {
                if (str == null) {
                    str = strValue;
                }
                i = 0;
                while (i < strValue.length()) {
                    iIndexOfElement = indexOfElement(strValue, "=,;", i);
                    String strSubstring = strValue.substring(i, iIndexOfElement);
                    Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                    string = StringsKt.trim((CharSequence) strSubstring).toString();
                    if (iIndexOfElement != strValue.length()) {
                        size = size;
                        if (strValue.charAt(iIndexOfElement) == ',' && strValue.charAt(iIndexOfElement) != ';') {
                            int iIndexOfNonWhitespace = _UtilCommonKt.indexOfNonWhitespace(strValue, iIndexOfElement + 1);
                            if (iIndexOfNonWhitespace < strValue.length() && strValue.charAt(iIndexOfNonWhitespace) == '\"') {
                                int i4 = iIndexOfNonWhitespace + 1;
                                int iIndexOf$default = StringsKt.indexOf$default((CharSequence) strValue, Typography.quote, i4, false, 4, (Object) null);
                                string2 = strValue.substring(i4, iIndexOf$default);
                                Intrinsics.checkNotNullExpressionValue(string2, "substring(...)");
                                i2 = iIndexOf$default + 1;
                            } else {
                                int iIndexOfElement2 = indexOfElement(strValue, ",;", iIndexOfNonWhitespace);
                                String strSubstring2 = strValue.substring(iIndexOfNonWhitespace, iIndexOfElement2);
                                Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
                                string2 = StringsKt.trim((CharSequence) strSubstring2).toString();
                                i2 = iIndexOfElement2;
                            }
                        }
                        z = true;
                        if (StringsKt.equals("no-cache", string, true)) {
                            i = i2;
                            z3 = true;
                        } else if (StringsKt.equals("no-store", string, true)) {
                            i = i2;
                            z4 = true;
                        } else {
                            if (StringsKt.equals(ClientCookie.MAX_AGE_ATTR, string, true)) {
                                nonNegativeInt = _UtilCommonKt.toNonNegativeInt(string2, -1);
                            } else if (StringsKt.equals("s-maxage", string, true)) {
                                nonNegativeInt2 = _UtilCommonKt.toNonNegativeInt(string2, -1);
                            } else if (StringsKt.equals("private", string, true)) {
                                i = i2;
                                z5 = true;
                            } else if (StringsKt.equals("public", string, true)) {
                                i = i2;
                                z6 = true;
                            } else if (StringsKt.equals("must-revalidate", string, true)) {
                                i = i2;
                                z7 = true;
                            } else if (StringsKt.equals("max-stale", string, true)) {
                                nonNegativeInt3 = _UtilCommonKt.toNonNegativeInt(string2, Integer.MAX_VALUE);
                            } else if (StringsKt.equals("min-fresh", string, true)) {
                                nonNegativeInt4 = _UtilCommonKt.toNonNegativeInt(string2, -1);
                            } else if (StringsKt.equals("only-if-cached", string, true)) {
                                i = i2;
                                z8 = true;
                            } else if (StringsKt.equals("no-transform", string, true)) {
                                i = i2;
                                z9 = true;
                            } else {
                                zEquals = StringsKt.equals("immutable", string, true);
                                i = i2;
                                if (zEquals) {
                                    z10 = true;
                                }
                            }
                            i = i2;
                        }
                    } else {
                        size = size;
                    }
                    i2 = iIndexOfElement + 1;
                    string2 = null;
                    z = true;
                    if (StringsKt.equals("no-cache", string, true)) {
                        i = i2;
                        z3 = true;
                    } else if (StringsKt.equals("no-store", string, true)) {
                        i = i2;
                        z4 = true;
                    } else {
                        if (StringsKt.equals(ClientCookie.MAX_AGE_ATTR, string, true)) {
                            nonNegativeInt = _UtilCommonKt.toNonNegativeInt(string2, -1);
                        } else if (StringsKt.equals("s-maxage", string, true)) {
                            nonNegativeInt2 = _UtilCommonKt.toNonNegativeInt(string2, -1);
                        } else if (StringsKt.equals("private", string, true)) {
                            i = i2;
                            z5 = true;
                        } else if (StringsKt.equals("public", string, true)) {
                            i = i2;
                            z6 = true;
                        } else if (StringsKt.equals("must-revalidate", string, true)) {
                            i = i2;
                            z7 = true;
                        } else if (StringsKt.equals("max-stale", string, true)) {
                            nonNegativeInt3 = _UtilCommonKt.toNonNegativeInt(string2, Integer.MAX_VALUE);
                        } else if (StringsKt.equals("min-fresh", string, true)) {
                            nonNegativeInt4 = _UtilCommonKt.toNonNegativeInt(string2, -1);
                        } else if (StringsKt.equals("only-if-cached", string, true)) {
                            i = i2;
                            z8 = true;
                        } else if (StringsKt.equals("no-transform", string, true)) {
                            i = i2;
                            z9 = true;
                        } else {
                            zEquals = StringsKt.equals("immutable", string, true);
                            i = i2;
                            if (zEquals) {
                                z10 = true;
                            }
                        }
                        i = i2;
                    }
                }
                i3++;
                headers2 = headers;
                size = size;
            }
            z2 = false;
            i = 0;
            while (i < strValue.length()) {
                iIndexOfElement = indexOfElement(strValue, "=,;", i);
                String strSubstring3 = strValue.substring(i, iIndexOfElement);
                Intrinsics.checkNotNullExpressionValue(strSubstring3, "substring(...)");
                string = StringsKt.trim((CharSequence) strSubstring3).toString();
                if (iIndexOfElement != strValue.length()) {
                    size = size;
                    if (strValue.charAt(iIndexOfElement) == ',') {
                    }
                    z = true;
                    if (StringsKt.equals("no-cache", string, true)) {
                        i = i2;
                        z3 = true;
                    } else if (StringsKt.equals("no-store", string, true)) {
                        i = i2;
                        z4 = true;
                    } else {
                        if (StringsKt.equals(ClientCookie.MAX_AGE_ATTR, string, true)) {
                            nonNegativeInt = _UtilCommonKt.toNonNegativeInt(string2, -1);
                        } else if (StringsKt.equals("s-maxage", string, true)) {
                            nonNegativeInt2 = _UtilCommonKt.toNonNegativeInt(string2, -1);
                        } else if (StringsKt.equals("private", string, true)) {
                            i = i2;
                            z5 = true;
                        } else if (StringsKt.equals("public", string, true)) {
                            i = i2;
                            z6 = true;
                        } else if (StringsKt.equals("must-revalidate", string, true)) {
                            i = i2;
                            z7 = true;
                        } else if (StringsKt.equals("max-stale", string, true)) {
                            nonNegativeInt3 = _UtilCommonKt.toNonNegativeInt(string2, Integer.MAX_VALUE);
                        } else if (StringsKt.equals("min-fresh", string, true)) {
                            nonNegativeInt4 = _UtilCommonKt.toNonNegativeInt(string2, -1);
                        } else if (StringsKt.equals("only-if-cached", string, true)) {
                            i = i2;
                            z8 = true;
                        } else if (StringsKt.equals("no-transform", string, true)) {
                            i = i2;
                            z9 = true;
                        } else {
                            zEquals = StringsKt.equals("immutable", string, true);
                            i = i2;
                            if (zEquals) {
                                z10 = true;
                            }
                        }
                        i = i2;
                    }
                } else {
                    size = size;
                }
                i2 = iIndexOfElement + 1;
                string2 = null;
                z = true;
                if (StringsKt.equals("no-cache", string, true)) {
                    i = i2;
                    z3 = true;
                } else if (StringsKt.equals("no-store", string, true)) {
                    i = i2;
                    z4 = true;
                } else {
                    if (StringsKt.equals(ClientCookie.MAX_AGE_ATTR, string, true)) {
                        nonNegativeInt = _UtilCommonKt.toNonNegativeInt(string2, -1);
                    } else if (StringsKt.equals("s-maxage", string, true)) {
                        nonNegativeInt2 = _UtilCommonKt.toNonNegativeInt(string2, -1);
                    } else if (StringsKt.equals("private", string, true)) {
                        i = i2;
                        z5 = true;
                    } else if (StringsKt.equals("public", string, true)) {
                        i = i2;
                        z6 = true;
                    } else if (StringsKt.equals("must-revalidate", string, true)) {
                        i = i2;
                        z7 = true;
                    } else if (StringsKt.equals("max-stale", string, true)) {
                        nonNegativeInt3 = _UtilCommonKt.toNonNegativeInt(string2, Integer.MAX_VALUE);
                    } else if (StringsKt.equals("min-fresh", string, true)) {
                        nonNegativeInt4 = _UtilCommonKt.toNonNegativeInt(string2, -1);
                    } else if (StringsKt.equals("only-if-cached", string, true)) {
                        i = i2;
                        z8 = true;
                    } else if (StringsKt.equals("no-transform", string, true)) {
                        i = i2;
                        z9 = true;
                    } else {
                        zEquals = StringsKt.equals("immutable", string, true);
                        i = i2;
                        if (zEquals) {
                            z10 = true;
                        }
                    }
                    i = i2;
                }
            }
            i3++;
            headers2 = headers;
            size = size;
        }
        return new CacheControl(z3, z4, nonNegativeInt, nonNegativeInt2, z5, z6, z7, nonNegativeInt3, nonNegativeInt4, z8, z9, z10, !z2 ? null : str);
    }

    static /* synthetic */ int indexOfElement$default(String str, String str2, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 0;
        }
        return indexOfElement(str, str2, i);
    }

    private static final int indexOfElement(String str, String str2, int i) {
        int length = str.length();
        while (i < length) {
            if (StringsKt.contains$default((CharSequence) str2, str.charAt(i), false, 2, (Object) null)) {
                return i;
            }
            i++;
        }
        return str.length();
    }
}
