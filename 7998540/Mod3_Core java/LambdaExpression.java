// LambdaExpressionExample.java

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class LambdaExpression {

    public static void main(String[] args) {

        List<String> names = new ArrayList<>();

        names.add("Ravi");
        names.add("Sneha");
        names.add("Kiran");
        names.add("Anjali");

        Collections.sort(names, (a, b) -> a.compareTo(b));
        System.out.println("Sorted Names:");
        for(String name : names) {
            System.out.println(name);
        }
    }
}