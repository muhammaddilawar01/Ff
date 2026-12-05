###### Class org.bouncycastle.pqc.crypto.falcon.FalconKeyGen (org.bouncycastle.pqc.crypto.falcon.FalconKeyGen)
.class Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;
.super Ljava/lang/Object;


# static fields
.field private static final DEPTH_INT_FG:I = 0x4

.field private static final MAX_BL_LARGE:[I

.field private static final MAX_BL_SMALL:[I

.field private static final REV10:[S

.field private static final bitlength_avg:[I

.field private static final bitlength_std:[I

.field private static final gauss_1024_12289:[J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/16 v0, 0x400

    new-array v0, v0, [S

    fill-array-data v0, :array_34

    sput-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->REV10:[S

    const/16 v0, 0x1b

    new-array v0, v0, [J

    fill-array-data v0, :array_438

    sput-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->gauss_1024_12289:[J

    const/16 v0, 0xb

    new-array v1, v0, [I

    fill-array-data v1, :array_4a8

    sput-object v1, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->MAX_BL_SMALL:[I

    const/16 v1, 0xa

    new-array v1, v1, [I

    fill-array-data v1, :array_4c2

    sput-object v1, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->MAX_BL_LARGE:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_4da

    sput-object v1, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->bitlength_avg:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_4f4

    sput-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->bitlength_std:[I

    return-void

    nop

    :array_34
    .array-data 2
        0x0s
        0x200s
        0x100s
        0x300s
        0x80s
        0x280s
        0x180s
        0x380s
        0x40s
        0x240s
        0x140s
        0x340s
        0xc0s
        0x2c0s
        0x1c0s
        0x3c0s
        0x20s
        0x220s
        0x120s
        0x320s
        0xa0s
        0x2a0s
        0x1a0s
        0x3a0s
        0x60s
        0x260s
        0x160s
        0x360s
        0xe0s
        0x2e0s
        0x1e0s
        0x3e0s
        0x10s
        0x210s
        0x110s
        0x310s
        0x90s
        0x290s
        0x190s
        0x390s
        0x50s
        0x250s
        0x150s
        0x350s
        0xd0s
        0x2d0s
        0x1d0s
        0x3d0s
        0x30s
        0x230s
        0x130s
        0x330s
        0xb0s
        0x2b0s
        0x1b0s
        0x3b0s
        0x70s
        0x270s
        0x170s
        0x370s
        0xf0s
        0x2f0s
        0x1f0s
        0x3f0s
        0x8s
        0x208s
        0x108s
        0x308s
        0x88s
        0x288s
        0x188s
        0x388s
        0x48s
        0x248s
        0x148s
        0x348s
        0xc8s
        0x2c8s
        0x1c8s
        0x3c8s
        0x28s
        0x228s
        0x128s
        0x328s
        0xa8s
        0x2a8s
        0x1a8s
        0x3a8s
        0x68s
        0x268s
        0x168s
        0x368s
        0xe8s
        0x2e8s
        0x1e8s
        0x3e8s
        0x18s
        0x218s
        0x118s
        0x318s
        0x98s
        0x298s
        0x198s
        0x398s
        0x58s
        0x258s
        0x158s
        0x358s
        0xd8s
        0x2d8s
        0x1d8s
        0x3d8s
        0x38s
        0x238s
        0x138s
        0x338s
        0xb8s
        0x2b8s
        0x1b8s
        0x3b8s
        0x78s
        0x278s
        0x178s
        0x378s
        0xf8s
        0x2f8s
        0x1f8s
        0x3f8s
        0x4s
        0x204s
        0x104s
        0x304s
        0x84s
        0x284s
        0x184s
        0x384s
        0x44s
        0x244s
        0x144s
        0x344s
        0xc4s
        0x2c4s
        0x1c4s
        0x3c4s
        0x24s
        0x224s
        0x124s
        0x324s
        0xa4s
        0x2a4s
        0x1a4s
        0x3a4s
        0x64s
        0x264s
        0x164s
        0x364s
        0xe4s
        0x2e4s
        0x1e4s
        0x3e4s
        0x14s
        0x214s
        0x114s
        0x314s
        0x94s
        0x294s
        0x194s
        0x394s
        0x54s
        0x254s
        0x154s
        0x354s
        0xd4s
        0x2d4s
        0x1d4s
        0x3d4s
        0x34s
        0x234s
        0x134s
        0x334s
        0xb4s
        0x2b4s
        0x1b4s
        0x3b4s
        0x74s
        0x274s
        0x174s
        0x374s
        0xf4s
        0x2f4s
        0x1f4s
        0x3f4s
        0xcs
        0x20cs
        0x10cs
        0x30cs
        0x8cs
        0x28cs
        0x18cs
        0x38cs
        0x4cs
        0x24cs
        0x14cs
        0x34cs
        0xccs
        0x2ccs
        0x1ccs
        0x3ccs
        0x2cs
        0x22cs
        0x12cs
        0x32cs
        0xacs
        0x2acs
        0x1acs
        0x3acs
        0x6cs
        0x26cs
        0x16cs
        0x36cs
        0xecs
        0x2ecs
        0x1ecs
        0x3ecs
        0x1cs
        0x21cs
        0x11cs
        0x31cs
        0x9cs
        0x29cs
        0x19cs
        0x39cs
        0x5cs
        0x25cs
        0x15cs
        0x35cs
        0xdcs
        0x2dcs
        0x1dcs
        0x3dcs
        0x3cs
        0x23cs
        0x13cs
        0x33cs
        0xbcs
        0x2bcs
        0x1bcs
        0x3bcs
        0x7cs
        0x27cs
        0x17cs
        0x37cs
        0xfcs
        0x2fcs
        0x1fcs
        0x3fcs
        0x2s
        0x202s
        0x102s
        0x302s
        0x82s
        0x282s
        0x182s
        0x382s
        0x42s
        0x242s
        0x142s
        0x342s
        0xc2s
        0x2c2s
        0x1c2s
        0x3c2s
        0x22s
        0x222s
        0x122s
        0x322s
        0xa2s
        0x2a2s
        0x1a2s
        0x3a2s
        0x62s
        0x262s
        0x162s
        0x362s
        0xe2s
        0x2e2s
        0x1e2s
        0x3e2s
        0x12s
        0x212s
        0x112s
        0x312s
        0x92s
        0x292s
        0x192s
        0x392s
        0x52s
        0x252s
        0x152s
        0x352s
        0xd2s
        0x2d2s
        0x1d2s
        0x3d2s
        0x32s
        0x232s
        0x132s
        0x332s
        0xb2s
        0x2b2s
        0x1b2s
        0x3b2s
        0x72s
        0x272s
        0x172s
        0x372s
        0xf2s
        0x2f2s
        0x1f2s
        0x3f2s
        0xas
        0x20as
        0x10as
        0x30as
        0x8as
        0x28as
        0x18as
        0x38as
        0x4as
        0x24as
        0x14as
        0x34as
        0xcas
        0x2cas
        0x1cas
        0x3cas
        0x2as
        0x22as
        0x12as
        0x32as
        0xaas
        0x2aas
        0x1aas
        0x3aas
        0x6as
        0x26as
        0x16as
        0x36as
        0xeas
        0x2eas
        0x1eas
        0x3eas
        0x1as
        0x21as
        0x11as
        0x31as
        0x9as
        0x29as
        0x19as
        0x39as
        0x5as
        0x25as
        0x15as
        0x35as
        0xdas
        0x2das
        0x1das
        0x3das
        0x3as
        0x23as
        0x13as
        0x33as
        0xbas
        0x2bas
        0x1bas
        0x3bas
        0x7as
        0x27as
        0x17as
        0x37as
        0xfas
        0x2fas
        0x1fas
        0x3fas
        0x6s
        0x206s
        0x106s
        0x306s
        0x86s
        0x286s
        0x186s
        0x386s
        0x46s
        0x246s
        0x146s
        0x346s
        0xc6s
        0x2c6s
        0x1c6s
        0x3c6s
        0x26s
        0x226s
        0x126s
        0x326s
        0xa6s
        0x2a6s
        0x1a6s
        0x3a6s
        0x66s
        0x266s
        0x166s
        0x366s
        0xe6s
        0x2e6s
        0x1e6s
        0x3e6s
        0x16s
        0x216s
        0x116s
        0x316s
        0x96s
        0x296s
        0x196s
        0x396s
        0x56s
        0x256s
        0x156s
        0x356s
        0xd6s
        0x2d6s
        0x1d6s
        0x3d6s
        0x36s
        0x236s
        0x136s
        0x336s
        0xb6s
        0x2b6s
        0x1b6s
        0x3b6s
        0x76s
        0x276s
        0x176s
        0x376s
        0xf6s
        0x2f6s
        0x1f6s
        0x3f6s
        0xes
        0x20es
        0x10es
        0x30es
        0x8es
        0x28es
        0x18es
        0x38es
        0x4es
        0x24es
        0x14es
        0x34es
        0xces
        0x2ces
        0x1ces
        0x3ces
        0x2es
        0x22es
        0x12es
        0x32es
        0xaes
        0x2aes
        0x1aes
        0x3aes
        0x6es
        0x26es
        0x16es
        0x36es
        0xees
        0x2ees
        0x1ees
        0x3ees
        0x1es
        0x21es
        0x11es
        0x31es
        0x9es
        0x29es
        0x19es
        0x39es
        0x5es
        0x25es
        0x15es
        0x35es
        0xdes
        0x2des
        0x1des
        0x3des
        0x3es
        0x23es
        0x13es
        0x33es
        0xbes
        0x2bes
        0x1bes
        0x3bes
        0x7es
        0x27es
        0x17es
        0x37es
        0xfes
        0x2fes
        0x1fes
        0x3fes
        0x1s
        0x201s
        0x101s
        0x301s
        0x81s
        0x281s
        0x181s
        0x381s
        0x41s
        0x241s
        0x141s
        0x341s
        0xc1s
        0x2c1s
        0x1c1s
        0x3c1s
        0x21s
        0x221s
        0x121s
        0x321s
        0xa1s
        0x2a1s
        0x1a1s
        0x3a1s
        0x61s
        0x261s
        0x161s
        0x361s
        0xe1s
        0x2e1s
        0x1e1s
        0x3e1s
        0x11s
        0x211s
        0x111s
        0x311s
        0x91s
        0x291s
        0x191s
        0x391s
        0x51s
        0x251s
        0x151s
        0x351s
        0xd1s
        0x2d1s
        0x1d1s
        0x3d1s
        0x31s
        0x231s
        0x131s
        0x331s
        0xb1s
        0x2b1s
        0x1b1s
        0x3b1s
        0x71s
        0x271s
        0x171s
        0x371s
        0xf1s
        0x2f1s
        0x1f1s
        0x3f1s
        0x9s
        0x209s
        0x109s
        0x309s
        0x89s
        0x289s
        0x189s
        0x389s
        0x49s
        0x249s
        0x149s
        0x349s
        0xc9s
        0x2c9s
        0x1c9s
        0x3c9s
        0x29s
        0x229s
        0x129s
        0x329s
        0xa9s
        0x2a9s
        0x1a9s
        0x3a9s
        0x69s
        0x269s
        0x169s
        0x369s
        0xe9s
        0x2e9s
        0x1e9s
        0x3e9s
        0x19s
        0x219s
        0x119s
        0x319s
        0x99s
        0x299s
        0x199s
        0x399s
        0x59s
        0x259s
        0x159s
        0x359s
        0xd9s
        0x2d9s
        0x1d9s
        0x3d9s
        0x39s
        0x239s
        0x139s
        0x339s
        0xb9s
        0x2b9s
        0x1b9s
        0x3b9s
        0x79s
        0x279s
        0x179s
        0x379s
        0xf9s
        0x2f9s
        0x1f9s
        0x3f9s
        0x5s
        0x205s
        0x105s
        0x305s
        0x85s
        0x285s
        0x185s
        0x385s
        0x45s
        0x245s
        0x145s
        0x345s
        0xc5s
        0x2c5s
        0x1c5s
        0x3c5s
        0x25s
        0x225s
        0x125s
        0x325s
        0xa5s
        0x2a5s
        0x1a5s
        0x3a5s
        0x65s
        0x265s
        0x165s
        0x365s
        0xe5s
        0x2e5s
        0x1e5s
        0x3e5s
        0x15s
        0x215s
        0x115s
        0x315s
        0x95s
        0x295s
        0x195s
        0x395s
        0x55s
        0x255s
        0x155s
        0x355s
        0xd5s
        0x2d5s
        0x1d5s
        0x3d5s
        0x35s
        0x235s
        0x135s
        0x335s
        0xb5s
        0x2b5s
        0x1b5s
        0x3b5s
        0x75s
        0x275s
        0x175s
        0x375s
        0xf5s
        0x2f5s
        0x1f5s
        0x3f5s
        0xds
        0x20ds
        0x10ds
        0x30ds
        0x8ds
        0x28ds
        0x18ds
        0x38ds
        0x4ds
        0x24ds
        0x14ds
        0x34ds
        0xcds
        0x2cds
        0x1cds
        0x3cds
        0x2ds
        0x22ds
        0x12ds
        0x32ds
        0xads
        0x2ads
        0x1ads
        0x3ads
        0x6ds
        0x26ds
        0x16ds
        0x36ds
        0xeds
        0x2eds
        0x1eds
        0x3eds
        0x1ds
        0x21ds
        0x11ds
        0x31ds
        0x9ds
        0x29ds
        0x19ds
        0x39ds
        0x5ds
        0x25ds
        0x15ds
        0x35ds
        0xdds
        0x2dds
        0x1dds
        0x3dds
        0x3ds
        0x23ds
        0x13ds
        0x33ds
        0xbds
        0x2bds
        0x1bds
        0x3bds
        0x7ds
        0x27ds
        0x17ds
        0x37ds
        0xfds
        0x2fds
        0x1fds
        0x3fds
        0x3s
        0x203s
        0x103s
        0x303s
        0x83s
        0x283s
        0x183s
        0x383s
        0x43s
        0x243s
        0x143s
        0x343s
        0xc3s
        0x2c3s
        0x1c3s
        0x3c3s
        0x23s
        0x223s
        0x123s
        0x323s
        0xa3s
        0x2a3s
        0x1a3s
        0x3a3s
        0x63s
        0x263s
        0x163s
        0x363s
        0xe3s
        0x2e3s
        0x1e3s
        0x3e3s
        0x13s
        0x213s
        0x113s
        0x313s
        0x93s
        0x293s
        0x193s
        0x393s
        0x53s
        0x253s
        0x153s
        0x353s
        0xd3s
        0x2d3s
        0x1d3s
        0x3d3s
        0x33s
        0x233s
        0x133s
        0x333s
        0xb3s
        0x2b3s
        0x1b3s
        0x3b3s
        0x73s
        0x273s
        0x173s
        0x373s
        0xf3s
        0x2f3s
        0x1f3s
        0x3f3s
        0xbs
        0x20bs
        0x10bs
        0x30bs
        0x8bs
        0x28bs
        0x18bs
        0x38bs
        0x4bs
        0x24bs
        0x14bs
        0x34bs
        0xcbs
        0x2cbs
        0x1cbs
        0x3cbs
        0x2bs
        0x22bs
        0x12bs
        0x32bs
        0xabs
        0x2abs
        0x1abs
        0x3abs
        0x6bs
        0x26bs
        0x16bs
        0x36bs
        0xebs
        0x2ebs
        0x1ebs
        0x3ebs
        0x1bs
        0x21bs
        0x11bs
        0x31bs
        0x9bs
        0x29bs
        0x19bs
        0x39bs
        0x5bs
        0x25bs
        0x15bs
        0x35bs
        0xdbs
        0x2dbs
        0x1dbs
        0x3dbs
        0x3bs
        0x23bs
        0x13bs
        0x33bs
        0xbbs
        0x2bbs
        0x1bbs
        0x3bbs
        0x7bs
        0x27bs
        0x17bs
        0x37bs
        0xfbs
        0x2fbs
        0x1fbs
        0x3fbs
        0x7s
        0x207s
        0x107s
        0x307s
        0x87s
        0x287s
        0x187s
        0x387s
        0x47s
        0x247s
        0x147s
        0x347s
        0xc7s
        0x2c7s
        0x1c7s
        0x3c7s
        0x27s
        0x227s
        0x127s
        0x327s
        0xa7s
        0x2a7s
        0x1a7s
        0x3a7s
        0x67s
        0x267s
        0x167s
        0x367s
        0xe7s
        0x2e7s
        0x1e7s
        0x3e7s
        0x17s
        0x217s
        0x117s
        0x317s
        0x97s
        0x297s
        0x197s
        0x397s
        0x57s
        0x257s
        0x157s
        0x357s
        0xd7s
        0x2d7s
        0x1d7s
        0x3d7s
        0x37s
        0x237s
        0x137s
        0x337s
        0xb7s
        0x2b7s
        0x1b7s
        0x3b7s
        0x77s
        0x277s
        0x177s
        0x377s
        0xf7s
        0x2f7s
        0x1f7s
        0x3f7s
        0xfs
        0x20fs
        0x10fs
        0x30fs
        0x8fs
        0x28fs
        0x18fs
        0x38fs
        0x4fs
        0x24fs
        0x14fs
        0x34fs
        0xcfs
        0x2cfs
        0x1cfs
        0x3cfs
        0x2fs
        0x22fs
        0x12fs
        0x32fs
        0xafs
        0x2afs
        0x1afs
        0x3afs
        0x6fs
        0x26fs
        0x16fs
        0x36fs
        0xefs
        0x2efs
        0x1efs
        0x3efs
        0x1fs
        0x21fs
        0x11fs
        0x31fs
        0x9fs
        0x29fs
        0x19fs
        0x39fs
        0x5fs
        0x25fs
        0x15fs
        0x35fs
        0xdfs
        0x2dfs
        0x1dfs
        0x3dfs
        0x3fs
        0x23fs
        0x13fs
        0x33fs
        0xbfs
        0x2bfs
        0x1bfs
        0x3bfs
        0x7fs
        0x27fs
        0x17fs
        0x37fs
        0xffs
        0x2ffs
        0x1ffs
        0x3ffs
    .end array-data

    :array_438
    .array-data 8
        0x11d137d82df2ab58L    # 7.442682835852581E-223
        0x590c40f63ff5f974L    # 9.119782724244173E120
        0x3898e41d85b975b7L    # 4.681490977171112E-36
        0x20a964ef50858ff9L
        0x1107d1ae973857ebL    # 1.256834460130344E-226
        0x7fe1ec29220ea37L
        0x35dafcacd37a439L
        0x144d98306216d42L
        0x6d6beeeaf81655L
        0x20e1a00d6fa84cL
        0x8cdddcd9dda9cL
        0x2192fc3dcdcb4L
        0x71dfcd3c57e9L    # 6.1860000510735E-310
        0x1574938d76ebL
        0x3974b0c33e5L
        0x889d3da6feL
        0x1204ddc6cbL
        0x21bd3b27aL
        0x38091f5e
        0x5287db0
        0x6bc528
        0x7cbfb
        0x7ffc
        0x746
        0x5e
        0x4
        0x0
    .end array-data

    :array_4a8
    .array-data 4
        0x1
        0x1
        0x2
        0x2
        0x4
        0x7
        0xe
        0x1b
        0x35
        0x6a
        0xd1
    .end array-data

    :array_4c2
    .array-data 4
        0x2
        0x2
        0x5
        0x7
        0xc
        0x15
        0x28
        0x4e
        0x9d
        0x134
    .end array-data

    :array_4da
    .array-data 4
        0x4
        0xb
        0x18
        0x32
        0x66
        0xca
        0x191
        0x31a
        0x629
        0xc42
        0x18a4
    .end array-data

    :array_4f4
    .array-data 4
        0x0
        0x1
        0x1
        0x1
        0x1
        0x2
        0x4
        0x5
        0x8
        0xd
        0x19
    .end array-data
.end method

.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static get_rng_u64(Lorg/bouncycastle/crypto/digests/SHAKEDigest;)J
    .registers 4

    const/16 v0, 0x8

    new-array v1, v0, [B

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0}, Lorg/bouncycastle/crypto/digests/SHAKEDigest;->doOutput([BII)I

    invoke-static {v1, v2}, Lorg/bouncycastle/util/Pack;->littleEndianToLong([BI)J

    move-result-wide v0

    return-wide v0
.end method

.method static keygen(Lorg/bouncycastle/crypto/digests/SHAKEDigest;[B[B[B[SI)V
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move/from16 v10, p5

    invoke-static/range {p5 .. p5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->mkn(I)I

    move-result v11

    move-object/from16 v12, p4

    :goto_e
    mul-int/lit8 v1, v11, 0x3

    new-array v13, v1, [D

    invoke-static {v0, v8, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->poly_small_mkgauss(Lorg/bouncycastle/crypto/digests/SHAKEDigest;[BI)V

    invoke-static {v0, v9, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->poly_small_mkgauss(Lorg/bouncycastle/crypto/digests/SHAKEDigest;[BI)V

    sget-object v1, Lorg/bouncycastle/pqc/crypto/falcon/FalconCodec;->max_fg_bits:[B

    aget-byte v1, v1, v10

    const/4 v14, 0x1

    sub-int/2addr v1, v14

    shl-int v1, v14, v1

    const/4 v2, 0x0

    :goto_21
    if-ge v2, v11, :cond_35

    aget-byte v3, v8, v2

    if-ge v3, v1, :cond_34

    neg-int v4, v1

    if-le v3, v4, :cond_34

    aget-byte v3, v9, v2

    if-ge v3, v1, :cond_34

    if-gt v3, v4, :cond_31

    goto :goto_34

    :cond_31
    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    :cond_34
    :goto_34
    const/4 v1, -0x1

    :cond_35
    if-gez v1, :cond_38

    goto :goto_e

    :cond_38
    invoke-static {v8, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->poly_small_sqnorm([BI)I

    move-result v1

    invoke-static {v9, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->poly_small_sqnorm([BI)I

    move-result v2

    add-int v3, v1, v2

    or-int/2addr v1, v2

    ushr-int/lit8 v1, v1, 0x1f

    neg-int v1, v1

    or-int/2addr v1, v3

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    const-wide/16 v3, 0x41b7

    cmp-long v1, v1, v3

    if-ltz v1, :cond_55

    goto :goto_e

    :cond_55
    add-int v7, v11, v11

    const/4 v6, 0x0

    invoke-static {v13, v6, v8, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->poly_small_to_fp([DI[BI)V

    invoke-static {v13, v11, v9, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->poly_small_to_fp([DI[BI)V

    invoke-static {v13, v6, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->FFT([DII)V

    invoke-static {v13, v11, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->FFT([DII)V

    move-object v1, v13

    move v2, v7

    move-object v3, v13

    move v4, v6

    move-object v5, v13

    move v15, v6

    move v6, v11

    move v14, v7

    move/from16 v7, p5

    invoke-static/range {v1 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_invnorm2_fft([DI[DI[DII)V

    invoke-static {v13, v15, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_adj_fft([DII)V

    invoke-static {v13, v11, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_adj_fft([DII)V

    const-wide v1, 0x40c8008000000000L    # 12289.0

    invoke-static {v13, v15, v1, v2, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_mulconst([DIDI)V

    invoke-static {v13, v11, v1, v2, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_mulconst([DIDI)V

    invoke-static {v13, v15, v13, v14, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_mul_autoadj_fft([DI[DII)V

    invoke-static {v13, v11, v13, v14, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_mul_autoadj_fft([DI[DII)V

    invoke-static {v13, v15, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->iFFT([DII)V

    invoke-static {v13, v11, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->iFFT([DII)V

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_91
    if-ge v3, v11, :cond_a0

    aget-wide v4, v13, v3

    mul-double/2addr v4, v4

    add-int v6, v11, v3

    aget-wide v6, v13, v6

    mul-double/2addr v6, v6

    add-double/2addr v4, v6

    add-double/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_91

    :cond_a0
    const-wide v3, 0x40d06d9a5fd8adacL    # 16822.4121

    cmpl-double v1, v1, v3

    if-ltz v1, :cond_ab

    goto/16 :goto_e

    :cond_ab
    mul-int/lit8 v1, v11, 0x2

    new-array v6, v1, [S

    if-nez v12, :cond_b4

    move-object v12, v6

    move v7, v11

    goto :goto_b5

    :cond_b4
    const/4 v7, 0x0

    :goto_b5
    const/4 v2, 0x0

    move-object v1, v12

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move/from16 v5, p5

    invoke-static/range {v1 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconVrfy;->compute_public([SI[B[BI[SI)I

    move-result v1

    if-nez v1, :cond_c5

    goto/16 :goto_e

    :cond_c5
    const/4 v1, 0x2

    if-le v10, v1, :cond_cb

    mul-int/lit8 v1, v11, 0x1c

    goto :goto_cd

    :cond_cb
    mul-int/lit8 v1, v11, 0x54

    :goto_cd
    new-array v1, v1, [I

    move-object v6, v1

    sget-object v1, Lorg/bouncycastle/pqc/crypto/falcon/FalconCodec;->max_FG_bits:[B

    aget-byte v1, v1, v10

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    shl-int v1, v2, v1

    add-int/lit8 v5, v1, -0x1

    move/from16 v1, p5

    move-object/from16 v2, p3

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    invoke-static/range {v1 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->solve_NTRU(I[B[B[BI[I)I

    move-result v1

    if-nez v1, :cond_ea

    goto/16 :goto_e

    :cond_ea
    return-void
.end method

.method private static make_fg([II[B[BIII)V
    .registers 19

    move/from16 v6, p5

    invoke-static/range {p4 .. p4}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->mkn(I)I

    move-result v0

    add-int v8, p1, v0

    sget-object v1, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    const/4 v7, 0x0

    aget-object v1, v1, v7

    iget v1, v1, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->p:I

    move v2, v7

    :goto_10
    if-ge v2, v0, :cond_29

    add-int v3, p1, v2

    aget-byte v4, p2, v2

    invoke-static {v4, v1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v4

    aput v4, p0, v3

    add-int v3, v8, v2

    aget-byte v4, p3, v2

    invoke-static {v4, v1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v4

    aput v4, p0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_29
    if-nez v6, :cond_57

    if-eqz p6, :cond_57

    sget-object v1, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    aget-object v1, v1, v7

    iget v9, v1, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->p:I

    invoke-static {v9}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_ninv31(I)I

    move-result v10

    add-int v11, v8, v0

    add-int v3, v11, v0

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    aget-object v0, v0, v7

    iget v5, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->g:I

    move-object v0, p0

    move v1, v11

    move-object v2, p0

    move/from16 v4, p4

    move v6, v9

    move v7, v10

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_mkgm2([II[IIIIII)V

    move v1, p1

    move v3, v11

    move v5, v9

    move v6, v10

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    move v1, v8

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    return-void

    :cond_57
    move v3, v7

    :goto_58
    if-ge v3, v6, :cond_73

    sub-int v2, p4, v3

    const/4 v0, 0x1

    if-eqz v3, :cond_61

    move v4, v0

    goto :goto_62

    :cond_61
    move v4, v7

    :goto_62
    add-int/lit8 v8, v3, 0x1

    if-lt v8, v6, :cond_6b

    if-eqz p6, :cond_69

    goto :goto_6b

    :cond_69
    move v5, v7

    goto :goto_6c

    :cond_6b
    :goto_6b
    move v5, v0

    :goto_6c
    move-object v0, p0

    move v1, p1

    invoke-static/range {v0 .. v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->make_fg_step([IIIIII)V

    move v3, v8

    goto :goto_58

    :cond_73
    return-void
.end method

.method private static make_fg_step([IIIIII)V
    .registers 34

    move-object/from16 v8, p0

    move/from16 v9, p1

    const/4 v10, 0x1

    shl-int v11, v10, p2

    shr-int/lit8 v12, v11, 0x1

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->MAX_BL_SMALL:[I

    aget v13, v0, p3

    add-int/lit8 v1, p3, 0x1

    aget v14, v0, v1

    mul-int v0, v12, v14

    add-int v15, v9, v0

    add-int v7, v15, v0

    mul-int v0, v11, v13

    add-int v16, v7, v0

    add-int v17, v16, v0

    add-int v18, v17, v11

    add-int v19, v18, v11

    mul-int/lit8 v0, v11, 0x2

    mul-int/2addr v0, v13

    invoke-static {v8, v9, v8, v7, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v20, 0x0

    move/from16 v6, v20

    :goto_2b
    if-ge v6, v13, :cond_156

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    aget-object v0, v0, v6

    iget v5, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->p:I

    invoke-static {v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_ninv31(I)I

    move-result v4

    invoke-static {v5, v4}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_R2(II)I

    move-result v3

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    aget-object v0, v0, v6

    iget v2, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->g:I

    move-object/from16 v0, p0

    move/from16 v1, v17

    move/from16 v21, v2

    move-object/from16 v2, p0

    move/from16 v22, v3

    move/from16 v3, v18

    move/from16 p3, v4

    move/from16 v4, p2

    move/from16 v23, v5

    move/from16 v5, v21

    move/from16 v21, v6

    move/from16 v6, v23

    move/from16 v24, v7

    move/from16 v7, p3

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_mkgm2([II[IIIIII)V

    add-int v7, v24, v21

    move v1, v7

    move/from16 v0, v20

    :goto_65
    if-ge v0, v11, :cond_71

    add-int v2, v19, v0

    aget v3, v8, v1

    aput v3, v8, v2

    add-int/lit8 v0, v0, 0x1

    add-int/2addr v1, v13

    goto :goto_65

    :cond_71
    if-nez p4, :cond_84

    move-object/from16 v0, p0

    move/from16 v1, v19

    move-object/from16 v2, p0

    move/from16 v3, v17

    move/from16 v4, p2

    move/from16 v5, v23

    move/from16 v6, p3

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    :cond_84
    add-int v25, v9, v21

    move/from16 v0, v20

    move/from16 v1, v25

    :goto_8a
    if-ge v0, v12, :cond_a9

    shl-int/lit8 v2, v0, 0x1

    add-int v2, v19, v2

    aget v3, v8, v2

    add-int/2addr v2, v10

    aget v2, v8, v2

    move/from16 v5, p3

    move/from16 v6, v23

    invoke-static {v3, v2, v6, v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v2

    move/from16 v4, v22

    invoke-static {v2, v4, v6, v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v2

    aput v2, v8, v1

    add-int/lit8 v0, v0, 0x1

    add-int/2addr v1, v14

    goto :goto_8a

    :cond_a9
    move/from16 v5, p3

    move/from16 v4, v22

    move/from16 v6, v23

    if-eqz p4, :cond_c8

    move-object/from16 v0, p0

    move v1, v7

    move v2, v13

    move-object/from16 v3, p0

    move v7, v4

    move/from16 v4, v18

    move/from16 p3, v5

    move/from16 v5, p2

    move/from16 v23, v6

    move/from16 v26, v7

    move/from16 v7, p3

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2_ext([III[IIIII)V

    goto :goto_ce

    :cond_c8
    move/from16 v26, v4

    move/from16 p3, v5

    move/from16 v23, v6

    :goto_ce
    add-int v7, v16, v21

    move v1, v7

    move/from16 v0, v20

    :goto_d3
    if-ge v0, v11, :cond_df

    add-int v2, v19, v0

    aget v3, v8, v1

    aput v3, v8, v2

    add-int/lit8 v0, v0, 0x1

    add-int/2addr v1, v13

    goto :goto_d3

    :cond_df
    if-nez p4, :cond_f2

    move-object/from16 v0, p0

    move/from16 v1, v19

    move-object/from16 v2, p0

    move/from16 v3, v17

    move/from16 v4, p2

    move/from16 v5, v23

    move/from16 v6, p3

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    :cond_f2
    add-int v22, v15, v21

    move/from16 v0, v20

    move/from16 v1, v22

    :goto_f8
    if-ge v0, v12, :cond_117

    shl-int/lit8 v2, v0, 0x1

    add-int v2, v19, v2

    aget v3, v8, v2

    add-int/2addr v2, v10

    aget v2, v8, v2

    move/from16 v5, p3

    move/from16 v6, v23

    invoke-static {v3, v2, v6, v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v2

    move/from16 v3, v26

    invoke-static {v2, v3, v6, v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v2

    aput v2, v8, v1

    add-int/lit8 v0, v0, 0x1

    add-int/2addr v1, v14

    goto :goto_f8

    :cond_117
    move/from16 v5, p3

    move/from16 v6, v23

    if-eqz p4, :cond_131

    move-object/from16 v0, p0

    move v1, v7

    move v2, v13

    move-object/from16 v3, p0

    move/from16 v4, v18

    move/from16 v23, v5

    move/from16 v5, p2

    move/from16 v26, v6

    move/from16 v7, v23

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2_ext([III[IIIII)V

    goto :goto_135

    :cond_131
    move/from16 v23, v5

    move/from16 v26, v6

    :goto_135
    if-nez p5, :cond_150

    add-int/lit8 v27, p2, -0x1

    move-object/from16 v0, p0

    move/from16 v1, v25

    move v2, v14

    move-object/from16 v3, p0

    move/from16 v4, v18

    move/from16 v5, v27

    move/from16 v6, v26

    move/from16 v7, v23

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2_ext([III[IIIII)V

    move/from16 v1, v22

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2_ext([III[IIIII)V

    :cond_150
    add-int/lit8 v6, v21, 0x1

    move/from16 v7, v24

    goto/16 :goto_2b

    :cond_156
    move/from16 v24, v7

    const/4 v5, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v24

    move v2, v13

    move v3, v13

    move v4, v11

    move-object/from16 v6, p0

    move/from16 v7, v17

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_rebuild_CRT([IIIIII[II)V

    move/from16 v1, v16

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_rebuild_CRT([IIIIII[II)V

    move v7, v13

    :goto_16d
    if-ge v7, v14, :cond_289

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    aget-object v0, v0, v7

    iget v6, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->p:I

    invoke-static {v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_ninv31(I)I

    move-result v5

    invoke-static {v6, v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_R2(II)I

    move-result v4

    invoke-static {v13, v6, v5, v4}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_Rx(IIII)I

    move-result v21

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    aget-object v0, v0, v7

    iget v3, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->g:I

    move-object/from16 v0, p0

    move/from16 v1, v17

    move-object/from16 v2, p0

    move/from16 v22, v3

    move/from16 v3, v18

    move/from16 p3, v4

    move/from16 v4, p2

    move/from16 p4, v5

    move/from16 v5, v22

    move/from16 v22, v6

    move/from16 v23, v7

    move/from16 v7, p4

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_mkgm2([II[IIIIII)V

    move/from16 v6, v20

    move/from16 v7, v24

    :goto_1a6
    if-ge v6, v11, :cond_1c2

    add-int v25, v19, v6

    move-object/from16 v0, p0

    move v1, v7

    move v2, v13

    move/from16 v3, v22

    move/from16 v4, p4

    move/from16 v5, p3

    move/from16 v26, v6

    move/from16 v6, v21

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_mod_small_signed([IIIIIII)I

    move-result v0

    aput v0, v8, v25

    add-int/lit8 v6, v26, 0x1

    add-int/2addr v7, v13

    goto :goto_1a6

    :cond_1c2
    move-object/from16 v0, p0

    move/from16 v1, v19

    move-object/from16 v2, p0

    move/from16 v3, v17

    move/from16 v4, p2

    move/from16 v5, v22

    move/from16 v6, p4

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    add-int v7, v9, v23

    move v1, v7

    move/from16 v0, v20

    :goto_1d8
    if-ge v0, v12, :cond_1f7

    shl-int/lit8 v2, v0, 0x1

    add-int v2, v19, v2

    aget v3, v8, v2

    add-int/2addr v2, v10

    aget v2, v8, v2

    move/from16 v5, p4

    move/from16 v6, v22

    invoke-static {v3, v2, v6, v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v2

    move/from16 v4, p3

    invoke-static {v2, v4, v6, v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v2

    aput v2, v8, v1

    add-int/lit8 v0, v0, 0x1

    add-int/2addr v1, v14

    goto :goto_1d8

    :cond_1f7
    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, v22

    move/from16 v22, v16

    move/from16 v3, v20

    :goto_201
    if-ge v3, v11, :cond_229

    add-int v25, v19, v3

    move-object/from16 v0, p0

    move/from16 v1, v22

    move v2, v13

    move/from16 v26, v3

    move v3, v6

    move/from16 p3, v4

    move v4, v5

    move/from16 p4, v5

    move/from16 v5, p3

    move/from16 v27, v6

    move/from16 v6, v21

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_mod_small_signed([IIIIIII)I

    move-result v0

    aput v0, v8, v25

    add-int/lit8 v3, v26, 0x1

    add-int v22, v22, v13

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, v27

    goto :goto_201

    :cond_229
    move/from16 p3, v4

    move/from16 p4, v5

    move/from16 v27, v6

    move-object/from16 v0, p0

    move/from16 v1, v19

    move-object/from16 v2, p0

    move/from16 v3, v17

    move/from16 v4, p2

    move/from16 v5, v27

    move/from16 v6, p4

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    add-int v21, v15, v23

    move/from16 v0, v20

    move/from16 v1, v21

    :goto_246
    if-ge v0, v12, :cond_265

    shl-int/lit8 v2, v0, 0x1

    add-int v2, v19, v2

    aget v3, v8, v2

    add-int/2addr v2, v10

    aget v2, v8, v2

    move/from16 v5, p4

    move/from16 v6, v27

    invoke-static {v3, v2, v6, v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v2

    move/from16 v3, p3

    invoke-static {v2, v3, v6, v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v2

    aput v2, v8, v1

    add-int/lit8 v0, v0, 0x1

    add-int/2addr v1, v14

    goto :goto_246

    :cond_265
    move/from16 v5, p4

    move/from16 v6, v27

    if-nez p5, :cond_285

    add-int/lit8 v22, p2, -0x1

    move-object/from16 v0, p0

    move v1, v7

    move v2, v14

    move-object/from16 v3, p0

    move/from16 v4, v18

    move/from16 v25, v5

    move/from16 v5, v22

    move/from16 v26, v6

    move/from16 v7, v25

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2_ext([III[IIIII)V

    move/from16 v1, v21

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2_ext([III[IIIII)V

    :cond_285
    add-int/lit8 v7, v23, 0x1

    goto/16 :goto_16d

    :cond_289
    return-void
.end method

.method private static mkgauss(Lorg/bouncycastle/crypto/digests/SHAKEDigest;I)I
    .registers 15

    rsub-int/lit8 p1, p1, 0xa

    const/4 v0, 0x1

    shl-int p1, v0, p1

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_8
    if-ge v2, p1, :cond_44

    invoke-static {p0}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->get_rng_u64(Lorg/bouncycastle/crypto/digests/SHAKEDigest;)J

    move-result-wide v4

    const/16 v6, 0x3f

    ushr-long v7, v4, v6

    long-to-int v7, v7

    const-wide v8, 0x7fffffffffffffffL

    and-long/2addr v4, v8

    sget-object v10, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->gauss_1024_12289:[J

    aget-wide v10, v10, v1

    sub-long/2addr v4, v10

    ushr-long/2addr v4, v6

    long-to-int v4, v4

    invoke-static {p0}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->get_rng_u64(Lorg/bouncycastle/crypto/digests/SHAKEDigest;)J

    move-result-wide v10

    and-long/2addr v8, v10

    move v5, v0

    move v10, v1

    :goto_27
    sget-object v11, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->gauss_1024_12289:[J

    array-length v12, v11

    if-ge v5, v12, :cond_3d

    aget-wide v11, v11, v5

    sub-long v11, v8, v11

    ushr-long/2addr v11, v6

    long-to-int v11, v11

    xor-int/2addr v11, v0

    xor-int/lit8 v12, v4, 0x1

    and-int/2addr v12, v11

    neg-int v12, v12

    and-int/2addr v12, v5

    or-int/2addr v10, v12

    or-int/2addr v4, v11

    add-int/lit8 v5, v5, 0x1

    goto :goto_27

    :cond_3d
    neg-int v4, v7

    xor-int/2addr v4, v10

    add-int/2addr v4, v7

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_44
    return v3
.end method

.method private static mkn(I)I
    .registers 2

    const/4 v0, 0x1

    shl-int p0, v0, p0

    return p0
.end method

.method private static modp_NTT2([II[IIIII)V
    .registers 15

    const/4 v2, 0x1

    move-object v0, p0

    move v1, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2_ext([III[IIIII)V

    return-void
.end method

.method private static modp_NTT2_ext([III[IIIII)V
    .registers 24

    move/from16 v0, p6

    if-nez p5, :cond_5

    return-void

    :cond_5
    invoke-static/range {p5 .. p5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->mkn(I)I

    move-result v1

    const/4 v2, 0x1

    move v3, v1

    :goto_b
    if-ge v2, v1, :cond_4c

    shr-int/lit8 v4, v3, 0x1

    const/4 v5, 0x0

    move v6, v5

    move v7, v6

    :goto_12
    if-ge v6, v2, :cond_46

    add-int v8, p4, v2

    add-int/2addr v8, v6

    aget v8, p3, v8

    mul-int v9, v7, p2

    add-int v9, p1, v9

    mul-int v10, v4, p2

    add-int/2addr v10, v9

    move v11, v5

    :goto_21
    if-ge v11, v4, :cond_40

    aget v12, p0, v9

    aget v13, p0, v10

    move/from16 v14, p7

    invoke-static {v13, v8, v0, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v13

    invoke-static {v12, v13, v0}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_add(III)I

    move-result v15

    aput v15, p0, v9

    invoke-static {v12, v13, v0}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_sub(III)I

    move-result v12

    aput v12, p0, v10

    add-int/lit8 v11, v11, 0x1

    add-int v9, v9, p2

    add-int v10, v10, p2

    goto :goto_21

    :cond_40
    move/from16 v14, p7

    add-int/lit8 v6, v6, 0x1

    add-int/2addr v7, v3

    goto :goto_12

    :cond_46
    move/from16 v14, p7

    shl-int/lit8 v2, v2, 0x1

    move v3, v4

    goto :goto_b

    :cond_4c
    return-void
.end method

.method private static modp_R(I)I
    .registers 2

    const/high16 v0, -0x80000000

    sub-int/2addr v0, p0

    return v0
.end method

.method private static modp_R2(II)I
    .registers 3

    invoke-static {p0}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_R(I)I

    move-result v0

    invoke-static {v0, v0, p0}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_add(III)I

    move-result v0

    invoke-static {v0, v0, p0, p1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v0

    invoke-static {v0, v0, p0, p1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v0

    invoke-static {v0, v0, p0, p1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v0

    invoke-static {v0, v0, p0, p1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v0

    invoke-static {v0, v0, p0, p1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result p1

    and-int/lit8 v0, p1, 0x1

    neg-int v0, v0

    and-int/2addr p0, v0

    add-int/2addr p1, p0

    ushr-int/lit8 p0, p1, 0x1

    return p0
.end method

.method private static modp_Rx(IIII)I
    .registers 7

    add-int/lit8 p0, p0, -0x1

    invoke-static {p1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_R(I)I

    move-result v0

    const/4 v1, 0x0

    :goto_7
    const/4 v2, 0x1

    shl-int/2addr v2, v1

    if-gt v2, p0, :cond_19

    and-int/2addr v2, p0

    if-eqz v2, :cond_12

    invoke-static {v0, p3, p1, p2}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v0

    :cond_12
    invoke-static {p3, p3, p1, p2}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result p3

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_19
    return v0
.end method

.method private static modp_add(III)I
    .registers 3

    add-int/2addr p0, p1

    sub-int/2addr p0, p2

    ushr-int/lit8 p1, p0, 0x1f

    neg-int p1, p1

    and-int/2addr p1, p2

    add-int/2addr p0, p1

    return p0
.end method

.method private static modp_div(IIIII)I
    .registers 10

    add-int/lit8 v0, p2, -0x2

    const/16 v1, 0x1e

    :goto_4
    const/4 v2, 0x1

    if-ltz v1, :cond_19

    invoke-static {p4, p4, p2, p3}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result p4

    invoke-static {p4, p1, p2, p3}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v3

    xor-int/2addr v3, p4

    ushr-int v4, v0, v1

    and-int/2addr v2, v4

    neg-int v2, v2

    and-int/2addr v2, v3

    xor-int/2addr p4, v2

    add-int/lit8 v1, v1, -0x1

    goto :goto_4

    :cond_19
    invoke-static {p4, v2, p2, p3}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result p1

    invoke-static {p0, p1, p2, p3}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result p0

    return p0
.end method

.method private static modp_iNTT2([II[IIIII)V
    .registers 15

    const/4 v2, 0x1

    move-object v0, p0

    move v1, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2_ext([III[IIIII)V

    return-void
.end method

.method private static modp_iNTT2_ext([III[IIIII)V
    .registers 25

    move/from16 v0, p6

    move/from16 v1, p7

    if-nez p5, :cond_7

    return-void

    :cond_7
    invoke-static/range {p5 .. p5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->mkn(I)I

    move-result v2

    const/4 v3, 0x1

    move v4, v2

    move v5, v3

    :goto_e
    const/4 v6, 0x0

    if-le v4, v3, :cond_49

    shr-int/lit8 v4, v4, 0x1

    shl-int/lit8 v7, v5, 0x1

    move v8, v6

    move v9, v8

    :goto_17
    if-ge v8, v4, :cond_47

    add-int v10, p4, v4

    add-int/2addr v10, v8

    aget v10, p3, v10

    mul-int v11, v9, p2

    add-int v11, p1, v11

    mul-int v12, v5, p2

    add-int/2addr v12, v11

    move v13, v6

    :goto_26
    if-ge v13, v5, :cond_43

    aget v14, p0, v11

    aget v15, p0, v12

    invoke-static {v14, v15, v0}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_add(III)I

    move-result v16

    aput v16, p0, v11

    invoke-static {v14, v15, v0}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_sub(III)I

    move-result v14

    invoke-static {v14, v10, v0, v1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v14

    aput v14, p0, v12

    add-int/lit8 v13, v13, 0x1

    add-int v11, v11, p2

    add-int v12, v12, p2

    goto :goto_26

    :cond_43
    add-int/lit8 v8, v8, 0x1

    add-int/2addr v9, v7

    goto :goto_17

    :cond_47
    move v5, v7

    goto :goto_e

    :cond_49
    rsub-int/lit8 v4, p5, 0x1f

    shl-int/2addr v3, v4

    move/from16 v4, p1

    :goto_4e
    if-ge v6, v2, :cond_5d

    aget v5, p0, v4

    invoke-static {v5, v3, v0, v1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v5

    aput v5, p0, v4

    add-int/lit8 v6, v6, 0x1

    add-int v4, v4, p2

    goto :goto_4e

    :cond_5d
    return-void
.end method

.method private static modp_mkgm2([II[IIIIII)V
    .registers 15

    invoke-static {p4}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->mkn(I)I

    move-result v0

    invoke-static {p6, p7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_R2(II)I

    move-result v1

    invoke-static {p5, v1, p6, p7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result p5

    move v2, p4

    :goto_d
    const/16 v3, 0xa

    if-ge v2, v3, :cond_18

    invoke-static {p5, p5, p6, p7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result p5

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_18
    invoke-static {p6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_R(I)I

    move-result v2

    invoke-static {v1, p5, p6, p7, v2}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_div(IIIII)I

    move-result v1

    sub-int/2addr v3, p4

    invoke-static {p6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_R(I)I

    move-result p4

    const/4 v2, 0x0

    move v4, v2

    move v2, p4

    :goto_28
    if-ge v4, v0, :cond_42

    sget-object v5, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->REV10:[S

    shl-int v6, v4, v3

    aget-short v5, v5, v6

    add-int v6, p1, v5

    aput p4, p0, v6

    add-int/2addr v5, p3

    aput v2, p2, v5

    invoke-static {p4, p5, p6, p7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result p4

    invoke-static {v2, v1, p6, p7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v2

    add-int/lit8 v4, v4, 0x1

    goto :goto_28

    :cond_42
    return-void
.end method

.method private static modp_montymul(IIII)I
    .registers 8

    invoke-static {p0}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->toUnsignedLong(I)J

    move-result-wide v0

    invoke-static {p1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->toUnsignedLong(I)J

    move-result-wide p0

    mul-long/2addr v0, p0

    int-to-long p0, p3

    mul-long/2addr p0, v0

    const-wide/32 v2, 0x7fffffff

    and-long/2addr p0, v2

    int-to-long v2, p2

    mul-long/2addr p0, v2

    add-long/2addr v0, p0

    const/16 p0, 0x1f

    ushr-long p0, v0, p0

    long-to-int p0, p0

    sub-int/2addr p0, p2

    ushr-int/lit8 p1, p0, 0x1f

    neg-int p1, p1

    and-int/2addr p1, p2

    add-int/2addr p0, p1

    return p0
.end method

.method private static modp_ninv31(I)I
    .registers 3

    rsub-int/lit8 v0, p0, 0x2

    mul-int v1, p0, v0

    rsub-int/lit8 v1, v1, 0x2

    mul-int/2addr v0, v1

    mul-int v1, p0, v0

    rsub-int/lit8 v1, v1, 0x2

    mul-int/2addr v0, v1

    mul-int v1, p0, v0

    rsub-int/lit8 v1, v1, 0x2

    mul-int/2addr v0, v1

    mul-int/2addr p0, v0

    rsub-int/lit8 p0, p0, 0x2

    mul-int/2addr v0, p0

    const p0, 0x7fffffff

    neg-int v0, v0

    and-int/2addr p0, v0

    return p0
.end method

.method private static modp_norm(II)I
    .registers 3

    add-int/lit8 v0, p1, 0x1

    ushr-int/lit8 v0, v0, 0x1

    sub-int v0, p0, v0

    ushr-int/lit8 v0, v0, 0x1f

    add-int/lit8 v0, v0, -0x1

    and-int/2addr p1, v0

    sub-int/2addr p0, p1

    return p0
.end method

.method private static modp_poly_rec_res([IIIIII)V
    .registers 11

    const/4 v0, 0x1

    sub-int/2addr p2, v0

    shl-int p2, v0, p2

    const/4 v1, 0x0

    :goto_5
    if-ge v1, p2, :cond_1e

    shl-int/lit8 v2, v1, 0x1

    add-int/2addr v2, p1

    aget v3, p0, v2

    add-int/2addr v2, v0

    aget v2, p0, v2

    add-int v4, p1, v1

    invoke-static {v3, v2, p3, p4}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v2

    invoke-static {v2, p5, p3, p4}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v2

    aput v2, p0, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_1e
    return-void
.end method

.method private static modp_set(II)I
    .registers 3

    ushr-int/lit8 v0, p0, 0x1f

    neg-int v0, v0

    and-int/2addr p1, v0

    add-int/2addr p0, p1

    return p0
.end method

.method private static modp_sub(III)I
    .registers 3

    sub-int/2addr p0, p1

    ushr-int/lit8 p1, p0, 0x1f

    neg-int p1, p1

    and-int/2addr p1, p2

    add-int/2addr p0, p1

    return p0
.end method

.method private static poly_big_to_fp([D[IIIII)V
    .registers 23

    move/from16 v0, p3

    invoke-static/range {p5 .. p5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->mkn(I)I

    move-result v1

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    if-nez v0, :cond_13

    :goto_b
    if-ge v4, v1, :cond_12

    aput-wide v2, p0, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    :cond_12
    return-void

    :cond_13
    move/from16 v5, p2

    move v6, v4

    :goto_16
    if-ge v6, v1, :cond_52

    add-int v7, v5, v0

    add-int/lit8 v7, v7, -0x1

    aget v7, p1, v7

    ushr-int/lit8 v7, v7, 0x1e

    neg-int v7, v7

    ushr-int/lit8 v8, v7, 0x1

    and-int/lit8 v9, v7, 0x1

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    move-wide v13, v2

    move v12, v4

    :goto_29
    if-ge v12, v0, :cond_49

    add-int v15, v5, v12

    aget v15, p1, v15

    xor-int/2addr v15, v8

    add-int/2addr v15, v9

    ushr-int/lit8 v9, v15, 0x1f

    const v16, 0x7fffffff

    and-int v15, v15, v16

    shl-int/lit8 v16, v15, 0x1

    and-int v16, v16, v7

    sub-int v15, v15, v16

    int-to-double v2, v15

    mul-double/2addr v2, v10

    add-double/2addr v13, v2

    add-int/lit8 v12, v12, 0x1

    const-wide/high16 v2, 0x41e0000000000000L    # 2.147483648E9

    mul-double/2addr v10, v2

    const-wide/16 v2, 0x0

    goto :goto_29

    :cond_49
    aput-wide v13, p0, v6

    add-int/lit8 v6, v6, 0x1

    add-int v5, v5, p4

    const-wide/16 v2, 0x0

    goto :goto_16

    :cond_52
    return-void
.end method

.method private static poly_big_to_small([BI[IIII)I
    .registers 10

    invoke-static {p5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->mkn(I)I

    move-result p5

    const/4 v0, 0x0

    move v1, v0

    :goto_6
    if-ge v1, p5, :cond_1d

    add-int v2, p3, v1

    invoke-static {p2, v2}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_one_to_plain([II)I

    move-result v2

    neg-int v3, p4

    if-lt v2, v3, :cond_1c

    if-le v2, p4, :cond_14

    goto :goto_1c

    :cond_14
    add-int v3, p1, v1

    int-to-byte v2, v2

    aput-byte v2, p0, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_1c
    :goto_1c
    return v0

    :cond_1d
    const/4 p0, 0x1

    return p0
.end method

.method private static poly_small_mkgauss(Lorg/bouncycastle/crypto/digests/SHAKEDigest;[BI)V
    .registers 8

    invoke-static {p2}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->mkn(I)I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    if-ge v1, v0, :cond_28

    :cond_8
    :goto_8
    invoke-static {p0, p2}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->mkgauss(Lorg/bouncycastle/crypto/digests/SHAKEDigest;I)I

    move-result v3

    const/16 v4, -0x7f

    if-lt v3, v4, :cond_8

    const/16 v4, 0x7f

    if-le v3, v4, :cond_15

    goto :goto_8

    :cond_15
    add-int/lit8 v4, v0, -0x1

    if-ne v1, v4, :cond_1f

    and-int/lit8 v4, v3, 0x1

    xor-int/2addr v4, v2

    if-nez v4, :cond_22

    goto :goto_8

    :cond_1f
    and-int/lit8 v4, v3, 0x1

    xor-int/2addr v2, v4

    :cond_22
    int-to-byte v3, v3

    aput-byte v3, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_28
    return-void
.end method

.method private static poly_small_sqnorm([BI)I
    .registers 6

    invoke-static {p1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->mkn(I)I

    move-result p1

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_7
    if-ge v0, p1, :cond_11

    aget-byte v3, p0, v0

    mul-int/2addr v3, v3

    add-int/2addr v1, v3

    or-int/2addr v2, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_11
    ushr-int/lit8 p0, v2, 0x1f

    neg-int p0, p0

    or-int/2addr p0, v1

    return p0
.end method

.method private static poly_small_to_fp([DI[BI)V
    .registers 8

    invoke-static {p3}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->mkn(I)I

    move-result p3

    const/4 v0, 0x0

    :goto_5
    if-ge v0, p3, :cond_11

    add-int v1, p1, v0

    aget-byte v2, p2, v0

    int-to-double v2, v2

    aput-wide v2, p0, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_11
    return-void
.end method

.method private static poly_sub_scaled([IIII[IIII[IIII)V
    .registers 28

    invoke-static/range {p11 .. p11}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->mkn(I)I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    if-ge v2, v0, :cond_3a

    aget v3, p8, v2

    neg-int v3, v3

    mul-int v4, v2, p3

    add-int v4, p1, v4

    move/from16 v15, p5

    move v14, v1

    :goto_12
    if-ge v14, v0, :cond_37

    move-object/from16 v5, p0

    move v6, v4

    move/from16 v7, p2

    move-object/from16 v8, p4

    move v9, v15

    move/from16 v10, p6

    move v11, v3

    move/from16 v12, p9

    move/from16 v13, p10

    invoke-static/range {v5 .. v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_add_scaled_mul_small([III[IIIIII)V

    add-int v5, v2, v14

    add-int/lit8 v6, v0, -0x1

    if-ne v5, v6, :cond_30

    neg-int v3, v3

    move/from16 v4, p1

    goto :goto_32

    :cond_30
    add-int v4, v4, p3

    :goto_32
    add-int v15, v15, p7

    add-int/lit8 v14, v14, 0x1

    goto :goto_12

    :cond_37
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_3a
    return-void
.end method

.method private static poly_sub_scaled_ntt([IIII[IIII[IIII[II)V
    .registers 38

    move/from16 v7, p6

    invoke-static/range {p11 .. p11}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->mkn(I)I

    move-result v6

    add-int/lit8 v5, v7, 0x1

    invoke-static/range {p11 .. p11}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->mkn(I)I

    move-result v0

    add-int v16, p13, v0

    invoke-static/range {p11 .. p11}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->mkn(I)I

    move-result v0

    add-int v17, v16, v0

    mul-int v0, v6, v5

    add-int v18, v17, v0

    const/16 v19, 0x0

    move/from16 v4, v19

    :goto_1c
    if-ge v4, v5, :cond_d5

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    aget-object v0, v0, v4

    iget v3, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->p:I

    invoke-static {v3}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_ninv31(I)I

    move-result v2

    invoke-static {v3, v2}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_R2(II)I

    move-result v1

    invoke-static {v7, v3, v2, v1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_Rx(IIII)I

    move-result v20

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    aget-object v0, v0, v4

    iget v13, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->g:I

    move-object/from16 v8, p12

    move/from16 v9, p13

    move-object/from16 v10, p12

    move/from16 v11, v16

    move/from16 v12, p11

    move v14, v3

    move v15, v2

    invoke-static/range {v8 .. v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_mkgm2([II[IIIIII)V

    move/from16 v0, v19

    :goto_47
    if-ge v0, v6, :cond_56

    add-int v8, v18, v0

    aget v9, p8, v0

    invoke-static {v9, v3}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v9

    aput v9, p12, v8

    add-int/lit8 v0, v0, 0x1

    goto :goto_47

    :cond_56
    move-object/from16 v0, p12

    move v15, v1

    move/from16 v1, v18

    move v14, v2

    move-object/from16 v2, p12

    move v13, v3

    move/from16 v3, p13

    move/from16 v21, v4

    move/from16 v4, p11

    move/from16 v22, v5

    move v5, v13

    move v12, v6

    move v6, v14

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    add-int v23, v17, v21

    move/from16 v10, p5

    move/from16 v8, v19

    move/from16 v9, v23

    :goto_75
    if-ge v8, v12, :cond_8e

    move-object/from16 v0, p4

    move v1, v10

    move/from16 v2, p6

    move v3, v13

    move v4, v14

    move v5, v15

    move/from16 v6, v20

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_mod_small_signed([IIIIIII)I

    move-result v0

    aput v0, p12, v9

    add-int/lit8 v8, v8, 0x1

    add-int v10, v10, p7

    add-int v9, v9, v22

    goto :goto_75

    :cond_8e
    move-object/from16 v8, p12

    move/from16 v9, v23

    move/from16 v10, v22

    move-object/from16 v11, p12

    move v6, v12

    move/from16 v12, p13

    move v0, v13

    move/from16 v13, p11

    move v1, v14

    move v14, v0

    move v2, v15

    move v15, v1

    invoke-static/range {v8 .. v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2_ext([III[IIIII)V

    move/from16 v3, v19

    move/from16 v4, v23

    :goto_a7
    if-ge v3, v6, :cond_be

    add-int v5, v18, v3

    aget v5, p12, v5

    aget v8, p12, v4

    invoke-static {v5, v8, v0, v1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v5

    invoke-static {v5, v2, v0, v1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v5

    aput v5, p12, v4

    add-int/lit8 v3, v3, 0x1

    add-int v4, v4, v22

    goto :goto_a7

    :cond_be
    move-object/from16 v8, p12

    move/from16 v9, v23

    move/from16 v10, v22

    move-object/from16 v11, p12

    move/from16 v12, v16

    move/from16 v13, p11

    move v14, v0

    move v15, v1

    invoke-static/range {v8 .. v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2_ext([III[IIIII)V

    add-int/lit8 v4, v21, 0x1

    move/from16 v5, v22

    goto/16 :goto_1c

    :cond_d5
    move/from16 v22, v5

    const/4 v5, 0x1

    move-object/from16 v0, p12

    move/from16 v1, v17

    move/from16 v2, v22

    move/from16 v3, v22

    move v4, v6

    move v8, v6

    move-object/from16 v6, p12

    move/from16 v7, v18

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_rebuild_CRT([IIIIII[II)V

    move/from16 v9, p1

    move/from16 v10, v19

    :goto_ed
    if-ge v10, v8, :cond_108

    move-object/from16 v0, p0

    move v1, v9

    move/from16 v2, p2

    move-object/from16 v3, p12

    move/from16 v4, v17

    move/from16 v5, v22

    move/from16 v6, p9

    move/from16 v7, p10

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_sub_scaled([III[IIIII)V

    add-int/lit8 v10, v10, 0x1

    add-int v9, v9, p3

    add-int v17, v17, v22

    goto :goto_ed

    :cond_108
    return-void
.end method

.method private static solve_NTRU(I[B[B[BI[I)I
    .registers 24

    move/from16 v8, p0

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v11, p5

    invoke-static/range {p0 .. p0}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->mkn(I)I

    move-result v12

    invoke-static {v8, v9, v10, v11}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->solve_NTRU_deepest(I[B[B[I)I

    move-result v0

    const/4 v13, 0x0

    if-nez v0, :cond_14

    return v13

    :cond_14
    const/4 v0, 0x2

    if-gt v8, v0, :cond_25

    move v0, v8

    :goto_18
    add-int/lit8 v1, v0, -0x1

    if-lez v0, :cond_41

    invoke-static {v8, v9, v10, v1, v11}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->solve_NTRU_intermediate(I[B[BI[I)I

    move-result v0

    if-nez v0, :cond_23

    return v13

    :cond_23
    move v0, v1

    goto :goto_18

    :cond_25
    move v1, v8

    :goto_26
    add-int/lit8 v2, v1, -0x1

    if-le v1, v0, :cond_33

    invoke-static {v8, v9, v10, v2, v11}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->solve_NTRU_intermediate(I[B[BI[I)I

    move-result v1

    if-nez v1, :cond_31

    return v13

    :cond_31
    move v1, v2

    goto :goto_26

    :cond_33
    invoke-static {v8, v9, v10, v11}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->solve_NTRU_binary_depth1(I[B[B[I)I

    move-result v0

    if-nez v0, :cond_3a

    return v13

    :cond_3a
    invoke-static {v8, v9, v10, v11}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->solve_NTRU_binary_depth0(I[B[B[I)I

    move-result v0

    if-nez v0, :cond_41

    return v13

    :cond_41
    new-array v14, v12, [B

    const/4 v1, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, p1

    move-object/from16 v2, p5

    move/from16 v4, p4

    move/from16 v5, p0

    invoke-static/range {v0 .. v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->poly_big_to_small([BI[IIII)I

    move-result v0

    if-eqz v0, :cond_109

    const/4 v1, 0x0

    move-object v0, v14

    move-object/from16 v2, p5

    move v3, v12

    move/from16 v4, p4

    move/from16 v5, p0

    invoke-static/range {v0 .. v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->poly_big_to_small([BI[IIII)I

    move-result v0

    if-nez v0, :cond_64

    goto/16 :goto_109

    :cond_64
    add-int v15, v12, v12

    add-int v16, v15, v12

    add-int v17, v16, v12

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    aget-object v0, v0, v13

    iget v7, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->p:I

    invoke-static {v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_ninv31(I)I

    move-result v6

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    aget-object v0, v0, v13

    iget v5, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->g:I

    const/4 v3, 0x0

    move-object/from16 v0, p5

    move/from16 v1, v17

    move-object/from16 v2, p5

    move/from16 v4, p0

    move/from16 p4, v6

    move v6, v7

    move v13, v7

    move/from16 v7, p4

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_mkgm2([II[IIIIII)V

    const/4 v0, 0x0

    :goto_8d
    if-ge v0, v12, :cond_9a

    aget-byte v1, v14, v0

    invoke-static {v1, v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v1

    aput v1, v11, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_8d

    :cond_9a
    const/4 v0, 0x0

    :goto_9b
    if-ge v0, v12, :cond_be

    add-int v1, v12, v0

    aget-byte v2, v9, v0

    invoke-static {v2, v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v2

    aput v2, v11, v1

    add-int v1, v15, v0

    aget-byte v2, v10, v0

    invoke-static {v2, v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v2

    aput v2, v11, v1

    add-int v1, v16, v0

    aget-byte v2, p1, v0

    invoke-static {v2, v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v2

    aput v2, v11, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_9b

    :cond_be
    move-object/from16 v0, p5

    move v1, v12

    move-object/from16 v2, p5

    move/from16 v3, v17

    move/from16 v4, p0

    move v5, v13

    move/from16 v6, p4

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    move v1, v15

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    move/from16 v1, v16

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    const/4 v1, 0x0

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    const/16 v0, 0x3001

    const/4 v1, 0x1

    move/from16 v2, p4

    invoke-static {v0, v1, v13, v2}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v0

    const/4 v3, 0x0

    :goto_e4
    if-ge v3, v12, :cond_108

    add-int v4, v12, v3

    aget v4, v11, v4

    aget v5, v11, v3

    invoke-static {v4, v5, v13, v2}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v4

    add-int v5, v15, v3

    aget v5, v11, v5

    add-int v6, v16, v3

    aget v6, v11, v6

    invoke-static {v5, v6, v13, v2}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v5

    invoke-static {v4, v5, v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_sub(III)I

    move-result v4

    if-eq v4, v0, :cond_104

    const/4 v4, 0x0

    return v4

    :cond_104
    const/4 v4, 0x0

    add-int/lit8 v3, v3, 0x1

    goto :goto_e4

    :cond_108
    return v1

    :cond_109
    :goto_109
    move v4, v13

    return v4
.end method

.method private static solve_NTRU_binary_depth0(I[B[B[I)I
    .registers 27

    move/from16 v8, p0

    move-object/from16 v9, p3

    const/4 v10, 0x1

    shl-int v11, v10, v8

    shr-int/lit8 v12, v11, 0x1

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    const/4 v13, 0x0

    aget-object v0, v0, v13

    iget v14, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->p:I

    invoke-static {v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_ninv31(I)I

    move-result v15

    invoke-static {v14, v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_R2(II)I

    move-result v7

    add-int v6, v12, v12

    add-int v16, v6, v11

    add-int v17, v16, v11

    add-int v18, v17, v11

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    aget-object v0, v0, v13

    iget v5, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->g:I

    move-object/from16 v0, p3

    move/from16 v1, v17

    move-object/from16 v2, p3

    move/from16 v3, v18

    move/from16 v4, p0

    move v10, v6

    move v6, v14

    move v13, v7

    move v7, v15

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_mkgm2([II[IIIIII)V

    const/4 v0, 0x0

    :goto_38
    if-ge v0, v12, :cond_53

    invoke-static {v9, v0}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_one_to_plain([II)I

    move-result v1

    invoke-static {v1, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v1

    aput v1, v9, v0

    add-int v1, v12, v0

    invoke-static {v9, v1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_one_to_plain([II)I

    move-result v2

    invoke-static {v2, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v2

    aput v2, v9, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_38

    :cond_53
    add-int/lit8 v7, v8, -0x1

    const/4 v6, 0x0

    move-object/from16 v0, p3

    move v1, v6

    move-object/from16 v2, p3

    move/from16 v3, v17

    move v4, v7

    move v5, v14

    move v8, v6

    move v6, v15

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    move v1, v12

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    const/4 v0, 0x0

    :goto_69
    if-ge v0, v11, :cond_82

    add-int v6, v10, v0

    aget-byte v1, p1, v0

    invoke-static {v1, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v1

    aput v1, v9, v6

    add-int v1, v16, v0

    aget-byte v2, p2, v0

    invoke-static {v2, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v2

    aput v2, v9, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_69

    :cond_82
    move-object/from16 v0, p3

    move v1, v10

    move-object/from16 v2, p3

    move/from16 v3, v17

    move/from16 v4, p0

    move v5, v14

    move v6, v15

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    move/from16 v1, v16

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    const/4 v0, 0x0

    :goto_96
    if-ge v0, v11, :cond_dc

    add-int v6, v10, v0

    aget v1, v9, v6

    add-int/lit8 v2, v6, 0x1

    aget v3, v9, v2

    add-int v4, v16, v0

    aget v5, v9, v4

    add-int/lit8 v7, v4, 0x1

    aget v8, v9, v7

    shr-int/lit8 v20, v0, 0x1

    move/from16 v21, v11

    aget v11, v9, v20

    invoke-static {v11, v13, v14, v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v11

    add-int v20, v12, v20

    move/from16 v22, v12

    aget v12, v9, v20

    invoke-static {v12, v13, v14, v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v12

    invoke-static {v8, v11, v14, v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v8

    aput v8, v9, v6

    invoke-static {v5, v11, v14, v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v5

    aput v5, v9, v2

    invoke-static {v3, v12, v14, v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v2

    aput v2, v9, v4

    invoke-static {v1, v12, v14, v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v1

    aput v1, v9, v7

    add-int/lit8 v0, v0, 0x2

    move/from16 v11, v21

    move/from16 v12, v22

    const/4 v8, 0x0

    goto :goto_96

    :cond_dc
    move/from16 v21, v11

    move/from16 v22, v12

    move-object/from16 v0, p3

    move v1, v10

    move-object/from16 v2, p3

    move/from16 v3, v18

    move/from16 v4, p0

    move v5, v14

    move v6, v15

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2([II[IIIII)V

    move/from16 v1, v16

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2([II[IIIII)V

    add-int v11, v21, v21

    mul-int/lit8 v0, v21, 0x2

    const/4 v1, 0x0

    invoke-static {v9, v10, v9, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int v8, v11, v21

    add-int v10, v8, v21

    add-int v12, v10, v21

    add-int v16, v12, v21

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget v5, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->g:I

    move-object/from16 v0, p3

    move v1, v11

    move v3, v8

    move v6, v14

    move v7, v15

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_mkgm2([II[IIIIII)V

    const/16 v17, 0x0

    move/from16 v1, v17

    move v3, v11

    move v5, v14

    move v6, v15

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    move/from16 v1, v21

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    const/4 v0, 0x0

    aget-byte v1, p1, v0

    invoke-static {v1, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v0

    aput v0, v9, v16

    aput v0, v9, v12

    move/from16 v7, v21

    const/4 v0, 0x1

    :goto_130
    if-ge v0, v7, :cond_14b

    add-int v1, v12, v0

    aget-byte v2, p1, v0

    invoke-static {v2, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v2

    aput v2, v9, v1

    add-int v1, v16, v7

    sub-int/2addr v1, v0

    aget-byte v2, p1, v0

    neg-int v2, v2

    invoke-static {v2, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v2

    aput v2, v9, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_130

    :cond_14b
    move-object/from16 v0, p3

    move v1, v12

    move-object/from16 v2, p3

    move v3, v11

    move/from16 v4, p0

    move v5, v14

    move v6, v15

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    move/from16 v1, v16

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    const/4 v0, 0x0

    :goto_15e
    if-ge v0, v7, :cond_181

    add-int v1, v16, v0

    aget v1, v9, v1

    invoke-static {v1, v13, v14, v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v1

    add-int v2, v8, v0

    aget v3, v9, v0

    invoke-static {v1, v3, v14, v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v3

    aput v3, v9, v2

    add-int v2, v10, v0

    add-int v3, v12, v0

    aget v3, v9, v3

    invoke-static {v1, v3, v14, v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v1

    aput v1, v9, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_15e

    :cond_181
    const/4 v0, 0x0

    aget-byte v1, p2, v0

    invoke-static {v1, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v0

    aput v0, v9, v16

    aput v0, v9, v12

    const/4 v0, 0x1

    :goto_18d
    if-ge v0, v7, :cond_1a8

    add-int v1, v12, v0

    aget-byte v2, p2, v0

    invoke-static {v2, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v2

    aput v2, v9, v1

    add-int v1, v16, v7

    sub-int/2addr v1, v0

    aget-byte v2, p2, v0

    neg-int v2, v2

    invoke-static {v2, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v2

    aput v2, v9, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_18d

    :cond_1a8
    move-object/from16 v0, p3

    move v1, v12

    move-object/from16 v2, p3

    move v3, v11

    move/from16 v4, p0

    move v5, v14

    move v6, v15

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    move/from16 v1, v16

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    const/4 v0, 0x0

    :goto_1bb
    if-ge v0, v7, :cond_1ec

    add-int v1, v16, v0

    aget v1, v9, v1

    invoke-static {v1, v13, v14, v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v1

    add-int v2, v8, v0

    aget v3, v9, v2

    add-int v4, v7, v0

    aget v4, v9, v4

    invoke-static {v1, v4, v14, v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v4

    invoke-static {v3, v4, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_add(III)I

    move-result v3

    aput v3, v9, v2

    add-int v2, v10, v0

    aget v3, v9, v2

    add-int v4, v12, v0

    aget v4, v9, v4

    invoke-static {v1, v4, v14, v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v1

    invoke-static {v3, v1, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_add(III)I

    move-result v1

    aput v1, v9, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_1bb

    :cond_1ec
    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget v5, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->g:I

    move-object/from16 v0, p3

    move v1, v11

    move-object/from16 v2, p3

    move v3, v12

    move/from16 v4, p0

    move v6, v14

    move/from16 v18, v13

    move v13, v7

    move v7, v15

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_mkgm2([II[IIIIII)V

    move v1, v8

    move v5, v14

    move v6, v15

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2([II[IIIII)V

    move v1, v10

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2([II[IIIII)V

    const/4 v1, 0x0

    :goto_20e
    if-ge v1, v13, :cond_229

    add-int v0, v11, v1

    add-int v2, v8, v1

    aget v3, v9, v2

    invoke-static {v3, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_norm(II)I

    move-result v3

    aput v3, v9, v0

    add-int v0, v10, v1

    aget v0, v9, v0

    invoke-static {v0, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_norm(II)I

    move-result v0

    aput v0, v9, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_20e

    :cond_229
    mul-int/lit8 v0, v13, 0x3

    new-array v0, v0, [D

    const/4 v1, 0x0

    :goto_22e
    if-ge v1, v13, :cond_23c

    add-int v2, v11, v1

    add-int v3, v8, v1

    aget v3, v9, v3

    int-to-double v3, v3

    aput-wide v3, v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_22e

    :cond_23c
    move/from16 v7, p0

    invoke-static {v0, v11, v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->FFT([DII)V

    move/from16 v1, v22

    invoke-static {v0, v11, v0, v13, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v1, v13

    const/4 v2, 0x0

    :goto_248
    if-ge v2, v13, :cond_256

    add-int v3, v1, v2

    add-int v4, v11, v2

    aget v4, v9, v4

    int-to-double v4, v4

    aput-wide v4, v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_248

    :cond_256
    invoke-static {v0, v1, v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->FFT([DII)V

    invoke-static {v0, v1, v0, v13, v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_div_autoadj_fft([DI[DII)V

    invoke-static {v0, v1, v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->iFFT([DII)V

    const/4 v2, 0x0

    :goto_260
    if-ge v2, v13, :cond_276

    add-int v3, v11, v2

    add-int v4, v1, v2

    aget-wide v4, v0, v4

    invoke-static {v4, v5}, Lorg/bouncycastle/pqc/crypto/falcon/FPREngine;->fpr_rint(D)J

    move-result-wide v4

    long-to-int v4, v4

    invoke-static {v4, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v4

    aput v4, v9, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_260

    :cond_276
    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    const/16 v19, 0x0

    aget-object v0, v0, v19

    iget v5, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->g:I

    move-object/from16 v0, p3

    move v1, v8

    move-object/from16 v2, p3

    move v3, v10

    move/from16 v4, p0

    move v6, v14

    move v7, v15

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_mkgm2([II[IIIIII)V

    move/from16 v1, v19

    :goto_28d
    if-ge v1, v13, :cond_2a6

    add-int v0, v12, v1

    aget-byte v2, p1, v1

    invoke-static {v2, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v2

    aput v2, v9, v0

    add-int v0, v16, v1

    aget-byte v2, p2, v1

    invoke-static {v2, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v2

    aput v2, v9, v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_28d

    :cond_2a6
    move-object/from16 v0, p3

    move v1, v11

    move-object/from16 v2, p3

    move v3, v8

    move/from16 v4, p0

    move v5, v14

    move v6, v15

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    move v1, v12

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    move/from16 v1, v16

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    move/from16 v1, v19

    :goto_2be
    if-ge v1, v13, :cond_2ef

    add-int v0, v11, v1

    aget v0, v9, v0

    move/from16 v2, v18

    invoke-static {v0, v2, v14, v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v0

    aget v3, v9, v1

    add-int v4, v12, v1

    aget v4, v9, v4

    invoke-static {v0, v4, v14, v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v4

    invoke-static {v3, v4, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_sub(III)I

    move-result v3

    aput v3, v9, v1

    add-int v3, v13, v1

    aget v4, v9, v3

    add-int v5, v16, v1

    aget v5, v9, v5

    invoke-static {v0, v5, v14, v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v0

    invoke-static {v4, v0, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_sub(III)I

    move-result v0

    aput v0, v9, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_2be

    :cond_2ef
    move-object/from16 v0, p3

    move/from16 v1, v17

    move-object/from16 v2, p3

    move v3, v10

    move/from16 v4, p0

    move v5, v14

    move v6, v15

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2([II[IIIII)V

    move v1, v13

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2([II[IIIII)V

    move/from16 v0, v19

    :goto_303
    if-ge v0, v13, :cond_31a

    aget v1, v9, v0

    invoke-static {v1, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_norm(II)I

    move-result v1

    aput v1, v9, v0

    add-int v11, v13, v0

    aget v1, v9, v11

    invoke-static {v1, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_norm(II)I

    move-result v1

    aput v1, v9, v11

    add-int/lit8 v0, v0, 0x1

    goto :goto_303

    :cond_31a
    const/4 v0, 0x1

    return v0
.end method

.method private static solve_NTRU_binary_depth1(I[B[B[I)I
    .registers 38

    move-object/from16 v8, p3

    const/4 v9, 0x1

    shl-int v10, v9, p0

    add-int/lit8 v11, p0, -0x1

    shl-int v12, v9, v11

    shr-int/lit8 v13, v12, 0x1

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->MAX_BL_SMALL:[I

    aget v14, v0, v9

    const/4 v1, 0x2

    aget v7, v0, v1

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->MAX_BL_LARGE:[I

    aget v15, v0, v9

    mul-int v16, v7, v13

    add-int v6, v16, v16

    mul-int v5, v15, v12

    add-int v4, v6, v5

    const/4 v3, 0x0

    move v2, v3

    :goto_20
    if-ge v2, v15, :cond_a5

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    aget-object v0, v0, v2

    iget v1, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->p:I

    invoke-static {v1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_ninv31(I)I

    move-result v0

    invoke-static {v1, v0}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_R2(II)I

    move-result v9

    invoke-static {v7, v1, v0, v9}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_Rx(IIII)I

    move-result v17

    add-int v18, v6, v2

    add-int v19, v4, v2

    move/from16 v21, v3

    move/from16 v20, v11

    move/from16 v22, v16

    move/from16 v11, v21

    :goto_40
    if-ge v11, v13, :cond_8b

    move/from16 v23, v0

    move-object/from16 v0, p3

    move/from16 v24, v1

    move/from16 v1, v21

    move/from16 v25, v2

    move v2, v7

    move/from16 v26, v13

    move v13, v3

    move/from16 v3, v24

    move/from16 v27, v4

    move/from16 v4, v23

    move/from16 v28, v10

    move v10, v5

    move v5, v9

    move/from16 v29, v12

    move v12, v6

    move/from16 v6, v17

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_mod_small_signed([IIIIIII)I

    move-result v0

    aput v0, v8, v18

    move-object/from16 v0, p3

    move/from16 v1, v22

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_mod_small_signed([IIIIIII)I

    move-result v0

    aput v0, v8, v19

    add-int/lit8 v11, v11, 0x1

    add-int v21, v21, v7

    add-int v22, v22, v7

    add-int v18, v18, v15

    add-int v19, v19, v15

    move v5, v10

    move v6, v12

    move v3, v13

    move/from16 v0, v23

    move/from16 v1, v24

    move/from16 v2, v25

    move/from16 v13, v26

    move/from16 v4, v27

    move/from16 v10, v28

    move/from16 v12, v29

    goto :goto_40

    :cond_8b
    move/from16 v25, v2

    move/from16 v27, v4

    move/from16 v28, v10

    move/from16 v29, v12

    move/from16 v26, v13

    move v13, v3

    move v10, v5

    move v12, v6

    add-int/lit8 v2, v25, 0x1

    move/from16 v11, v20

    move/from16 v13, v26

    move/from16 v10, v28

    move/from16 v12, v29

    const/4 v9, 0x1

    goto/16 :goto_20

    :cond_a5
    move/from16 v27, v4

    move/from16 v28, v10

    move/from16 v20, v11

    move/from16 v29, v12

    move/from16 v26, v13

    move v13, v3

    move v10, v5

    move v12, v6

    invoke-static {v8, v12, v8, v13, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move/from16 v6, v27

    invoke-static {v8, v6, v8, v10, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int v9, v10, v10

    mul-int v11, v14, v29

    add-int v12, v9, v11

    add-int v16, v12, v11

    move v7, v13

    :goto_c3
    if-ge v7, v15, :cond_27d

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    aget-object v0, v0, v7

    iget v6, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->p:I

    invoke-static {v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_ninv31(I)I

    move-result v5

    invoke-static {v6, v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_R2(II)I

    move-result v4

    add-int v3, v16, v28

    add-int v2, v3, v29

    add-int v1, v2, v28

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    aget-object v0, v0, v7

    iget v0, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->g:I

    move/from16 v17, v0

    move-object/from16 v0, p3

    move v13, v1

    move/from16 v1, v16

    move/from16 v19, v11

    move v11, v2

    move-object/from16 v2, p3

    move/from16 v21, v3

    move/from16 v22, v4

    move/from16 v4, p0

    move/from16 v23, v5

    move/from16 v5, v17

    move/from16 v17, v6

    move/from16 v24, v12

    move v12, v7

    move/from16 v7, v23

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_mkgm2([II[IIIIII)V

    move/from16 v7, v28

    const/4 v3, 0x0

    :goto_102
    if-ge v3, v7, :cond_11d

    add-int v2, v11, v3

    aget-byte v0, p1, v3

    move/from16 v6, v17

    invoke-static {v0, v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v0

    aput v0, v8, v2

    add-int v1, v13, v3

    aget-byte v0, p2, v3

    invoke-static {v0, v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_set(II)I

    move-result v0

    aput v0, v8, v1

    add-int/lit8 v3, v3, 0x1

    goto :goto_102

    :cond_11d
    move/from16 v6, v17

    move-object/from16 v0, p3

    move v1, v11

    move-object/from16 v2, p3

    move/from16 v3, v16

    move/from16 v4, p0

    move v5, v6

    move/from16 v6, v23

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    move v1, v13

    move/from16 v5, v17

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    move/from16 v5, p0

    move/from16 v6, v20

    :goto_138
    if-le v5, v6, :cond_152

    move-object/from16 v0, p3

    move v1, v11

    move v2, v5

    move/from16 v3, v17

    move/from16 v4, v23

    move/from16 v20, v5

    move/from16 v5, v22

    invoke-static/range {v0 .. v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_poly_rec_res([IIIIII)V

    move v1, v13

    move/from16 v2, v20

    invoke-static/range {v0 .. v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_poly_rec_res([IIIIII)V

    add-int/lit8 v5, v20, -0x1

    goto :goto_138

    :cond_152
    add-int v5, v16, v29

    move/from16 v0, v21

    move/from16 v4, v29

    invoke-static {v8, v0, v8, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int v3, v5, v4

    invoke-static {v8, v11, v8, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int v11, v3, v4

    invoke-static {v8, v13, v8, v11, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int v13, v11, v4

    add-int v20, v13, v26

    add-int v21, v10, v12

    move v1, v12

    move/from16 v25, v21

    move/from16 v2, v26

    const/4 v0, 0x0

    :goto_171
    if-ge v0, v2, :cond_185

    add-int v26, v13, v0

    aget v27, v8, v1

    aput v27, v8, v26

    add-int v26, v20, v0

    aget v27, v8, v25

    aput v27, v8, v26

    add-int/lit8 v0, v0, 0x1

    add-int/2addr v1, v15

    add-int v25, v25, v15

    goto :goto_171

    :cond_185
    add-int/lit8 v25, p0, -0x2

    move-object/from16 v0, p3

    move v1, v13

    move/from16 v26, v10

    move v10, v2

    move-object/from16 v2, p3

    move/from16 v27, v3

    move/from16 v3, v16

    move/from16 v30, v4

    move/from16 v4, v25

    move/from16 v28, v5

    move/from16 v5, v17

    move/from16 v29, v6

    move/from16 v6, v23

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    move/from16 v1, v20

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    move v0, v12

    move/from16 v1, v21

    const/4 v3, 0x0

    :goto_1ab
    if-ge v3, v10, :cond_214

    shl-int/lit8 v2, v3, 0x1

    add-int v4, v27, v2

    aget v5, v8, v4

    const/4 v6, 0x1

    add-int/2addr v4, v6

    aget v4, v8, v4

    add-int/2addr v2, v11

    move/from16 v25, v7

    aget v7, v8, v2

    add-int/2addr v2, v6

    aget v2, v8, v2

    add-int v6, v13, v3

    aget v6, v8, v6

    move/from16 v31, v13

    move/from16 v13, v17

    move/from16 v17, v10

    move/from16 v10, v23

    move/from16 v33, v22

    move/from16 v22, v9

    move/from16 v9, v33

    invoke-static {v6, v9, v13, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v6

    add-int v23, v20, v3

    move/from16 v32, v11

    aget v11, v8, v23

    invoke-static {v11, v9, v13, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v11

    invoke-static {v2, v6, v13, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v2

    aput v2, v8, v0

    add-int v2, v0, v15

    invoke-static {v7, v6, v13, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v6

    aput v6, v8, v2

    invoke-static {v4, v11, v13, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v2

    aput v2, v8, v1

    add-int v2, v1, v15

    invoke-static {v5, v11, v13, v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v4

    aput v4, v8, v2

    add-int/lit8 v3, v3, 0x1

    shl-int/lit8 v2, v15, 0x1

    add-int/2addr v0, v2

    add-int/2addr v1, v2

    move/from16 v23, v10

    move/from16 v10, v17

    move/from16 v7, v25

    move/from16 v11, v32

    move/from16 v17, v13

    move/from16 v13, v31

    move/from16 v33, v22

    move/from16 v22, v9

    move/from16 v9, v33

    goto :goto_1ab

    :cond_214
    move/from16 v25, v7

    move/from16 v22, v9

    move/from16 v32, v11

    move/from16 v13, v17

    move/from16 v17, v10

    move/from16 v10, v23

    move-object/from16 v0, p3

    move v1, v12

    move v2, v15

    move-object/from16 v3, p3

    move/from16 v4, v28

    move/from16 v5, v29

    move v6, v13

    move/from16 v9, v25

    move v7, v10

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2_ext([III[IIIII)V

    move/from16 v1, v21

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2_ext([III[IIIII)V

    if-ge v12, v14, :cond_266

    move-object/from16 v0, p3

    move/from16 v1, v27

    move-object/from16 v2, p3

    move/from16 v3, v28

    move/from16 v4, v29

    move v5, v13

    move v6, v10

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2([II[IIIII)V

    move/from16 v1, v32

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2([II[IIIII)V

    add-int v0, v22, v12

    add-int v1, v24, v12

    move/from16 v10, v30

    const/4 v3, 0x0

    :goto_253
    if-ge v3, v10, :cond_268

    add-int v2, v27, v3

    aget v2, v8, v2

    aput v2, v8, v0

    add-int v11, v32, v3

    aget v2, v8, v11

    aput v2, v8, v1

    add-int/lit8 v3, v3, 0x1

    add-int/2addr v0, v14

    add-int/2addr v1, v14

    goto :goto_253

    :cond_266
    move/from16 v10, v30

    :cond_268
    add-int/lit8 v7, v12, 0x1

    move/from16 v28, v9

    move/from16 v11, v19

    move/from16 v9, v22

    move/from16 v12, v24

    move/from16 v20, v29

    const/4 v13, 0x0

    move/from16 v29, v10

    move/from16 v10, v26

    move/from16 v26, v17

    goto/16 :goto_c3

    :cond_27d
    move/from16 v22, v9

    move/from16 v19, v11

    move/from16 v17, v26

    move/from16 v26, v10

    move/from16 v10, v29

    move/from16 v29, v20

    shl-int/lit8 v9, v10, 0x1

    const/4 v5, 0x1

    const/4 v11, 0x0

    move-object/from16 v0, p3

    move v1, v11

    move v2, v15

    move v3, v15

    move v4, v9

    move-object/from16 v6, p3

    move/from16 v7, v16

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_rebuild_CRT([IIIIII[II)V

    move/from16 v1, v22

    move v2, v14

    move v3, v14

    invoke-static/range {v0 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_rebuild_CRT([IIIIII[II)V

    new-array v7, v10, [D

    new-array v9, v10, [D

    move-object v0, v7

    move-object/from16 v1, p3

    move v2, v11

    move v3, v15

    move v4, v15

    move/from16 v5, v29

    invoke-static/range {v0 .. v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->poly_big_to_fp([D[IIIII)V

    move-object v0, v9

    move/from16 v2, v26

    invoke-static/range {v0 .. v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->poly_big_to_fp([D[IIIII)V

    mul-int/lit8 v0, v14, 0x2

    mul-int/2addr v0, v10

    move/from16 v5, v22

    const/4 v1, 0x0

    invoke-static {v8, v5, v8, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-array v11, v10, [D

    new-array v12, v10, [D

    const/4 v2, 0x0

    move-object v0, v11

    move-object/from16 v1, p3

    move v3, v14

    move v4, v14

    move/from16 v5, v29

    invoke-static/range {v0 .. v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->poly_big_to_fp([D[IIIII)V

    move-object v0, v12

    move/from16 v2, v19

    invoke-static/range {v0 .. v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->poly_big_to_fp([D[IIIII)V

    move/from16 v13, v29

    const/4 v0, 0x0

    invoke-static {v7, v0, v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->FFT([DII)V

    invoke-static {v9, v0, v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->FFT([DII)V

    invoke-static {v11, v0, v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->FFT([DII)V

    invoke-static {v12, v0, v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->FFT([DII)V

    new-array v14, v10, [D

    move/from16 v0, v17

    new-array v15, v0, [D

    move-object v0, v14

    move-object v1, v7

    move-object v2, v9

    move-object v3, v11

    move-object v4, v12

    move v5, v13

    invoke-static/range {v0 .. v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_add_muladj_fft([D[D[D[D[DI)V

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x0

    move-object v0, v15

    move-object v2, v11

    move v6, v13

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_invnorm2_fft([DI[DI[DII)V

    const/4 v0, 0x0

    invoke-static {v14, v0, v15, v0, v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_mul_autoadj_fft([DI[DII)V

    invoke-static {v14, v0, v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->iFFT([DII)V

    const/4 v3, 0x0

    :goto_303
    if-ge v3, v10, :cond_320

    aget-wide v0, v14, v3

    const-wide/high16 v4, 0x43e0000000000000L    # 9.223372036854776E18

    cmpl-double v2, v0, v4

    if-gez v2, :cond_31e

    const-wide/high16 v4, -0x3c20000000000000L    # -9.223372036854776E18

    cmpl-double v2, v4, v0

    if-ltz v2, :cond_314

    goto :goto_31e

    :cond_314
    invoke-static {v0, v1}, Lorg/bouncycastle/pqc/crypto/falcon/FPREngine;->fpr_rint(D)J

    move-result-wide v0

    long-to-double v0, v0

    aput-wide v0, v14, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_303

    :cond_31e
    :goto_31e
    const/4 v0, 0x0

    return v0

    :cond_320
    const/4 v0, 0x0

    invoke-static {v14, v0, v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->FFT([DII)V

    invoke-static {v11, v0, v14, v0, v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_mul_fft([DI[DII)V

    invoke-static {v12, v0, v14, v0, v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_mul_fft([DI[DII)V

    invoke-static {v7, v0, v11, v0, v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_sub([DI[DII)V

    invoke-static {v9, v0, v12, v0, v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_sub([DI[DII)V

    invoke-static {v7, v0, v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->iFFT([DII)V

    invoke-static {v9, v0, v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->iFFT([DII)V

    move v3, v0

    :goto_337
    if-ge v3, v10, :cond_350

    aget-wide v0, v7, v3

    invoke-static {v0, v1}, Lorg/bouncycastle/pqc/crypto/falcon/FPREngine;->fpr_rint(D)J

    move-result-wide v0

    long-to-int v0, v0

    aput v0, v8, v3

    add-int v12, v10, v3

    aget-wide v0, v9, v3

    invoke-static {v0, v1}, Lorg/bouncycastle/pqc/crypto/falcon/FPREngine;->fpr_rint(D)J

    move-result-wide v0

    long-to-int v0, v0

    aput v0, v8, v12

    add-int/lit8 v3, v3, 0x1

    goto :goto_337

    :cond_350
    const/4 v0, 0x1

    return v0
.end method

.method private static solve_NTRU_deepest(I[B[B[I)I
    .registers 16

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->MAX_BL_SMALL:[I

    aget v0, v0, p0

    add-int v9, v0, v0

    add-int v10, v9, v0

    add-int v11, v10, v0

    const/4 v7, 0x0

    move-object v1, p3

    move v2, v9

    move-object v3, p1

    move-object v4, p2

    move v5, p0

    move v6, p0

    invoke-static/range {v1 .. v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->make_fg([II[B[BIII)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    move v3, v0

    move v4, v0

    move-object v7, p3

    move v8, v11

    invoke-static/range {v1 .. v8}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_rebuild_CRT([IIIIII[II)V

    const/4 p0, 0x0

    move v2, v0

    move-object v3, p3

    move v4, p0

    move-object v5, p3

    move v6, v9

    move v8, v10

    move v9, v0

    move-object v10, p3

    invoke-static/range {v1 .. v11}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_bezout([II[II[II[III[II)I

    move-result p1

    const/4 p2, 0x0

    if-nez p1, :cond_2e

    return p2

    :cond_2e
    const/16 p1, 0x3001

    invoke-static {p3, p0, v0, p1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_mul_small([IIII)I

    move-result p0

    if-nez p0, :cond_3f

    invoke-static {p3, v0, v0, p1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_mul_small([IIII)I

    move-result p0

    if-eqz p0, :cond_3d

    goto :goto_3f

    :cond_3d
    const/4 p0, 0x1

    return p0

    :cond_3f
    :goto_3f
    return p2
.end method

.method private static solve_NTRU_intermediate(I[B[BI[I)I
    .registers 46

    move/from16 v7, p3

    move-object/from16 v15, p4

    sub-int v14, p0, v7

    const/16 v22, 0x1

    shl-int v13, v22, v14

    shr-int/lit8 v12, v13, 0x1

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->MAX_BL_SMALL:[I

    aget v11, v0, v7

    add-int/lit8 v1, v7, 0x1

    aget v8, v0, v1

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->MAX_BL_LARGE:[I

    aget v10, v0, v7

    mul-int v9, v8, v12

    add-int v6, v9, v9

    const/16 v16, 0x1

    move-object/from16 v0, p4

    move v1, v6

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p0

    move/from16 v5, p3

    move/from16 v17, v14

    move v14, v6

    move/from16 v6, v16

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->make_fg([II[B[BIII)V

    mul-int v23, v13, v10

    add-int v6, v23, v23

    mul-int v0, v13, v11

    add-int v1, v0, v0

    invoke-static {v15, v14, v15, v6, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int v24, v6, v0

    add-int v14, v24, v0

    add-int v0, v9, v9

    const/4 v5, 0x0

    invoke-static {v15, v5, v15, v14, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v9, v14

    move v4, v5

    :goto_48
    if-ge v4, v10, :cond_ac

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    aget-object v0, v0, v4

    iget v3, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->p:I

    invoke-static {v3}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_ninv31(I)I

    move-result v2

    invoke-static {v3, v2}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_R2(II)I

    move-result v1

    invoke-static {v8, v3, v2, v1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_Rx(IIII)I

    move-result v16

    add-int v0, v23, v4

    move/from16 v18, v0

    move/from16 v19, v4

    move v0, v5

    move/from16 v21, v9

    move/from16 v20, v14

    :goto_67
    if-ge v0, v12, :cond_a4

    move/from16 v25, v0

    move-object/from16 v0, p4

    move/from16 v26, v1

    move/from16 v1, v20

    move/from16 v27, v2

    move v2, v8

    move/from16 v28, v3

    move/from16 v29, v4

    move/from16 v4, v27

    move/from16 v5, v26

    move/from16 v31, v6

    move/from16 v6, v16

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_mod_small_signed([IIIIIII)I

    move-result v0

    aput v0, v15, v19

    move-object/from16 v0, p4

    move/from16 v1, v21

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_mod_small_signed([IIIIIII)I

    move-result v0

    aput v0, v15, v18

    add-int/lit8 v0, v25, 0x1

    add-int v20, v20, v8

    add-int v21, v21, v8

    add-int v19, v19, v10

    add-int v18, v18, v10

    move/from16 v1, v26

    move/from16 v2, v27

    move/from16 v4, v29

    move/from16 v6, v31

    const/4 v5, 0x0

    goto :goto_67

    :cond_a4
    move/from16 v29, v4

    move/from16 v31, v6

    add-int/lit8 v4, v29, 0x1

    const/4 v5, 0x0

    goto :goto_48

    :cond_ac
    move/from16 v31, v6

    const/4 v6, 0x0

    :goto_af
    if-ge v6, v10, :cond_282

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    aget-object v0, v0, v6

    iget v5, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->p:I

    invoke-static {v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_ninv31(I)I

    move-result v4

    invoke-static {v5, v4}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_R2(II)I

    move-result v3

    if-ne v6, v11, :cond_e7

    const/4 v0, 0x1

    move-object/from16 v8, p4

    move/from16 v9, v31

    move/from16 v25, v10

    move v10, v11

    move v2, v11

    move v1, v12

    move v12, v13

    move/from16 p0, v13

    move v13, v0

    move/from16 v26, v14

    move/from16 v0, v17

    move-object/from16 v14, p4

    move-object v7, v15

    move/from16 v15, v26

    invoke-static/range {v8 .. v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_rebuild_CRT([IIIIII[II)V

    const/4 v13, 0x1

    move/from16 v9, v24

    move v10, v2

    move/from16 v12, p0

    invoke-static/range {v8 .. v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_rebuild_CRT([IIIIII[II)V

    move/from16 v15, p0

    goto :goto_f1

    :cond_e7
    move/from16 v25, v10

    move v2, v11

    move v1, v12

    move/from16 v26, v14

    move-object v7, v15

    move/from16 v0, v17

    move v15, v13

    :goto_f1
    add-int v16, v26, v15

    add-int v17, v16, v15

    add-int v18, v17, v15

    sget-object v8, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    aget-object v8, v8, v6

    iget v13, v8, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->g:I

    move-object/from16 v8, p4

    move/from16 v9, v26

    move-object/from16 v10, p4

    move/from16 v11, v16

    move v12, v0

    move v14, v5

    move/from16 p0, v1

    move v1, v15

    move v15, v4

    invoke-static/range {v8 .. v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_mkgm2([II[IIIIII)V

    if-ge v6, v2, :cond_14c

    add-int v9, v31, v6

    add-int v19, v24, v6

    move v10, v9

    move/from16 v11, v19

    const/4 v8, 0x0

    :goto_118
    if-ge v8, v1, :cond_12b

    add-int v12, v17, v8

    aget v13, v7, v10

    aput v13, v7, v12

    add-int v12, v18, v8

    aget v13, v7, v11

    aput v13, v7, v12

    add-int/lit8 v8, v8, 0x1

    add-int/2addr v10, v2

    add-int/2addr v11, v2

    goto :goto_118

    :cond_12b
    move-object/from16 v8, p4

    move v10, v2

    move-object/from16 v11, p4

    move/from16 v12, v16

    move v13, v0

    move v14, v5

    move v15, v4

    invoke-static/range {v8 .. v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2_ext([III[IIIII)V

    move/from16 v9, v19

    invoke-static/range {v8 .. v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2_ext([III[IIIII)V

    move/from16 v13, p0

    move v15, v0

    move v14, v1

    move v12, v2

    move/from16 p1, v3

    move/from16 p2, v4

    move/from16 v19, v5

    move/from16 v20, v6

    goto/16 :goto_1b3

    :cond_14c
    invoke-static {v2, v5, v4, v3}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_Rx(IIII)I

    move-result v8

    move/from16 v11, v24

    move/from16 v10, v31

    const/4 v9, 0x0

    :goto_155
    if-ge v9, v1, :cond_193

    add-int v12, v17, v9

    move v15, v0

    move-object/from16 v0, p4

    move/from16 v13, p0

    move v14, v1

    move v1, v10

    move/from16 p0, v2

    move/from16 p1, v3

    move v3, v5

    move/from16 p2, v4

    move/from16 v19, v5

    move/from16 v5, p1

    move/from16 v20, v6

    move v6, v8

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_mod_small_signed([IIIIIII)I

    move-result v0

    aput v0, v7, v12

    add-int v12, v18, v9

    move-object/from16 v0, p4

    move v1, v11

    move/from16 v3, v19

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_mod_small_signed([IIIIIII)I

    move-result v0

    aput v0, v7, v12

    add-int/lit8 v9, v9, 0x1

    move/from16 v12, p0

    add-int/2addr v10, v12

    add-int/2addr v11, v12

    move/from16 v3, p1

    move v2, v12

    move/from16 p0, v13

    move v1, v14

    move v0, v15

    move/from16 v5, v19

    move/from16 v6, v20

    goto :goto_155

    :cond_193
    move/from16 v13, p0

    move v15, v0

    move v14, v1

    move v12, v2

    move/from16 p1, v3

    move/from16 p2, v4

    move/from16 v19, v5

    move/from16 v20, v6

    move-object/from16 v0, p4

    move/from16 v1, v17

    move-object/from16 v2, p4

    move/from16 v3, v26

    move v4, v15

    move/from16 v6, p2

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    move/from16 v1, v18

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    :goto_1b3
    add-int v8, v18, v14

    add-int v9, v8, v13

    add-int v21, v23, v20

    move/from16 v6, v20

    move/from16 v0, v21

    const/4 v5, 0x0

    :goto_1be
    if-ge v5, v13, :cond_1d3

    add-int v1, v8, v5

    aget v2, v7, v6

    aput v2, v7, v1

    add-int v1, v9, v5

    aget v2, v7, v0

    aput v2, v7, v1

    add-int/lit8 v5, v5, 0x1

    add-int v6, v6, v25

    add-int v0, v0, v25

    goto :goto_1be

    :cond_1d3
    add-int/lit8 v10, v15, -0x1

    move-object/from16 v0, p4

    move v1, v8

    move-object/from16 v2, p4

    move/from16 v3, v26

    move v4, v10

    move/from16 v5, v19

    move/from16 v6, p2

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    move v1, v9

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_NTT2([II[IIIII)V

    move/from16 v6, v20

    move/from16 v0, v21

    const/4 v5, 0x0

    :goto_1ed
    if-ge v5, v13, :cond_250

    shl-int/lit8 v1, v5, 0x1

    add-int v2, v17, v1

    aget v3, v7, v2

    add-int/lit8 v2, v2, 0x1

    aget v2, v7, v2

    add-int v1, v18, v1

    aget v4, v7, v1

    add-int/lit8 v1, v1, 0x1

    aget v1, v7, v1

    add-int v10, v8, v5

    aget v10, v7, v10

    move/from16 p0, v14

    move/from16 v11, v19

    move/from16 v14, p2

    move/from16 v40, v8

    move/from16 v8, p1

    move/from16 p1, v40

    invoke-static {v10, v8, v11, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v10

    add-int v19, v9, v5

    move/from16 p2, v9

    aget v9, v7, v19

    invoke-static {v9, v8, v11, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v9

    invoke-static {v1, v10, v11, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v1

    aput v1, v7, v6

    add-int v1, v6, v25

    invoke-static {v4, v10, v11, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v4

    aput v4, v7, v1

    invoke-static {v2, v9, v11, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v1

    aput v1, v7, v0

    add-int v10, v0, v25

    invoke-static {v3, v9, v11, v14}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v1

    aput v1, v7, v10

    add-int/lit8 v5, v5, 0x1

    shl-int/lit8 v1, v25, 0x1

    add-int/2addr v6, v1

    add-int/2addr v0, v1

    move/from16 v9, p2

    move/from16 v19, v11

    move/from16 p2, v14

    move/from16 v14, p0

    move/from16 v40, v8

    move/from16 v8, p1

    move/from16 p1, v40

    goto :goto_1ed

    :cond_250
    move/from16 p0, v14

    move/from16 v11, v19

    move/from16 v14, p2

    move-object/from16 v8, p4

    move/from16 v9, v20

    move/from16 v10, v25

    move v0, v11

    move-object/from16 v11, p4

    move v6, v12

    move/from16 v12, v16

    move v1, v13

    move v13, v15

    move/from16 v5, p0

    move v2, v14

    move v14, v0

    move v4, v15

    move v15, v2

    invoke-static/range {v8 .. v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2_ext([III[IIIII)V

    move/from16 v9, v21

    move v13, v4

    invoke-static/range {v8 .. v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_iNTT2_ext([III[IIIII)V

    add-int/lit8 v0, v20, 0x1

    move v12, v1

    move/from16 v17, v4

    move v13, v5

    move v11, v6

    move-object v15, v7

    move/from16 v14, v26

    move/from16 v7, p3

    move v6, v0

    goto/16 :goto_af

    :cond_282
    move/from16 v25, v10

    move v6, v11

    move v1, v12

    move v5, v13

    move/from16 v26, v14

    move-object v7, v15

    move/from16 v4, v17

    const/4 v13, 0x1

    const/16 v27, 0x0

    move-object/from16 v8, p4

    move/from16 v9, v27

    move/from16 v11, v25

    move v12, v5

    move-object/from16 v14, p4

    move/from16 v15, v26

    invoke-static/range {v8 .. v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_rebuild_CRT([IIIIII[II)V

    move/from16 v9, v23

    invoke-static/range {v8 .. v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_rebuild_CRT([IIIIII[II)V

    new-array v15, v5, [D

    new-array v14, v5, [D

    new-array v13, v5, [D

    new-array v12, v5, [D

    new-array v11, v1, [D

    new-array v10, v5, [I

    const/16 v9, 0xa

    invoke-static {v6, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    add-int v0, v31, v6

    sub-int v2, v0, v8

    move-object v0, v13

    move-object/from16 v1, p4

    move v3, v8

    move/from16 p0, v4

    move v4, v6

    move/from16 v32, v5

    move/from16 v5, p0

    invoke-static/range {v0 .. v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->poly_big_to_fp([D[IIIII)V

    add-int v0, v24, v6

    sub-int v2, v0, v8

    move-object v0, v12

    invoke-static/range {v0 .. v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->poly_big_to_fp([D[IIIII)V

    sub-int v0, v6, v8

    mul-int/lit8 v28, v0, 0x1f

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->bitlength_avg:[I

    move-object v8, v7

    move/from16 v7, p3

    aget v0, v0, v7

    sget-object v1, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->bitlength_std:[I

    aget v1, v1, v7

    mul-int/lit8 v2, v1, 0x6

    sub-int v16, v0, v2

    mul-int/lit8 v1, v1, 0x6

    add-int v29, v0, v1

    const/4 v4, 0x0

    invoke-static {v13, v4, v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->FFT([DII)V

    invoke-static {v12, v4, v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->FFT([DII)V

    const/4 v3, 0x0

    const/16 v17, 0x0

    const/4 v1, 0x0

    move-object v0, v11

    move-object v2, v13

    move v9, v4

    move-object v4, v12

    move/from16 p1, v5

    move/from16 v5, v17

    move/from16 p2, v6

    move/from16 v6, p1

    invoke-static/range {v0 .. v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_invnorm2_fft([DI[DI[DII)V

    invoke-static {v13, v9, v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_adj_fft([DII)V

    invoke-static {v12, v9, v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_adj_fft([DII)V

    mul-int/lit8 v0, v25, 0x1f

    sub-int v1, v0, v16

    move v5, v0

    move/from16 v30, v1

    move/from16 v4, v25

    const/16 v3, 0xa

    :goto_310
    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v16

    sub-int v0, v4, v16

    mul-int/lit8 v17, v0, 0x1f

    sub-int v2, v4, v16

    move-object v0, v15

    move-object/from16 v1, p4

    move/from16 v18, v3

    move/from16 v3, v16

    move/from16 v33, v4

    move/from16 v4, v25

    move/from16 v34, v5

    move v5, v6

    invoke-static/range {v0 .. v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->poly_big_to_fp([D[IIIII)V

    add-int v4, v23, v33

    sub-int v2, v4, v16

    move-object v0, v14

    move/from16 v4, v25

    invoke-static/range {v0 .. v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->poly_big_to_fp([D[IIIII)V

    invoke-static {v15, v9, v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->FFT([DII)V

    invoke-static {v14, v9, v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->FFT([DII)V

    invoke-static {v15, v9, v13, v9, v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_mul_fft([DI[DII)V

    invoke-static {v14, v9, v12, v9, v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_mul_fft([DI[DII)V

    invoke-static {v14, v9, v15, v9, v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_add([DI[DII)V

    invoke-static {v14, v9, v11, v9, v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->poly_mul_autoadj_fft([DI[DII)V

    invoke-static {v14, v9, v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconFFT;->iFFT([DII)V

    sub-int v0, v30, v17

    add-int v0, v0, v28

    if-gez v0, :cond_354

    neg-int v0, v0

    const-wide/high16 v1, 0x4000000000000000L    # 2.0

    goto :goto_356

    :cond_354
    const-wide/high16 v1, 0x3fe0000000000000L    # 0.5

    :goto_356
    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    :goto_358
    if-eqz v0, :cond_363

    and-int/lit8 v5, v0, 0x1

    if-eqz v5, :cond_35f

    mul-double/2addr v3, v1

    :cond_35f
    shr-int/lit8 v0, v0, 0x1

    mul-double/2addr v1, v1

    goto :goto_358

    :cond_363
    move v5, v9

    move/from16 v0, v32

    :goto_366
    if-ge v5, v0, :cond_389

    aget-wide v1, v14, v5

    mul-double/2addr v1, v3

    const-wide v16, -0x3e20000000400000L    # -2.147483647E9

    cmpl-double v16, v16, v1

    if-gez v16, :cond_388

    const-wide v16, 0x41dfffffffc00000L    # 2.147483647E9

    cmpl-double v16, v1, v16

    if-ltz v16, :cond_37e

    goto :goto_388

    :cond_37e
    invoke-static {v1, v2}, Lorg/bouncycastle/pqc/crypto/falcon/FPREngine;->fpr_rint(D)J

    move-result-wide v1

    long-to-int v1, v1

    aput v1, v10, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_366

    :cond_388
    :goto_388
    return v9

    :cond_389
    div-int/lit8 v1, v30, 0x1f

    rem-int/lit8 v2, v30, 0x1f

    const/4 v3, 0x4

    if-gt v7, v3, :cond_3c7

    move-object v3, v8

    move-object/from16 v8, p4

    move v5, v9

    move/from16 v4, v18

    move/from16 v9, v27

    move-object/from16 v32, v10

    move/from16 v10, v33

    move-object/from16 v35, v11

    move/from16 v11, v25

    move-object/from16 v36, v12

    move-object/from16 v12, p4

    move-object/from16 v37, v13

    move/from16 v13, v31

    move-object/from16 v38, v14

    move/from16 v14, p2

    move-object/from16 v39, v15

    move/from16 v15, p2

    move-object/from16 v16, v32

    move/from16 v17, v1

    move/from16 v18, v2

    move/from16 v19, v6

    move-object/from16 v20, p4

    move/from16 v21, v26

    invoke-static/range {v8 .. v21}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->poly_sub_scaled_ntt([IIII[IIII[IIII[II)V

    move/from16 v9, v23

    move/from16 v13, v24

    invoke-static/range {v8 .. v21}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->poly_sub_scaled_ntt([IIII[IIII[IIII[II)V

    goto :goto_3f9

    :cond_3c7
    move-object v3, v8

    move v5, v9

    move-object/from16 v32, v10

    move-object/from16 v35, v11

    move-object/from16 v36, v12

    move-object/from16 v37, v13

    move-object/from16 v38, v14

    move-object/from16 v39, v15

    move/from16 v4, v18

    move-object/from16 v8, p4

    move/from16 v9, v27

    move/from16 v10, v33

    move/from16 v11, v25

    move-object/from16 v12, p4

    move/from16 v13, v31

    move/from16 v14, p2

    move/from16 v15, p2

    move-object/from16 v16, v32

    move/from16 v17, v1

    move/from16 v18, v2

    move/from16 v19, v6

    invoke-static/range {v8 .. v19}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->poly_sub_scaled([IIII[IIII[IIII)V

    move/from16 v9, v23

    move/from16 v13, v24

    invoke-static/range {v8 .. v19}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->poly_sub_scaled([IIII[IIII[IIII)V

    :goto_3f9
    add-int v1, v30, v29

    add-int/lit8 v2, v1, 0xa

    move/from16 v8, v34

    if-ge v2, v8, :cond_40a

    mul-int/lit8 v8, v33, 0x1f

    add-int/lit8 v1, v1, 0x29

    if-lt v8, v1, :cond_40b

    add-int/lit8 v1, v33, -0x1

    goto :goto_40d

    :cond_40a
    move v2, v8

    :cond_40b
    move/from16 v1, v33

    :goto_40d
    move/from16 v8, p2

    if-gtz v30, :cond_457

    if-ge v1, v8, :cond_447

    move v2, v5

    :goto_414
    if-ge v2, v0, :cond_447

    add-int v4, v27, v1

    add-int/lit8 v4, v4, -0x1

    aget v4, v3, v4

    ushr-int/lit8 v4, v4, 0x1e

    neg-int v4, v4

    ushr-int/lit8 v4, v4, 0x1

    move v6, v1

    :goto_422
    if-ge v6, v8, :cond_42b

    add-int v7, v27, v6

    aput v4, v3, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_422

    :cond_42b
    add-int v4, v23, v1

    add-int/lit8 v4, v4, -0x1

    aget v4, v3, v4

    ushr-int/lit8 v4, v4, 0x1e

    neg-int v4, v4

    ushr-int/lit8 v4, v4, 0x1

    move v6, v1

    :goto_437
    if-ge v6, v8, :cond_440

    add-int v7, v23, v6

    aput v4, v3, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_437

    :cond_440
    add-int/lit8 v2, v2, 0x1

    add-int v27, v27, v25

    add-int v23, v23, v25

    goto :goto_414

    :cond_447
    move v1, v5

    move v2, v1

    :goto_449
    shl-int/lit8 v4, v0, 0x1

    if-ge v5, v4, :cond_456

    invoke-static {v3, v1, v3, v2, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v5, v5, 0x1

    add-int/2addr v2, v8

    add-int v1, v1, v25

    goto :goto_449

    :cond_456
    return v22

    :cond_457
    add-int/lit8 v9, v30, -0x19

    if-gez v9, :cond_45e

    move/from16 v30, v5

    goto :goto_460

    :cond_45e
    move/from16 v30, v9

    :goto_460
    move v9, v5

    move/from16 p2, v8

    move-object/from16 v10, v32

    move-object/from16 v11, v35

    move-object/from16 v12, v36

    move-object/from16 v13, v37

    move-object/from16 v14, v38

    move-object/from16 v15, v39

    move/from16 v32, v0

    move v5, v2

    move-object v8, v3

    move v3, v4

    move v4, v1

    goto/16 :goto_310
.end method

.method private static toUnsignedLong(I)J
    .registers 5

    int-to-long v0, p0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method private static zint_add_mul_small([II[IIII)V
    .registers 14

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    if-ge v0, p4, :cond_2e

    add-int v2, p1, v0

    aget v3, p0, v2

    add-int v4, p3, v0

    aget v4, p2, v4

    invoke-static {v4}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->toUnsignedLong(I)J

    move-result-wide v4

    invoke-static {p5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->toUnsignedLong(I)J

    move-result-wide v6

    mul-long/2addr v4, v6

    invoke-static {v3}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->toUnsignedLong(I)J

    move-result-wide v6

    add-long/2addr v4, v6

    invoke-static {v1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->toUnsignedLong(I)J

    move-result-wide v6

    add-long/2addr v4, v6

    long-to-int v1, v4

    const v3, 0x7fffffff

    and-int/2addr v1, v3

    aput v1, p0, v2

    const/16 v1, 0x1f

    ushr-long v1, v4, v1

    long-to-int v1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2e
    add-int/2addr p1, p4

    aput v1, p0, p1

    return-void
.end method

.method private static zint_add_scaled_mul_small([III[IIIIII)V
    .registers 23

    move/from16 v0, p5

    if-nez v0, :cond_5

    return-void

    :cond_5
    add-int v1, p4, v0

    add-int/lit8 v1, v1, -0x1

    aget v1, p3, v1

    ushr-int/lit8 v1, v1, 0x1e

    neg-int v1, v1

    ushr-int/lit8 v1, v1, 0x1

    const/4 v2, 0x0

    move/from16 v4, p2

    move/from16 v5, p7

    move v3, v2

    :goto_16
    if-ge v5, v4, :cond_4c

    sub-int v6, v5, p7

    if-ge v6, v0, :cond_21

    add-int v6, p4, v6

    aget v6, p3, v6

    goto :goto_22

    :cond_21
    move v6, v1

    :goto_22
    shl-int v7, v6, p8

    const v8, 0x7fffffff

    and-int/2addr v7, v8

    or-int/2addr v2, v7

    const/16 v7, 0x1f

    rsub-int/lit8 v9, p8, 0x1f

    ushr-int/2addr v6, v9

    invoke-static {v2}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->toUnsignedLong(I)J

    move-result-wide v9

    move/from16 v2, p6

    int-to-long v11, v2

    mul-long/2addr v9, v11

    add-int v11, p1, v5

    aget v12, p0, v11

    invoke-static {v12}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->toUnsignedLong(I)J

    move-result-wide v12

    add-long/2addr v9, v12

    int-to-long v12, v3

    add-long/2addr v9, v12

    long-to-int v3, v9

    and-int/2addr v3, v8

    aput v3, p0, v11

    ushr-long v7, v9, v7

    long-to-int v3, v7

    add-int/lit8 v5, v5, 0x1

    move v2, v6

    goto :goto_16

    :cond_4c
    return-void
.end method

.method private static zint_bezout([II[II[II[III[II)I
    .registers 55

    move-object/from16 v14, p4

    move/from16 v15, p5

    move-object/from16 v12, p6

    move/from16 v13, p7

    move/from16 v10, p8

    move-object/from16 v11, p9

    move/from16 v8, p10

    const/16 v29, 0x0

    if-nez v10, :cond_13

    return v29

    :cond_13
    add-int v9, v8, v10

    add-int v7, v9, v10

    add-int v6, v7, v10

    aget v0, v14, v15

    invoke-static {v0}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_ninv31(I)I

    move-result v30

    aget v0, v12, v13

    invoke-static {v0}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_ninv31(I)I

    move-result v31

    invoke-static {v14, v15, v11, v7, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v12, v13, v11, v6, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v32, 0x1

    aput v32, p0, p1

    aput v29, p2, p3

    move/from16 v0, v32

    :goto_33
    if-ge v0, v10, :cond_40

    add-int v1, p1, v0

    aput v29, p0, v1

    add-int v1, p3, v0

    aput v29, p2, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_33

    :cond_40
    invoke-static {v12, v13, v11, v8, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v14, v15, v11, v9, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aget v0, v11, v9

    add-int/lit8 v0, v0, -0x1

    aput v0, v11, v9

    mul-int/lit8 v0, v10, 0x3e

    const/16 v5, 0x1e

    add-int/2addr v0, v5

    move v4, v0

    :goto_52
    const/16 v0, 0x1f

    if-lt v4, v5, :cond_1ec

    const/4 v1, -0x1

    move v2, v1

    move v3, v10

    move/from16 v16, v29

    move/from16 v17, v16

    move/from16 v18, v17

    move/from16 v19, v18

    :goto_61
    add-int/lit8 v20, v3, -0x1

    if-lez v3, :cond_97

    add-int v3, v7, v20

    aget v3, v11, v3

    add-int v21, v6, v20

    aget v21, v11, v21

    xor-int v22, v17, v3

    and-int v22, v22, v2

    xor-int v17, v17, v22

    xor-int v22, v16, v3

    and-int v22, v22, v1

    xor-int v16, v16, v22

    xor-int v22, v19, v21

    and-int v22, v22, v2

    xor-int v19, v19, v22

    xor-int v22, v18, v21

    and-int v1, v22, v1

    xor-int v18, v18, v1

    or-int v1, v3, v21

    const v3, 0x7fffffff

    add-int/2addr v1, v3

    ushr-int/2addr v1, v0

    add-int/lit8 v1, v1, -0x1

    and-int/2addr v1, v2

    move/from16 v3, v20

    move/from16 v43, v2

    move v2, v1

    move/from16 v1, v43

    goto :goto_61

    :cond_97
    and-int v2, v17, v1

    or-int v2, v16, v2

    not-int v3, v1

    and-int v16, v17, v3

    and-int v1, v19, v1

    or-int v1, v18, v1

    and-int v3, v19, v3

    invoke-static/range {v16 .. v16}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->toUnsignedLong(I)J

    move-result-wide v16

    shl-long v16, v16, v0

    invoke-static {v2}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->toUnsignedLong(I)J

    move-result-wide v18

    add-long v16, v16, v18

    invoke-static {v3}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->toUnsignedLong(I)J

    move-result-wide v2

    shl-long/2addr v2, v0

    invoke-static {v1}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->toUnsignedLong(I)J

    move-result-wide v18

    add-long v2, v2, v18

    aget v1, v11, v7

    aget v18, v11, v6

    const-wide/16 v19, 0x0

    const-wide/16 v21, 0x1

    move-wide/from16 v33, v19

    move-wide/from16 v35, v33

    move-wide/from16 v37, v21

    move-wide/from16 v39, v37

    move/from16 v5, v29

    :goto_cd
    if-ge v5, v0, :cond_167

    sub-long v19, v2, v16

    xor-long v23, v16, v2

    xor-long v25, v16, v19

    and-long v23, v23, v25

    xor-long v19, v19, v23

    const/16 v23, 0x3f

    move/from16 v41, v9

    ushr-long v8, v19, v23

    long-to-int v8, v8

    shr-int v9, v1, v5

    and-int/lit8 v9, v9, 0x1

    shr-int v19, v18, v5

    and-int/lit8 v19, v19, 0x1

    and-int v19, v9, v19

    and-int v0, v19, v8

    not-int v8, v8

    and-int v8, v19, v8

    xor-int/lit8 v9, v9, 0x1

    or-int/2addr v9, v0

    move/from16 v42, v4

    neg-int v4, v0

    and-int v4, v18, v4

    sub-int/2addr v1, v4

    invoke-static {v0}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->toUnsignedLong(I)J

    move-result-wide v10

    neg-long v10, v10

    and-long/2addr v10, v2

    sub-long v16, v16, v10

    int-to-long v10, v0

    neg-long v10, v10

    and-long v23, v35, v10

    sub-long v37, v37, v23

    and-long v10, v39, v10

    sub-long v33, v33, v10

    neg-int v0, v8

    and-int/2addr v0, v1

    sub-int v18, v18, v0

    invoke-static {v8}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->toUnsignedLong(I)J

    move-result-wide v10

    neg-long v10, v10

    and-long v10, v16, v10

    sub-long/2addr v2, v10

    int-to-long v10, v8

    neg-long v10, v10

    and-long v23, v37, v10

    sub-long v35, v35, v23

    and-long v10, v33, v10

    sub-long v39, v39, v10

    add-int/lit8 v0, v9, -0x1

    and-int/2addr v0, v1

    add-int/2addr v1, v0

    int-to-long v10, v9

    sub-long v23, v10, v21

    and-long v25, v37, v23

    add-long v37, v37, v25

    and-long v23, v33, v23

    add-long v33, v33, v23

    shr-long v23, v16, v32

    xor-long v23, v16, v23

    move v4, v1

    invoke-static {v9}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->toUnsignedLong(I)J

    move-result-wide v0

    neg-long v0, v0

    and-long v0, v23, v0

    xor-long v16, v16, v0

    neg-int v0, v9

    and-int v0, v18, v0

    add-int v18, v18, v0

    neg-long v0, v10

    and-long v10, v35, v0

    add-long v35, v35, v10

    and-long v0, v39, v0

    add-long v39, v39, v0

    shr-long v0, v2, v32

    xor-long/2addr v0, v2

    invoke-static {v9}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->toUnsignedLong(I)J

    move-result-wide v8

    sub-long v8, v8, v21

    and-long/2addr v0, v8

    xor-long/2addr v2, v0

    add-int/lit8 v5, v5, 0x1

    move/from16 v10, p8

    move-object/from16 v11, p9

    move/from16 v8, p10

    move v1, v4

    move/from16 v9, v41

    move/from16 v4, v42

    const/16 v0, 0x1f

    goto/16 :goto_cd

    :cond_167
    move/from16 v42, v4

    move/from16 v41, v9

    move-object/from16 v16, p9

    move/from16 v17, v7

    move-object/from16 v18, p9

    move/from16 v19, v6

    move/from16 v20, p8

    move-wide/from16 v21, v37

    move-wide/from16 v23, v33

    move-wide/from16 v25, v35

    move-wide/from16 v27, v39

    invoke-static/range {v16 .. v28}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_co_reduce([II[IIIJJJJ)I

    move-result v0

    add-long v1, v37, v37

    and-int/lit8 v3, v0, 0x1

    int-to-long v3, v3

    neg-long v3, v3

    and-long/2addr v1, v3

    sub-long v16, v37, v1

    add-long v1, v33, v33

    and-long/2addr v1, v3

    sub-long v18, v33, v1

    add-long v1, v35, v35

    ushr-int/lit8 v0, v0, 0x1

    int-to-long v3, v0

    neg-long v3, v3

    and-long v0, v1, v3

    sub-long v20, v35, v0

    add-long v0, v39, v39

    and-long/2addr v0, v3

    sub-long v22, v39, v0

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p9

    move/from16 v3, p10

    move/from16 v24, v42

    move-object/from16 v4, p6

    const/16 v25, 0x1e

    move/from16 v5, p7

    move/from16 v26, v6

    move/from16 v6, p8

    move/from16 v27, v7

    move/from16 v7, v31

    move/from16 v28, v41

    move-wide/from16 v8, v16

    move-wide/from16 v10, v18

    move-wide/from16 v12, v20

    move-wide/from16 v14, v22

    invoke-static/range {v0 .. v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_co_reduce_mod([II[II[IIIIJJJJ)V

    move-object/from16 v0, p2

    move/from16 v1, p3

    move/from16 v3, v28

    move-object/from16 v4, p4

    move/from16 v5, p5

    move/from16 v7, v30

    invoke-static/range {v0 .. v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_co_reduce_mod([II[II[IIIIJJJJ)V

    add-int/lit8 v4, v24, -0x1e

    move-object/from16 v14, p4

    move/from16 v15, p5

    move-object/from16 v12, p6

    move/from16 v13, p7

    move/from16 v10, p8

    move-object/from16 v11, p9

    move/from16 v8, p10

    move/from16 v5, v25

    move/from16 v6, v26

    move/from16 v7, v27

    move/from16 v9, v28

    goto/16 :goto_52

    :cond_1ec
    move/from16 v27, v7

    aget v0, p9, v27

    xor-int/lit8 v0, v0, 0x1

    move/from16 v1, p8

    move/from16 v2, v32

    :goto_1f6
    if-ge v2, v1, :cond_200

    add-int v7, v27, v2

    aget v3, p9, v7

    or-int/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_1f6

    :cond_200
    neg-int v1, v0

    or-int/2addr v0, v1

    const/16 v1, 0x1f

    ushr-int/2addr v0, v1

    rsub-int/lit8 v32, v0, 0x1

    aget v0, p4, p5

    and-int v0, v32, v0

    aget v1, p6, p7

    and-int/2addr v0, v1

    return v0
.end method

.method private static zint_co_reduce([II[IIIJJJJ)I
    .registers 33

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    move v9, v7

    move-wide v7, v5

    :goto_f
    if-ge v9, v4, :cond_46

    add-int v10, v1, v9

    aget v11, v0, v10

    add-int v12, v3, v9

    aget v13, v2, v12

    int-to-long v14, v11

    mul-long v16, v14, p5

    int-to-long v3, v13

    mul-long v18, v3, p7

    add-long v16, v16, v18

    add-long v5, v16, v5

    mul-long v14, v14, p9

    mul-long v3, v3, p11

    add-long/2addr v14, v3

    add-long/2addr v14, v7

    if-lez v9, :cond_3a

    add-int/lit8 v10, v10, -0x1

    long-to-int v3, v5

    const v4, 0x7fffffff

    and-int/2addr v3, v4

    aput v3, v0, v10

    add-int/lit8 v12, v12, -0x1

    long-to-int v3, v14

    and-int/2addr v3, v4

    aput v3, v2, v12

    :cond_3a
    const/16 v3, 0x1f

    shr-long/2addr v5, v3

    shr-long v7, v14, v3

    add-int/lit8 v9, v9, 0x1

    move/from16 v3, p3

    move/from16 v4, p4

    goto :goto_f

    :cond_46
    move v3, v4

    add-int v4, v1, v3

    add-int/lit8 v4, v4, -0x1

    long-to-int v9, v5

    aput v9, v0, v4

    move/from16 v4, p3

    add-int v9, v4, v3

    add-int/lit8 v9, v9, -0x1

    long-to-int v10, v7

    aput v10, v2, v9

    const/16 v9, 0x3f

    ushr-long/2addr v5, v9

    long-to-int v5, v5

    ushr-long v6, v7, v9

    long-to-int v6, v6

    invoke-static {v0, v1, v3, v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_negate([IIII)V

    invoke-static {v2, v4, v3, v6}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_negate([IIII)V

    shl-int/lit8 v0, v6, 0x1

    or-int/2addr v0, v5

    return v0
.end method

.method private static zint_co_reduce_mod([II[II[IIIIJJJJ)V
    .registers 39

    move/from16 v0, p6

    move-wide/from16 v1, p8

    move-wide/from16 v3, p10

    move-wide/from16 v5, p12

    move-wide/from16 v7, p14

    aget v9, p0, p1

    long-to-int v10, v1

    mul-int/2addr v10, v9

    aget v11, p2, p3

    long-to-int v12, v3

    mul-int/2addr v12, v11

    add-int/2addr v10, v12

    mul-int v10, v10, p7

    const v12, 0x7fffffff

    and-int/2addr v10, v12

    long-to-int v13, v5

    mul-int/2addr v9, v13

    long-to-int v13, v7

    mul-int/2addr v11, v13

    add-int/2addr v9, v11

    mul-int v9, v9, p7

    and-int/2addr v9, v12

    const-wide/16 v13, 0x0

    const/4 v11, 0x0

    move-wide v15, v13

    :goto_25
    if-ge v11, v0, :cond_7b

    add-int v17, p1, v11

    aget v12, p0, v17

    add-int v18, p3, v11

    move-wide/from16 v19, v15

    aget v15, p2, v18

    int-to-long v7, v12

    mul-long v21, v7, v1

    int-to-long v1, v15

    mul-long v15, v1, v3

    add-long v21, v21, v15

    add-int v12, p5, v11

    aget v15, p4, v12

    int-to-long v3, v15

    invoke-static {v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->toUnsignedLong(I)J

    move-result-wide v15

    mul-long/2addr v3, v15

    add-long v21, v21, v3

    add-long v3, v21, v13

    mul-long/2addr v7, v5

    mul-long v1, v1, p14

    add-long/2addr v7, v1

    aget v1, p4, v12

    int-to-long v1, v1

    invoke-static {v9}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->toUnsignedLong(I)J

    move-result-wide v12

    mul-long/2addr v1, v12

    add-long/2addr v7, v1

    move-wide/from16 v1, v19

    add-long/2addr v7, v1

    if-lez v11, :cond_69

    add-int/lit8 v17, v17, -0x1

    long-to-int v1, v3

    const v12, 0x7fffffff

    and-int/2addr v1, v12

    aput v1, p0, v17

    add-int/lit8 v18, v18, -0x1

    long-to-int v1, v7

    and-int/2addr v1, v12

    aput v1, p2, v18

    goto :goto_6c

    :cond_69
    const v12, 0x7fffffff

    :goto_6c
    const/16 v1, 0x1f

    shr-long v13, v3, v1

    shr-long v15, v7, v1

    add-int/lit8 v11, v11, 0x1

    move-wide/from16 v1, p8

    move-wide/from16 v3, p10

    move-wide/from16 v7, p14

    goto :goto_25

    :cond_7b
    move-wide v1, v15

    add-int v3, p1, v0

    add-int/lit8 v3, v3, -0x1

    long-to-int v4, v13

    aput v4, p0, v3

    add-int v3, p3, v0

    add-int/lit8 v3, v3, -0x1

    long-to-int v4, v1

    aput v4, p2, v3

    const/16 v3, 0x3f

    ushr-long v4, v13, v3

    long-to-int v4, v4

    move-object/from16 p7, p0

    move/from16 p8, p1

    move/from16 p9, p6

    move-object/from16 p10, p4

    move/from16 p11, p5

    move/from16 p12, v4

    invoke-static/range {p7 .. p12}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_finish_mod([III[III)V

    ushr-long/2addr v1, v3

    long-to-int v1, v1

    move-object/from16 p7, p2

    move/from16 p8, p3

    move/from16 p12, v1

    invoke-static/range {p7 .. p12}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_finish_mod([III[III)V

    return-void
.end method

.method private static zint_finish_mod([III[III)V
    .registers 12

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_3
    if-ge v1, p2, :cond_14

    add-int v3, p1, v1

    aget v3, p0, v3

    add-int v4, p4, v1

    aget v4, p3, v4

    sub-int/2addr v3, v4

    sub-int/2addr v3, v2

    ushr-int/lit8 v2, v3, 0x1f

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_14
    neg-int v1, p5

    ushr-int/lit8 v1, v1, 0x1

    rsub-int/lit8 v2, v2, 0x1

    or-int/2addr v2, p5

    neg-int v2, v2

    :goto_1b
    if-ge v0, p2, :cond_34

    add-int v3, p1, v0

    aget v4, p0, v3

    add-int v5, p4, v0

    aget v5, p3, v5

    xor-int/2addr v5, v1

    and-int/2addr v5, v2

    sub-int/2addr v4, v5

    sub-int/2addr v4, p5

    const p5, 0x7fffffff

    and-int/2addr p5, v4

    aput p5, p0, v3

    ushr-int/lit8 p5, v4, 0x1f

    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    :cond_34
    return-void
.end method

.method private static zint_mod_small_signed([IIIIIII)I
    .registers 7

    if-nez p2, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    invoke-static/range {p0 .. p5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_mod_small_unsigned([IIIIII)I

    move-result p4

    add-int/2addr p1, p2

    add-int/lit8 p1, p1, -0x1

    aget p0, p0, p1

    ushr-int/lit8 p0, p0, 0x1e

    neg-int p0, p0

    and-int/2addr p0, p6

    invoke-static {p4, p0, p3}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_sub(III)I

    move-result p0

    return p0
.end method

.method private static zint_mod_small_unsigned([IIIIII)I
    .registers 9

    const/4 v0, 0x0

    :goto_1
    add-int/lit8 v1, p2, -0x1

    if-lez p2, :cond_19

    invoke-static {v0, p5, p3, p4}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result p2

    add-int v0, p1, v1

    aget v0, p0, v0

    sub-int/2addr v0, p3

    ushr-int/lit8 v2, v0, 0x1f

    neg-int v2, v2

    and-int/2addr v2, p3

    add-int/2addr v0, v2

    invoke-static {p2, v0, p3}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_add(III)I

    move-result v0

    move p2, v1

    goto :goto_1

    :cond_19
    return v0
.end method

.method private static zint_mul_small([IIII)I
    .registers 11

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    if-ge v0, p2, :cond_22

    add-int v2, p1, v0

    aget v3, p0, v2

    invoke-static {v3}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->toUnsignedLong(I)J

    move-result-wide v3

    invoke-static {p3}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->toUnsignedLong(I)J

    move-result-wide v5

    mul-long/2addr v3, v5

    int-to-long v5, v1

    add-long/2addr v3, v5

    long-to-int v1, v3

    const v5, 0x7fffffff

    and-int/2addr v1, v5

    aput v1, p0, v2

    const/16 v1, 0x1f

    shr-long v1, v3, v1

    long-to-int v1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_22
    return v1
.end method

.method private static zint_negate([IIII)V
    .registers 8

    neg-int v0, p3

    ushr-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    :goto_4
    if-ge v1, p2, :cond_17

    add-int v2, p1, v1

    aget v3, p0, v2

    xor-int/2addr v3, v0

    add-int/2addr v3, p3

    const p3, 0x7fffffff

    and-int/2addr p3, v3

    aput p3, p0, v2

    ushr-int/lit8 p3, v3, 0x1f

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_17
    return-void
.end method

.method private static zint_norm_zero([II[III)V
    .registers 16

    const/4 v0, 0x0

    move v2, p4

    move v1, v0

    :goto_3
    add-int/lit8 v3, v2, -0x1

    if-lez v2, :cond_27

    add-int v2, p1, v3

    aget v2, p0, v2

    add-int v4, p3, v3

    aget v4, p2, v4

    ushr-int/lit8 v5, v4, 0x1

    shl-int/lit8 v1, v1, 0x1e

    or-int/2addr v1, v5

    and-int/lit8 v4, v4, 0x1

    sub-int/2addr v1, v2

    neg-int v2, v1

    ushr-int/lit8 v2, v2, 0x1f

    ushr-int/lit8 v1, v1, 0x1f

    neg-int v1, v1

    or-int/2addr v1, v2

    and-int/lit8 v2, v0, 0x1

    add-int/lit8 v2, v2, -0x1

    and-int/2addr v1, v2

    or-int/2addr v0, v1

    move v2, v3

    move v1, v4

    goto :goto_3

    :cond_27
    ushr-int/lit8 v10, v0, 0x1f

    move-object v5, p0

    move v6, p1

    move-object v7, p2

    move v8, p3

    move v9, p4

    invoke-static/range {v5 .. v10}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_sub([II[IIII)V

    return-void
.end method

.method private static zint_one_to_plain([II)I
    .registers 2

    aget p0, p0, p1

    const/high16 p1, 0x40000000    # 2.0f

    and-int/2addr p1, p0

    shl-int/lit8 p1, p1, 0x1

    or-int/2addr p0, p1

    return p0
.end method

.method private static zint_rebuild_CRT([IIIIII[II)V
    .registers 27

    move-object/from16 v6, p0

    move/from16 v7, p2

    move/from16 v8, p4

    move-object/from16 v9, p6

    move/from16 v10, p7

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    const/4 v11, 0x0

    aget-object v0, v0, v11

    iget v0, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->p:I

    aput v0, v9, v10

    const/4 v0, 0x1

    move v12, v0

    :goto_15
    if-ge v12, v7, :cond_68

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    aget-object v0, v0, v12

    iget v13, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->p:I

    sget-object v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrimeList;->PRIMES:[Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;

    aget-object v0, v0, v12

    iget v14, v0, Lorg/bouncycastle/pqc/crypto/falcon/FalconSmallPrime;->s:I

    invoke-static {v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_ninv31(I)I

    move-result v15

    invoke-static {v13, v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_R2(II)I

    move-result v16

    move/from16 v17, p1

    move v5, v11

    :goto_2e
    if-ge v5, v8, :cond_5c

    add-int v0, v17, v12

    aget v4, v6, v0

    move-object/from16 v0, p0

    move/from16 v1, v17

    move v2, v12

    move v3, v13

    move v11, v4

    move v4, v15

    move/from16 v18, v5

    move/from16 v5, v16

    invoke-static/range {v0 .. v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_mod_small_unsigned([IIIIII)I

    move-result v0

    invoke-static {v11, v0, v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_sub(III)I

    move-result v0

    invoke-static {v14, v0, v13, v15}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->modp_montymul(IIII)I

    move-result v5

    move-object/from16 v0, p0

    move-object/from16 v2, p6

    move/from16 v3, p7

    move v4, v12

    invoke-static/range {v0 .. v5}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_add_mul_small([II[IIII)V

    add-int/lit8 v5, v18, 0x1

    add-int v17, v17, p3

    const/4 v11, 0x0

    goto :goto_2e

    :cond_5c
    add-int v0, v10, v12

    invoke-static {v9, v10, v12, v13}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_mul_small([IIII)I

    move-result v1

    aput v1, v9, v0

    add-int/lit8 v12, v12, 0x1

    const/4 v11, 0x0

    goto :goto_15

    :cond_68
    if-eqz p5, :cond_77

    move/from16 v0, p1

    const/4 v11, 0x0

    :goto_6d
    if-ge v11, v8, :cond_77

    invoke-static {v6, v0, v9, v10, v7}, Lorg/bouncycastle/pqc/crypto/falcon/FalconKeyGen;->zint_norm_zero([II[III)V

    add-int/lit8 v11, v11, 0x1

    add-int v0, v0, p3

    goto :goto_6d

    :cond_77
    return-void
.end method

.method private static zint_sub([II[IIII)V
    .registers 12

    neg-int p5, p5

    const/4 v0, 0x0

    move v1, v0

    :goto_3
    if-ge v0, p4, :cond_1e

    add-int v2, p1, v0

    aget v3, p0, v2

    add-int v4, p3, v0

    aget v4, p2, v4

    sub-int v4, v3, v4

    sub-int/2addr v4, v1

    ushr-int/lit8 v1, v4, 0x1f

    const v5, 0x7fffffff

    and-int/2addr v4, v5

    xor-int/2addr v4, v3

    and-int/2addr v4, p5

    xor-int/2addr v3, v4

    aput v3, p0, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_1e
    return-void
.end method

.method private static zint_sub_scaled([III[IIIII)V
    .registers 16

    if-nez p5, :cond_3

    return-void

    :cond_3
    add-int v0, p4, p5

    add-int/lit8 v0, v0, -0x1

    aget v0, p3, v0

    ushr-int/lit8 v0, v0, 0x1e

    neg-int v0, v0

    ushr-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    move v3, p6

    move v2, v1

    :goto_11
    if-ge v3, p2, :cond_36

    sub-int v4, v3, p6

    if-ge v4, p5, :cond_1b

    add-int/2addr v4, p4

    aget v4, p3, v4

    goto :goto_1c

    :cond_1b
    move v4, v0

    :goto_1c
    shl-int v5, v4, p7

    const v6, 0x7fffffff

    and-int/2addr v5, v6

    or-int/2addr v1, v5

    rsub-int/lit8 v5, p7, 0x1f

    ushr-int/2addr v4, v5

    add-int v5, p1, v3

    aget v7, p0, v5

    sub-int/2addr v7, v1

    sub-int/2addr v7, v2

    and-int v1, v7, v6

    aput v1, p0, v5

    ushr-int/lit8 v2, v7, 0x1f

    add-int/lit8 v3, v3, 0x1

    move v1, v4

    goto :goto_11

    :cond_36
    return-void
.end method
