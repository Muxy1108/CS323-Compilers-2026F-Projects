package impl;

import java.nio.file.Files;
import java.nio.file.Path;
import java.lang.reflect.Method;

public class Probe {
    public static void main(String[] args) throws Exception {
        String input = Files.readString(Path.of(args[0]));
        Class<?> optimizer;
        try {
            optimizer = Class.forName("impl.MemoryOptimizer");
        } catch (ClassNotFoundException exc) {
            if (!args[1].equals("V5")) throw exc;
            System.out.print(input);
            return;
        }
        Method method = optimizer.getDeclaredMethod("optimize", String.class);
        method.setAccessible(true);
        System.out.print(method.invoke(null, input));
    }
}
