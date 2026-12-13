.class public final synthetic Llocal/c17/groupedheader/DualSubscriptions$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llocal/c17/groupedheader/DualSubscriptions$Watch;


# direct methods
.method public synthetic constructor <init>(Llocal/c17/groupedheader/DualSubscriptions$Watch;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/c17/groupedheader/DualSubscriptions$$ExternalSyntheticLambda0;->f$0:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Llocal/c17/groupedheader/DualSubscriptions$$ExternalSyntheticLambda0;->f$0:Llocal/c17/groupedheader/DualSubscriptions$Watch;

    invoke-virtual {v0}, Llocal/c17/groupedheader/DualSubscriptions$Watch;->subscribe()V

    return-void
.end method
