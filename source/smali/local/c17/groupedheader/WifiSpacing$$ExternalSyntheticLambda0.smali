.class public final synthetic Llocal/c17/groupedheader/WifiSpacing$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# instance fields
.field public final synthetic f$0:Ljava/lang/reflect/Field;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/reflect/Field;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/c17/groupedheader/WifiSpacing$$ExternalSyntheticLambda0;->f$0:Ljava/lang/reflect/Field;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Llocal/c17/groupedheader/WifiSpacing$$ExternalSyntheticLambda0;->f$0:Ljava/lang/reflect/Field;

    invoke-static {v0, p1, p2, p3}, Llocal/c17/groupedheader/WifiSpacing;->lambda$bindPanelTransition$3(Ljava/lang/reflect/Field;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
