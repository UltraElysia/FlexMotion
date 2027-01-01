.class public final synthetic Lcn/ultraelysia/flexmotion/LaunchMotion$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(ILandroid/graphics/Bitmap;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$$ExternalSyntheticLambda3;->f$0:I

    iput-object p2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$$ExternalSyntheticLambda3;->f$1:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$$ExternalSyntheticLambda3;->f$0:I

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$$ExternalSyntheticLambda3;->f$1:Landroid/graphics/Bitmap;

    check-cast p1, Landroid/view/PixelCopy$Result;

    invoke-static {v0, v1, p1}, Lcn/ultraelysia/flexmotion/LaunchMotion;->lambda$touch$2(ILandroid/graphics/Bitmap;Landroid/view/PixelCopy$Result;)V

    return-void
.end method
