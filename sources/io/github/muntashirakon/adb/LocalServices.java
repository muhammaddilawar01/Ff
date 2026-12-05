package io.github.muntashirakon.adb;

import android.text.TextUtils;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.Objects;

/* JADX INFO: loaded from: classes84.dex */
public class LocalServices {
    public static final int BACKUP = 14;
    public static final int CONNECT_JDWP = 10;
    public static final int FILE = 3;
    public static final int FRAMEBUFFER = 9;
    public static final int LOCAL_UNIX_SOCKET = 5;
    public static final int LOCAL_UNIX_SOCKET_ABSTRACT = 7;
    public static final int LOCAL_UNIX_SOCKET_FILE_SYSTEM = 8;
    public static final int LOCAL_UNIX_SOCKET_RESERVED = 6;
    public static final int REMOUNT = 2;
    public static final int RESTORE = 15;
    public static final int REVERSE = 13;
    static final int SERVICE_FIRST = 1;
    static final int SERVICE_LAST = 15;
    public static final int SHELL = 1;
    public static final int SYNC = 12;
    public static final int TCP_CONNECT = 4;
    public static final int TRACK_JDWP = 11;

    @Retention(RetentionPolicy.SOURCE)
    public @interface Services {
    }

    static String getServiceName(int i) {
        switch (i) {
            case 1:
                return "shell:";
            case 2:
                return "remount:";
            case 3:
                return "dev:";
            case 4:
                return "tcp:";
            case 5:
                return "local:";
            case 6:
                return "localreserved:";
            case 7:
                return "localabstract:";
            case 8:
                return "localfilesystem:";
            case 9:
                return "framebuffer:";
            case 10:
                return "jdwp:";
            case 11:
                return "track-jdwp";
            case 12:
                return "sync:";
            case 13:
                return "reverse:";
            case 14:
                return "backup:";
            case 15:
                return "restore:";
            default:
                throw new IllegalArgumentException("Invalid service: " + i);
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    static String getDestination(int i, String... strArr) {
        StringBuilder sb = new StringBuilder(getServiceName(i));
        int i2 = 0;
        switch (i) {
            case 1:
                int length = strArr.length;
                while (true) {
                    if (i2 >= length) {
                        break;
                    }
                    String str = strArr[i2];
                    if (str.contains("\"")) {
                        throw new IllegalArgumentException("Arguments for inline shell cannot contain double quotations.");
                    }
                    if (str.contains(" ")) {
                        sb.append("\"");
                        sb.append((String) Objects.requireNonNull(str));
                        sb.append("\"");
                    } else {
                        sb.append((String) Objects.requireNonNull(str));
                    }
                    i2++;
                }
                return sb.toString();
            case 2:
                sb.append(TextUtils.join(" ", strArr));
                return sb.toString();
            case 3:
                if (strArr.length == 0) {
                    throw new IllegalArgumentException("File name must be specified.");
                }
                if (strArr.length != 1) {
                    throw new IllegalArgumentException("Service expects exactly one argument, " + strArr.length + " supplied.");
                }
                sb.append((String) Objects.requireNonNull(strArr[0]));
                return sb.toString();
            case 4:
                if (strArr.length == 0) {
                    throw new IllegalArgumentException("Port number must be specified.");
                }
                if (strArr.length == 1) {
                    sb.append(strArr[0]);
                } else if (strArr.length == 2) {
                    sb.append((String) Objects.requireNonNull(strArr[0]));
                    sb.append(':');
                    sb.append((String) Objects.requireNonNull(strArr[1]));
                } else {
                    throw new IllegalArgumentException("Invalid number of arguments supplied.");
                }
                return sb.toString();
            case 5:
            case 6:
            case 7:
            case 8:
                if (strArr.length == 0) {
                    throw new IllegalArgumentException("Path must be specified.");
                }
                if (strArr.length != 1) {
                    throw new IllegalArgumentException("Service expects exactly one argument, " + strArr.length + " supplied.");
                }
                sb.append((String) Objects.requireNonNull(strArr[0]));
                return sb.toString();
            case 9:
            case 11:
            case 12:
            case 15:
                if (strArr.length != 0) {
                    throw new IllegalArgumentException("Service expects no arguments.");
                }
                return sb.toString();
            case 10:
                if (strArr.length == 0) {
                    throw new IllegalArgumentException("PID must be specified.");
                }
                if (strArr.length != 1) {
                    throw new IllegalArgumentException("Service expects exactly one argument, " + strArr.length + " supplied.");
                }
                sb.append((String) Objects.requireNonNull(strArr[0]));
                return sb.toString();
            case 13:
                if (strArr.length == 0) {
                    throw new IllegalArgumentException("Forward command must be specified.");
                }
                if (strArr.length != 1) {
                    throw new IllegalArgumentException("Service expects exactly one argument, " + strArr.length + " supplied.");
                }
                String str2 = strArr[0];
                if (str2 == null) {
                    throw new IllegalArgumentException("Forward command is empty");
                }
                if ("list-forward".equals(str2) || "killforward-all".equals(strArr[0]) || strArr[0].startsWith("forward:") || strArr[0].startsWith("killforward:")) {
                    sb.append(strArr[0]);
                    return sb.toString();
                }
                throw new IllegalArgumentException("Invalid forward command.");
            case 14:
                if (strArr.length == 0) {
                    throw new IllegalArgumentException("At least one package must be specified or use -shared/-all.");
                }
                sb.append(TextUtils.join(" ", strArr));
                return sb.toString();
            default:
                return sb.toString();
        }
    }
}
