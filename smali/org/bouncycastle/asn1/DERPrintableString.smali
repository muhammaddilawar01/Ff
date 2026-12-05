###### Class org.bouncycastle.asn1.DERPrintableString (org.bouncycastle.asn1.DERPrintableString)
.class public Lorg/bouncycastle/asn1/DERPrintableString;
.super Lorg/bouncycastle/asn1/ASN1PrintableString;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/bouncycastle/asn1/DERPrintableString;-><init>(Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lorg/bouncycastle/asn1/ASN1PrintableString;-><init>(Ljava/lang/String;Z)V

    return-void
.end method

.method constructor <init>([BZ)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lorg/bouncycastle/asn1/ASN1PrintableString;-><init>([BZ)V

    return-void
.end method
