package cn.ultraelysia.flexmotion

import android.os.Bundle
import android.widget.Toast
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import org.json.JSONArray
import org.json.JSONObject
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.window.Dialog
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.res.vectorResource
import top.yukonga.miuix.kmp.blur.layerBackdrop
import top.yukonga.miuix.kmp.blur.rememberLayerBackdrop
import top.yukonga.miuix.kmp.glass.GlassNavigationBar
import top.yukonga.miuix.kmp.glass.GlassNavigationItem
import top.yukonga.miuix.kmp.material.*
import androidx.compose.foundation.pager.*
import kotlinx.coroutines.launch
import androidx.compose.ui.res.painterResource
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.foundation.*
import androidx.compose.foundation.layout.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import top.yukonga.miuix.kmp.basic.*
import top.yukonga.miuix.kmp.theme.*
import kotlin.math.roundToInt

class MainActivity : ComponentActivity() {
    private fun restartHome() {
        Thread {
            val ok=runCatching {
                val saved="P"+ConfigProvider.read(this@MainActivity).joinToString(",")
                                val cmd="""setprop debug.flexmotion.config $saved || exit 4; old=${'$'}(pidof com.miui.home) || exit 1; kill -TERM ${'$'}old || exit 2; sleep 1; am start --user 0 -a android.intent.action.MAIN -c android.intent.category.HOME -p com.miui.home >/dev/null || exit 3; sleep 2; new=${'$'}(pidof com.miui.home) && [ -n "${'$'}new" ] && [ "${'$'}old" != "${'$'}new" ]"""
                val proc=ProcessBuilder("su","-c",cmd).redirectErrorStream(true).start()
                proc.waitFor(30,java.util.concurrent.TimeUnit.SECONDS) && proc.exitValue()==0
            }.getOrDefault(false)
            runOnUiThread {android.widget.Toast.makeText(applicationContext,if(ok) "系统桌面已重启" else "未确认重启，请检查 Root 授权和系统属性写入权限",android.widget.Toast.LENGTH_LONG).show()}
        }.start()
    }
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent {
            MiuixTheme(colors = if (isSystemInDarkTheme()) darkColorScheme() else lightColorScheme()) {
                var values by remember { mutableStateOf(ConfigProvider.read(this).toList()) }
                fun save(v: List<Int>) {
                    values = v
                    val editor=ConfigProvider.prefs(this).edit()
                    v.forEachIndexed { i,n -> editor.putInt("pct115_$i",n) }
                    editor.apply()
                    contentResolver.notifyChange(ConfigProvider.URI,null)
                }
                val exportBackup=rememberLauncherForActivityResult(ActivityResultContracts.CreateDocument("application/json")){ uri ->
                    if(uri!=null){
                        val ok=runCatching{
                            val json=JSONObject().put("app","FlexMotion").put("version",VERSION)
                                .put("values",JSONArray(values.toList()))
                            contentResolver.openOutputStream(uri)?.use{ it.write(json.toString().toByteArray()) } ?: error("no stream")
                        }.isSuccess
                        Toast.makeText(this@MainActivity,if(ok) "已导出备份" else "导出失败",Toast.LENGTH_SHORT).show()
                    }
                }
                val importBackup=rememberLauncherForActivityResult(ActivityResultContracts.OpenDocument()){ uri ->
                    if(uri!=null){
                        val restored=runCatching{
                            val text=contentResolver.openInputStream(uri)?.use{ it.readBytes().decodeToString() } ?: error("no stream")
                            val arr=JSONObject(text).getJSONArray("values")
                            require(arr.length()>=7)
                            List(8){ i -> if(i==7) (if(arr.length()>7) arr.getInt(i) else 1).coerceIn(0,1) else arr.getInt(i).coerceIn(0,200) }
                        }.getOrNull()
                        if(restored!=null){ save(restored); Toast.makeText(this@MainActivity,"已导入备份",Toast.LENGTH_SHORT).show() }
                        else Toast.makeText(this@MainActivity,"备份文件无效",Toast.LENGTH_SHORT).show()
                    }
                }
                var showRestart by rememberSaveable { mutableStateOf(false) }
                val pager=rememberPagerState(pageCount={2})
                val scope=rememberCoroutineScope()
                val dark = isSystemInDarkTheme()
                val backdrop = if (android.os.Build.VERSION.SDK_INT >= 33) rememberLayerBackdrop() else null
                val capture = if (backdrop == null) Modifier else Modifier.layerBackdrop(backdrop)
                val items = listOf(
                    GlassNavigationItem(ImageVector.vectorResource(R.drawable.nav_tune), label = "动画"),
                    GlassNavigationItem(ImageVector.vectorResource(R.drawable.nav_info), label = "关于")
                )
                Box(Modifier.fillMaxSize()) {
                    // Only the opaque page layer is recorded. The bar is a sibling, never its own input.
                    Box(Modifier.matchParentSize().then(capture).background(Brush.verticalGradient(
                        if (dark) listOf(Color(0xFF19273B), Color(0xFF10141C), Color(0xFF131724))
                        else listOf(Color(0xFFDDEEFF), Color(0xFFF5F8FC), Color(0xFFEFEEFB))
                    ))) {
                        HorizontalPager(state = pager, modifier = Modifier.fillMaxSize().windowInsetsPadding(
                            WindowInsets.safeDrawing.only(WindowInsetsSides.Top + WindowInsetsSides.Horizontal)
                        ), verticalAlignment = Alignment.Top) { page ->
                            Page {
                                if (page == 0) {
                                    Settings(values, ::save) { showRestart = true }
                                } else {
                                    About(
                                        openGitHub = { runCatching {startActivity(android.content.Intent(android.content.Intent.ACTION_VIEW,android.net.Uri.parse("https://github.com/UltraElysia")))}.onFailure {android.widget.Toast.makeText(this@MainActivity,"没有可用的浏览器",0).show()} },
                                        openCoolapk = { runCatching {startActivity(android.content.Intent(android.content.Intent.ACTION_VIEW,android.net.Uri.parse("https://www.coolapk.com/u/22896455")))}.onFailure {android.widget.Toast.makeText(this@MainActivity,"没有可用的浏览器",0).show()} },
                                        backup = { exportBackup.launch("FlexMotion-backup.json") },
                                        restore = { importBackup.launch(arrayOf("application/json","text/plain","*/*")) }
                                    )
                                }
                            }
                        }
                    }
                    if (showRestart) RestartDialog(
                        dismiss = { showRestart = false },
                        confirm = {
                            showRestart = false
                            restartHome()
                        }
                    )
                    GlassNavigationBar(
                        items = items,
                        selectedIndex = pager.currentPage,
                        onSelect = { index -> scope.launch { pager.animateScrollToPage(index) } },
                        backdrop = backdrop,
                        style = GlassDefaults.style(dark),
                        material = GlassMaterials.puredThinGlass(dark),
                        defaultWindowInsetsPadding = false,
                        modifier = Modifier.align(Alignment.BottomCenter).navigationBarsPadding()
                            .padding(horizontal = 24.dp, vertical = 10.dp).widthIn(max = 310.dp)
                    )
                }
            }
        }
    }
}

private const val VERSION = "1.1.37"
private val panelShape = RoundedCornerShape(26.dp)

@Composable
private fun Page(content: @Composable ColumnScope.() -> Unit) {
    Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).navigationBarsPadding()
        .padding(start = 20.dp, end = 20.dp, top = 32.dp, bottom = 110.dp),
        horizontalAlignment = Alignment.CenterHorizontally) {
        Column(Modifier.widthIn(max = 560.dp).fillMaxWidth(),
            verticalArrangement = Arrangement.spacedBy(14.dp), content = content)
    }
}

@Composable
private fun Panel(content: @Composable ColumnScope.() -> Unit) {
    val surface = if (isSystemInDarkTheme()) Color(0xFF202936) else Color.White
    Column(Modifier.fillMaxWidth().background(surface, panelShape)
        .border(1.dp, Color.White.copy(alpha = 0.09f), panelShape).padding(20.dp),
        verticalArrangement = Arrangement.spacedBy(16.dp), content = content)
}

@Composable
private fun textColor(): Color = if (isSystemInDarkTheme()) Color(0xFFEDF2FA) else Color(0xFF1B2028)

@Composable
private fun GroupTitle(text: String) {
    Text(text, fontSize = 13.sp, fontWeight = FontWeight.Medium,
        color = MiuixTheme.colorScheme.onSurfaceVariantSummary,
        modifier = Modifier.padding(start = 12.dp, top = 2.dp))
}

@Composable
private fun Note(text: String) {
    Text(text, fontSize = 14.sp, color = MiuixTheme.colorScheme.onSurfaceVariantSummary)
}

@Composable
private fun Rule() {
    Spacer(Modifier.fillMaxWidth().height(1.dp).background(MiuixTheme.colorScheme.primary.copy(alpha = 0.1f)))
}

@Composable
private fun Action(label: String, modifier: Modifier, primary: Boolean = false, click: () -> Unit) {
    val tint = MiuixTheme.colorScheme.primary
    Box(modifier.clip(RoundedCornerShape(18.dp))
        .background(if (primary) Color(0xFF315FC7) else tint.copy(alpha = 0.10f))
        .clickable(role = Role.Button, onClick = click).heightIn(min = 50.dp).padding(10.dp),
        contentAlignment = Alignment.Center) {
        Text(label, color = if (primary) Color.White else tint, fontWeight = FontWeight.Medium)
    }
}

@Composable
private fun Settings(values: List<Int>, save: (List<Int>) -> Unit, restart: () -> Unit) {
    fun update(i: Int, n: Int) {
        if (values[i] != n) save(values.toMutableList().also { it[i] = n })
    }
    Column(Modifier.padding(start = 6.dp, bottom = 8.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
        Text("FlexMotion", fontSize = 32.sp, fontWeight = FontWeight.SemiBold, color = textColor())
        Note("系统桌面 · 动画设置 · $VERSION")
    }
    GroupTitle("角度")
    Panel {
        Control("平面倾斜角度", values[5], 0..200, "%") { update(5, it) }
        Rule()
        Control("三维翻转角度", values[0], 0..200, "%") { update(0, it) }
    }
    GroupTitle("节奏")
    Panel {
        Control("翻转速度", values[3], 0..200, "%") { update(3, it) }
        Note("数值越低，翻转越缓。")
        Rule()
        Control("回正起点", values[4], 0..200, "%") { update(4, it) }
        Note("数值越小，越早开始回正。")
        Rule()
        Control("回正时长", values[6], 0..200, "%") { update(6, it) }
        Note("数值越大，回正越慢。")
    }
    GroupTitle("图标")
    Panel {
        Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
            Column(Modifier.weight(1f)) {
                Text("旋转图标层", color = textColor(), fontSize = 17.sp)
                Note("开启时图标与卡片一起倾斜；关闭可消除展开边缘的白线。")
            }
            Switch(checked = values[7] == 1, onCheckedChange = { update(7, if (it) 1 else 0) })
        }
    }
    GroupTitle("透视")
    Panel {
        Control("透视强度", values[1], 0..200, "%") { update(1, it) }
        Rule()
        Control("弹性透视（实验）", values[2], 0..200, "%") { update(2, it) }
        Note("通过改变透视深度模拟弹性，不弯曲边缘。0% 关闭。")
    }
    Text("100% 对应你的原设置；图标旋转关闭可消除边缘白线。", modifier = Modifier.padding(horizontal = 6.dp),
        color = MiuixTheme.colorScheme.onSurfaceVariantSummary, fontSize = 14.sp)
    Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
        Action("恢复默认", Modifier.weight(1f)) {
            save(List(7){100}+1)
        }
        Action("重启桌面", Modifier.weight(1f), primary = true, click = restart)
    }
}

@Composable
private fun RestartDialog(dismiss: () -> Unit, confirm: () -> Unit) {
    Dialog(onDismissRequest = dismiss) {
        Column(Modifier.widthIn(max = 420.dp).verticalScroll(rememberScrollState())) {
            Panel {
                Text("重启系统桌面？", fontSize = 22.sp, fontWeight = FontWeight.SemiBold)
                Note("需要 Root 权限。将同步动画参数至临时系统属性。桌面将短暂消失，不会清除布局。")
                Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    Action("取消", Modifier.weight(1f), click = dismiss)
                    Action("重启", Modifier.weight(1f), primary = true, click = confirm)
                }
            }
        }
    }
}

@Composable
private fun About(openGitHub: () -> Unit, openCoolapk: () -> Unit, backup: () -> Unit, restore: () -> Unit) {
    Column(Modifier.fillMaxWidth().padding(vertical = 28.dp),
        horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.spacedBy(10.dp)) {
        Image(painterResource(R.drawable.ribbon), null,
            Modifier.size(92.dp).clip(panelShape).background(Color(0xFF121933)))
        Text("FlexMotion", fontSize = 30.sp, fontWeight = FontWeight.SemiBold, color = textColor())
        Note("系统桌面动画 · LSPosed")
    }
    Panel {
        Row(verticalAlignment = Alignment.CenterVertically) {
            Text("版本", modifier = Modifier.weight(1f), color = textColor())
            Note(VERSION)
        }
        Rule()
        Row(verticalAlignment = Alignment.CenterVertically) {
            Text("开发者", modifier = Modifier.weight(1f), color = textColor())
            Note("@UltraElysia")
        }
        Action("在 GitHub 查看作者  ↗", Modifier.fillMaxWidth(), click = openGitHub)
        Rule()
        Action("我的酷安主页  ↗", Modifier.fillMaxWidth(), click = openCoolapk)
    }
    Panel {
        Action("导出备份", Modifier.fillMaxWidth(), click = backup)
        Rule()
        Action("导入备份", Modifier.fillMaxWidth(), click = restore)
    }
    var credits by rememberSaveable { mutableStateOf(false) }
    Panel {
        Row(Modifier.fillMaxWidth().clickable { credits = !credits }, verticalAlignment = Alignment.CenterVertically) {
            Text("开源库与致谢", modifier = Modifier.weight(1f), color = textColor())
            Text(if (credits) "收起" else "展开", color = MiuixTheme.colorScheme.primary, fontSize = 14.sp)
        }
        if (credits) {
            Credit("MIUIX", "Compose 版小米界面组件库", "compose-miuix-ui / miuix")
            Credit("LSPosed · libxposed", "Xposed 框架 API", "LSPosed / LSPosed")
        }
    }
}

@Composable
private fun Credit(name: String, desc: String, ref: String) {
    Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
        Column(Modifier.weight(1f)) {
            Text(name, color = textColor(), fontSize = 15.sp)
            Text(desc, fontSize = 12.sp, color = MiuixTheme.colorScheme.onSurfaceVariantSummary)
        }
        Text(ref, fontSize = 11.sp, color = MiuixTheme.colorScheme.onSurfaceVariantSummary)
    }
}

@Composable
private fun Control(label: String, n: Int, range: IntRange, unit: String, change: (Int) -> Unit) {
    val colors = MiuixTheme.colorScheme
    Column(Modifier.fillMaxWidth()) {
        Row(verticalAlignment = Alignment.CenterVertically) {
            Text(label,modifier = Modifier.weight(1f),fontSize = 17.sp,color = textColor())
            Text("$n$unit",color = colors.primary,fontWeight = FontWeight.Medium,fontSize = 19.sp)
        }
        Spacer(Modifier.height(16.dp))
        Slider(value = n.toFloat(), onValueChange = { change(it.roundToInt().coerceIn(range)) },
            valueRange = range.first.toFloat()..range.last.toFloat(), steps = range.last - range.first - 1,
            modifier = Modifier.fillMaxWidth())
        Row(Modifier.fillMaxWidth().padding(top = 6.dp), horizontalArrangement = Arrangement.SpaceBetween) {
            for (v in listOf(range.first,range.last)) Text("$v$unit",color = colors.onSurfaceVariantSummary,fontSize = 12.sp)
        }
    }
}
