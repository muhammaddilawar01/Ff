package okhttp3.internal.idn;

import androidx.constraintlayout.core.motion.utils.TypedValues;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.SourceDebugExtension;
import kotlin.ranges.IntProgression;
import kotlin.ranges.RangesKt;
import kotlin.text.CharsKt;
import kotlin.text.StringsKt;
import okio.Buffer;
import okio.ByteString;
import org.jetbrains.annotations.NotNull;
import org.jetbrains.annotations.Nullable;

/* JADX INFO: compiled from: Punycode.kt */
/* JADX INFO: loaded from: classes69.dex */
@Metadata(d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010 \n\u0002\b\u0004\bÆ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0015\u001a\u00020\u0005J(\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0015\u001a\u00020\u00052\u0006\u0010\u0018\u001a\u00020\r2\u0006\u0010\u0019\u001a\u00020\r2\u0006\u0010\u001a\u001a\u00020\u001bH\u0002J\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0015\u001a\u00020\u0005J(\u0010\u001d\u001a\u00020\u00172\u0006\u0010\u0015\u001a\u00020\u00052\u0006\u0010\u0018\u001a\u00020\r2\u0006\u0010\u0019\u001a\u00020\r2\u0006\u0010\u001a\u001a\u00020\u001bH\u0002J \u0010\u001e\u001a\u00020\r2\u0006\u0010\u001f\u001a\u00020\r2\u0006\u0010 \u001a\u00020\r2\u0006\u0010!\u001a\u00020\u0017H\u0002J\u001c\u0010\"\u001a\u00020\u0017*\u00020\u00052\u0006\u0010\u0018\u001a\u00020\r2\u0006\u0010\u0019\u001a\u00020\rH\u0002J\"\u0010#\u001a\b\u0012\u0004\u0012\u00020\r0$*\u00020\u00052\u0006\u0010\u0018\u001a\u00020\r2\u0006\u0010\u0019\u001a\u00020\rH\u0002R\u0014\u0010\u0004\u001a\u00020\u0005X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u000e\u0010\f\u001a\u00020\rX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\rX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\rX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\rX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\rX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\rX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\rX\u0082T¢\u0006\u0002\n\u0000R\u0018\u0010%\u001a\u00020\r*\u00020\r8BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b&\u0010'¨\u0006("}, d2 = {"Lokhttp3/internal/idn/Punycode;", "", "<init>", "()V", "PREFIX_STRING", "", "getPREFIX_STRING", "()Ljava/lang/String;", "PREFIX", "Lokio/ByteString;", "getPREFIX", "()Lokio/ByteString;", "BASE", "", "TMIN", "TMAX", "SKEW", "DAMP", "INITIAL_BIAS", "INITIAL_N", "encode", TypedValues.Custom.S_STRING, "encodeLabel", "", "pos", "limit", "result", "Lokio/Buffer;", "decode", "decodeLabel", "adapt", "delta", "numpoints", "first", "requiresEncode", "codePoints", "", "punycodeDigit", "getPunycodeDigit", "(I)I", "okhttp"}, k = 1, mv = {2, 2, 0}, xi = 48)
@SourceDebugExtension({"SMAP\nPunycode.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Punycode.kt\nokhttp3/internal/idn/Punycode\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,329:1\n2393#2,14:330\n*S KotlinDebug\n*F\n+ 1 Punycode.kt\nokhttp3/internal/idn/Punycode\n*L\n108#1:330,14\n*E\n"})
public final class Punycode {
    private static final int BASE = 36;
    private static final int DAMP = 700;
    private static final int INITIAL_BIAS = 72;
    private static final int INITIAL_N = 128;
    private static final int SKEW = 38;
    private static final int TMAX = 26;
    private static final int TMIN = 1;

    @NotNull
    public static final Punycode INSTANCE = new Punycode();

    @NotNull
    private static final String PREFIX_STRING = "xn--";

    @NotNull
    private static final ByteString PREFIX = ByteString.INSTANCE.encodeUtf8("xn--");

    private Punycode() {
    }

    @NotNull
    public final String getPREFIX_STRING() {
        return PREFIX_STRING;
    }

    @NotNull
    public final ByteString getPREFIX() {
        return PREFIX;
    }

    @Nullable
    public final String encode(@NotNull String string) {
        int iIndexOf$default;
        Intrinsics.checkNotNullParameter(string, "string");
        int length = string.length();
        Buffer buffer = new Buffer();
        for (int i = 0; i < length; i = iIndexOf$default + 1) {
            iIndexOf$default = StringsKt.indexOf$default((CharSequence) string, '.', i, false, 4, (Object) null);
            if (iIndexOf$default == -1) {
                iIndexOf$default = length;
            }
            if (!encodeLabel(string, i, iIndexOf$default, buffer)) {
                return null;
            }
            if (iIndexOf$default >= length) {
                break;
            }
            buffer.writeByte(46);
        }
        return buffer.readUtf8();
    }

    private final boolean encodeLabel(String string, int pos, int limit, Buffer result) {
        int i;
        int i2;
        int i3 = 1;
        if (!requiresEncode(string, pos, limit)) {
            result.writeUtf8(string, pos, limit);
            return true;
        }
        result.write(PREFIX);
        List<Integer> listCodePoints = codePoints(string, pos, limit);
        Iterator<Integer> it = listCodePoints.iterator();
        int i4 = 0;
        while (true) {
            i = 128;
            if (!it.hasNext()) {
                break;
            }
            int iIntValue = it.next().intValue();
            if (iIntValue < 128) {
                result.writeByte(iIntValue);
                i4++;
            }
        }
        if (i4 > 0) {
            result.writeByte(45);
        }
        int iAdapt = 72;
        int i5 = i4;
        int i6 = 0;
        while (i5 < listCodePoints.size()) {
            Iterator<T> it2 = listCodePoints.iterator();
            if (!it2.hasNext()) {
                throw new NoSuchElementException();
            }
            Object next = it2.next();
            if (it2.hasNext()) {
                int iIntValue2 = ((Number) next).intValue();
                if (iIntValue2 < i) {
                    iIntValue2 = Integer.MAX_VALUE;
                }
                do {
                    Object next2 = it2.next();
                    int iIntValue3 = ((Number) next2).intValue();
                    if (iIntValue3 < i) {
                        iIntValue3 = Integer.MAX_VALUE;
                    }
                    if (iIntValue2 > iIntValue3) {
                        next = next2;
                        iIntValue2 = iIntValue3;
                    }
                } while (it2.hasNext());
            }
            int iIntValue4 = ((Number) next).intValue();
            int i7 = (iIntValue4 - i) * (i5 + 1);
            if (i6 > Integer.MAX_VALUE - i7) {
                return false;
            }
            int i8 = i6 + i7;
            Iterator<Integer> it3 = listCodePoints.iterator();
            while (it3.hasNext()) {
                int iIntValue5 = it3.next().intValue();
                if (iIntValue5 < iIntValue4) {
                    if (i8 == Integer.MAX_VALUE) {
                        return false;
                    }
                    i8++;
                } else if (iIntValue5 == iIntValue4) {
                    IntProgression intProgressionStep = RangesKt.step(RangesKt.until(36, Integer.MAX_VALUE), 36);
                    int first = intProgressionStep.getFirst();
                    int last = intProgressionStep.getLast();
                    int step = intProgressionStep.getStep();
                    if ((step > 0 && first <= last) || (step < 0 && last <= first)) {
                        i2 = i8;
                        while (true) {
                            if (first > iAdapt) {
                                i3 = first >= iAdapt + 26 ? 26 : first - iAdapt;
                            }
                            if (i2 < i3) {
                                break;
                            }
                            int i9 = i2 - i3;
                            int i10 = 36 - i3;
                            result.writeByte(getPunycodeDigit(i3 + (i9 % i10)));
                            i2 = i9 / i10;
                            if (first == last) {
                                break;
                            }
                            first += step;
                            i3 = 1;
                        }
                    } else {
                        i2 = i8;
                    }
                    result.writeByte(getPunycodeDigit(i2));
                    int i11 = i5 + 1;
                    iAdapt = adapt(i8, i11, i5 == i4);
                    i5 = i11;
                    i3 = 1;
                    i8 = 0;
                }
            }
            i6 = i8 + 1;
            i = iIntValue4 + 1;
            i3 = 1;
        }
        return true;
    }

    @Nullable
    public final String decode(@NotNull String string) {
        int iIndexOf$default;
        Intrinsics.checkNotNullParameter(string, "string");
        int length = string.length();
        Buffer buffer = new Buffer();
        for (int i = 0; i < length; i = iIndexOf$default + 1) {
            iIndexOf$default = StringsKt.indexOf$default((CharSequence) string, '.', i, false, 4, (Object) null);
            if (iIndexOf$default == -1) {
                iIndexOf$default = length;
            }
            if (!decodeLabel(string, i, iIndexOf$default, buffer)) {
                return null;
            }
            if (iIndexOf$default >= length) {
                break;
            }
            buffer.writeByte(46);
        }
        return buffer.readUtf8();
    }

    private final boolean decodeLabel(String string, int pos, int limit, Buffer result) {
        int i;
        int i2;
        int i3;
        if (!StringsKt.regionMatches(string, pos, PREFIX_STRING, 0, 4, true)) {
            result.writeUtf8(string, pos, limit);
            return true;
        }
        int i4 = pos + 4;
        ArrayList arrayList = new ArrayList();
        int iLastIndexOf$default = StringsKt.lastIndexOf$default((CharSequence) string, '-', limit, false, 4, (Object) null);
        char c = '0';
        char c2 = '[';
        char c3 = '{';
        if (iLastIndexOf$default >= i4) {
            while (i4 < iLastIndexOf$default) {
                int i5 = i4 + 1;
                char cCharAt = string.charAt(i4);
                if (('a' > cCharAt || cCharAt >= '{') && (('A' > cCharAt || cCharAt >= '[') && (('0' > cCharAt || cCharAt >= ':') && cCharAt != '-'))) {
                    return false;
                }
                arrayList.add(Integer.valueOf(cCharAt));
                i4 = i5;
            }
            i4++;
        }
        int i6 = 128;
        int iAdapt = 72;
        int i7 = 0;
        while (i4 < limit) {
            IntProgression intProgressionStep = RangesKt.step(RangesKt.until(36, Integer.MAX_VALUE), 36);
            int first = intProgressionStep.getFirst();
            int last = intProgressionStep.getLast();
            int step = intProgressionStep.getStep();
            if ((step > 0 && first <= last) || (step < 0 && last <= first)) {
                i = i7;
                int i8 = 1;
                while (i4 != limit) {
                    int i9 = i4 + 1;
                    char cCharAt2 = string.charAt(i4);
                    if ('a' <= cCharAt2 && cCharAt2 < c3) {
                        i2 = cCharAt2 - 'a';
                    } else if ('A' <= cCharAt2 && cCharAt2 < c2) {
                        i2 = cCharAt2 - 'A';
                    } else {
                        if (c > cCharAt2 || cCharAt2 >= ':') {
                            return false;
                        }
                        i2 = cCharAt2 - 22;
                    }
                    int i10 = i8;
                    int i11 = i2 * i10;
                    int i12 = i;
                    if (i12 > Integer.MAX_VALUE - i11) {
                        return false;
                    }
                    i = i12 + i11;
                    if (first <= iAdapt) {
                        i3 = 1;
                    } else {
                        i3 = first >= iAdapt + 26 ? 26 : first - iAdapt;
                    }
                    if (i2 >= i3) {
                        int i13 = 36 - i3;
                        if (i10 > Integer.MAX_VALUE / i13) {
                            return false;
                        }
                        i8 = i10 * i13;
                        if (first != last) {
                            first += step;
                            i4 = i9;
                            c = '0';
                            c2 = '[';
                            c3 = '{';
                        }
                    }
                    i4 = i9;
                }
                return false;
            }
            i = i7;
            iAdapt = adapt(i - i7, arrayList.size() + 1, i7 == 0);
            int size = i / (arrayList.size() + 1);
            if (i6 > Integer.MAX_VALUE - size) {
                return false;
            }
            i6 += size;
            int size2 = i % (arrayList.size() + 1);
            if (i6 > 1114111) {
                return false;
            }
            arrayList.add(size2, Integer.valueOf(i6));
            i7 = size2 + 1;
            c = '0';
            c2 = '[';
            c3 = '{';
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            result.writeUtf8CodePoint(((Number) it.next()).intValue());
        }
        return true;
    }

    private final int adapt(int delta, int numpoints, boolean first) {
        int i;
        if (first) {
            i = delta / 700;
        } else {
            i = delta / 2;
        }
        int i2 = i + (i / numpoints);
        int i3 = 0;
        while (i2 > 455) {
            i2 /= 35;
            i3 += 36;
        }
        return i3 + ((i2 * 36) / (i2 + 38));
    }

    private final boolean requiresEncode(String str, int i, int i2) {
        while (i < i2) {
            if (str.charAt(i) >= 128) {
                return true;
            }
            i++;
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v0, types: [char] */
    /* JADX WARN: Type inference failed for: r1v3 */
    /* JADX WARN: Type inference failed for: r1v6, types: [int] */
    private final List<Integer> codePoints(String str, int i, int i2) {
        ArrayList arrayList = new ArrayList();
        while (i < i2) {
            int iCharAt = str.charAt(i);
            ArrayList arrayList2 = arrayList;
            if (CharsKt.isSurrogate(iCharAt)) {
                int i3 = i + 1;
                char cCharAt = i3 < i2 ? str.charAt(i3) : (char) 0;
                if (Character.isLowSurrogate(iCharAt) || !Character.isLowSurrogate(cCharAt)) {
                    iCharAt = 63;
                } else {
                    iCharAt = 65536 + (((iCharAt & 1023) << 10) | (cCharAt & 1023));
                    i = i3;
                }
            }
            arrayList2.add(Integer.valueOf(iCharAt));
            i++;
        }
        return arrayList;
    }

    private final int getPunycodeDigit(int i) {
        if (i < 26) {
            return i + 97;
        }
        if (i < 36) {
            return i + 22;
        }
        throw new IllegalStateException(("unexpected digit: " + i).toString());
    }
}
