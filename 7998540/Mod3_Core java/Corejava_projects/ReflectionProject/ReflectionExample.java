import java.lang.reflect.Method;
import java.lang.reflect.Parameter;

public class ReflectionExample {

    public static void main(String[] args) {

        try {
            Class<?> cls =Class.forName("Student");

            System.out.println("Class Name: " + cls.getName());
            Object obj = cls.getDeclaredConstructor().newInstance();
            Method[] methods = cls.getDeclaredMethods();

            System.out.println("\nMethods:");
            for(Method method : methods) {

                System.out.println("\nMethod Name: " + method.getName());
                Parameter[] params = method.getParameters();

                System.out.println("Parameters:");

                for(Parameter p : params) {

                    System.out.println(p.getType().getName());
                }
            }

            Method displayMethod = cls.getDeclaredMethod("display");

            displayMethod.invoke(obj);
            Method addMethod =cls.getDeclaredMethod("add",int.class,int.class);

            Object result = addMethod.invoke(obj, 10, 20);
            System.out.println("\nAddition Result: " + result);

        } catch(Exception e) {

            System.out.println(e);
        }
    }
}