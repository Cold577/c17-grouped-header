.class public final synthetic Llocal/c17/groupedheader/PanelGroups$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToDoubleFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsDouble(Ljava/lang/Object;)D
    .registers 2

    .line 0
    check-cast p1, Llocal/c17/groupedheader/PanelGroups$Icon;

    invoke-static {p1}, Llocal/c17/groupedheader/PanelGroups;->lambda$place$2(Llocal/c17/groupedheader/PanelGroups$Icon;)D

    move-result-wide p0

    return-wide p0
.end method
