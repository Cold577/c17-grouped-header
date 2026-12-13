.class final Llocal/c17/groupedheader/CompatBridgeTest$Legacy;
.super Ljava/lang/Object;
.source "CompatBridgeTest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/CompatBridgeTest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Legacy"
.end annotation


# instance fields
.field count:I

.field failure:Ljava/lang/Throwable;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public proceed([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 12
    iget v0, p0, Llocal/c17/groupedheader/CompatBridgeTest$Legacy;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Llocal/c17/groupedheader/CompatBridgeTest$Legacy;->count:I

    iget-object p0, p0, Llocal/c17/groupedheader/CompatBridgeTest$Legacy;->failure:Ljava/lang/Throwable;

    if-nez p0, :cond_e

    const/4 p0, 0x0

    aget-object p0, p1, p0

    return-object p0

    :cond_e
    throw p0
.end method
