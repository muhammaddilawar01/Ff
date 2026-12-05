package com.jato.adb;

import android.content.Context;
import android.net.nsd.NsdManager;
import android.net.nsd.NsdServiceInfo;
import android.os.Build;
import android.os.Handler;
import java.net.InetAddress;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;

/* JADX INFO: loaded from: classes84.dex */
final class PortDiscovery {
    private NsdManager.ResolveListener active;
    private int generation;
    private final Listener listener;
    private final Handler main;
    private final NsdManager nsd;
    private int resolution;
    private boolean running;
    private final ArrayList<NsdManager.DiscoveryListener> searches = new ArrayList<>();
    private final ArrayDeque<Found> queue = new ArrayDeque<>();
    private final HashSet<String> present = new HashSet<>();

    interface Listener {
        void found(boolean z, String str, String str2, int i);

        void lost(String str);

        void problem(String str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Found {
        int attempts;
        final NsdServiceInfo info;
        final String key;
        final boolean pairing;

        Found(NsdServiceInfo nsdServiceInfo, boolean z) {
            this.info = nsdServiceInfo;
            this.pairing = z;
            this.key = (z ? "pair:" : "connect:") + nsdServiceInfo.getServiceName();
        }
    }

    PortDiscovery(Context context, Handler handler, Listener listener) {
        this.nsd = (NsdManager) context.getSystemService("servicediscovery");
        this.main = handler;
        this.listener = listener;
    }

    void start() {
        if (this.running) {
            return;
        }
        if (this.nsd == null) {
            this.listener.problem("A descoberta de rede não está disponível neste Android.");
            return;
        }
        this.running = true;
        int i = this.generation + 1;
        this.generation = i;
        search("_adb-tls-pairing._tcp.", true, i);
        search("_adb-tls-connect._tcp.", false, i);
    }

    /* JADX INFO: renamed from: com.jato.adb.PortDiscovery$1, reason: invalid class name */
    class AnonymousClass1 implements NsdManager.DiscoveryListener {
        private final /* synthetic */ boolean val$pairing;
        private final /* synthetic */ int val$token;

        @Override // android.net.nsd.NsdManager.DiscoveryListener
        public void onDiscoveryStarted(String str) {
        }

        @Override // android.net.nsd.NsdManager.DiscoveryListener
        public void onDiscoveryStopped(String str) {
        }

        @Override // android.net.nsd.NsdManager.DiscoveryListener
        public void onStopDiscoveryFailed(String str, int i) {
        }

        AnonymousClass1(int i, boolean z) {
            this.val$token = i;
            this.val$pairing = z;
        }

        @Override // android.net.nsd.NsdManager.DiscoveryListener
        public void onStartDiscoveryFailed(String str, final int i) {
            Handler handler = PortDiscovery.this.main;
            final int i2 = this.val$token;
            handler.post(new Runnable() { // from class: com.jato.adb.PortDiscovery$1$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m281lambda$0$comjatoadbPortDiscovery$1(i2, i);
                }
            });
        }

        /* JADX INFO: renamed from: lambda$0$com-jato-adb-PortDiscovery$1, reason: not valid java name */
        /* synthetic */ void m281lambda$0$comjatoadbPortDiscovery$1(int i, int i2) {
            if (i == PortDiscovery.this.generation && PortDiscovery.this.running) {
                PortDiscovery.this.listener.problem("Não foi possível iniciar a busca na rede (" + i2 + "). Desative e ative a depuração sem fio.");
            }
        }

        @Override // android.net.nsd.NsdManager.DiscoveryListener
        public void onServiceFound(final NsdServiceInfo nsdServiceInfo) {
            Handler handler = PortDiscovery.this.main;
            final int i = this.val$token;
            final boolean z = this.val$pairing;
            handler.post(new Runnable() { // from class: com.jato.adb.PortDiscovery$1$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m282lambda$1$comjatoadbPortDiscovery$1(i, nsdServiceInfo, z);
                }
            });
        }

        /* JADX INFO: renamed from: lambda$1$com-jato-adb-PortDiscovery$1, reason: not valid java name */
        /* synthetic */ void m282lambda$1$comjatoadbPortDiscovery$1(int i, NsdServiceInfo nsdServiceInfo, boolean z) {
            if (i == PortDiscovery.this.generation && PortDiscovery.this.running) {
                Found found = new Found(nsdServiceInfo, z);
                if (PortDiscovery.this.present.add(found.key)) {
                    PortDiscovery.this.queue.add(found);
                    PortDiscovery.this.resolveNext(i);
                }
            }
        }

        @Override // android.net.nsd.NsdManager.DiscoveryListener
        public void onServiceLost(final NsdServiceInfo nsdServiceInfo) {
            Handler handler = PortDiscovery.this.main;
            final int i = this.val$token;
            final boolean z = this.val$pairing;
            handler.post(new Runnable() { // from class: com.jato.adb.PortDiscovery$1$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m283lambda$2$comjatoadbPortDiscovery$1(i, nsdServiceInfo, z);
                }
            });
        }

        /* JADX INFO: renamed from: lambda$2$com-jato-adb-PortDiscovery$1, reason: not valid java name */
        /* synthetic */ void m283lambda$2$comjatoadbPortDiscovery$1(int i, NsdServiceInfo nsdServiceInfo, boolean z) {
            if (i == PortDiscovery.this.generation && PortDiscovery.this.running) {
                String str = new Found(nsdServiceInfo, z).key;
                PortDiscovery.this.present.remove(str);
                PortDiscovery.this.listener.lost(str);
            }
        }
    }

    private void search(String str, boolean z, int i) {
        AnonymousClass1 anonymousClass1 = new AnonymousClass1(i, z);
        this.searches.add(anonymousClass1);
        try {
            this.nsd.discoverServices(str, 1, anonymousClass1);
        } catch (RuntimeException unused) {
            this.listener.problem("Ative a depuração sem fio e permita o acesso do app à rede local.");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void resolveNext(final int i) {
        if (this.active == null && this.running && i == this.generation) {
            while (!this.queue.isEmpty() && !this.present.contains(this.queue.peek().key)) {
                this.queue.poll();
            }
            if (this.queue.isEmpty()) {
                return;
            }
            final Found foundPoll = this.queue.poll();
            final int i2 = this.resolution + 1;
            this.resolution = i2;
            final AnonymousClass2 anonymousClass2 = new AnonymousClass2(foundPoll, i, i2);
            this.active = anonymousClass2;
            try {
                this.nsd.resolveService(foundPoll.info, anonymousClass2);
            } catch (RuntimeException unused) {
                finishFailure(foundPoll, i, i2);
            }
            this.main.postDelayed(new Runnable() { // from class: com.jato.adb.PortDiscovery$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m279lambda$0$comjatoadbPortDiscovery(i, i2, anonymousClass2, foundPoll);
                }
            }, 9000L);
        }
    }

    /* JADX INFO: renamed from: com.jato.adb.PortDiscovery$2, reason: invalid class name */
    class AnonymousClass2 implements NsdManager.ResolveListener {
        private final /* synthetic */ Found val$found;
        private final /* synthetic */ int val$ticket;
        private final /* synthetic */ int val$token;

        AnonymousClass2(Found found, int i, int i2) {
            this.val$found = found;
            this.val$token = i;
            this.val$ticket = i2;
        }

        /* JADX INFO: renamed from: lambda$0$com-jato-adb-PortDiscovery$2, reason: not valid java name */
        /* synthetic */ void m284lambda$0$comjatoadbPortDiscovery$2(Found found, int i, int i2) {
            PortDiscovery.this.finishFailure(found, i, i2);
        }

        @Override // android.net.nsd.NsdManager.ResolveListener
        public void onResolveFailed(NsdServiceInfo nsdServiceInfo, int i) {
            Handler handler = PortDiscovery.this.main;
            final Found found = this.val$found;
            final int i2 = this.val$token;
            final int i3 = this.val$ticket;
            handler.post(new Runnable() { // from class: com.jato.adb.PortDiscovery$2$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m284lambda$0$comjatoadbPortDiscovery$2(found, i2, i3);
                }
            });
        }

        @Override // android.net.nsd.NsdManager.ResolveListener
        public void onServiceResolved(final NsdServiceInfo nsdServiceInfo) {
            Handler handler = PortDiscovery.this.main;
            final int i = this.val$token;
            final int i2 = this.val$ticket;
            final Found found = this.val$found;
            handler.post(new Runnable() { // from class: com.jato.adb.PortDiscovery$2$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m285lambda$1$comjatoadbPortDiscovery$2(i, i2, found, nsdServiceInfo);
                }
            });
        }

        /* JADX INFO: renamed from: lambda$1$com-jato-adb-PortDiscovery$2, reason: not valid java name */
        /* synthetic */ void m285lambda$1$comjatoadbPortDiscovery$2(int i, int i2, Found found, NsdServiceInfo nsdServiceInfo) {
            String strLocalHost;
            if (i == PortDiscovery.this.generation && i2 == PortDiscovery.this.resolution && PortDiscovery.this.running) {
                PortDiscovery.this.active = null;
                if (PortDiscovery.this.present.contains(found.key) && nsdServiceInfo.getPort() > 0 && nsdServiceInfo.getPort() <= 65535 && (strLocalHost = PortDiscovery.localHost(nsdServiceInfo)) != null) {
                    PortDiscovery.this.listener.found(found.pairing, found.key, strLocalHost, nsdServiceInfo.getPort());
                }
                PortDiscovery.this.resolveNext(i);
            }
        }
    }

    /* JADX INFO: renamed from: lambda$0$com-jato-adb-PortDiscovery, reason: not valid java name */
    /* synthetic */ void m279lambda$0$comjatoadbPortDiscovery(int i, int i2, NsdManager.ResolveListener resolveListener, Found found) {
        if (i == this.generation && i2 == this.resolution && this.active == resolveListener) {
            if (Build.VERSION.SDK_INT >= 34) {
                try {
                    this.nsd.stopServiceResolution(resolveListener);
                } catch (RuntimeException unused) {
                }
            }
            finishFailure(found, i, i2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void finishFailure(final Found found, final int i, int i2) {
        int i3;
        if (i == this.generation && i2 == (i3 = this.resolution) && this.running) {
            this.resolution = i3 + 1;
            this.active = null;
            int i4 = found.attempts + 1;
            found.attempts = i4;
            if (i4 <= 2 && this.present.contains(found.key)) {
                this.main.postDelayed(new Runnable() { // from class: com.jato.adb.PortDiscovery$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m280lambda$1$comjatoadbPortDiscovery(i, found);
                    }
                }, ((long) found.attempts) * 600);
            }
            resolveNext(i);
        }
    }

    /* JADX INFO: renamed from: lambda$1$com-jato-adb-PortDiscovery, reason: not valid java name */
    /* synthetic */ void m280lambda$1$comjatoadbPortDiscovery(int i, Found found) {
        if (i == this.generation && this.running && this.present.contains(found.key)) {
            this.queue.add(found);
            resolveNext(i);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String localHost(NsdServiceInfo nsdServiceInfo) {
        if (Build.VERSION.SDK_INT >= 34) {
            for (InetAddress inetAddress : nsdServiceInfo.getHostAddresses()) {
                if (LocalAdb.isLocal(inetAddress.getHostAddress())) {
                    return inetAddress.getHostAddress();
                }
            }
        }
        InetAddress host = nsdServiceInfo.getHost();
        if (host == null || !LocalAdb.isLocal(host.getHostAddress())) {
            return null;
        }
        return host.getHostAddress();
    }

    void stop() {
        this.running = false;
        this.generation++;
        this.resolution++;
        if (this.nsd != null) {
            Iterator<NsdManager.DiscoveryListener> it = this.searches.iterator();
            while (it.hasNext()) {
                try {
                    this.nsd.stopServiceDiscovery(it.next());
                } catch (RuntimeException unused) {
                }
            }
            if (this.active != null && Build.VERSION.SDK_INT >= 34) {
                try {
                    this.nsd.stopServiceResolution(this.active);
                } catch (RuntimeException unused2) {
                }
            }
        }
        this.active = null;
        this.searches.clear();
        this.queue.clear();
        this.present.clear();
    }
}
