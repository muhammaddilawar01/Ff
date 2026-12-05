package io.github.muntashirakon.adb;

import android.util.Log;
import java.io.Closeable;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.security.InvalidKeyException;
import java.security.KeyManagementException;
import java.security.NoSuchAlgorithmException;
import java.security.PrivateKey;
import java.security.cert.Certificate;
import java.security.interfaces.RSAPublicKey;
import java.util.Arrays;
import java.util.Objects;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLException;
import javax.net.ssl.SSLServerSocket;
import javax.net.ssl.SSLSocket;

/* JADX INFO: loaded from: classes84.dex */
public final class PairingConnectionCtx implements Closeable {
    private static volatile /* synthetic */ int[] $SWITCH_TABLE$io$github$muntashirakon$adb$PairingConnectionCtx$State = null;
    public static final String EXPORTED_KEY_LABEL = "adb-label\u0000";
    public static final int EXPORT_KEY_SIZE = 64;
    public static final String TAG = "PairingConnectionCtx";
    private volatile boolean mCancelled;
    private final String mHost;
    private DataInputStream mInputStream;
    private DataOutputStream mOutputStream;
    private PairingAuthCtx mPairingAuthCtx;
    private final PeerInfo mPeerInfo;
    private final int mPort;
    private final byte[] mPswd;
    private final Role mRole;
    private final SSLContext mSslContext;
    private State mState;
    private volatile Socket mTransportSocket;

    enum Role {
        Client,
        Server;

        /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
        public static Role[] valuesCustom() {
            Role[] roleArrValuesCustom = values();
            int length = roleArrValuesCustom.length;
            Role[] roleArr = new Role[length];
            System.arraycopy(roleArrValuesCustom, 0, roleArr, 0, length);
            return roleArr;
        }
    }

    private enum State {
        Ready,
        ExchangingMsgs,
        ExchangingPeerInfo,
        Stopped;

        /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
        public static State[] valuesCustom() {
            State[] stateArrValuesCustom = values();
            int length = stateArrValuesCustom.length;
            State[] stateArr = new State[length];
            System.arraycopy(stateArrValuesCustom, 0, stateArr, 0, length);
            return stateArr;
        }
    }

    static /* synthetic */ int[] $SWITCH_TABLE$io$github$muntashirakon$adb$PairingConnectionCtx$State() {
        int[] iArr = $SWITCH_TABLE$io$github$muntashirakon$adb$PairingConnectionCtx$State;
        if (iArr != null) {
            return iArr;
        }
        int[] iArr2 = new int[State.valuesCustom().length];
        try {
            iArr2[State.ExchangingMsgs.ordinal()] = 2;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr2[State.ExchangingPeerInfo.ordinal()] = 3;
        } catch (NoSuchFieldError unused2) {
        }
        try {
            iArr2[State.Ready.ordinal()] = 1;
        } catch (NoSuchFieldError unused3) {
        }
        try {
            iArr2[State.Stopped.ordinal()] = 4;
        } catch (NoSuchFieldError unused4) {
        }
        $SWITCH_TABLE$io$github$muntashirakon$adb$PairingConnectionCtx$State = iArr2;
        return iArr2;
    }

    public PairingConnectionCtx(String str, int i, byte[] bArr, KeyPair keyPair, String str2) throws NoSuchAlgorithmException, InvalidKeyException, KeyManagementException {
        this.mRole = Role.Client;
        this.mState = State.Ready;
        this.mHost = (String) Objects.requireNonNull(str);
        this.mPort = i;
        this.mPswd = (byte[]) Objects.requireNonNull(bArr);
        this.mPeerInfo = new PeerInfo((byte) 0, AndroidPubkey.encodeWithName((RSAPublicKey) keyPair.getPublicKey(), (String) Objects.requireNonNull(str2)));
        this.mSslContext = SslUtils.getSslContext(keyPair);
    }

    public PairingConnectionCtx(String str, int i, byte[] bArr, PrivateKey privateKey, Certificate certificate, String str2) throws NoSuchAlgorithmException, InvalidKeyException, KeyManagementException {
        this(str, i, bArr, new KeyPair((PrivateKey) Objects.requireNonNull(privateKey), (Certificate) Objects.requireNonNull(certificate)), str2);
    }

    public void start() throws IOException {
        if (this.mState != State.Ready) {
            throw new IOException("Connection is not ready yet.");
        }
        this.mState = State.ExchangingMsgs;
        setupTlsConnection();
        while (true) {
            int i = $SWITCH_TABLE$io$github$muntashirakon$adb$PairingConnectionCtx$State()[this.mState.ordinal()];
            if (i == 1) {
                break;
            }
            if (i != 2) {
                if (i == 3) {
                    if (!doExchangePeerInfo()) {
                        notifyResult();
                        throw new IOException("Could not exchange peer info.");
                    }
                    notifyResult();
                    return;
                }
                if (i == 4) {
                    break;
                }
            } else {
                if (!doExchangeMsgs()) {
                    notifyResult();
                    throw new IOException("Exchanging message wasn't successful.");
                }
                this.mState = State.ExchangingPeerInfo;
            }
        }
        throw new IOException("Connection closed with errors.");
    }

    private void notifyResult() {
        this.mState = State.Stopped;
    }

    private void setupTlsConnection() throws IOException {
        Socket socket;
        if (this.mRole == Role.Server) {
            socket = ((SSLServerSocket) this.mSslContext.getServerSocketFactory().createServerSocket(this.mPort)).accept();
        } else {
            socket = new Socket();
            this.mTransportSocket = socket;
            if (this.mCancelled) {
                throw new IOException("Pairing cancelled");
            }
            socket.connect(new InetSocketAddress(this.mHost, this.mPort), 8000);
        }
        this.mTransportSocket = socket;
        socket.setTcpNoDelay(true);
        socket.setSoTimeout(15000);
        if (this.mCancelled) {
            throw new IOException("Pairing cancelled");
        }
        SSLSocket sSLSocket = (SSLSocket) this.mSslContext.getSocketFactory().createSocket(socket, this.mHost, this.mPort, true);
        sSLSocket.setSoTimeout(15000);
        sSLSocket.startHandshake();
        Log.d(TAG, "Handshake succeeded.");
        this.mInputStream = new DataInputStream(sSLSocket.getInputStream());
        this.mOutputStream = new DataOutputStream(sSLSocket.getOutputStream());
        byte[] bArrExportKeyingMaterial = exportKeyingMaterial(sSLSocket, 64);
        byte[] bArr = this.mPswd;
        byte[] bArr2 = new byte[bArr.length + bArrExportKeyingMaterial.length];
        System.arraycopy(bArr, 0, bArr2, 0, bArr.length);
        System.arraycopy(bArrExportKeyingMaterial, 0, bArr2, this.mPswd.length, bArrExportKeyingMaterial.length);
        PairingAuthCtx pairingAuthCtxCreateAlice = PairingAuthCtx.createAlice(bArr2);
        if (pairingAuthCtxCreateAlice == null) {
            throw new IOException("Unable to create PairingAuthCtx.");
        }
        this.mPairingAuthCtx = pairingAuthCtxCreateAlice;
    }

    private byte[] exportKeyingMaterial(SSLSocket sSLSocket, int i) throws SSLException {
        Class<?> cls;
        try {
            if (SslUtils.isCustomConscrypt()) {
                cls = Class.forName("org.conscrypt.Conscrypt");
            } else {
                cls = Class.forName("com.android.org.conscrypt.Conscrypt");
            }
            return (byte[]) cls.getMethod("exportKeyingMaterial", SSLSocket.class, String.class, byte[].class, Integer.TYPE).invoke(null, sSLSocket, EXPORTED_KEY_LABEL, null, Integer.valueOf(i));
        } catch (SSLException e) {
            throw e;
        } catch (Throwable th) {
            throw new SSLException(th);
        }
    }

    private void writeHeader(PairingPacketHeader pairingPacketHeader, byte[] bArr) throws IOException {
        ByteBuffer byteBufferOrder = ByteBuffer.allocate(6).order(ByteOrder.BIG_ENDIAN);
        pairingPacketHeader.writeTo(byteBufferOrder);
        this.mOutputStream.write(byteBufferOrder.array());
        this.mOutputStream.write(bArr);
    }

    private PairingPacketHeader readHeader() throws IOException {
        byte[] bArr = new byte[6];
        this.mInputStream.readFully(bArr);
        return PairingPacketHeader.readFrom(ByteBuffer.wrap(bArr).order(ByteOrder.BIG_ENDIAN));
    }

    private PairingPacketHeader createHeader(byte b, int i) {
        return new PairingPacketHeader((byte) 1, b, i);
    }

    private boolean checkHeaderType(byte b, byte b2) {
        if (b == b2) {
            return true;
        }
        Log.e(TAG, "Unexpected header type (expected=" + ((int) b) + " actual=" + ((int) b2) + ")");
        return false;
    }

    private boolean doExchangeMsgs() throws IOException {
        byte[] msg = this.mPairingAuthCtx.getMsg();
        writeHeader(createHeader((byte) 0, msg.length), msg);
        PairingPacketHeader header = readHeader();
        if (header == null || !checkHeaderType((byte) 0, header.type)) {
            return false;
        }
        byte[] bArr = new byte[header.payloadSize];
        this.mInputStream.readFully(bArr);
        try {
            return this.mPairingAuthCtx.initCipher(bArr);
        } catch (Exception e) {
            Log.e(TAG, "Unable to initialize pairing cipher");
            throw ((IOException) new IOException().initCause(e));
        }
    }

    private boolean doExchangePeerInfo() throws IOException {
        ByteBuffer byteBufferOrder = ByteBuffer.allocate(8192).order(ByteOrder.BIG_ENDIAN);
        this.mPeerInfo.writeTo(byteBufferOrder);
        byte[] bArrEncrypt = this.mPairingAuthCtx.encrypt(byteBufferOrder.array());
        if (bArrEncrypt == null) {
            Log.e(TAG, "Failed to encrypt peer info");
            return false;
        }
        writeHeader(createHeader((byte) 1, bArrEncrypt.length), bArrEncrypt);
        PairingPacketHeader header = readHeader();
        if (header == null || !checkHeaderType((byte) 1, header.type)) {
            return false;
        }
        byte[] bArr = new byte[header.payloadSize];
        this.mInputStream.readFully(bArr);
        byte[] bArrDecrypt = this.mPairingAuthCtx.decrypt(bArr);
        if (bArrDecrypt == null) {
            Log.e(TAG, "Unsupported payload while decrypting peer info.");
            return false;
        }
        if (bArrDecrypt.length != 8192) {
            Log.e(TAG, "Got size=" + bArrDecrypt.length + " PeerInfo.size=8192");
            return false;
        }
        Log.d(TAG, PeerInfo.readFrom(ByteBuffer.wrap(bArrDecrypt)).toString());
        return true;
    }

    public void cancel() {
        this.mCancelled = true;
        Socket socket = this.mTransportSocket;
        if (socket != null) {
            try {
                socket.close();
            } catch (IOException unused) {
            }
        }
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        cancel();
        Arrays.fill(this.mPswd, (byte) 0);
        DataInputStream dataInputStream = this.mInputStream;
        if (dataInputStream != null) {
            try {
                dataInputStream.close();
            } catch (IOException unused) {
            }
        }
        DataOutputStream dataOutputStream = this.mOutputStream;
        if (dataOutputStream != null) {
            try {
                dataOutputStream.close();
            } catch (IOException unused2) {
            }
        }
        PairingAuthCtx pairingAuthCtx = this.mPairingAuthCtx;
        if (pairingAuthCtx != null) {
            pairingAuthCtx.destroy();
            this.mPairingAuthCtx = null;
        }
    }

    private static class PeerInfo {
        public static final byte ADB_DEVICE_GUID = 0;
        public static final byte ADB_RSA_PUB_KEY = 0;
        public static final int MAX_PEER_INFO_SIZE = 8192;
        private final byte[] data;
        private final byte type;

        public static PeerInfo readFrom(ByteBuffer byteBuffer) {
            byte b = byteBuffer.get();
            byte[] bArr = new byte[8191];
            byteBuffer.get(bArr);
            return new PeerInfo(b, bArr);
        }

        public PeerInfo(byte b, byte[] bArr) {
            byte[] bArr2 = new byte[8191];
            this.data = bArr2;
            this.type = b;
            System.arraycopy(bArr, 0, bArr2, 0, Math.min(bArr.length, 8191));
        }

        public void writeTo(ByteBuffer byteBuffer) {
            byteBuffer.put(this.type).put(this.data);
        }

        public String toString() {
            return "PeerInfo{type=" + ((int) this.type) + ", data=" + Arrays.toString(this.data) + '}';
        }
    }

    private static class PairingPacketHeader {
        public static final byte CURRENT_KEY_HEADER_VERSION = 1;
        public static final int MAX_PAYLOAD_SIZE = 16384;
        public static final byte MAX_SUPPORTED_KEY_HEADER_VERSION = 1;
        public static final byte MIN_SUPPORTED_KEY_HEADER_VERSION = 1;
        public static final byte PAIRING_PACKET_HEADER_SIZE = 6;
        public static final byte PEER_INFO = 1;
        public static final byte SPAKE2_MSG = 0;
        private final int payloadSize;
        private final byte type;
        private final byte version;

        public static PairingPacketHeader readFrom(ByteBuffer byteBuffer) {
            byte b = byteBuffer.get();
            byte b2 = byteBuffer.get();
            int i = byteBuffer.getInt();
            if (b < 1 || b > 1) {
                Log.e(PairingConnectionCtx.TAG, "PairingPacketHeader version mismatch (us=1 them=" + ((int) b) + ")");
                return null;
            }
            if (b2 != 0 && b2 != 1) {
                Log.e(PairingConnectionCtx.TAG, "Unknown PairingPacket type " + ((int) b2));
                return null;
            }
            if (i <= 0 || i > 16384) {
                Log.e(PairingConnectionCtx.TAG, "Header payload not within a safe payload size (size=" + i + ")");
                return null;
            }
            return new PairingPacketHeader(b, b2, i);
        }

        public PairingPacketHeader(byte b, byte b2, int i) {
            this.version = b;
            this.type = b2;
            this.payloadSize = i;
        }

        public void writeTo(ByteBuffer byteBuffer) {
            byteBuffer.put(this.version).put(this.type).putInt(this.payloadSize);
        }

        public String toString() {
            return "PairingPacketHeader{version=" + ((int) this.version) + ", type=" + ((int) this.type) + ", payloadSize=" + this.payloadSize + '}';
        }
    }
}
