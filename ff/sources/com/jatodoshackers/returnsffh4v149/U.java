package com.jatodoshackers.returnsffh4v149;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.concurrent.Callable;
import java.util.concurrent.FutureTask;
import java.util.concurrent.TimeUnit;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes88.dex */
public final class U {
    private static final long CACHE_MS = 30000;
    private static final String CONFIG_URL = "https://jatodosmods.com/wp-json/mkz-modules/v1/app-config";
    private static final String FALLBACK_URL = "https://jatodosmods.com/getkey/";
    private static volatile String cachedUrl = FALLBACK_URL;
    private static volatile long cachedAt = 0;

    private U() {
    }

    public static String getKeyUrl() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        String str = cachedUrl;
        if (str == null || str.length() <= 0 || jCurrentTimeMillis - cachedAt >= CACHE_MS) {
            FutureTask futureTask = new FutureTask(new Callable<String>() { // from class: com.jatodoshackers.returnsffh4v149.U.1
                @Override // java.util.concurrent.Callable
                public String call() throws Throwable {
                    ByteArrayOutputStream byteArrayOutputStream;
                    InputStream inputStream;
                    HttpURLConnection httpURLConnection;
                    Throwable th;
                    ByteArrayOutputStream byteArrayOutputStream2;
                    HttpURLConnection httpURLConnection2;
                    InputStream inputStream2 = null;
                    ByteArrayOutputStream byteArrayOutputStream3 = null;
                    try {
                        httpURLConnection = (HttpURLConnection) new URL("https://jatodosmods.com/wp-json/mkz-modules/v1/app-config?_=" + System.currentTimeMillis()).openConnection();
                        try {
                            httpURLConnection.setRequestMethod("GET");
                            httpURLConnection.setConnectTimeout(2200);
                            httpURLConnection.setReadTimeout(2200);
                            httpURLConnection.setUseCaches(false);
                            httpURLConnection.setRequestProperty("Accept", "application/json");
                            int responseCode = httpURLConnection.getResponseCode();
                            if (responseCode < 200 || responseCode >= 300) {
                                if (0 != 0) {
                                    try {
                                        inputStream2.close();
                                    } catch (Throwable th2) {
                                    }
                                }
                                if (0 != 0) {
                                    try {
                                        byteArrayOutputStream3.close();
                                    } catch (Throwable th3) {
                                    }
                                }
                                if (httpURLConnection != null) {
                                    httpURLConnection.disconnect();
                                }
                                return U.FALLBACK_URL;
                            }
                            inputStream = httpURLConnection.getInputStream();
                            try {
                                byteArrayOutputStream2 = new ByteArrayOutputStream();
                                try {
                                    byte[] bArr = new byte[8192];
                                    while (true) {
                                        int i = inputStream.read(bArr);
                                        if (i == -1) {
                                            break;
                                        }
                                        byteArrayOutputStream2.write(bArr, 0, i);
                                    }
                                    String strOptString = new JSONObject(new String(byteArrayOutputStream2.toByteArray(), "UTF-8")).optString("get_key_url", U.FALLBACK_URL);
                                    if (strOptString == null) {
                                        if (inputStream != null) {
                                            try {
                                                inputStream.close();
                                            } catch (Throwable th4) {
                                            }
                                        }
                                        if (byteArrayOutputStream2 != null) {
                                            try {
                                                byteArrayOutputStream2.close();
                                            } catch (Throwable th5) {
                                            }
                                        }
                                        if (httpURLConnection != null) {
                                            httpURLConnection.disconnect();
                                        }
                                        return U.FALLBACK_URL;
                                    }
                                    String strTrim = strOptString.trim();
                                    if (strTrim.length() == 0) {
                                        if (inputStream != null) {
                                            try {
                                                inputStream.close();
                                            } catch (Throwable th6) {
                                            }
                                        }
                                        if (byteArrayOutputStream2 != null) {
                                            try {
                                                byteArrayOutputStream2.close();
                                            } catch (Throwable th7) {
                                            }
                                        }
                                        if (httpURLConnection != null) {
                                            httpURLConnection.disconnect();
                                        }
                                        return U.FALLBACK_URL;
                                    }
                                    if (strTrim.startsWith("https://") || strTrim.startsWith("http://")) {
                                        if (inputStream != null) {
                                            try {
                                                inputStream.close();
                                            } catch (Throwable th8) {
                                            }
                                        }
                                        if (byteArrayOutputStream2 != null) {
                                            try {
                                                byteArrayOutputStream2.close();
                                            } catch (Throwable th9) {
                                            }
                                        }
                                        if (httpURLConnection != null) {
                                            httpURLConnection.disconnect();
                                        }
                                        return strTrim;
                                    }
                                    if (inputStream != null) {
                                        try {
                                            inputStream.close();
                                        } catch (Throwable th10) {
                                        }
                                    }
                                    if (byteArrayOutputStream2 != null) {
                                        try {
                                            byteArrayOutputStream2.close();
                                        } catch (Throwable th11) {
                                        }
                                    }
                                    if (httpURLConnection != null) {
                                        httpURLConnection.disconnect();
                                    }
                                    return U.FALLBACK_URL;
                                } catch (Throwable th12) {
                                    byteArrayOutputStream = byteArrayOutputStream2;
                                }
                            } catch (Throwable th13) {
                                th = th13;
                                byteArrayOutputStream2 = null;
                                httpURLConnection2 = httpURLConnection;
                            }
                        } catch (Throwable th14) {
                            th = th14;
                            byteArrayOutputStream2 = null;
                            inputStream = null;
                            httpURLConnection2 = httpURLConnection;
                        }
                    } catch (Throwable th15) {
                        byteArrayOutputStream = null;
                        inputStream = null;
                        httpURLConnection = null;
                    }
                    if (inputStream != null) {
                        try {
                            inputStream.close();
                        } catch (Throwable th16) {
                        }
                    }
                    if (byteArrayOutputStream != null) {
                        try {
                            byteArrayOutputStream.close();
                        } catch (Throwable th17) {
                        }
                    }
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                    }
                    return U.FALLBACK_URL;
                }
            });
            Thread thread = new Thread(futureTask, "JatoGetKeyUrl");
            thread.setDaemon(true);
            thread.start();
            try {
                String str2 = (String) futureTask.get(2800L, TimeUnit.MILLISECONDS);
                if (str2 != null && str2.length() > 0) {
                    cachedUrl = str2;
                    cachedAt = System.currentTimeMillis();
                    return str2;
                }
            } catch (Throwable th) {
                futureTask.cancel(true);
            }
            if (cachedUrl == null || cachedUrl.length() == 0) {
                cachedUrl = FALLBACK_URL;
            }
            cachedAt = System.currentTimeMillis();
            return cachedUrl;
        }
        return str;
    }
}
