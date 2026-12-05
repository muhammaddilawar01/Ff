package com.jato.adb;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.Iterator;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;

/* JADX INFO: loaded from: classes84.dex */
final class AdbSession implements PortDiscovery.Listener {
    private static volatile /* synthetic */ int[] $SWITCH_TABLE$com$jato$adb$AdbSession$State;
    private static AdbSession instance;
    private final LocalAdb adb;
    private boolean autoConnect;
    private boolean busy;
    private boolean closing;
    private Endpoint connectEndpoint;
    private String detail;
    private final PortDiscovery discovery;
    private final Runnable heartbeat;
    private final ArrayList<Listener> listeners;
    private final StringBuilder log;
    private final Handler main;
    private int operation;
    private Endpoint pairEndpoint;
    private String pendingCode;
    private final SharedPreferences preferences;
    private String proof;
    private int searchGeneration;
    private volatile State state;
    private Future<?> task;
    private long verifiedAt;
    private final ExecutorService worker;

    interface Listener {
        void changed(AdbSession adbSession);
    }

    enum State {
        IDLE,
        SEARCHING,
        READY,
        FIND_PAIR,
        PAIRING,
        FIND_CONNECT,
        CONNECTING,
        CONNECTED,
        ERROR,
        CLOSING;

        /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
        public static State[] valuesCustom() {
            State[] stateArrValuesCustom = values();
            int length = stateArrValuesCustom.length;
            State[] stateArr = new State[length];
            System.arraycopy(stateArrValuesCustom, 0, stateArr, 0, length);
            return stateArr;
        }
    }

    static /* synthetic */ int[] $SWITCH_TABLE$com$jato$adb$AdbSession$State() {
        int[] iArr = $SWITCH_TABLE$com$jato$adb$AdbSession$State;
        if (iArr != null) {
            return iArr;
        }
        int[] iArr2 = new int[State.valuesCustom().length];
        try {
            iArr2[State.CLOSING.ordinal()] = 10;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr2[State.CONNECTED.ordinal()] = 8;
        } catch (NoSuchFieldError unused2) {
        }
        try {
            iArr2[State.CONNECTING.ordinal()] = 7;
        } catch (NoSuchFieldError unused3) {
        }
        try {
            iArr2[State.ERROR.ordinal()] = 9;
        } catch (NoSuchFieldError unused4) {
        }
        try {
            iArr2[State.FIND_CONNECT.ordinal()] = 6;
        } catch (NoSuchFieldError unused5) {
        }
        try {
            iArr2[State.FIND_PAIR.ordinal()] = 4;
        } catch (NoSuchFieldError unused6) {
        }
        try {
            iArr2[State.IDLE.ordinal()] = 1;
        } catch (NoSuchFieldError unused7) {
        }
        try {
            iArr2[State.PAIRING.ordinal()] = 5;
        } catch (NoSuchFieldError unused8) {
        }
        try {
            iArr2[State.READY.ordinal()] = 3;
        } catch (NoSuchFieldError unused9) {
        }
        try {
            iArr2[State.SEARCHING.ordinal()] = 2;
        } catch (NoSuchFieldError unused10) {
        }
        $SWITCH_TABLE$com$jato$adb$AdbSession$State = iArr2;
        return iArr2;
    }

    static synchronized AdbSession get(Context context) {
        if (instance == null) {
            instance = new AdbSession(context.getApplicationContext());
        }
        return instance;
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Endpoint {
        final String host;
        final String key;
        final int port;

        Endpoint(String str, String str2, int i) {
            this.key = str;
            this.host = str2;
            this.port = i;
        }
    }

    private AdbSession(Context context) {
        Handler handler = new Handler(Looper.getMainLooper());
        this.main = handler;
        this.worker = Executors.newSingleThreadExecutor();
        this.listeners = new ArrayList<>();
        this.log = new StringBuilder();
        this.state = State.IDLE;
        this.detail = "Ative a depuração sem fio para começar.";
        this.proof = "A conexão será confirmada por uma resposta do Android.";
        this.heartbeat = new Runnable() { // from class: com.jato.adb.AdbSession.1
            @Override // java.lang.Runnable
            public void run() {
                if (!AdbSession.this.connected() || AdbSession.this.busy || AdbSession.this.closing) {
                    return;
                }
                AdbSession.this.verify();
            }
        };
        this.adb = new LocalAdb(context);
        this.preferences = context.getSharedPreferences("jato-adb-session", 0);
        this.discovery = new PortDiscovery(context, handler, this);
    }

    void addListener(Listener listener) {
        if (!this.listeners.contains(listener)) {
            this.listeners.add(listener);
        }
        listener.changed(this);
    }

    void removeListener(Listener listener) {
        this.listeners.remove(listener);
    }

    State state() {
        return this.state;
    }

    String detail() {
        return this.detail;
    }

    String proof() {
        return this.proof;
    }

    String log() {
        return this.log.toString();
    }

    boolean busy() {
        return this.busy || this.closing || this.state == State.FIND_PAIR || this.state == State.FIND_CONNECT;
    }

    boolean connected() {
        return this.state == State.CONNECTED;
    }

    boolean pairedBefore() {
        return this.preferences.getBoolean("paired", false);
    }

    boolean acceptsCode() {
        return (busy() || connected()) ? false : true;
    }

    String title() {
        switch ($SWITCH_TABLE$com$jato$adb$AdbSession$State()[this.state.ordinal()]) {
            case 2:
                return "Procurando o celular";
            case 3:
                return "Pronto para parear";
            case 4:
                return "Localizando o pareamento";
            case 5:
                return "Validando o código";
            case 6:
                return "Preparando a conexão";
            case 7:
                return "Conectando e verificando";
            case 8:
                return "Conectado e verificado";
            case 9:
                return "Conexão não confirmada";
            case 10:
                return "Desconectando";
            default:
                return "Desconectado";
        }
    }

    void search() {
        if (this.busy || this.closing || connected() || this.pendingCode != null) {
            return;
        }
        this.autoConnect = false;
        startDiscovery();
        set(State.SEARCHING, "Abra ‘Parear dispositivo com código’ nas configurações do Android.");
        final int i = this.searchGeneration;
        this.main.postDelayed(new Runnable() { // from class: com.jato.adb.AdbSession$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m255lambda$0$comjatoadbAdbSession(i);
            }
        }, 180000L);
    }

    /* JADX INFO: renamed from: lambda$0$com-jato-adb-AdbSession, reason: not valid java name */
    /* synthetic */ void m255lambda$0$comjatoadbAdbSession(int i) {
        if (i != this.searchGeneration || this.busy || connected()) {
            return;
        }
        stopDiscovery();
        set(State.IDLE, "A busca foi encerrada. Toque em Abrir pareamento para tentar novamente.");
    }

    void submit(String str) {
        if (this.busy || this.closing || connected() || this.state == State.FIND_PAIR || this.state == State.FIND_CONNECT) {
            return;
        }
        String strNormalizeCode = normalizeCode(str);
        if (strNormalizeCode == null) {
            set(State.ERROR, "Digite somente os 6 dígitos exibidos pelo Android.");
            return;
        }
        this.pendingCode = strNormalizeCode;
        this.autoConnect = false;
        this.verifiedAt = 0L;
        this.proof = "Aguardando a confirmação desta sessão.";
        this.discovery.start();
        final int i = this.operation + 1;
        this.operation = i;
        set(State.FIND_PAIR, "Mantenha a janela do código aberta. A busca é automática.");
        this.main.postDelayed(new Runnable() { // from class: com.jato.adb.AdbSession$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m256lambda$1$comjatoadbAdbSession(i);
            }
        }, 35000L);
        pairIfReady();
    }

    /* JADX INFO: renamed from: lambda$1$com-jato-adb-AdbSession, reason: not valid java name */
    /* synthetic */ void m256lambda$1$comjatoadbAdbSession(int i) {
        if (i == this.operation && this.state == State.FIND_PAIR) {
            this.pendingCode = null;
            stopDiscovery();
            set(State.ERROR, "O celular não anunciou o pareamento. Desative e ative a depuração sem fio, abra um novo código e tente novamente.");
        }
    }

    static String normalizeCode(String str) {
        if (str == null) {
            return null;
        }
        String strReplaceAll = str.replaceAll("[\\s\\u00a0]", "");
        if (strReplaceAll.matches("[0-9]{6}")) {
            return strReplaceAll;
        }
        return null;
    }

    private void pairIfReady() {
        final String str;
        final Endpoint endpoint;
        if (this.state != State.FIND_PAIR || (str = this.pendingCode) == null || (endpoint = this.pairEndpoint) == null || this.busy || this.closing) {
            return;
        }
        this.pendingCode = null;
        final int i = this.operation + 1;
        this.operation = i;
        this.busy = true;
        set(State.PAIRING, "Validando os 6 dígitos com o Android…");
        this.task = this.worker.submit(new Runnable() { // from class: com.jato.adb.AdbSession$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m262lambda$2$comjatoadbAdbSession(endpoint, str, i);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$2$com-jato-adb-AdbSession, reason: not valid java name */
    /* synthetic */ void m262lambda$2$comjatoadbAdbSession(Endpoint endpoint, String str, final int i) {
        try {
            this.adb.cancel();
            this.adb.pair(endpoint.host, endpoint.port, str);
            this.main.post(new Runnable() { // from class: com.jato.adb.AdbSession$$ExternalSyntheticLambda11
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m263lambda$3$comjatoadbAdbSession(i);
                }
            });
        } catch (Exception | LinkageError e) {
            failed(i, e, true);
        }
    }

    /* JADX INFO: renamed from: lambda$3$com-jato-adb-AdbSession, reason: not valid java name */
    /* synthetic */ void m263lambda$3$comjatoadbAdbSession(int i) {
        if (i != this.operation) {
            return;
        }
        this.busy = false;
        this.preferences.edit().putBoolean("paired", true).apply();
        append("Pareamento aceito pelo Android.");
        waitForConnection(false);
    }

    void reconnect() {
        if (busy() || connected()) {
            return;
        }
        if (pairedBefore()) {
            waitForConnection(true);
        } else {
            search();
        }
    }

    private void waitForConnection(boolean z) {
        this.pendingCode = null;
        this.verifiedAt = 0L;
        this.autoConnect = true;
        if (z) {
            startDiscovery();
        } else {
            this.discovery.start();
        }
        final int i = this.operation + 1;
        this.operation = i;
        set(State.FIND_CONNECT, "Pareamento salvo. Localizando a conexão automaticamente…");
        this.main.postDelayed(new Runnable() { // from class: com.jato.adb.AdbSession$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m264lambda$4$comjatoadbAdbSession(i);
            }
        }, 35000L);
        connectIfReady();
    }

    /* JADX INFO: renamed from: lambda$4$com-jato-adb-AdbSession, reason: not valid java name */
    /* synthetic */ void m264lambda$4$comjatoadbAdbSession(int i) {
        if (i == this.operation && this.state == State.FIND_CONNECT) {
            this.autoConnect = false;
            stopDiscovery();
            set(State.ERROR, "O pareamento foi salvo, mas a conexão não apareceu. Ative a depuração sem fio e toque em Reconectar.");
        }
    }

    private void connectIfReady() {
        final Endpoint endpoint;
        if (!this.autoConnect || (endpoint = this.connectEndpoint) == null || this.busy || this.closing) {
            return;
        }
        this.autoConnect = false;
        final int i = this.operation + 1;
        this.operation = i;
        this.busy = true;
        set(State.CONNECTING, "Confirmando uma resposta real deste celular…");
        this.task = this.worker.submit(new Runnable() { // from class: com.jato.adb.AdbSession$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m265lambda$5$comjatoadbAdbSession(endpoint, i);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$5$com-jato-adb-AdbSession, reason: not valid java name */
    /* synthetic */ void m265lambda$5$comjatoadbAdbSession(Endpoint endpoint, final int i) {
        try {
            this.adb.connect(endpoint.host, endpoint.port);
            final Probe probeVerify = this.adb.verify();
            this.main.post(new Runnable() { // from class: com.jato.adb.AdbSession$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m266lambda$6$comjatoadbAdbSession(i, probeVerify);
                }
            });
        } catch (Exception | LinkageError e) {
            failed(i, e, false);
        }
    }

    /* JADX INFO: renamed from: lambda$6$com-jato-adb-AdbSession, reason: not valid java name */
    /* synthetic */ void m266lambda$6$comjatoadbAdbSession(int i, Probe probe) {
        if (i != this.operation) {
            return;
        }
        this.busy = false;
        stopDiscovery();
        showVerified(probe);
    }

    private void showVerified(Probe probe) {
        this.verifiedAt = SystemClock.elapsedRealtime();
        this.proof = String.valueOf(probe.model) + " · Android " + probe.androidVersion + "\nResposta confirmada às " + time() + " · UID " + probe.uid;
        set(State.CONNECTED, "Seu celular respondeu. A sessão ADB está ativa.");
        this.main.removeCallbacks(this.heartbeat);
        this.main.postDelayed(this.heartbeat, 12000L);
    }

    void verify() {
        if (!connected() || this.busy || this.closing) {
            return;
        }
        final int i = this.operation + 1;
        this.operation = i;
        this.busy = true;
        Iterator it = new ArrayList(this.listeners).iterator();
        while (it.hasNext()) {
            ((Listener) it.next()).changed(this);
        }
        this.task = this.worker.submit(new Runnable() { // from class: com.jato.adb.AdbSession$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m267lambda$7$comjatoadbAdbSession(i);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$7$com-jato-adb-AdbSession, reason: not valid java name */
    /* synthetic */ void m267lambda$7$comjatoadbAdbSession(final int i) {
        try {
            final Probe probeVerify = this.adb.verify();
            this.main.post(new Runnable() { // from class: com.jato.adb.AdbSession$$ExternalSyntheticLambda13
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m268lambda$8$comjatoadbAdbSession(i, probeVerify);
                }
            });
        } catch (Exception | LinkageError e) {
            failed(i, e, false);
        }
    }

    /* JADX INFO: renamed from: lambda$8$com-jato-adb-AdbSession, reason: not valid java name */
    /* synthetic */ void m268lambda$8$comjatoadbAdbSession(int i, Probe probe) {
        if (i == this.operation) {
            this.busy = false;
            showVerified(probe);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void applyAsset(final String str, final String str2, final JatoAdb.AssetCallback assetCallback) {
        if (!connected()) {
            assetCallback.onError("Conecte o ADB antes de aplicar o arquivo.");
            return;
        }
        if (this.busy || this.closing) {
            assetCallback.onError("Aguarde a verificação atual e toque novamente.");
            return;
        }
        final int i = this.operation + 1;
        this.operation = i;
        this.busy = true;
        this.main.removeCallbacks(this.heartbeat);
        set(State.CONNECTED, "Aplicando o arquivo e conferindo o conteúdo…");
        this.task = this.worker.submit(new Runnable() { // from class: com.jato.adb.AdbSession$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m269lambda$9$comjatoadbAdbSession(str, str2, i, assetCallback);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$9$com-jato-adb-AdbSession, reason: not valid java name */
    /* synthetic */ void m269lambda$9$comjatoadbAdbSession(String str, String str2, final int i, final JatoAdb.AssetCallback assetCallback) {
        Probe probeVerify;
        try {
            this.adb.verify();
            final AdbFiles.Result resultApplyAsset = this.adb.applyAsset(str, str2);
            final Probe probeVerify2 = this.adb.verify();
            this.main.post(new Runnable() { // from class: com.jato.adb.AdbSession$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m257lambda$10$comjatoadbAdbSession(i, assetCallback, resultApplyAsset, probeVerify2);
                }
            });
        } catch (Exception | LinkageError e) {
            try {
                probeVerify = this.adb.verify();
            } catch (Exception | LinkageError unused) {
                probeVerify = null;
            }
            final Probe probe = probeVerify;
            if (probe == null) {
                failed(i, e, false);
            }
            this.main.post(new Runnable() { // from class: com.jato.adb.AdbSession$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m258lambda$11$comjatoadbAdbSession(i, probe, assetCallback, e);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$10$com-jato-adb-AdbSession, reason: not valid java name */
    /* synthetic */ void m257lambda$10$comjatoadbAdbSession(int i, JatoAdb.AssetCallback assetCallback, AdbFiles.Result result, Probe probe) {
        if (i != this.operation) {
            assetCallback.onError("A operação foi cancelada. Aplicação não confirmada.");
            return;
        }
        this.busy = false;
        append("Arquivo conferido: " + result.path + " | SHA-256 " + result.sha256);
        showVerified(probe);
        assetCallback.onSuccess(result.path, result.bytes, result.sha256);
    }

    /* JADX INFO: renamed from: lambda$11$com-jato-adb-AdbSession, reason: not valid java name */
    /* synthetic */ void m258lambda$11$comjatoadbAdbSession(int i, Probe probe, JatoAdb.AssetCallback assetCallback, Throwable th) {
        if (i == this.operation && probe != null) {
            this.busy = false;
            showVerified(probe);
        }
        assetCallback.onError("Arquivo não confirmado: " + diagnostic(th));
    }

    private static String diagnostic(Throwable th) {
        StringBuilder sb = new StringBuilder();
        int i = 0;
        while (th != null && i < 4) {
            if (i > 0) {
                sb.append(" / ");
            }
            sb.append(th.getClass().getSimpleName());
            if (th.getMessage() != null) {
                sb.append(": ");
                sb.append(th.getMessage().replaceAll("[0-9]{6}", "******"));
            }
            i++;
            th = th.getCause();
        }
        String string = sb.toString();
        return string.length() > 1200 ? string.substring(0, 1200) : string;
    }

    private void failed(final int i, final Throwable th, final boolean z) {
        this.adb.cancel();
        this.main.post(new Runnable() { // from class: com.jato.adb.AdbSession$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m259lambda$12$comjatoadbAdbSession(i, th, z);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$12$com-jato-adb-AdbSession, reason: not valid java name */
    /* synthetic */ void m259lambda$12$comjatoadbAdbSession(int i, Throwable th, boolean z) {
        String str;
        if (i != this.operation) {
            return;
        }
        this.busy = false;
        this.verifiedAt = 0L;
        this.pendingCode = null;
        this.autoConnect = false;
        this.main.removeCallbacks(this.heartbeat);
        stopDiscovery();
        if (th.getClass().getSimpleName().contains("PairingRequired") || th.getClass().getSimpleName().contains("Authentication")) {
            this.preferences.edit().putBoolean("paired", false).apply();
        }
        this.proof = "Não há uma conexão verificada neste momento.";
        if (th instanceof LinkageError) {
            str = "A biblioteca não foi carregada. Restaure o projeto e escolha Copiar bibliotecas.";
        } else if (z) {
            str = "O código não foi aceito ou expirou. Gere outro código e envie sem fechar a janela do Android.";
        } else {
            str = "A conexão não respondeu. Confira a depuração sem fio e tente Reconectar. Se necessário, faça um novo pareamento.";
        }
        append("Falha detalhada: " + diagnostic(th));
        set(State.ERROR, str.concat(z ? "" : " Veja o motivo em Ver registro da conexão."));
    }

    void disconnect() {
        if (this.closing) {
            return;
        }
        final int i = this.operation + 1;
        this.operation = i;
        this.closing = true;
        this.autoConnect = false;
        this.pendingCode = null;
        this.verifiedAt = 0L;
        this.main.removeCallbacks(this.heartbeat);
        stopDiscovery();
        Future<?> future = this.task;
        if (future != null) {
            future.cancel(true);
        }
        set(State.CLOSING, "Encerrando a sessão…");
        new Thread(new Runnable() { // from class: com.jato.adb.AdbSession$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m260lambda$13$comjatoadbAdbSession(i);
            }
        }, "JatoADB-close").start();
    }

    /* JADX INFO: renamed from: lambda$13$com-jato-adb-AdbSession, reason: not valid java name */
    /* synthetic */ void m260lambda$13$comjatoadbAdbSession(final int i) {
        this.adb.cancel();
        this.main.post(new Runnable() { // from class: com.jato.adb.AdbSession$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m261lambda$14$comjatoadbAdbSession(i);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$14$com-jato-adb-AdbSession, reason: not valid java name */
    /* synthetic */ void m261lambda$14$comjatoadbAdbSession(int i) {
        if (i != this.operation) {
            return;
        }
        this.closing = false;
        this.busy = false;
        this.proof = "Sessão encerrada. Você pode reconectar quando quiser.";
        set(State.IDLE, "O pareamento salvo foi preservado.");
    }

    void serviceUnavailable() {
        append("Notificação indisponível. O pareamento continua disponível em tela dividida.");
    }

    private void startDiscovery() {
        stopDiscovery();
        this.discovery.start();
    }

    private void stopDiscovery() {
        this.searchGeneration++;
        this.discovery.stop();
        this.pairEndpoint = null;
        this.connectEndpoint = null;
    }

    @Override // com.jato.adb.PortDiscovery.Listener
    public void found(boolean z, String str, String str2, int i) {
        Endpoint endpoint = new Endpoint(str, str2, i);
        if (z) {
            this.pairEndpoint = endpoint;
            if (this.state == State.SEARCHING || this.state == State.IDLE || this.state == State.ERROR) {
                set(State.READY, "Código disponível. Digite os 6 dígitos aqui ou na notificação.");
            }
            pairIfReady();
            return;
        }
        this.connectEndpoint = endpoint;
        connectIfReady();
    }

    @Override // com.jato.adb.PortDiscovery.Listener
    public void lost(String str) {
        Endpoint endpoint = this.pairEndpoint;
        if (endpoint != null && endpoint.key.equals(str)) {
            this.pairEndpoint = null;
            if (this.state == State.READY) {
                set(State.SEARCHING, "Abra a janela de pareamento para gerar um novo código.");
            }
        }
        Endpoint endpoint2 = this.connectEndpoint;
        if (endpoint2 == null || !endpoint2.key.equals(str)) {
            return;
        }
        this.connectEndpoint = null;
    }

    @Override // com.jato.adb.PortDiscovery.Listener
    public void problem(String str) {
        append(str);
    }

    private void set(State state, String str) {
        this.state = state;
        this.detail = str;
        append(title());
        Iterator it = new ArrayList(this.listeners).iterator();
        while (it.hasNext()) {
            ((Listener) it.next()).changed(this);
        }
    }

    private void append(String str) {
        StringBuilder sb = this.log;
        sb.append(time());
        sb.append("  ");
        sb.append(str);
        sb.append('\n');
        if (this.log.length() > 5000) {
            StringBuilder sb2 = this.log;
            sb2.delete(0, sb2.indexOf("\n", sb2.length() - 4000) + 1);
        }
    }

    private static String time() {
        return new SimpleDateFormat("HH:mm:ss", Locale.getDefault()).format(new Date());
    }
}
