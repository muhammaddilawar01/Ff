package com.jato.adb;

import io.github.muntashirakon.adb.AdbConnection;
import io.github.muntashirakon.adb.AdbOutputStream;
import io.github.muntashirakon.adb.AdbStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Locale;
import java.util.UUID;
import kotlin.UByte;

/* JADX INFO: loaded from: classes84.dex */
final class AdbFiles {

    interface Remote {
        String push(InputStream inputStream, String str, long[] jArr) throws Exception;

        String shell(String str) throws Exception;
    }

    AdbFiles() {
    }

    static final class Result {
        final long bytes;
        final String path;
        final String sha256;

        Result(String str, String str2, long j) {
            this.path = str;
            this.sha256 = str2;
            this.bytes = j;
        }
    }

    static Result apply(Remote remote, InputStream inputStream, String str) throws Exception {
        validateDestination(str);
        boolean z = false;
        String strSubstring = str.substring(0, str.lastIndexOf(47));
        String str2 = String.valueOf(strSubstring) + "/.jato-" + UUID.randomUUID().toString() + ".tmp";
        try {
            remote.shell("mkdir -p " + quote(strSubstring) + " && test ! -d " + quote(str));
            long[] jArr = new long[1];
            String strPush = remote.push(inputStream, str2, jArr);
            requireHash(remote.shell("sha256sum " + quote(str2)), strPush);
            remote.shell("mv -f " + quote(str2) + " " + quote(str));
            try {
                requireHash(remote.shell("sha256sum " + quote(str)), strPush);
                return new Result(str, strPush, jArr[0]);
            } catch (Throwable th) {
                th = th;
                z = true;
                if (!z) {
                    try {
                        remote.shell("rm -f " + quote(str2));
                    } catch (Exception unused) {
                    }
                }
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    static Remote remote(final AdbConnection adbConnection) {
        return new Remote() { // from class: com.jato.adb.AdbFiles.1
            @Override // com.jato.adb.AdbFiles.Remote
            public String shell(String str) throws Exception {
                return AdbFiles.shell(adbConnection, str);
            }

            @Override // com.jato.adb.AdbFiles.Remote
            public String push(InputStream inputStream, String str, long[] jArr) throws Exception {
                return AdbFiles.push(adbConnection, inputStream, str, jArr);
            }
        };
    }

    static void validateDestination(String str) {
        if (str != null && ((str.startsWith("/storage/emulated/0/") || str.startsWith("/sdcard/")) && !str.endsWith("/"))) {
            if (str.indexOf(0) < 0 && str.indexOf(10) < 0 && str.indexOf(13) < 0) {
                for (String str2 : str.split("/")) {
                    if (str2.equals("..")) {
                        throw new IllegalArgumentException("O destino não pode conter ..");
                    }
                }
                return;
            }
        }
        throw new IllegalArgumentException("Informe o caminho completo do arquivo no armazenamento do celular.");
    }

    static String quote(String str) {
        return "'" + str.replace("'", "'\"'\"'") + "'";
    }

    static void requireHash(String str, String str2) throws IOException {
        String strTrim = str.trim();
        if (!strTrim.matches("(?s)[a-fA-F0-9]{64}\\s+.*") || !strTrim.substring(0, 64).equalsIgnoreCase(str2)) {
            throw new IOException("A conferência SHA-256 do arquivo não passou. Aplicação não confirmada.");
        }
    }

    static String shell(AdbConnection adbConnection, String str) throws Exception {
        String strReplace = UUID.randomUUID().toString().replace("-", "");
        Throwable th = null;
        try {
            AdbStream adbStreamOpen = adbConnection.open("shell:( " + str + " ); jato_rc=$?; printf '\\nJATO_EXIT_" + strReplace + ":%s\\n' \"$jato_rc\"");
            try {
                String text = readText(adbStreamOpen.openInputStream(), 65536);
                if (adbStreamOpen != null) {
                    adbStreamOpen.close();
                }
                String strReplace2 = text.replace("\r", "");
                String str2 = "\nJATO_EXIT_" + strReplace + ":";
                int iLastIndexOf = strReplace2.lastIndexOf(str2);
                if (iLastIndexOf < 0) {
                    throw new IOException("O Android não confirmou o término do comando.");
                }
                String strTrim = strReplace2.substring(str2.length() + iLastIndexOf).trim();
                if (!strTrim.matches("[0-9]{1,3}")) {
                    throw new IOException("Código de saída ADB inválido.");
                }
                String strTrim2 = strReplace2.substring(0, iLastIndexOf).trim();
                if (strTrim.equals("0")) {
                    return strTrim2;
                }
                throw new IOException("Android retornou erro " + strTrim + ": " + strTrim2);
            } catch (Throwable th2) {
                if (adbStreamOpen == null) {
                    throw th2;
                }
                adbStreamOpen.close();
                throw th2;
            }
        } catch (Throwable th3) {
            if (0 == 0) {
                throw th3;
            }
            if (null != th3) {
                th.addSuppressed(th3);
            }
            throw null;
        }
    }

    private static String readText(InputStream inputStream, int i) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[4096];
        do {
            int i2 = inputStream.read(bArr);
            if (i2 != -1) {
                byteArrayOutputStream.write(bArr, 0, i2);
            } else {
                return new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8);
            }
        } while (byteArrayOutputStream.size() <= i);
        throw new IOException("Resposta ADB excedeu o limite.");
    }

    private static void header(OutputStream outputStream, String str, int i) throws IOException {
        outputStream.write(str.getBytes(StandardCharsets.US_ASCII));
        outputStream.write(new byte[]{(byte) i, (byte) (i >> 8), (byte) (i >> 16), (byte) (i >> 24)});
    }

    static String push(AdbConnection adbConnection, InputStream inputStream, String str, long[] jArr) throws Exception {
        int i;
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        Throwable th = null;
        try {
            AdbStream adbStreamOpen = adbConnection.open("sync:");
            try {
                AdbOutputStream adbOutputStreamOpenOutputStream = adbStreamOpen.openOutputStream();
                DataInputStream dataInputStream = new DataInputStream(adbStreamOpen.openInputStream());
                byte[] bytes = (String.valueOf(str) + ",33188").getBytes(StandardCharsets.UTF_8);
                if (bytes.length > 1024) {
                    throw new IOException("Caminho de destino muito longo.");
                }
                header(adbOutputStreamOpenOutputStream, "SEND", bytes.length);
                adbOutputStreamOpenOutputStream.write(bytes);
                byte[] bArr = new byte[65536];
                while (true) {
                    int i2 = inputStream.read(bArr);
                    if (i2 == -1) {
                        break;
                    }
                    if (i2 != 0) {
                        header(adbOutputStreamOpenOutputStream, "DATA", i2);
                        adbOutputStreamOpenOutputStream.write(bArr, 0, i2);
                        messageDigest.update(bArr, 0, i2);
                        jArr[0] = jArr[0] + ((long) i2);
                    }
                }
                header(adbOutputStreamOpenOutputStream, "DONE", (int) (System.currentTimeMillis() / 1000));
                adbOutputStreamOpenOutputStream.flush();
                byte[] bArr2 = new byte[4];
                dataInputStream.readFully(bArr2);
                int iReverseBytes = Integer.reverseBytes(dataInputStream.readInt());
                String str2 = new String(bArr2, StandardCharsets.US_ASCII);
                if (str2.equals("FAIL") && iReverseBytes >= 0 && iReverseBytes <= 65536) {
                    byte[] bArr3 = new byte[iReverseBytes];
                    dataInputStream.readFully(bArr3);
                    throw new IOException("O Android recusou o arquivo: " + new String(bArr3, StandardCharsets.UTF_8));
                }
                if (!str2.equals("OKAY")) {
                    throw new IOException("O Android não confirmou o recebimento do arquivo.");
                }
                if (adbStreamOpen != null) {
                    adbStreamOpen.close();
                }
                StringBuilder sb = new StringBuilder();
                for (byte b : messageDigest.digest()) {
                    sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b & UByte.MAX_VALUE)));
                }
                return sb.toString();
            } catch (Throwable th2) {
                if (adbStreamOpen == null) {
                    throw th2;
                }
                adbStreamOpen.close();
                throw th2;
            }
        } catch (Throwable th3) {
            if (0 == 0) {
                throw th3;
            }
            if (null != th3) {
                th.addSuppressed(th3);
            }
            throw null;
        }
    }
}
