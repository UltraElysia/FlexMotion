package cn.ultraelysia.flexmotion
import android.graphics.*
import androidx.compose.runtime.*
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.alpha
import androidx.compose.foundation.isSystemInDarkTheme
import top.yukonga.miuix.kmp.basic.Card
import top.yukonga.miuix.kmp.basic.CardDefaults
import top.yukonga.miuix.kmp.theme.*
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.clickable
import androidx.compose.foundation.background
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.ui.Modifier
import androidx.compose.ui.Alignment
import androidx.compose.ui.unit.*
import androidx.compose.ui.platform.*
import androidx.compose.ui.graphics.nativeCanvas
import androidx.compose.ui.graphics.Color as Ink
import top.yukonga.miuix.kmp.basic.Text
import kotlin.math.*
internal object Demo {
 init { System.loadLibrary("flex") }
 external fun sample(t:Float,open:Boolean,grid:Float,cfg:IntArray,result:FloatArray)
}
@Composable internal fun MotionDemo(v:List<Int>,fold:Float){
 val prefs=ConfigProvider.prefs(LocalContext.current)
 fun params()=listOf(if(prefs.getBoolean("corners",false))1 else 0,if(prefs.getBoolean("pull",false))1 else 0,prefs.getInt("pullAmount",100))
 var extra by remember{mutableStateOf(params())}
 DisposableEffect(prefs){val l=android.content.SharedPreferences.OnSharedPreferenceChangeListener{_,_->extra=params()};prefs.registerOnSharedPreferenceChangeListener(l);onDispose{prefs.unregisterOnSharedPreferenceChangeListener(l)}}
 var wall by remember { mutableStateOf<Bitmap?>(null) }
 var springs by remember { mutableStateOf(listOf(8000,4000,8000,4000)) }
 var source by remember { mutableStateOf("模拟预览") }
 val view=LocalView.current
 var refresh by remember{mutableIntStateOf(0)}
 DisposableEffect(view){val l=android.view.ViewTreeObserver.OnWindowFocusChangeListener{if(it)refresh++};view.viewTreeObserver.addOnWindowFocusChangeListener(l);onDispose{if(view.viewTreeObserver.isAlive)view.viewTreeObserver.removeOnWindowFocusChangeListener(l)}}
 LaunchedEffect(refresh){
  kotlinx.coroutines.withContext(kotlinx.coroutines.Dispatchers.IO){
   runCatching{
    val proc=ProcessBuilder("su","-c","cat /data/system/users/0/wallpaper").start()
    val pic=proc.inputStream.use{BitmapFactory.decodeStream(it,null,BitmapFactory.Options().apply{inSampleSize=2})};proc.waitFor();if(pic!=null)wall=pic
    val q=ProcessBuilder("su","-c","logcat -d -v raw -s FlexSpring:I | tail -n 40").start()
    val rows=q.inputStream.bufferedReader().use{it.readLines()}.map{it.trim().split(" ").mapNotNull{n->n.toIntOrNull()}}.filter{it.size==3 && it[1] in 1000..30000 && it[2] in 500..30000};q.waitFor()
    for(i in 0..1){val r=rows.lastOrNull{it[0]==1-i}?:continue;prefs.edit().putInt("springZ$i",r[1]).putInt("springR$i",r[2]).apply()}
   }
   springs=(0..1).flatMap{listOf(prefs.getInt("springZ$it",8000),prefs.getInt("springR$it",4000))}
   source=when((0..1).count{prefs.contains("springZ$it")}){2->"桌面曲线";1->"部分同步";else->"模拟预览"}
  }
 }
 val cfg=remember(v,extra,springs){(v+extra+springs).toIntArray()}
 var mode by remember{mutableIntStateOf(2)};var slow by remember{mutableStateOf(true)};var run by remember{mutableStateOf(true)}
 val time=remember{mutableFloatStateOf(0f)}
 LaunchedEffect(run,slow){var last=0L;while(run)withFrameNanos{n->if(last!=0L)time.floatValue=(time.floatValue+(n-last)*1e-9f*(if(slow).45f else 1f))%1.06f;last=n}}
 LaunchedEffect(cfg,mode){time.floatValue=.095f;kotlinx.coroutines.delay(140);time.floatValue=0f}
 val sheet=remember{Bitmap.createBitmap(390,450,Bitmap.Config.ARGB_8888)}
 val layer=remember{android.graphics.Canvas(sheet)}
 val vertices=remember{FloatArray(33*33*2)}
 val paint=remember{Paint(3)};val result=remember{FloatArray(3)};val cam=remember{Camera()};val path=remember{Path()}
 val compact=LocalConfiguration.current.screenHeightDp<550
 val accent=MiuixTheme.colorScheme.primary
 val surface=if(isSystemInDarkTheme())Ink(0xff1c1c1e) else Ink.White
 Column(Modifier.widthIn(max=560.dp).fillMaxWidth().padding(horizontal=(20+46*fold).dp).background(surface,SquircleShape(24.dp))){
 Column(Modifier.fillMaxWidth().padding(horizontal=(12-8*fold).dp).padding(top=(6-2*fold).dp,bottom=(12-8*fold).dp)){
 if(fold<.45f) Row(Modifier.fillMaxWidth().height((48*(1-fold/.45f)).dp).clip(RoundedCornerShape(0.dp)).alpha(1-fold/.45f),verticalAlignment=Alignment.CenterVertically,horizontalArrangement=Arrangement.SpaceBetween){
 fun label(i:Int)=listOf("中心","中圈","外圈")[i]
 @Composable fun chip(s:String,click:()->Unit){Text(s,color=accent,fontSize=13.sp,maxLines=1,modifier=Modifier.padding(vertical=6.dp).clip(SquircleShape(16.dp)).background(accent.copy(alpha=.09f)).clickable(onClick=click).padding(vertical=6.dp,horizontal=10.dp))}
 Text(source,color=textColor(),fontSize=15.sp,maxLines=1,modifier=Modifier.padding(start=5.dp));chip(label(mode)){mode=(mode+1)%3};chip(if(slow)"0.45×" else "1×"){slow=!slow};chip(if(run)"暂停" else "播放"){run=!run}}
 androidx.compose.foundation.Canvas(Modifier.fillMaxWidth().height(if(compact)(76-12*fold).dp else (144-40*fold).dp).clip(SquircleShape(16.dp)).background(accent.copy(alpha=.09f)).clickable{if(fold>.5f)run=!run else {time.floatValue=0f;run=true}}){
 val c=drawContext.canvas.nativeCanvas;val h=size.height;val w=size.width;val g=mode*.45f;val t=time.floatValue;val open=t<.53f
 Demo.sample(t%.53f,open,g,cfg,result);val p=result[0].coerceIn(0f,1f);val v0=result[1];val a=h*.39f;val b=h*.45f
 var target=c
 fun rect(x:Float,y:Float,r:Float,d:Float,k:Float,col:Int){paint.color=col;target.drawRoundRect(x,y,r,d,k,k,paint)}
 c.save();c.clipRect(0f,0f,w,h);wall?.let{pic->val scale=max(w/pic.width,h/pic.height);val x=(w-pic.width*scale)/2;val y=(h-pic.height*scale)/2;paint.color=Color.WHITE;c.drawBitmap(pic,null,RectF(x,y,w-x,h-y),paint);c.drawColor(0x25000000)};c.translate(w/2,h/2)
 for(i in -2..2)for(j in -1..1){if(i==mode && j==(mode/2))continue;val x=i*w*.178f;val y=j*h*.335f;rect(x-h*.063f,y-h*.063f,x+h*.063f,y+h*.063f,h*.04f,0x42ffffff)}
 val dx=mode*w*.178f;val dy=(mode/2)*h*.335f
 val len=max(1f,hypot(dx,dy));val nx=dx/len;val ny=if(mode==0)-1f else dy/len
 c.translate((1-p)*dx,(1-p)*dy);val scale=.16f+.84f*p;c.scale(scale,scale)
 val tilt=cfg[0]*.15f*v0;val depth=cfg[1]*.01f*(1+cfg[2]*.00143f*v0*cos(result[2]*3.49f)+cfg[9]*cfg[10]*.0014f*v0)
 fun rotate(){cam.save();cam.setLocation(0f,0f,-max(1f,h/72f/max(.01f,depth)));cam.rotateX(-tilt*ny);cam.rotateY(tilt*nx);cam.applyToCanvas(c);cam.restore();c.rotate(cfg[5]*.03f*v0*nx/max(.32f,abs(nx)))}
 if(cfg[7]==1)rotate()
 if(p<.18f){c.save();rect(-a,-a,a,a,a*.5f,0xff779cff.toInt());paint.color=Color.WHITE;c.drawCircle(0f,0f,a*.43f,paint);c.restore()}
 if(p>.035f){if(cfg[7]!=1)rotate();val warp=cfg[9]==1 && cfg[10]>0 && p<.999f
 if(warp){target=layer;sheet.eraseColor(Color.TRANSPARENT);layer.save();layer.translate(195f,225f);layer.scale(195f/a,225f/b)}
 val r=h*(.09f+.12f*(1-p));val d=v0*(cfg[8]*.28f+cfg[9]*cfg[10]*.002f);path.reset();path.addRoundRect(-a,-b,a,b,floatArrayOf(r*(1-d),r,r,r,r*(1+d),r*(1+d),r,r),Path.Direction.CW);paint.color=0xffedf3ff.toInt();target.drawPath(path,paint);target.clipPath(path)
 rect(-a*.82f,-b*.79f,a*.22f,-b*.66f,r,0xff344c79.toInt());rect(-a*.82f,-b*.48f,a*.82f,b*.18f,h*.05f,0xff668aff.toInt());paint.color=0xff94f5e1.toInt();target.drawCircle(a*.43f,-b*.15f,h*.084f,paint);for(i in 0..2){val y=b*(.34f+i*.17f);rect(-a*.77f,y,a*(.7f-i*.18f),y+h*.034f,r,0xffbccce7.toInt())}
 if(warp){layer.restore();val strength=cfg[10]*.0009f*4*p*(1-p)*(if(open)1f else -1f)
 var index=0
 for(j in 0..32)for(i in 0..32){val x=i/16f-1;val y=j/16f-1
 vertices[index++]=a*(x+strength*(1-y*y)*(.48f*x+nx))
 vertices[index++]=b*(y+strength*(1-x*x)*(.48f*y+ny))}
 paint.color=Color.WHITE;c.drawBitmapMesh(sheet,32,32,vertices,0,null,0,paint)
 }}
 c.restore()
 }
 }
}

}
