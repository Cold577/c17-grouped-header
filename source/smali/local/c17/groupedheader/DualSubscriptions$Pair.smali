.class final Llocal/c17/groupedheader/DualSubscriptions$Pair;
.super Ljava/lang/Object;
.source "DualSubscriptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/DualSubscriptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Pair"
.end annotation


# instance fields
.field final dataKnown:Z

.field final first:Llocal/c17/groupedheader/DualSubscriptions$Line;

.field final second:Llocal/c17/groupedheader/DualSubscriptions$Line;


# direct methods
.method constructor <init>(Llocal/c17/groupedheader/DualSubscriptions$Line;Llocal/c17/groupedheader/DualSubscriptions$Line;Z)V
    .registers 4

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Pair;->first:Llocal/c17/groupedheader/DualSubscriptions$Line;

    .line 55
    iput-object p2, p0, Llocal/c17/groupedheader/DualSubscriptions$Pair;->second:Llocal/c17/groupedheader/DualSubscriptions$Line;

    .line 56
    iput-boolean p3, p0, Llocal/c17/groupedheader/DualSubscriptions$Pair;->dataKnown:Z

    .line 57
    return-void
.end method


# virtual methods
.method same(Llocal/c17/groupedheader/DualSubscriptions$Pair;)Z
    .registers 4

    .line 60
    if-eqz p1, :cond_24

    iget-boolean v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Pair;->dataKnown:Z

    iget-boolean v1, p1, Llocal/c17/groupedheader/DualSubscriptions$Pair;->dataKnown:Z

    if-ne v0, v1, :cond_24

    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Pair;->first:Llocal/c17/groupedheader/DualSubscriptions$Line;

    iget-object v1, p1, Llocal/c17/groupedheader/DualSubscriptions$Pair;->first:Llocal/c17/groupedheader/DualSubscriptions$Line;

    .line 61
    invoke-virtual {v0, v1}, Llocal/c17/groupedheader/DualSubscriptions$Line;->same(Llocal/c17/groupedheader/DualSubscriptions$Line;)Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Pair;->second:Llocal/c17/groupedheader/DualSubscriptions$Line;

    iget-object p1, p1, Llocal/c17/groupedheader/DualSubscriptions$Pair;->second:Llocal/c17/groupedheader/DualSubscriptions$Line;

    if-nez v0, :cond_1c

    if-nez p1, :cond_24

    const/4 p1, 0x1

    return p1

    :cond_1c
    invoke-virtual {v0, p1}, Llocal/c17/groupedheader/DualSubscriptions$Line;->same(Llocal/c17/groupedheader/DualSubscriptions$Line;)Z

    move-result p1

    if-eqz p1, :cond_24

    const/4 p1, 0x1

    goto :goto_25

    :cond_24
    const/4 p1, 0x0

    .line 60
    :goto_25
    return p1
.end method
