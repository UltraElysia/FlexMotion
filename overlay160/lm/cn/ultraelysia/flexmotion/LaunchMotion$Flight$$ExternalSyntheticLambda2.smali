.class public final synthetic Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;


# direct methods
.method public synthetic constructor <init>(Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$$ExternalSyntheticLambda2;->f$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$$ExternalSyntheticLambda2;->f$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    invoke-virtual {v0}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->start44()V

    return-void
.end method
