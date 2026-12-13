.class final Llocal/c17/groupedheader/DualSubscriptions$Line;
.super Ljava/lang/Object;
.source "DualSubscriptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/c17/groupedheader/DualSubscriptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Line"
.end annotation


# instance fields
.field final ims:I

.field final level:I

.field final operator:Ljava/lang/String;

.field final service:I

.field final slot:I

.field final technology:Ljava/lang/String;


# direct methods
.method constructor <init>(IIIILjava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Line;->slot:I

    .line 36
    iput p2, p0, Llocal/c17/groupedheader/DualSubscriptions$Line;->level:I

    .line 37
    iput p3, p0, Llocal/c17/groupedheader/DualSubscriptions$Line;->service:I

    .line 38
    iput p4, p0, Llocal/c17/groupedheader/DualSubscriptions$Line;->ims:I

    .line 39
    iput-object p5, p0, Llocal/c17/groupedheader/DualSubscriptions$Line;->operator:Ljava/lang/String;

    .line 40
    iput-object p6, p0, Llocal/c17/groupedheader/DualSubscriptions$Line;->technology:Ljava/lang/String;

    .line 41
    return-void
.end method


# virtual methods
.method same(Llocal/c17/groupedheader/DualSubscriptions$Line;)Z
    .registers 4

    .line 44
    if-eqz p1, :cond_30

    iget v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Line;->slot:I

    iget v1, p1, Llocal/c17/groupedheader/DualSubscriptions$Line;->slot:I

    if-ne v0, v1, :cond_30

    iget v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Line;->level:I

    iget v1, p1, Llocal/c17/groupedheader/DualSubscriptions$Line;->level:I

    if-ne v0, v1, :cond_30

    iget v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Line;->service:I

    iget v1, p1, Llocal/c17/groupedheader/DualSubscriptions$Line;->service:I

    if-ne v0, v1, :cond_30

    iget v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Line;->ims:I

    iget v1, p1, Llocal/c17/groupedheader/DualSubscriptions$Line;->ims:I

    if-ne v0, v1, :cond_30

    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Line;->operator:Ljava/lang/String;

    iget-object v1, p1, Llocal/c17/groupedheader/DualSubscriptions$Line;->operator:Ljava/lang/String;

    .line 45
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Line;->technology:Ljava/lang/String;

    iget-object p1, p1, Llocal/c17/groupedheader/DualSubscriptions$Line;->technology:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_30

    const/4 p1, 0x1

    goto :goto_31

    :cond_30
    const/4 p1, 0x0

    .line 44
    :goto_31
    return p1
.end method
