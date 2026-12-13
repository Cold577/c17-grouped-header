.class public final synthetic Llocal/c17/groupedheader/WifiSpacing$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/ref/WeakReference;

.field public final synthetic f$1:[I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/ref/WeakReference;[I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/c17/groupedheader/WifiSpacing$$ExternalSyntheticLambda2;->f$0:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Llocal/c17/groupedheader/WifiSpacing$$ExternalSyntheticLambda2;->f$1:[I

    return-void
.end method


# virtual methods
.method public final onPreDraw()Z
    .registers 3

    .line 0
    iget-object v0, p0, Llocal/c17/groupedheader/WifiSpacing$$ExternalSyntheticLambda2;->f$0:Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Llocal/c17/groupedheader/WifiSpacing$$ExternalSyntheticLambda2;->f$1:[I

    invoke-static {v0, v1}, Llocal/c17/groupedheader/WifiSpacing;->lambda$watchTransition$5(Ljava/lang/ref/WeakReference;[I)Z

    move-result v0

    return v0
.end method
