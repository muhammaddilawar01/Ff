package com.jato.adb;

import android.content.Context;
import android.os.Build;
import io.github.muntashirakon.adb.AdbConnection;
import io.github.muntashirakon.adb.AdbInputStream;
import io.github.muntashirakon.adb.AdbStream;
import io.github.muntashirakon.adb.PairingConnectionCtx;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.net.SocketTimeoutException;
import java.nio.charset.StandardCharsets;
import java.util.LinkedHashSet;
import java.util.UUID;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes84.dex */
final class LocalAdb {
    private final Context context;
    private Identity identity;
    private final AtomicReference<AdbConnection> connection = new AtomicReference<>();
    private final AtomicReference<PairingConnectionCtx> pairing = new AtomicReference<>();
    private final AtomicInteger generation = new AtomicInteger();
    private final ScheduledExecutorService timer = Executors.newSingleThreadScheduledExecutor();

    LocalAdb(Context context) {
        this.context = context.getApplicationContext();
    }

    static boolean isLocal(String str) {
        if (str != null) {
            try {
                if (str.matches("[0-9a-fA-F:.%]+")) {
                    InetAddress byName = InetAddress.getByName(str);
                    return byName.isLoopbackAddress() || NetworkInterface.getByInetAddress(byName) != null;
                }
            } catch (Exception unused) {
            }
        }
        return false;
    }

    private Identity identity() throws Exception {
        if (this.identity == null) {
            this.identity = Identity.load(this.context);
        }
        return this.identity;
    }

    void pair(String str, int i, String str2) throws Exception {
        if (!isLocal(str)) {
            throw new IOException("Use o endereço deste celular ou 127.0.0.1.");
        }
        int i2 = this.generation.get();
        Identity identity = identity();
        final PairingConnectionCtx pairingConnectionCtx = new PairingConnectionCtx(str, i, str2.getBytes(StandardCharsets.UTF_8), identity.privateKey(), identity.certificate, "JATOADB");
        this.pairing.set(pairingConnectionCtx);
        ScheduledFuture<?> scheduledFutureSchedule = this.timer.schedule(new Runnable() { // from class: com.jato.adb.LocalAdb.1
            @Override // java.lang.Runnable
            public void run() {
                pairingConnectionCtx.cancel();
            }
        }, 25L, TimeUnit.SECONDS);
        try {
            if (i2 != this.generation.get()) {
                throw new InterruptedException("Cancelado");
            }
            pairingConnectionCtx.start();
            if (i2 != this.generation.get()) {
                throw new InterruptedException("Cancelado");
            }
            scheduledFutureSchedule.cancel(false);
            LocalAdb$$ExternalSyntheticBackportWithForwarding0.m(this.pairing, pairingConnectionCtx, null);
            pairingConnectionCtx.close();
        } catch (Throwable th) {
            scheduledFutureSchedule.cancel(false);
            LocalAdb$$ExternalSyntheticBackportWithForwarding0.m(this.pairing, pairingConnectionCtx, null);
            pairingConnectionCtx.close();
            throw th;
        }
    }

    void connect(String str, int i) throws Exception {
        AdbConnection adbConnection;
        if (!isLocal(str)) {
            throw new IOException("Use o endereço deste celular ou 127.0.0.1.");
        }
        int i2 = this.generation.get();
        close(this.connection.getAndSet(null));
        Identity identity = identity();
        LinkedHashSet<String> linkedHashSet = new LinkedHashSet();
        linkedHashSet.add("127.0.0.1");
        linkedHashSet.add(str);
        Exception e = null;
        for (String str2 : linkedHashSet) {
            if (i2 != this.generation.get() || Thread.currentThread().isInterrupted()) {
                throw new InterruptedException("Cancelado");
            }
            try {
                AdbConnection adbConnectionBuild = new AdbConnection.Builder(str2, i).setApi(Build.VERSION.SDK_INT).setDeviceName("JATOADB").setPrivateKey(identity.privateKey()).setCertificate(identity.certificate).build();
                try {
                    this.connection.set(adbConnectionBuild);
                    if (i2 != this.generation.get()) {
                        throw new InterruptedException("Cancelado");
                    }
                    if (!adbConnectionBuild.connect(12L, TimeUnit.SECONDS, true)) {
                        throw new SocketTimeoutException("O Android não confirmou a conexão ADB.");
                    }
                    if (i2 != this.generation.get()) {
                        throw new InterruptedException("Cancelado");
                    }
                    return;
                } catch (Exception e2) {
                    adbConnection = adbConnectionBuild;
                    e = e2;
                    LocalAdb$$ExternalSyntheticBackportWithForwarding0.m(this.connection, adbConnection, null);
                    close(adbConnection);
                    if (e instanceof InterruptedException) {
                        throw e;
                    }
                }
            } catch (Exception e3) {
                e = e3;
                adbConnection = null;
            }
        }
        throw new IOException("Não foi possível abrir a sessão ADB local na porta " + i, e);
    }

    AdbFiles.Result applyAsset(String str, String str2) throws Exception {
        final AdbConnection adbConnection = this.connection.get();
        if (adbConnection == null || !adbConnection.isConnectionEstablished()) {
            throw new IOException("Conecte o ADB antes de aplicar arquivos.");
        }
        AdbFiles.validateDestination(str2);
        if (str == null || str.isEmpty() || str.startsWith("/") || str.contains("..")) {
            throw new IOException("Informe o nome do arquivo na pasta assets.");
        }
        Throwable th = null;
        if (str2.contains("/Android/data/" + this.context.getPackageName() + "/")) {
            this.context.getExternalFilesDir(null);
        }
        final AtomicBoolean atomicBoolean = new AtomicBoolean();
        ScheduledFuture<?> scheduledFutureSchedule = this.timer.schedule(new Runnable() { // from class: com.jato.adb.LocalAdb$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m278lambda$0$comjatoadbLocalAdb(atomicBoolean, adbConnection);
            }
        }, 90L, TimeUnit.SECONDS);
        try {
            InputStream inputStreamOpen = this.context.getAssets().open(str);
            try {
                AdbFiles.Result resultApply = AdbFiles.apply(AdbFiles.remote(adbConnection), inputStreamOpen, str2);
                if (atomicBoolean.get() || adbConnection != this.connection.get()) {
                    throw new IOException("Conexão interrompida durante a transferência.");
                }
                if (inputStreamOpen != null) {
                    inputStreamOpen.close();
                }
                scheduledFutureSchedule.cancel(false);
                return resultApply;
            } catch (Throwable th2) {
                if (inputStreamOpen == null) {
                    throw th2;
                }
                inputStreamOpen.close();
                throw th2;
            }
        } catch (Throwable th3) {
            if (0 == 0) {
                throw th3;
            }
            if (null != th3) {
                try {
                    th.addSuppressed(th3);
                } catch (Throwable th4) {
                    scheduledFutureSchedule.cancel(false);
                    throw th4;
                }
            }
            throw null;
        }
    }

    /* JADX INFO: renamed from: lambda$0$com-jato-adb-LocalAdb, reason: not valid java name */
    /* synthetic */ void m278lambda$0$comjatoadbLocalAdb(AtomicBoolean atomicBoolean, AdbConnection adbConnection) {
        atomicBoolean.set(true);
        LocalAdb$$ExternalSyntheticBackportWithForwarding0.m(this.connection, adbConnection, null);
        close(adbConnection);
    }

    Probe verify() throws Exception {
        final AdbConnection adbConnection = this.connection.get();
        if (adbConnection == null || !adbConnection.isConnected() || !adbConnection.isConnectionEstablished()) {
            throw new IOException("Não há conexão ADB ativa.");
        }
        final AtomicBoolean atomicBoolean = new AtomicBoolean(false);
        ScheduledFuture<?> scheduledFutureSchedule = this.timer.schedule(new Runnable() { // from class: com.jato.adb.LocalAdb.2
            @Override // java.lang.Runnable
            public void run() {
                atomicBoolean.set(true);
                LocalAdb$$ExternalSyntheticBackportWithForwarding0.m(LocalAdb.this.connection, adbConnection, null);
                LocalAdb.close(adbConnection);
            }
        }, 10L, TimeUnit.SECONDS);
        try {
            String strReplace = UUID.randomUUID().toString().replace("-", "");
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            Throwable th = null;
            try {
                AdbStream adbStreamOpen = adbConnection.open(Probe.command(strReplace));
                try {
                    AdbInputStream adbInputStreamOpenInputStream = adbStreamOpen.openInputStream();
                    try {
                        byte[] bArr = new byte[1024];
                        do {
                            int i = adbInputStreamOpenInputStream.read(bArr);
                            if (i != -1) {
                                byteArrayOutputStream.write(bArr, 0, i);
                            } else {
                                if (adbInputStreamOpenInputStream != null) {
                                    adbInputStreamOpenInputStream.close();
                                }
                                if (adbStreamOpen != null) {
                                    adbStreamOpen.close();
                                }
                                if (atomicBoolean.get() || this.connection.get() != adbConnection) {
                                    throw new IOException("A conexão caiu durante o teste.");
                                }
                                Probe probe = Probe.parse(new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8), strReplace);
                                scheduledFutureSchedule.cancel(false);
                                return probe;
                            }
                        } while (byteArrayOutputStream.size() <= 8192);
                        throw new IOException("Resposta ADB maior que o esperado.");
                    } catch (Throwable th2) {
                        if (adbInputStreamOpenInputStream == null) {
                            throw th2;
                        }
                        adbInputStreamOpenInputStream.close();
                        throw th2;
                    }
                } catch (Throwable th3) {
                    if (0 == 0) {
                        th = th3;
                    } else if (null != th3) {
                        th.addSuppressed(th3);
                    }
                    if (adbStreamOpen == null) {
                        throw th;
                    }
                    adbStreamOpen.close();
                    throw th;
                }
            } catch (Throwable th4) {
                if (0 == 0) {
                    throw th4;
                }
                if (null != th4) {
                    th.addSuppressed(th4);
                }
                throw null;
            }
        } catch (Throwable th5) {
            scheduledFutureSchedule.cancel(false);
            throw th5;
        }
    }

    void cancel() {
        this.generation.incrementAndGet();
        PairingConnectionCtx pairingConnectionCtx = this.pairing.get();
        if (pairingConnectionCtx != null) {
            pairingConnectionCtx.cancel();
        }
        close(this.connection.getAndSet(null));
    }

    void shutdown() {
        cancel();
        this.timer.shutdownNow();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void close(AdbConnection adbConnection) {
        if (adbConnection != null) {
            try {
                adbConnection.close();
            } catch (Exception unused) {
            }
        }
    }
}
