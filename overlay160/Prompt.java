package cn.ultraelysia.flexmotion;
import androidx.compose.runtime.*;import kotlin.jvm.functions.*;import android.view.*;
public final class Prompt implements Function1 {
 final MutableState state; final Function1 original;
 public static boolean compat;
 public Prompt(MutableState s,Function1 o){state=s;original=o;}
 public Object invoke(Object b){if(Boolean.TRUE.equals(b))return original.invoke(b);state.setValue(true);return kotlin.Unit.INSTANCE;}
 public Function0 action(boolean confirm){return ()->{state.setValue(false);if(confirm)original.invoke(false);return kotlin.Unit.INSTANCE;};}
}
