package cn.ultraelysia.flexmotion
import androidx.compose.ui.geometry.*
import androidx.compose.ui.graphics.*
import androidx.compose.ui.unit.*
import kotlin.math.*
class SquircleShape(private val radius: Dp) : Shape {
    override fun createOutline(size: Size, layoutDirection: LayoutDirection, density: Density): Outline {
        val r = with(density) { radius.toPx() }.coerceAtMost(size.minDimension / 2f)
        if (r <= 0f || size.width <= 0f || size.height <= 0f) return Outline.Rectangle(Rect(0f, 0f, size.width, size.height))
        return Outline.Generic(Path().apply { addSquircle(0f, 0f, size.width, size.height, r) })
    }
}
fun Path.addSquircle(l: Float, t: Float, r: Float, b: Float, radius: Float) {
    val rad = min(radius, min(r - l, b - t) / 2f)
    val n = 4.0
    val N = 24
    val pts = ArrayList<Offset>(N + 1)
    fun arc(cx: Float, cy: Float, a0: Double, a1: Double) {
        pts.clear()
        for (i in 0..N) {
            val th = a0 + (a1 - a0) * i / N
            val ca = cos(th); val sa = sin(th)
            val sx = sign(ca) * abs(ca).pow(2.0 / n)
            val sy = sign(sa) * abs(sa).pow(2.0 / n)
            pts.add(Offset(cx + rad * sx.toFloat(), cy + rad * sy.toFloat()))
        }
        for (p in pts) lineTo(p.x, p.y)
    }
    moveTo(l + rad, t)
    lineTo(r - rad, t)
    arc(r - rad, t + rad, -PI / 2, 0.0)
    lineTo(r, b - rad)
    arc(r - rad, b - rad, 0.0, PI / 2)
    lineTo(l + rad, b)
    arc(l + rad, b - rad, PI / 2, PI)
    lineTo(l, t + rad)
    arc(l + rad, t + rad, PI, 3 * PI / 2)
    close()
}
