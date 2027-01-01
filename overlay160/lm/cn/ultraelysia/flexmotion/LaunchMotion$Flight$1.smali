.class Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$1;
.super Landroid/view/ViewOutlineProvider;
.source "LaunchMotion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;-><init>(Landroid/view/View;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;


# direct methods
.method constructor <init>(Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 34
    iput-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$1;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 8
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I
    move-result v3
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I
    move-result v4
    iget-object v5, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$1;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;
    iget v5, v5, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->dp:F
    const/high16 v6, 0x42300000
    mul-float/2addr v5, v6
    const/4 v1, 0
    const/4 v2, 0
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v7, 0x21
    if-lt v6, v7, :legacy
    new-instance v6, Landroid/graphics/Path;
    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V
    new-instance v0, Landroidx/compose/ui/graphics/AndroidPath;
    invoke-direct {v0, v6}, Landroidx/compose/ui/graphics/AndroidPath;-><init>(Landroid/graphics/Path;)V
    int-to-float v3, v3
    int-to-float v4, v4
    invoke-static/range {v0 .. v5}, Lcn/ultraelysia/flexmotion/SquircleShapeKt;->addSquircle(Landroidx/compose/ui/graphics/Path;FFFFF)V
    invoke-virtual {p2,v6}, Landroid/graphics/Outline;->setPath(Landroid/graphics/Path;)V
    goto :done
    :legacy
    move-object v0, p2
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V
    :done
    const/4 v0, 0
    invoke-virtual {p2,v0}, Landroid/graphics/Outline;->setAlpha(F)V
    return-void
.end method
