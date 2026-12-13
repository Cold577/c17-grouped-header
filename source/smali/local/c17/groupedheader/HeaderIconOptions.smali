.class final Llocal/c17/groupedheader/HeaderIconOptions;
.super Ljava/lang/Object;
.source "HeaderIconOptions.java"


# static fields
.field private static volatile hidden:Ljava/lang/String; = ","

.field static volatile revision:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static key(Ljava/lang/String;I)Ljava/lang/String;
    .registers 3

    .line 14
    invoke-static {p0}, Llocal/c17/groupedheader/HeaderLayout;->isRotationSlot(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, "rotation"

    return-object p0

    .line 15
    :cond_9
    invoke-static {p0}, Llocal/c17/groupedheader/HeaderArtwork;->isFlight(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string p0, "airplane"

    return-object p0

    .line 16
    :cond_12
    invoke-static {p0}, Llocal/c17/groupedheader/HeaderArtwork;->isRinger(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29

    const/16 p0, 0xa

    if-ne p1, p0, :cond_1f

    const-string p0, "vibrate"

    return-object p0

    :cond_1f
    const/16 p0, 0xc

    if-ne p1, p0, :cond_26

    const-string p0, "silent"

    return-object p0

    :cond_26
    const-string p0, "ringer"

    return-object p0

    :cond_29
    const/4 v0, 0x7

    if-eq p1, v0, :cond_6b

    const/16 v0, 0x8

    if-eq p1, v0, :cond_68

    const/16 v0, 0x9

    if-eq p1, v0, :cond_65

    const/16 v0, 0xb

    if-eq p1, v0, :cond_62

    const/16 v0, 0x16

    if-eq p1, v0, :cond_5f

    const/16 v0, 0xe

    if-eq p1, v0, :cond_5c

    const/16 v0, 0xf

    if-eq p1, v0, :cond_59

    .line 25
    const-string p1, "bluetooth"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_58

    const-string v0, "bt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_55

    goto :goto_58

    :cond_55
    const-string p0, "other"

    return-object p0

    :cond_58
    :goto_58
    return-object p1

    .line 18
    :cond_59
    const-string p0, "nfc"

    return-object p0

    .line 24
    :cond_5c
    const-string p0, "performance"

    return-object p0

    .line 21
    :cond_5f
    const-string p0, "notification_block"

    return-object p0

    .line 23
    :cond_62
    const-string p0, "location"

    return-object p0

    .line 22
    :cond_65
    const-string p0, "dnd"

    return-object p0

    .line 20
    :cond_68
    const-string p0, "display"

    return-object p0

    .line 19
    :cond_6b
    const-string p0, "alarm"

    return-object p0
.end method

.method static setHidden(Ljava/lang/String;)V
    .registers 5

    .line 8
    const-string v0, ""

    if-nez p0, :cond_5

    move-object p0, v0

    .line 9
    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, " "

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 10
    sget-object v0, Llocal/c17/groupedheader/HeaderIconOptions;->hidden:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c

    sput-object p0, Llocal/c17/groupedheader/HeaderIconOptions;->hidden:Ljava/lang/String;

    sget p0, Llocal/c17/groupedheader/HeaderIconOptions;->revision:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Llocal/c17/groupedheader/HeaderIconOptions;->revision:I

    :cond_2c
    return-void
.end method

.method static show(Ljava/lang/String;)Z
    .registers 4

    .line 12
    sget-object v0, Llocal/c17/groupedheader/HeaderIconOptions;->hidden:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method
