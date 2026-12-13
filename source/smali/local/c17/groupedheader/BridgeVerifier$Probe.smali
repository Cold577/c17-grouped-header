.class final Llocal/c17/groupedheader/BridgeVerifier$Probe;
.super Ljava/lang/Object;
.source "BridgeVerifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/BridgeVerifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Probe"
.end annotation


# instance fields
.field calls:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Llocal/c17/groupedheader/BridgeVerifier$1;)V
    .registers 2

    .line 7
    invoke-direct {p0}, Llocal/c17/groupedheader/BridgeVerifier$Probe;-><init>()V

    return-void
.end method

.method private echo(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 9
    iget v0, p0, Llocal/c17/groupedheader/BridgeVerifier$Probe;->calls:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Llocal/c17/groupedheader/BridgeVerifier$Probe;->calls:I

    return-object p1
.end method
