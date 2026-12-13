.class public final synthetic Llocal/c17/groupedheader/PanelGroups$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# instance fields
.field public final synthetic f$0:Llocal/c17/groupedheader/PanelGroups;

.field public final synthetic f$1:Ljava/lang/ref/WeakReference;


# direct methods
.method public synthetic constructor <init>(Llocal/c17/groupedheader/PanelGroups;Ljava/lang/ref/WeakReference;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/c17/groupedheader/PanelGroups$$ExternalSyntheticLambda1;->f$0:Llocal/c17/groupedheader/PanelGroups;

    iput-object p2, p0, Llocal/c17/groupedheader/PanelGroups$$ExternalSyntheticLambda1;->f$1:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public final onPreDraw()Z
    .registers 2

    .line 0
    iget-object v0, p0, Llocal/c17/groupedheader/PanelGroups$$ExternalSyntheticLambda1;->f$0:Llocal/c17/groupedheader/PanelGroups;

    iget-object p0, p0, Llocal/c17/groupedheader/PanelGroups$$ExternalSyntheticLambda1;->f$1:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0, p0}, Llocal/c17/groupedheader/PanelGroups;->lambda$watch$0$local-c17-groupedheader-PanelGroups(Ljava/lang/ref/WeakReference;)Z

    move-result p0

    return p0
.end method
