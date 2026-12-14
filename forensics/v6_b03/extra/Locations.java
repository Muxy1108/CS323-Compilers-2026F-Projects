package impl;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.List;
import java.util.Map;

/** White-box assertions for the analysis-only M1 stage. */
public class Locations {
    static Object field(Object x, String key) throws Exception {
        Field f = x.getClass().getDeclaredField(key);
        f.setAccessible(true);
        return f.get(x);
    }
    static void require(boolean pass, String why) {
        if (!pass) throw new AssertionError(why);
        System.out.println("PASS " + why);
    }
    static boolean overlaps(Object a, Object b) throws Exception {
        Method m = a.getClass().getDeclaredMethod("overlaps", a.getClass());
        m.setAccessible(true);
        return (boolean) m.invoke(a, b);
    }
    public static void main(String[] args) throws Exception {
        String module = """
                %struct.P = type { i32, [2 x i32] }
                @spl.global.x = global %struct.P zeroinitializer
                define i32 @main0(ptr %arg0, ptr %arg1, i32 %arg2) {
                entry:
                  %v0 = alloca i32
                  %v1 = getelementptr %struct.P, ptr @spl.global.x, i32 0, i32 1
                  %v2 = getelementptr [2 x i32], ptr %v1, i32 0, i32 1
                  %v3 = getelementptr i32, ptr @spl.global.x, i32 2
                  %v4 = getelementptr [2 x i32], ptr %v1, i32 0, i32 %arg2
                  %v5 = load %struct.P, ptr @spl.global.x
                  %v6 = load i32, ptr %v2
                  %v7 = load i32, ptr %v3
                  %v8 = load i32, ptr %v1
                  %v9 = load i32, ptr %v0
                  %v10 = load i32, ptr %arg0
                  %v11 = load i32, ptr %arg1
                  %v12 = load i32, ptr %v4
                  %v13 = load i32, ptr %arg0
                  ret i32 0
                }
                """;
        Class<?> type = Class.forName("impl.MemoryOptimizer");
        Object instance = type.getDeclaredConstructor().newInstance();
        Method run = type.getDeclaredMethod("run", String.class);
        run.setAccessible(true);
        require(module.equals(run.invoke(instance, module)), "M1 preserves module bytes");
        Object fn = ((Map<?,?>)field(instance,"functions")).get("@main0");
        Map<?,?> defs = (Map<?,?>)field(fn,"defs");
        Map<?,?> locations = (Map<?,?>)field(fn,"locations");
        Object[] a = new Object[14];
        for(int i=5;i<14;i++) a[i] = locations.get(defs.get("%v"+i));
        require(field(a[5],"bytes").equals(12L),"aggregate byte size");
        require(field(field(a[6],"address"),"offset").equals(8L),"nested array byte offset");
        require(a[6].equals(a[7]),"equivalent GEP paths");
        require(overlaps(a[5],a[6]) && overlaps(a[6],a[5]),"aggregate partial overlap");
        require(!overlaps(a[6],a[8]),"adjacent fields disjoint");
        require(!overlaps(a[5],a[9]),"independent allocation");
        require(!a[10].equals(a[11]) && overlaps(a[10],a[11]),"distinct unknown arguments may alias");
        require(a[10].equals(a[13]),"same SSA identity");
        require(overlaps(a[12],a[8]) && overlaps(a[12],a[6]),"dynamic index does not prove disjointness");
    }
}
