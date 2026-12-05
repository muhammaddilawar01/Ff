package com.google.android.gms.dynamite;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.os.IBinder;
import android.os.IInterface;
import android.os.RemoteException;
import android.os.SystemClock;
import android.util.Log;
import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import com.google.android.gms.common.annotation.KeepForSdk;
import com.google.android.gms.common.internal.Objects;
import com.google.android.gms.common.internal.Preconditions;
import com.google.android.gms.common.util.CrashUtils;
import com.google.android.gms.common.util.DynamiteApi;
import com.google.android.gms.dynamic.IObjectWrapper;
import com.google.android.gms.dynamic.ObjectWrapper;
import dalvik.system.DelegateLastClassLoader;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import javax.annotation.concurrent.GuardedBy;

/* JADX INFO: compiled from: com.google.android.gms:play-services-basement@@18.0.0 */
/* JADX INFO: loaded from: classes55.dex */
@KeepForSdk
public final class DynamiteModule {

    @Nullable
    @GuardedBy("DynamiteModule.class")
    private static Boolean zzb = null;

    @Nullable
    @GuardedBy("DynamiteModule.class")
    private static String zzc = null;

    @GuardedBy("DynamiteModule.class")
    private static boolean zzd = false;

    @GuardedBy("DynamiteModule.class")
    private static int zze = -1;

    @Nullable
    @GuardedBy("DynamiteModule.class")
    private static zzq zzj;

    @Nullable
    @GuardedBy("DynamiteModule.class")
    private static zzr zzk;
    private final Context zzi;
    private static final ThreadLocal<zzn> zzf = new ThreadLocal<>();
    private static final ThreadLocal<Long> zzg = new zzd();
    private static final VersionPolicy.IVersions zzh = new zze();

    @NonNull
    @KeepForSdk
    public static final VersionPolicy PREFER_REMOTE = new zzf();

    @NonNull
    @KeepForSdk
    public static final VersionPolicy PREFER_LOCAL = new zzg();

    @NonNull
    @KeepForSdk
    public static final VersionPolicy PREFER_REMOTE_VERSION_NO_FORCE_STAGING = new zzh();

    @NonNull
    @KeepForSdk
    public static final VersionPolicy PREFER_HIGHEST_OR_LOCAL_VERSION = new zzi();

    @NonNull
    @KeepForSdk
    public static final VersionPolicy PREFER_HIGHEST_OR_LOCAL_VERSION_NO_FORCE_STAGING = new zzj();

    @NonNull
    @KeepForSdk
    public static final VersionPolicy PREFER_HIGHEST_OR_REMOTE_VERSION = new zzk();

    @NonNull
    public static final VersionPolicy zza = new zzl();

    /* JADX INFO: compiled from: com.google.android.gms:play-services-basement@@18.0.0 */
    @DynamiteApi
    public static class DynamiteLoaderClassLoader {

        @Nullable
        @GuardedBy("DynamiteLoaderClassLoader.class")
        public static ClassLoader sClassLoader;
    }

    /* JADX INFO: compiled from: com.google.android.gms:play-services-basement@@18.0.0 */
    @KeepForSdk
    public static class LoadingException extends Exception {
        /* synthetic */ LoadingException(String str, zzp zzpVar) {
            super(str);
        }

        /* synthetic */ LoadingException(String str, Throwable th, zzp zzpVar) {
            super(str, th);
        }
    }

    /* JADX INFO: compiled from: com.google.android.gms:play-services-basement@@18.0.0 */
    public interface VersionPolicy {

        /* JADX INFO: compiled from: com.google.android.gms:play-services-basement@@18.0.0 */
        public interface IVersions {
            int zza(@NonNull Context context, @NonNull String str);

            int zzb(@NonNull Context context, @NonNull String str, boolean z) throws LoadingException;
        }

        /* JADX INFO: compiled from: com.google.android.gms:play-services-basement@@18.0.0 */
        public static class SelectionResult {

            @KeepForSdk
            public int localVersion = 0;

            @KeepForSdk
            public int remoteVersion = 0;

            @KeepForSdk
            public int selection = 0;
        }

        @NonNull
        @KeepForSdk
        SelectionResult selectModule(@NonNull Context context, @NonNull String str, @NonNull IVersions iVersions) throws LoadingException;
    }

    private DynamiteModule(Context context) {
        Preconditions.checkNotNull(context);
        this.zzi = context;
    }

    @KeepForSdk
    public static int getLocalVersion(@NonNull Context context, @NonNull String str) {
        try {
            ClassLoader classLoader = context.getApplicationContext().getClassLoader();
            StringBuilder sb = new StringBuilder(String.valueOf(str).length() + 61);
            sb.append("com.google.android.gms.dynamite.descriptors.");
            sb.append(str);
            sb.append(".ModuleDescriptor");
            Class<?> clsLoadClass = classLoader.loadClass(sb.toString());
            Field declaredField = clsLoadClass.getDeclaredField("MODULE_ID");
            Field declaredField2 = clsLoadClass.getDeclaredField("MODULE_VERSION");
            if (Objects.equal(declaredField.get(null), str)) {
                return declaredField2.getInt(null);
            }
            String strValueOf = String.valueOf(declaredField.get(null));
            StringBuilder sb2 = new StringBuilder(String.valueOf(strValueOf).length() + 51 + String.valueOf(str).length());
            sb2.append("Module descriptor id '");
            sb2.append(strValueOf);
            sb2.append("' didn't match expected id '");
            sb2.append(str);
            sb2.append("'");
            Log.e("DynamiteModule", sb2.toString());
            return 0;
        } catch (ClassNotFoundException unused) {
            StringBuilder sb3 = new StringBuilder(String.valueOf(str).length() + 45);
            sb3.append("Local module descriptor class for ");
            sb3.append(str);
            sb3.append(" not found.");
            Log.w("DynamiteModule", sb3.toString());
            return 0;
        } catch (Exception e) {
            String strValueOf2 = String.valueOf(e.getMessage());
            Log.e("DynamiteModule", strValueOf2.length() != 0 ? "Failed to load module descriptor class: ".concat(strValueOf2) : new String("Failed to load module descriptor class: "));
            return 0;
        }
    }

    @KeepForSdk
    public static int getRemoteVersion(@NonNull Context context, @NonNull String str) {
        return zza(context, str, false);
    }

    /* JADX WARN: Code duplicated, block: B:101:0x0222 A[Catch: all -> 0x022e, LoadingException -> 0x023b, RemoteException -> 0x023d, TryCatch #8 {RemoteException -> 0x023d, LoadingException -> 0x023b, all -> 0x022e, blocks: (B:30:0x00b3, B:34:0x00b9, B:36:0x00c0, B:37:0x00ea, B:41:0x00f0, B:43:0x00f8, B:45:0x00fc, B:46:0x0107, B:54:0x0116, B:56:0x011b, B:58:0x0142, B:60:0x014a, B:61:0x0151, B:62:0x015a, B:57:0x012f, B:65:0x015d, B:66:0x015e, B:67:0x0166, B:68:0x0167, B:69:0x016f, B:72:0x0172, B:73:0x0173, B:75:0x01a1, B:77:0x01a8, B:79:0x01b0, B:85:0x01e9, B:87:0x01ef, B:97:0x0210, B:98:0x0218, B:80:0x01bf, B:81:0x01c7, B:83:0x01ca, B:84:0x01da, B:99:0x0219, B:100:0x0221, B:101:0x0222, B:102:0x022a, B:105:0x022d, B:38:0x00eb, B:39:0x00ed, B:48:0x010a, B:52:0x0111, B:53:0x0115, B:31:0x00b4, B:32:0x00b6), top: B:162:0x00b3, inners: #0, #4, #5 }] */
    /* JADX WARN: Code duplicated, block: B:135:0x02a4 A[Catch: all -> 0x02f9, TryCatch #3 {all -> 0x02f9, blocks: (B:5:0x003a, B:9:0x0085, B:14:0x008d, B:17:0x0093, B:28:0x00af, B:107:0x022f, B:108:0x023a, B:110:0x023c, B:112:0x023e, B:113:0x0246, B:135:0x02a4, B:136:0x02bd, B:115:0x0248, B:117:0x025a, B:119:0x0265, B:121:0x026c, B:123:0x027b, B:133:0x029b, B:134:0x02a3, B:118:0x025f, B:137:0x02be, B:138:0x02f8), top: B:154:0x003a, inners: #8 }] */
    /* JADX WARN: Code duplicated, block: B:152:0x00eb A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:157:0x00b4 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:161:0x00af A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:17:0x0093 A[Catch: all -> 0x02f9, TRY_LEAVE, TryCatch #3 {all -> 0x02f9, blocks: (B:5:0x003a, B:9:0x0085, B:14:0x008d, B:17:0x0093, B:28:0x00af, B:107:0x022f, B:108:0x023a, B:110:0x023c, B:112:0x023e, B:113:0x0246, B:135:0x02a4, B:136:0x02bd, B:115:0x0248, B:117:0x025a, B:119:0x0265, B:121:0x026c, B:123:0x027b, B:133:0x029b, B:134:0x02a3, B:118:0x025f, B:137:0x02be, B:138:0x02f8), top: B:154:0x003a, inners: #8 }] */
    /* JADX WARN: Code duplicated, block: B:20:0x009b  */
    /* JADX WARN: Code duplicated, block: B:21:0x009f  */
    /* JADX WARN: Code duplicated, block: B:24:0x00a6  */
    /* JADX WARN: Code duplicated, block: B:27:0x00ad A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:34:0x00b9 A[Catch: all -> 0x022e, LoadingException -> 0x023b, RemoteException -> 0x023d, TRY_ENTER, TryCatch #8 {RemoteException -> 0x023d, LoadingException -> 0x023b, all -> 0x022e, blocks: (B:30:0x00b3, B:34:0x00b9, B:36:0x00c0, B:37:0x00ea, B:41:0x00f0, B:43:0x00f8, B:45:0x00fc, B:46:0x0107, B:54:0x0116, B:56:0x011b, B:58:0x0142, B:60:0x014a, B:61:0x0151, B:62:0x015a, B:57:0x012f, B:65:0x015d, B:66:0x015e, B:67:0x0166, B:68:0x0167, B:69:0x016f, B:72:0x0172, B:73:0x0173, B:75:0x01a1, B:77:0x01a8, B:79:0x01b0, B:85:0x01e9, B:87:0x01ef, B:97:0x0210, B:98:0x0218, B:80:0x01bf, B:81:0x01c7, B:83:0x01ca, B:84:0x01da, B:99:0x0219, B:100:0x0221, B:101:0x0222, B:102:0x022a, B:105:0x022d, B:38:0x00eb, B:39:0x00ed, B:48:0x010a, B:52:0x0111, B:53:0x0115, B:31:0x00b4, B:32:0x00b6), top: B:162:0x00b3, inners: #0, #4, #5 }] */
    /* JADX WARN: Code duplicated, block: B:36:0x00c0 A[Catch: all -> 0x022e, LoadingException -> 0x023b, RemoteException -> 0x023d, TryCatch #8 {RemoteException -> 0x023d, LoadingException -> 0x023b, all -> 0x022e, blocks: (B:30:0x00b3, B:34:0x00b9, B:36:0x00c0, B:37:0x00ea, B:41:0x00f0, B:43:0x00f8, B:45:0x00fc, B:46:0x0107, B:54:0x0116, B:56:0x011b, B:58:0x0142, B:60:0x014a, B:61:0x0151, B:62:0x015a, B:57:0x012f, B:65:0x015d, B:66:0x015e, B:67:0x0166, B:68:0x0167, B:69:0x016f, B:72:0x0172, B:73:0x0173, B:75:0x01a1, B:77:0x01a8, B:79:0x01b0, B:85:0x01e9, B:87:0x01ef, B:97:0x0210, B:98:0x0218, B:80:0x01bf, B:81:0x01c7, B:83:0x01ca, B:84:0x01da, B:99:0x0219, B:100:0x0221, B:101:0x0222, B:102:0x022a, B:105:0x022d, B:38:0x00eb, B:39:0x00ed, B:48:0x010a, B:52:0x0111, B:53:0x0115, B:31:0x00b4, B:32:0x00b6), top: B:162:0x00b3, inners: #0, #4, #5 }] */
    /* JADX WARN: Code duplicated, block: B:41:0x00f0 A[Catch: all -> 0x022e, LoadingException -> 0x023b, RemoteException -> 0x023d, TRY_ENTER, TryCatch #8 {RemoteException -> 0x023d, LoadingException -> 0x023b, all -> 0x022e, blocks: (B:30:0x00b3, B:34:0x00b9, B:36:0x00c0, B:37:0x00ea, B:41:0x00f0, B:43:0x00f8, B:45:0x00fc, B:46:0x0107, B:54:0x0116, B:56:0x011b, B:58:0x0142, B:60:0x014a, B:61:0x0151, B:62:0x015a, B:57:0x012f, B:65:0x015d, B:66:0x015e, B:67:0x0166, B:68:0x0167, B:69:0x016f, B:72:0x0172, B:73:0x0173, B:75:0x01a1, B:77:0x01a8, B:79:0x01b0, B:85:0x01e9, B:87:0x01ef, B:97:0x0210, B:98:0x0218, B:80:0x01bf, B:81:0x01c7, B:83:0x01ca, B:84:0x01da, B:99:0x0219, B:100:0x0221, B:101:0x0222, B:102:0x022a, B:105:0x022d, B:38:0x00eb, B:39:0x00ed, B:48:0x010a, B:52:0x0111, B:53:0x0115, B:31:0x00b4, B:32:0x00b6), top: B:162:0x00b3, inners: #0, #4, #5 }] */
    /* JADX WARN: Code duplicated, block: B:68:0x0167 A[Catch: all -> 0x022e, LoadingException -> 0x023b, RemoteException -> 0x023d, TryCatch #8 {RemoteException -> 0x023d, LoadingException -> 0x023b, all -> 0x022e, blocks: (B:30:0x00b3, B:34:0x00b9, B:36:0x00c0, B:37:0x00ea, B:41:0x00f0, B:43:0x00f8, B:45:0x00fc, B:46:0x0107, B:54:0x0116, B:56:0x011b, B:58:0x0142, B:60:0x014a, B:61:0x0151, B:62:0x015a, B:57:0x012f, B:65:0x015d, B:66:0x015e, B:67:0x0166, B:68:0x0167, B:69:0x016f, B:72:0x0172, B:73:0x0173, B:75:0x01a1, B:77:0x01a8, B:79:0x01b0, B:85:0x01e9, B:87:0x01ef, B:97:0x0210, B:98:0x0218, B:80:0x01bf, B:81:0x01c7, B:83:0x01ca, B:84:0x01da, B:99:0x0219, B:100:0x0221, B:101:0x0222, B:102:0x022a, B:105:0x022d, B:38:0x00eb, B:39:0x00ed, B:48:0x010a, B:52:0x0111, B:53:0x0115, B:31:0x00b4, B:32:0x00b6), top: B:162:0x00b3, inners: #0, #4, #5 }] */
    /* JADX WARN: Code duplicated, block: B:73:0x0173 A[Catch: all -> 0x022e, LoadingException -> 0x023b, RemoteException -> 0x023d, TryCatch #8 {RemoteException -> 0x023d, LoadingException -> 0x023b, all -> 0x022e, blocks: (B:30:0x00b3, B:34:0x00b9, B:36:0x00c0, B:37:0x00ea, B:41:0x00f0, B:43:0x00f8, B:45:0x00fc, B:46:0x0107, B:54:0x0116, B:56:0x011b, B:58:0x0142, B:60:0x014a, B:61:0x0151, B:62:0x015a, B:57:0x012f, B:65:0x015d, B:66:0x015e, B:67:0x0166, B:68:0x0167, B:69:0x016f, B:72:0x0172, B:73:0x0173, B:75:0x01a1, B:77:0x01a8, B:79:0x01b0, B:85:0x01e9, B:87:0x01ef, B:97:0x0210, B:98:0x0218, B:80:0x01bf, B:81:0x01c7, B:83:0x01ca, B:84:0x01da, B:99:0x0219, B:100:0x0221, B:101:0x0222, B:102:0x022a, B:105:0x022d, B:38:0x00eb, B:39:0x00ed, B:48:0x010a, B:52:0x0111, B:53:0x0115, B:31:0x00b4, B:32:0x00b6), top: B:162:0x00b3, inners: #0, #4, #5 }] */
    /* JADX WARN: Code duplicated, block: B:75:0x01a1 A[Catch: all -> 0x022e, LoadingException -> 0x023b, RemoteException -> 0x023d, TryCatch #8 {RemoteException -> 0x023d, LoadingException -> 0x023b, all -> 0x022e, blocks: (B:30:0x00b3, B:34:0x00b9, B:36:0x00c0, B:37:0x00ea, B:41:0x00f0, B:43:0x00f8, B:45:0x00fc, B:46:0x0107, B:54:0x0116, B:56:0x011b, B:58:0x0142, B:60:0x014a, B:61:0x0151, B:62:0x015a, B:57:0x012f, B:65:0x015d, B:66:0x015e, B:67:0x0166, B:68:0x0167, B:69:0x016f, B:72:0x0172, B:73:0x0173, B:75:0x01a1, B:77:0x01a8, B:79:0x01b0, B:85:0x01e9, B:87:0x01ef, B:97:0x0210, B:98:0x0218, B:80:0x01bf, B:81:0x01c7, B:83:0x01ca, B:84:0x01da, B:99:0x0219, B:100:0x0221, B:101:0x0222, B:102:0x022a, B:105:0x022d, B:38:0x00eb, B:39:0x00ed, B:48:0x010a, B:52:0x0111, B:53:0x0115, B:31:0x00b4, B:32:0x00b6), top: B:162:0x00b3, inners: #0, #4, #5 }] */
    /* JADX WARN: Code duplicated, block: B:77:0x01a8 A[Catch: all -> 0x022e, LoadingException -> 0x023b, RemoteException -> 0x023d, TryCatch #8 {RemoteException -> 0x023d, LoadingException -> 0x023b, all -> 0x022e, blocks: (B:30:0x00b3, B:34:0x00b9, B:36:0x00c0, B:37:0x00ea, B:41:0x00f0, B:43:0x00f8, B:45:0x00fc, B:46:0x0107, B:54:0x0116, B:56:0x011b, B:58:0x0142, B:60:0x014a, B:61:0x0151, B:62:0x015a, B:57:0x012f, B:65:0x015d, B:66:0x015e, B:67:0x0166, B:68:0x0167, B:69:0x016f, B:72:0x0172, B:73:0x0173, B:75:0x01a1, B:77:0x01a8, B:79:0x01b0, B:85:0x01e9, B:87:0x01ef, B:97:0x0210, B:98:0x0218, B:80:0x01bf, B:81:0x01c7, B:83:0x01ca, B:84:0x01da, B:99:0x0219, B:100:0x0221, B:101:0x0222, B:102:0x022a, B:105:0x022d, B:38:0x00eb, B:39:0x00ed, B:48:0x010a, B:52:0x0111, B:53:0x0115, B:31:0x00b4, B:32:0x00b6), top: B:162:0x00b3, inners: #0, #4, #5 }] */
    /* JADX WARN: Code duplicated, block: B:79:0x01b0 A[Catch: all -> 0x022e, LoadingException -> 0x023b, RemoteException -> 0x023d, TryCatch #8 {RemoteException -> 0x023d, LoadingException -> 0x023b, all -> 0x022e, blocks: (B:30:0x00b3, B:34:0x00b9, B:36:0x00c0, B:37:0x00ea, B:41:0x00f0, B:43:0x00f8, B:45:0x00fc, B:46:0x0107, B:54:0x0116, B:56:0x011b, B:58:0x0142, B:60:0x014a, B:61:0x0151, B:62:0x015a, B:57:0x012f, B:65:0x015d, B:66:0x015e, B:67:0x0166, B:68:0x0167, B:69:0x016f, B:72:0x0172, B:73:0x0173, B:75:0x01a1, B:77:0x01a8, B:79:0x01b0, B:85:0x01e9, B:87:0x01ef, B:97:0x0210, B:98:0x0218, B:80:0x01bf, B:81:0x01c7, B:83:0x01ca, B:84:0x01da, B:99:0x0219, B:100:0x0221, B:101:0x0222, B:102:0x022a, B:105:0x022d, B:38:0x00eb, B:39:0x00ed, B:48:0x010a, B:52:0x0111, B:53:0x0115, B:31:0x00b4, B:32:0x00b6), top: B:162:0x00b3, inners: #0, #4, #5 }] */
    /* JADX WARN: Code duplicated, block: B:80:0x01bf A[Catch: all -> 0x022e, LoadingException -> 0x023b, RemoteException -> 0x023d, TryCatch #8 {RemoteException -> 0x023d, LoadingException -> 0x023b, all -> 0x022e, blocks: (B:30:0x00b3, B:34:0x00b9, B:36:0x00c0, B:37:0x00ea, B:41:0x00f0, B:43:0x00f8, B:45:0x00fc, B:46:0x0107, B:54:0x0116, B:56:0x011b, B:58:0x0142, B:60:0x014a, B:61:0x0151, B:62:0x015a, B:57:0x012f, B:65:0x015d, B:66:0x015e, B:67:0x0166, B:68:0x0167, B:69:0x016f, B:72:0x0172, B:73:0x0173, B:75:0x01a1, B:77:0x01a8, B:79:0x01b0, B:85:0x01e9, B:87:0x01ef, B:97:0x0210, B:98:0x0218, B:80:0x01bf, B:81:0x01c7, B:83:0x01ca, B:84:0x01da, B:99:0x0219, B:100:0x0221, B:101:0x0222, B:102:0x022a, B:105:0x022d, B:38:0x00eb, B:39:0x00ed, B:48:0x010a, B:52:0x0111, B:53:0x0115, B:31:0x00b4, B:32:0x00b6), top: B:162:0x00b3, inners: #0, #4, #5 }] */
    /* JADX WARN: Code duplicated, block: B:82:0x01c8 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:83:0x01ca A[Catch: all -> 0x022e, LoadingException -> 0x023b, RemoteException -> 0x023d, TryCatch #8 {RemoteException -> 0x023d, LoadingException -> 0x023b, all -> 0x022e, blocks: (B:30:0x00b3, B:34:0x00b9, B:36:0x00c0, B:37:0x00ea, B:41:0x00f0, B:43:0x00f8, B:45:0x00fc, B:46:0x0107, B:54:0x0116, B:56:0x011b, B:58:0x0142, B:60:0x014a, B:61:0x0151, B:62:0x015a, B:57:0x012f, B:65:0x015d, B:66:0x015e, B:67:0x0166, B:68:0x0167, B:69:0x016f, B:72:0x0172, B:73:0x0173, B:75:0x01a1, B:77:0x01a8, B:79:0x01b0, B:85:0x01e9, B:87:0x01ef, B:97:0x0210, B:98:0x0218, B:80:0x01bf, B:81:0x01c7, B:83:0x01ca, B:84:0x01da, B:99:0x0219, B:100:0x0221, B:101:0x0222, B:102:0x022a, B:105:0x022d, B:38:0x00eb, B:39:0x00ed, B:48:0x010a, B:52:0x0111, B:53:0x0115, B:31:0x00b4, B:32:0x00b6), top: B:162:0x00b3, inners: #0, #4, #5 }] */
    /* JADX WARN: Code duplicated, block: B:84:0x01da A[Catch: all -> 0x022e, LoadingException -> 0x023b, RemoteException -> 0x023d, TryCatch #8 {RemoteException -> 0x023d, LoadingException -> 0x023b, all -> 0x022e, blocks: (B:30:0x00b3, B:34:0x00b9, B:36:0x00c0, B:37:0x00ea, B:41:0x00f0, B:43:0x00f8, B:45:0x00fc, B:46:0x0107, B:54:0x0116, B:56:0x011b, B:58:0x0142, B:60:0x014a, B:61:0x0151, B:62:0x015a, B:57:0x012f, B:65:0x015d, B:66:0x015e, B:67:0x0166, B:68:0x0167, B:69:0x016f, B:72:0x0172, B:73:0x0173, B:75:0x01a1, B:77:0x01a8, B:79:0x01b0, B:85:0x01e9, B:87:0x01ef, B:97:0x0210, B:98:0x0218, B:80:0x01bf, B:81:0x01c7, B:83:0x01ca, B:84:0x01da, B:99:0x0219, B:100:0x0221, B:101:0x0222, B:102:0x022a, B:105:0x022d, B:38:0x00eb, B:39:0x00ed, B:48:0x010a, B:52:0x0111, B:53:0x0115, B:31:0x00b4, B:32:0x00b6), top: B:162:0x00b3, inners: #0, #4, #5 }] */
    /* JADX WARN: Code duplicated, block: B:87:0x01ef A[Catch: all -> 0x022e, LoadingException -> 0x023b, RemoteException -> 0x023d, TRY_LEAVE, TryCatch #8 {RemoteException -> 0x023d, LoadingException -> 0x023b, all -> 0x022e, blocks: (B:30:0x00b3, B:34:0x00b9, B:36:0x00c0, B:37:0x00ea, B:41:0x00f0, B:43:0x00f8, B:45:0x00fc, B:46:0x0107, B:54:0x0116, B:56:0x011b, B:58:0x0142, B:60:0x014a, B:61:0x0151, B:62:0x015a, B:57:0x012f, B:65:0x015d, B:66:0x015e, B:67:0x0166, B:68:0x0167, B:69:0x016f, B:72:0x0172, B:73:0x0173, B:75:0x01a1, B:77:0x01a8, B:79:0x01b0, B:85:0x01e9, B:87:0x01ef, B:97:0x0210, B:98:0x0218, B:80:0x01bf, B:81:0x01c7, B:83:0x01ca, B:84:0x01da, B:99:0x0219, B:100:0x0221, B:101:0x0222, B:102:0x022a, B:105:0x022d, B:38:0x00eb, B:39:0x00ed, B:48:0x010a, B:52:0x0111, B:53:0x0115, B:31:0x00b4, B:32:0x00b6), top: B:162:0x00b3, inners: #0, #4, #5 }] */
    /* JADX WARN: Code duplicated, block: B:90:0x01fe  */
    /* JADX WARN: Code duplicated, block: B:91:0x0202  */
    /* JADX WARN: Code duplicated, block: B:94:0x0209  */
    /* JADX WARN: Code duplicated, block: B:97:0x0210 A[Catch: all -> 0x022e, LoadingException -> 0x023b, RemoteException -> 0x023d, TRY_ENTER, TryCatch #8 {RemoteException -> 0x023d, LoadingException -> 0x023b, all -> 0x022e, blocks: (B:30:0x00b3, B:34:0x00b9, B:36:0x00c0, B:37:0x00ea, B:41:0x00f0, B:43:0x00f8, B:45:0x00fc, B:46:0x0107, B:54:0x0116, B:56:0x011b, B:58:0x0142, B:60:0x014a, B:61:0x0151, B:62:0x015a, B:57:0x012f, B:65:0x015d, B:66:0x015e, B:67:0x0166, B:68:0x0167, B:69:0x016f, B:72:0x0172, B:73:0x0173, B:75:0x01a1, B:77:0x01a8, B:79:0x01b0, B:85:0x01e9, B:87:0x01ef, B:97:0x0210, B:98:0x0218, B:80:0x01bf, B:81:0x01c7, B:83:0x01ca, B:84:0x01da, B:99:0x0219, B:100:0x0221, B:101:0x0222, B:102:0x022a, B:105:0x022d, B:38:0x00eb, B:39:0x00ed, B:48:0x010a, B:52:0x0111, B:53:0x0115, B:31:0x00b4, B:32:0x00b6), top: B:162:0x00b3, inners: #0, #4, #5 }] */
    /* JADX WARN: Code duplicated, block: B:99:0x0219 A[Catch: all -> 0x022e, LoadingException -> 0x023b, RemoteException -> 0x023d, TryCatch #8 {RemoteException -> 0x023d, LoadingException -> 0x023b, all -> 0x022e, blocks: (B:30:0x00b3, B:34:0x00b9, B:36:0x00c0, B:37:0x00ea, B:41:0x00f0, B:43:0x00f8, B:45:0x00fc, B:46:0x0107, B:54:0x0116, B:56:0x011b, B:58:0x0142, B:60:0x014a, B:61:0x0151, B:62:0x015a, B:57:0x012f, B:65:0x015d, B:66:0x015e, B:67:0x0166, B:68:0x0167, B:69:0x016f, B:72:0x0172, B:73:0x0173, B:75:0x01a1, B:77:0x01a8, B:79:0x01b0, B:85:0x01e9, B:87:0x01ef, B:97:0x0210, B:98:0x0218, B:80:0x01bf, B:81:0x01c7, B:83:0x01ca, B:84:0x01da, B:99:0x0219, B:100:0x0221, B:101:0x0222, B:102:0x022a, B:105:0x022d, B:38:0x00eb, B:39:0x00ed, B:48:0x010a, B:52:0x0111, B:53:0x0115, B:31:0x00b4, B:32:0x00b6), top: B:162:0x00b3, inners: #0, #4, #5 }] */
    @NonNull
    @KeepForSdk
    public static DynamiteModule load(@NonNull Context context, @NonNull VersionPolicy versionPolicy, @NonNull String str) throws Throwable {
        long j;
        int i;
        Boolean bool;
        zzq zzqVarZzf;
        int iZze;
        IObjectWrapper iObjectWrapperZzh;
        DynamiteModule dynamiteModule;
        zzn zznVar;
        Cursor cursor;
        zzr zzrVar;
        zzn zznVar2;
        boolean z;
        Boolean boolValueOf;
        IObjectWrapper iObjectWrapperZze;
        Cursor cursor2;
        ThreadLocal<zzn> threadLocal = zzf;
        zzn zznVar3 = threadLocal.get();
        zzp zzpVar = null;
        zzn zznVar4 = new zzn(null);
        threadLocal.set(zznVar4);
        ThreadLocal<Long> threadLocal2 = zzg;
        Long l = threadLocal2.get();
        long jLongValue = l.longValue();
        try {
            threadLocal2.set(Long.valueOf(SystemClock.elapsedRealtime()));
            VersionPolicy.SelectionResult selectionResultSelectModule = versionPolicy.selectModule(context, str, zzh);
            int i2 = selectionResultSelectModule.localVersion;
            j = 0;
            try {
                int i3 = selectionResultSelectModule.remoteVersion;
                StringBuilder sb = new StringBuilder(String.valueOf(str).length() + 68 + String.valueOf(str).length());
                sb.append("Considering local module ");
                sb.append(str);
                sb.append(":");
                sb.append(i2);
                sb.append(" and remote module ");
                sb.append(str);
                sb.append(":");
                sb.append(i3);
                Log.i("DynamiteModule", sb.toString());
                int i4 = selectionResultSelectModule.selection;
                if (i4 != 0) {
                    if (i4 != -1) {
                        if (i4 == 1 || selectionResultSelectModule.remoteVersion != 0) {
                            if (i4 == -1) {
                                DynamiteModule dynamiteModuleZzc = zzc(context, str);
                                if (jLongValue == 0) {
                                    threadLocal2.remove();
                                } else {
                                    threadLocal2.set(l);
                                }
                                cursor2 = zznVar4.zza;
                                if (cursor2 != null) {
                                    cursor2.close();
                                }
                                threadLocal.set(zznVar3);
                                return dynamiteModuleZzc;
                            }
                            if (i4 == 1) {
                                StringBuilder sb2 = new StringBuilder(47);
                                sb2.append("VersionPolicy returned invalid code:");
                                sb2.append(i4);
                                throw new LoadingException(sb2.toString(), null);
                            }
                            try {
                                i = selectionResultSelectModule.remoteVersion;
                                try {
                                    synchronized (DynamiteModule.class) {
                                        bool = zzb;
                                    }
                                    if (bool != null) {
                                        throw new LoadingException("Failed to determine which loading route to use.", null);
                                    }
                                    if (bool.booleanValue()) {
                                        StringBuilder sb3 = new StringBuilder(String.valueOf(str).length() + 51);
                                        sb3.append("Selected remote version of ");
                                        sb3.append(str);
                                        sb3.append(", version >= ");
                                        sb3.append(i);
                                        Log.i("DynamiteModule", sb3.toString());
                                        synchronized (DynamiteModule.class) {
                                            zzrVar = zzk;
                                        }
                                        if (zzrVar != null) {
                                            throw new LoadingException("DynamiteLoaderV2 was not cached.", null);
                                        }
                                        zznVar2 = threadLocal.get();
                                        if (zznVar2 != null || zznVar2.zza == null) {
                                            throw new LoadingException("No result cursor", null);
                                        }
                                        Context applicationContext = context.getApplicationContext();
                                        Cursor cursor3 = zznVar2.zza;
                                        ObjectWrapper.wrap(null);
                                        synchronized (DynamiteModule.class) {
                                            z = zze >= 2;
                                            boolValueOf = Boolean.valueOf(z);
                                        }
                                        boolValueOf.getClass();
                                        if (z) {
                                            Log.v("DynamiteModule", "Dynamite loader version >= 2, using loadModule2NoCrashUtils");
                                            iObjectWrapperZze = zzrVar.zzf(ObjectWrapper.wrap(applicationContext), str, i, ObjectWrapper.wrap(cursor3));
                                        } else {
                                            Log.w("DynamiteModule", "Dynamite loader version < 2, falling back to loadModule2");
                                            iObjectWrapperZze = zzrVar.zze(ObjectWrapper.wrap(applicationContext), str, i, ObjectWrapper.wrap(cursor3));
                                        }
                                        Context context2 = (Context) ObjectWrapper.unwrap(iObjectWrapperZze);
                                        if (context2 == null) {
                                            throw new LoadingException("Failed to get module context", zzpVar);
                                        }
                                        dynamiteModule = new DynamiteModule(context2);
                                    } else {
                                        StringBuilder sb4 = new StringBuilder(String.valueOf(str).length() + 51);
                                        sb4.append("Selected remote version of ");
                                        sb4.append(str);
                                        sb4.append(", version >= ");
                                        sb4.append(i);
                                        Log.i("DynamiteModule", sb4.toString());
                                        zzqVarZzf = zzf(context);
                                        if (zzqVarZzf != null) {
                                            throw new LoadingException("Failed to create IDynamiteLoader.", null);
                                        }
                                        iZze = zzqVarZzf.zze();
                                        if (iZze >= 3) {
                                            zznVar = threadLocal.get();
                                            if (zznVar != null) {
                                                throw new LoadingException("No cached result cursor holder", null);
                                            }
                                            iObjectWrapperZzh = zzqVarZzf.zzi(ObjectWrapper.wrap(context), str, i, ObjectWrapper.wrap(zznVar.zza));
                                        } else if (iZze == 2) {
                                            Log.w("DynamiteModule", "IDynamite loader version = 2");
                                            iObjectWrapperZzh = zzqVarZzf.zzj(ObjectWrapper.wrap(context), str, i);
                                        } else {
                                            Log.w("DynamiteModule", "Dynamite loader version < 2, falling back to createModuleContext");
                                            iObjectWrapperZzh = zzqVarZzf.zzh(ObjectWrapper.wrap(context), str, i);
                                        }
                                        if (ObjectWrapper.unwrap(iObjectWrapperZzh) != null) {
                                            throw new LoadingException("Failed to load remote module.", null);
                                        }
                                        dynamiteModule = new DynamiteModule((Context) ObjectWrapper.unwrap(iObjectWrapperZzh));
                                    }
                                    if (jLongValue == 0) {
                                        threadLocal2.remove();
                                    } else {
                                        threadLocal2.set(l);
                                    }
                                    cursor = zznVar4.zza;
                                    if (cursor != null) {
                                        cursor.close();
                                    }
                                    threadLocal.set(zznVar3);
                                    return dynamiteModule;
                                } catch (RemoteException e) {
                                    throw new LoadingException("Failed to load remote module.", e, null);
                                } catch (LoadingException e2) {
                                    throw e2;
                                } catch (Throwable th) {
                                    CrashUtils.addDynamiteErrorToDropBox(context, th);
                                    throw new LoadingException("Failed to load remote module.", th, null);
                                }
                            } catch (LoadingException e3) {
                                String strValueOf = String.valueOf(e3.getMessage());
                                Log.w("DynamiteModule", strValueOf.length() != 0 ? "Failed to load remote module: ".concat(strValueOf) : new String("Failed to load remote module: "));
                                int i5 = selectionResultSelectModule.localVersion;
                                if (i5 == 0 || versionPolicy.selectModule(context, str, new zzo(i5, 0)).selection != -1) {
                                    throw new LoadingException("Remote load failed. No local fallback found.", e3, null);
                                }
                                DynamiteModule dynamiteModuleZzc2 = zzc(context, str);
                                if (jLongValue == 0) {
                                    zzg.remove();
                                } else {
                                    zzg.set(l);
                                }
                                Cursor cursor4 = zznVar4.zza;
                                if (cursor4 != null) {
                                    cursor4.close();
                                }
                                zzf.set(zznVar3);
                                return dynamiteModuleZzc2;
                            }
                        }
                    } else if (selectionResultSelectModule.localVersion != 0) {
                        i4 = -1;
                        if (i4 == 1) {
                        }
                        if (i4 == -1) {
                            DynamiteModule dynamiteModuleZzc3 = zzc(context, str);
                            if (jLongValue == 0) {
                                threadLocal2.remove();
                            } else {
                                threadLocal2.set(l);
                            }
                            cursor2 = zznVar4.zza;
                            if (cursor2 != null) {
                                cursor2.close();
                            }
                            threadLocal.set(zznVar3);
                            return dynamiteModuleZzc3;
                        }
                        if (i4 == 1) {
                            StringBuilder sb5 = new StringBuilder(47);
                            sb5.append("VersionPolicy returned invalid code:");
                            sb5.append(i4);
                            throw new LoadingException(sb5.toString(), null);
                        }
                        i = selectionResultSelectModule.remoteVersion;
                        synchronized (DynamiteModule.class) {
                            bool = zzb;
                            if (bool != null) {
                                throw new LoadingException("Failed to determine which loading route to use.", null);
                            }
                            if (bool.booleanValue()) {
                                StringBuilder sb6 = new StringBuilder(String.valueOf(str).length() + 51);
                                sb6.append("Selected remote version of ");
                                sb6.append(str);
                                sb6.append(", version >= ");
                                sb6.append(i);
                                Log.i("DynamiteModule", sb6.toString());
                                synchronized (DynamiteModule.class) {
                                    zzrVar = zzk;
                                    if (zzrVar != null) {
                                        throw new LoadingException("DynamiteLoaderV2 was not cached.", null);
                                    }
                                    zznVar2 = threadLocal.get();
                                    if (zznVar2 != null) {
                                    }
                                    throw new LoadingException("No result cursor", null);
                                }
                            }
                            StringBuilder sb7 = new StringBuilder(String.valueOf(str).length() + 51);
                            sb7.append("Selected remote version of ");
                            sb7.append(str);
                            sb7.append(", version >= ");
                            sb7.append(i);
                            Log.i("DynamiteModule", sb7.toString());
                            zzqVarZzf = zzf(context);
                            if (zzqVarZzf != null) {
                                throw new LoadingException("Failed to create IDynamiteLoader.", null);
                            }
                            iZze = zzqVarZzf.zze();
                            if (iZze >= 3) {
                                zznVar = threadLocal.get();
                                if (zznVar != null) {
                                    throw new LoadingException("No cached result cursor holder", null);
                                }
                                iObjectWrapperZzh = zzqVarZzf.zzi(ObjectWrapper.wrap(context), str, i, ObjectWrapper.wrap(zznVar.zza));
                            } else if (iZze == 2) {
                                Log.w("DynamiteModule", "IDynamite loader version = 2");
                                iObjectWrapperZzh = zzqVarZzf.zzj(ObjectWrapper.wrap(context), str, i);
                            } else {
                                Log.w("DynamiteModule", "Dynamite loader version < 2, falling back to createModuleContext");
                                iObjectWrapperZzh = zzqVarZzf.zzh(ObjectWrapper.wrap(context), str, i);
                            }
                            if (ObjectWrapper.unwrap(iObjectWrapperZzh) != null) {
                                throw new LoadingException("Failed to load remote module.", null);
                            }
                            dynamiteModule = new DynamiteModule((Context) ObjectWrapper.unwrap(iObjectWrapperZzh));
                            if (jLongValue == 0) {
                                threadLocal2.remove();
                            } else {
                                threadLocal2.set(l);
                            }
                            cursor = zznVar4.zza;
                            if (cursor != null) {
                                cursor.close();
                            }
                            threadLocal.set(zznVar3);
                            return dynamiteModule;
                        }
                    }
                }
                int i6 = selectionResultSelectModule.localVersion;
                int i7 = selectionResultSelectModule.remoteVersion;
                StringBuilder sb8 = new StringBuilder(String.valueOf(str).length() + 92);
                sb8.append("No acceptable module ");
                sb8.append(str);
                sb8.append(" found. Local version is ");
                sb8.append(i6);
                sb8.append(" and remote version is ");
                sb8.append(i7);
                sb8.append(".");
                throw new LoadingException(sb8.toString(), null);
            } catch (Throwable th2) {
                th = th2;
                if (jLongValue == j) {
                    zzg.remove();
                } else {
                    zzg.set(l);
                }
                Cursor cursor5 = zznVar4.zza;
                if (cursor5 != null) {
                    cursor5.close();
                }
                zzf.set(zznVar3);
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            j = 0;
        }
    }

    /* JADX WARN: Code duplicated, block: B:95:0x016a A[Catch: all -> 0x01d2, TRY_ENTER, TRY_LEAVE, TryCatch #9 {all -> 0x01d2, blocks: (B:3:0x0002, B:56:0x00d5, B:59:0x00dc, B:69:0x0103, B:91:0x015b, B:95:0x016a, B:120:0x01ca, B:121:0x01cd, B:115:0x01c1, B:63:0x00e3, B:65:0x00f5, B:67:0x00ff, B:66:0x00fa, B:125:0x01d1, B:4:0x0003, B:7:0x0008, B:8:0x0024, B:54:0x00d2, B:36:0x008e, B:39:0x0091, B:47:0x00aa, B:55:0x00d4, B:53:0x00b0), top: B:142:0x0002, inners: #1, #8 }] */
    public static int zza(@NonNull Context context, @NonNull String str, boolean z) {
        Throwable th;
        RemoteException remoteException;
        Cursor cursor;
        try {
            synchronized (DynamiteModule.class) {
                Boolean bool = zzb;
                Cursor cursor2 = null;
                if (bool == null) {
                    try {
                        Field declaredField = context.getApplicationContext().getClassLoader().loadClass(DynamiteLoaderClassLoader.class.getName()).getDeclaredField("sClassLoader");
                        synchronized (declaredField.getDeclaringClass()) {
                            try {
                                ClassLoader classLoader = (ClassLoader) declaredField.get(null);
                                if (classLoader != null) {
                                    if (classLoader == ClassLoader.getSystemClassLoader()) {
                                        bool = Boolean.FALSE;
                                    } else {
                                        try {
                                            zzd(classLoader);
                                        } catch (LoadingException unused) {
                                        }
                                        bool = Boolean.TRUE;
                                    }
                                } else if (zzd || Boolean.TRUE.equals(null)) {
                                    declaredField.set(null, ClassLoader.getSystemClassLoader());
                                    bool = Boolean.FALSE;
                                } else {
                                    try {
                                        int iZzb = zzb(context, str, z);
                                        String str2 = zzc;
                                        if (str2 != null && !str2.isEmpty()) {
                                            ClassLoader classLoaderZza = zzb.zza();
                                            if (classLoaderZza == null) {
                                                if (Build.VERSION.SDK_INT >= 29) {
                                                    String str3 = zzc;
                                                    Preconditions.checkNotNull(str3);
                                                    classLoaderZza = new DelegateLastClassLoader(str3, ClassLoader.getSystemClassLoader());
                                                } else {
                                                    String str4 = zzc;
                                                    Preconditions.checkNotNull(str4);
                                                    classLoaderZza = new zzc(str4, ClassLoader.getSystemClassLoader());
                                                }
                                            }
                                            zzd(classLoaderZza);
                                            declaredField.set(null, classLoaderZza);
                                            zzb = Boolean.TRUE;
                                            return iZzb;
                                        }
                                        return iZzb;
                                    } catch (LoadingException unused2) {
                                        declaredField.set(null, ClassLoader.getSystemClassLoader());
                                        bool = Boolean.FALSE;
                                    }
                                }
                                zzb = bool;
                            } catch (Throwable th2) {
                                throw th2;
                            }
                        }
                    } catch (ClassNotFoundException | IllegalAccessException | NoSuchFieldException e) {
                        String string = e.toString();
                        StringBuilder sb = new StringBuilder(string.length() + 30);
                        sb.append("Failed to load module via V2: ");
                        sb.append(string);
                        Log.w("DynamiteModule", sb.toString());
                        bool = Boolean.FALSE;
                    }
                }
                int iZzf = 0;
                if (bool.booleanValue()) {
                    try {
                        return zzb(context, str, z);
                    } catch (LoadingException e2) {
                        String strValueOf = String.valueOf(e2.getMessage());
                        Log.w("DynamiteModule", strValueOf.length() != 0 ? "Failed to retrieve remote module version: ".concat(strValueOf) : new String("Failed to retrieve remote module version: "));
                        return 0;
                    }
                }
                zzq zzqVarZzf = zzf(context);
                if (zzqVarZzf != null) {
                    try {
                        try {
                            int iZze = zzqVarZzf.zze();
                            if (iZze >= 3) {
                                zzn zznVar = zzf.get();
                                if (zznVar == null || (cursor = zznVar.zza) == null) {
                                    Cursor cursor3 = (Cursor) ObjectWrapper.unwrap(zzqVarZzf.zzk(ObjectWrapper.wrap(context), str, z, zzg.get().longValue()));
                                    if (cursor3 != null) {
                                        try {
                                            if (cursor3.moveToFirst()) {
                                                int i = cursor3.getInt(0);
                                                cursor2 = (i <= 0 || !zze(cursor3)) ? cursor3 : null;
                                                if (cursor2 != null) {
                                                    cursor2.close();
                                                }
                                                iZzf = i;
                                            } else {
                                                Log.w("DynamiteModule", "Failed to retrieve remote module version.");
                                                if (cursor3 != null) {
                                                    cursor3.close();
                                                }
                                            }
                                        } catch (RemoteException e3) {
                                            remoteException = e3;
                                            cursor2 = cursor3;
                                            String strValueOf2 = String.valueOf(remoteException.getMessage());
                                            Log.w("DynamiteModule", strValueOf2.length() != 0 ? "Failed to retrieve remote module version: ".concat(strValueOf2) : new String("Failed to retrieve remote module version: "));
                                            if (cursor2 != null) {
                                                cursor2.close();
                                            }
                                        } catch (Throwable th3) {
                                            th = th3;
                                            cursor2 = cursor3;
                                            if (cursor2 == null) {
                                                throw th;
                                            }
                                            cursor2.close();
                                            throw th;
                                        }
                                    } else {
                                        Log.w("DynamiteModule", "Failed to retrieve remote module version.");
                                        if (cursor3 != null) {
                                            cursor3.close();
                                        }
                                    }
                                } else {
                                    iZzf = cursor.getInt(0);
                                }
                            } else if (iZze == 2) {
                                Log.w("DynamiteModule", "IDynamite loader version = 2, no high precision latency measurement.");
                                iZzf = zzqVarZzf.zzg(ObjectWrapper.wrap(context), str, z);
                            } else {
                                Log.w("DynamiteModule", "IDynamite loader version < 2, falling back to getModuleVersion2");
                                iZzf = zzqVarZzf.zzf(ObjectWrapper.wrap(context), str, z);
                            }
                        } catch (RemoteException e4) {
                            remoteException = e4;
                        }
                    } catch (Throwable th4) {
                        th = th4;
                    }
                }
                return iZzf;
            }
        } catch (Throwable th5) {
            CrashUtils.addDynamiteErrorToDropBox(context, th5);
            throw th5;
        }
    }

    /* JADX WARN: Code duplicated, block: B:55:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:62:? A[SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v0 */
    /* JADX WARN: Type inference failed for: r1v1, types: [android.database.Cursor] */
    /* JADX WARN: Type inference failed for: r1v2 */
    /* JADX WARN: Type inference failed for: r1v3 */
    /* JADX WARN: Type inference failed for: r1v4 */
    /* JADX WARN: Type inference failed for: r1v5 */
    /* JADX WARN: Type inference failed for: r1v6 */
    /* JADX WARN: Type inference failed for: r1v7 */
    /* JADX WARN: Type inference failed for: r1v8 */
    private static int zzb(Context context, String str, boolean z) throws Throwable {
        Throwable th;
        Exception exc;
        ?? r1 = 0;
        ?? r2 = 0;
        ?? r3 = 0;
        ?? r4 = 0;
        try {
            try {
                boolean z2 = true;
                Cursor cursorQuery = context.getContentResolver().query(new Uri.Builder().scheme("content").authority("com.google.android.gms.chimera").path(true != z ? "api" : "api_force_staging").appendPath(str).appendQueryParameter("requestStartTime", String.valueOf(zzg.get().longValue())).build(), null, null, null, null);
                if (cursorQuery != null) {
                    try {
                        if (cursorQuery.moveToFirst()) {
                            boolean z3 = false;
                            int i = cursorQuery.getInt(0);
                            if (i > 0) {
                                synchronized (DynamiteModule.class) {
                                    zzc = cursorQuery.getString(2);
                                    int columnIndex = cursorQuery.getColumnIndex("loaderVersion");
                                    if (columnIndex >= 0) {
                                        zze = cursorQuery.getInt(columnIndex);
                                    }
                                    int columnIndex2 = cursorQuery.getColumnIndex("disableStandaloneDynamiteLoader");
                                    if (columnIndex2 >= 0) {
                                        if (cursorQuery.getInt(columnIndex2) == 0) {
                                            z2 = false;
                                        }
                                        zzd = z2;
                                        z3 = z2;
                                    }
                                }
                                if (zze(cursorQuery)) {
                                    cursorQuery = null;
                                }
                            }
                            if (z3) {
                                throw new LoadingException("forcing fallback to container DynamiteLoader impl", r3 == true ? 1 : 0);
                            }
                            if (cursorQuery != null) {
                                cursorQuery.close();
                            }
                            return i;
                        }
                    } catch (Exception e) {
                        exc = e;
                        if (exc instanceof LoadingException) {
                            throw exc;
                        }
                        throw new LoadingException("V2 version check failed", exc, r2 == true ? 1 : 0);
                    }
                }
                Log.w("DynamiteModule", "Failed to retrieve remote module version.");
                throw new LoadingException("Failed to connect to dynamite module ContentResolver.", r4 == true ? 1 : 0);
            } catch (Throwable th2) {
                th = th2;
                r1 = context;
                if (r1 != 0) {
                    throw th;
                }
                r1.close();
                throw th;
            }
        } catch (Exception e2) {
            exc = e2;
        } catch (Throwable th3) {
            th = th3;
            if (r1 != 0) {
                throw th;
            }
            r1.close();
            throw th;
        }
    }

    private static DynamiteModule zzc(Context context, String str) {
        String strValueOf = String.valueOf(str);
        Log.i("DynamiteModule", strValueOf.length() != 0 ? "Selected local version of ".concat(strValueOf) : new String("Selected local version of "));
        return new DynamiteModule(context.getApplicationContext());
    }

    @GuardedBy("DynamiteModule.class")
    private static void zzd(ClassLoader classLoader) throws LoadingException {
        zzr zzrVar;
        zzp zzpVar = null;
        try {
            Class[] clsArr = new Class[0];
            IBinder iBinder = (IBinder) classLoader.loadClass("com.google.android.gms.dynamiteloader.DynamiteLoaderV2").getConstructor(null).newInstance(null);
            if (iBinder == null) {
                zzrVar = null;
            } else {
                IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.dynamite.IDynamiteLoaderV2");
                zzrVar = iInterfaceQueryLocalInterface instanceof zzr ? (zzr) iInterfaceQueryLocalInterface : new zzr(iBinder);
            }
            zzk = zzrVar;
        } catch (ClassNotFoundException | IllegalAccessException | InstantiationException | NoSuchMethodException | InvocationTargetException e) {
            throw new LoadingException("Failed to instantiate dynamite loader", e, zzpVar);
        }
    }

    private static boolean zze(Cursor cursor) {
        zzn zznVar = zzf.get();
        if (zznVar == null || zznVar.zza != null) {
            return false;
        }
        zznVar.zza = cursor;
        return true;
    }

    @Nullable
    private static zzq zzf(Context context) {
        zzq zzqVar;
        synchronized (DynamiteModule.class) {
            zzq zzqVar2 = zzj;
            if (zzqVar2 != null) {
                return zzqVar2;
            }
            try {
                IBinder iBinder = (IBinder) context.createPackageContext("com.google.android.gms", 3).getClassLoader().loadClass("com.google.android.gms.chimera.container.DynamiteLoaderImpl").newInstance();
                if (iBinder == null) {
                    zzqVar = null;
                } else {
                    IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.dynamite.IDynamiteLoader");
                    zzqVar = iInterfaceQueryLocalInterface instanceof zzq ? (zzq) iInterfaceQueryLocalInterface : new zzq(iBinder);
                }
                if (zzqVar != null) {
                    zzj = zzqVar;
                    return zzqVar;
                }
            } catch (Exception e) {
                String strValueOf = String.valueOf(e.getMessage());
                Log.e("DynamiteModule", strValueOf.length() != 0 ? "Failed to load IDynamiteLoader from GmsCore: ".concat(strValueOf) : new String("Failed to load IDynamiteLoader from GmsCore: "));
            }
            return null;
        }
    }

    @NonNull
    @KeepForSdk
    public Context getModuleContext() {
        return this.zzi;
    }

    @NonNull
    @KeepForSdk
    public IBinder instantiate(@NonNull String str) throws LoadingException {
        try {
            return (IBinder) this.zzi.getClassLoader().loadClass(str).newInstance();
        } catch (ClassNotFoundException | IllegalAccessException | InstantiationException e) {
            String strValueOf = String.valueOf(str);
            throw new LoadingException(strValueOf.length() != 0 ? "Failed to instantiate module class: ".concat(strValueOf) : new String("Failed to instantiate module class: "), e, null);
        }
    }
}
