.class Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "LaunchMotion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->play(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

.field final synthetic val$close:Z

.field final synthetic val$gen:I


# direct methods
.method constructor <init>(Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;ZI)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 68
    iput-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iput-boolean p2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->val$close:Z

    iput p3, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->val$gen:I

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onAnimationEnd$0$cn-ultraelysia-flexmotion-LaunchMotion$Flight$2(I)V
    .registers 3

    .line 68
    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget v0, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->generation:I

    if-ne p1, v0, :cond_29

    sget-object p1, Lcn/ultraelysia/flexmotion/LaunchMotion;->flight:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    if-ne p1, v0, :cond_29

    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-boolean p1, p1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->shown:Z

    if-eqz p1, :cond_29

    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    invoke-virtual {p1}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->clear()V

    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object p1, p1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->done:Lkotlin/jvm/functions/Function0;

    if-nez p1, :cond_22

    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    invoke-virtual {p1}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->capture44()V

    :cond_22
    const-string p1, "FlexDialog"

    const-string v0, "handoff committed"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_29
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 11

    .line 68
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "native perspective peak="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget v0, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->peak:F

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " tilt="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget v0, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->peak:F

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object v1, v1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->cfg:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    int-to-float v1, v1

    mul-float/2addr v0, v1

    const v1, 0x3e666666    # 0.225f

    mul-float/2addr v0, v1

    const/high16 v1, 0x41d00000    # 26.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " depthSetting="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object v0, v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->cfg:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "FlexDialog"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    const/4 v3, 0x0

    iput v3, p1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->gain:F

    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object v4, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object v5, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object v6, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-boolean v7, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->val$close:Z

    const/high16 v8, 0x3f800000    # 1.0f

    if-eqz v7, :cond_62

    goto :goto_63

    :cond_62
    move v3, v8

    :goto_63
    iput v3, v6, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->p:F

    iput v3, v5, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->pos:F

    iput v3, v4, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->py:F

    iput v3, p1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ph:F

    iget-boolean p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->val$close:Z

    if-eqz p1, :cond_74

    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    invoke-virtual {p1}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->invalidateSelf()V

    :cond_74
    iget-boolean p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->val$close:Z

    if-eqz p1, :cond_7b

    const-string p1, "returned"

    goto :goto_7d

    :cond_7b
    const-string p1, "expanded"

    :goto_7d
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->val$close:Z

    if-eqz p1, :cond_a3

    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    invoke-virtual {p1}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->clear()V

    invoke-virtual {p1}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->unshade()V

    sget-object p1, Lcn/ultraelysia/flexmotion/LaunchMotion;->hidden:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    const/4 p1, 0x0

    sput-object p1, Lcn/ultraelysia/flexmotion/LaunchMotion;->flight:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;


    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object p1, p1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->done:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    goto/16 :goto_16a

    :cond_a3
    const/4 p1, 0x2

    new-array v3, p1, [I

    new-array p1, p1, [I

    iget-object v4, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object v4, v4, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->h:Landroid/view/View;

    invoke-virtual {v4, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    iget-object v4, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object v4, v4, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {v4, p1}, Landroid/view/View;->getLocationOnScreen([I)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "delta="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget v5, p1, v2

    aget v2, v3, v2

    sub-int/2addr v5, v2

    int-to-float v2, v5

    iget-object v5, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object v5, v5, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v2, v5

    iget-object v5, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget v5, v5, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->bx:F

    sub-float/2addr v2, v5

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ","

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget p1, p1, v1

    aget v1, v3, v1

    sub-int/2addr p1, v1

    int-to-float p1, p1

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object v1, v1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v6

    add-float/2addr p1, v1

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget v1, v1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->by:F

    sub-float/2addr p1, v1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " size="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object v1, v1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget v2, v2, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->w:F

    sub-float/2addr v1, v2

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object v1, v1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget v2, v2, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->ht:F

    sub-float/2addr v1, v2

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    invoke-virtual {p1}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->invalidateSelf()V

    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object p1, p1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {p1, v8}, Landroid/view/View;->setAlpha(F)V

    iget p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->val$gen:I

    new-instance v0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2$$ExternalSyntheticLambda0;-><init>(Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;I)V

    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object p1, p1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->isHardwareAccelerated()Z

    move-result p1

    if-eqz p1, :cond_15a

    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object p1, p1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->registerFrameCommitCallback(Ljava/lang/Runnable;)V

    :cond_15a
    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object p1, p1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->d:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    iget-object p1, p0, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight$2;->this$0:Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;

    iget-object p1, p1, Lcn/ultraelysia/flexmotion/LaunchMotion$Flight;->h:Landroid/view/View;

    const-wide/16 v1, 0x5a

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_16a
    return-void
.end method
