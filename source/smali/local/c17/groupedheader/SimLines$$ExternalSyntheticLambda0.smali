.class public final synthetic Llocal/c17/groupedheader/SimLines$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Ljava/util/function/ToIntFunction;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/ToIntFunction;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/c17/groupedheader/SimLines$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/ToIntFunction;

    iput p2, p0, Llocal/c17/groupedheader/SimLines$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Llocal/c17/groupedheader/SimLines$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/ToIntFunction;

    iget v1, p0, Llocal/c17/groupedheader/SimLines$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, v1, p1}, Llocal/c17/groupedheader/SimLines;->lambda$select$0(Ljava/util/function/ToIntFunction;ILjava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
