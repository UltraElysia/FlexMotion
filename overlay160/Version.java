import org.jf.dexlib2.*;
import org.jf.dexlib2.iface.*;
import org.jf.dexlib2.immutable.*;
import org.jf.dexlib2.immutable.value.*;
import org.jf.dexlib2.writer.pool.DexPool;
import java.io.*;
import java.util.*;
class Version {
 public static void main(String[] args)throws Exception {
 DexFile d=DexFileFactory.loadDexFile(new File("original.dex"),Opcodes.forApi(23)); DexPool out=new DexPool(d.getOpcodes());int changes=0;
 for(ClassDef ui:DexFileFactory.loadDexFile(new File("dex/classes.dex"),d.getOpcodes()).getClasses())out.internClass(ui);
 int added=0;
 for(ClassDef c:d.getClasses()){
 if(c.getType().equals("Lcn/ultraelysia/flexmotion/DemoKt;"))c=DexFileFactory.loadDexFile(new File("preview.dex"),d.getOpcodes()).getClasses().iterator().next();
 if(c.getType().equals("Lcn/ultraelysia/flexmotion/MainActivity;"))c=DexFileFactory.loadDexFile(new File("activity.dex"),d.getOpcodes()).getClasses().iterator().next();
 if(c.getType().equals("Lcn/ultraelysia/flexmotion/MainActivityKt;")){c=DexFileFactory.loadDexFile(new File("settings.dex"),d.getOpcodes()).getClasses().iterator().next();added++;}
 String t=c.getType(); if(t.matches("Lcn/ultraelysia/flexmotion/(MainActivityKt|BuildConfig);")){
 List<Field> fs=new ArrayList<>();for(Field f:c.getFields()){
 var v=f.getInitialValue();switch(f.getName()){
 case "VERSION":case "VERSION_NAME": if(!((org.jf.dexlib2.iface.value.StringEncodedValue)v).getValue().equals("1.5.15"))throw new IOException();v=new ImmutableStringEncodedValue("1.6.1");changes++;break;
 case "VERSION_CODE": if(((org.jf.dexlib2.iface.value.IntEncodedValue)v).getValue()!=10515)throw new IOException();v=new ImmutableIntEncodedValue(10601);changes++;}
 fs.add(new ImmutableField(t,f.getName(),f.getType(),f.getAccessFlags(),v,f.getAnnotations(),f.getHiddenApiRestrictions()));}
 c=new ImmutableClassDef(t,c.getAccessFlags(),c.getSuperclass(),c.getInterfaces(),c.getSourceFile(),c.getAnnotations(),fs,c.getMethods());}
 out.internClass(c);}
 if(added!=1||changes!=3)throw new IOException();out.writeTo(new org.jf.dexlib2.writer.io.FileDataStore(new File("updated.dex")));System.out.println("3 version fields updated");}
}
