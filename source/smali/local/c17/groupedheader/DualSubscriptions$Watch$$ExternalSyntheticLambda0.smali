.class public final synthetic Llocal/c17/groupedheader/DualSubscriptions$Watch$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llocal/c17/groupedheader/DualSubscriptions$Watch;

.field public final synthetic f$1:Llocal/c17/groupedheader/DualSubscriptions$Pair;


# direct methods
.method public synthetic constructor <init>(Llocal/c17/groupedheader/DualSubscriptions$Watch;Llocal/c17/groupedheader/DualSubscriptions$Pair;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch$$ExternalSyntheticLambda0;->f$0:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    iput-object p2, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch$$ExternalSyntheticLambda0;->f$1:Llocal/c17/groupedheader/DualSubscriptions$Pair;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch$$ExternalSyntheticLambda0;->f$0:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    iget-object v1, p0, Llocal/c17/groupedheader/DualSubscriptions$Watch$$ExternalSyntheticLambda0;->f$1:Llocal/c17/groupedheader/DualSubscriptions$Pair;

    invoke-virtual {v0, v1}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->lambda$publish$0$local-c17-groupedheader-DualSubscriptions$Watch(Llocal/c17/groupedheader/DualSubscriptions$Pair;)V

    return-void
.end method
