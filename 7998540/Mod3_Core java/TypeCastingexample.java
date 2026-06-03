public class TypeCastingexample {

    public static void main(String[] args) {
        double decimalValue = 45.78;
        int intValue = (int) decimalValue;

        System.out.println("Original double value: " + decimalValue);
        System.out.println("After casting to int: " + intValue);
        int number = 25;
        double doubleValue = (double) number;

        System.out.println("Original int value: " + number);
        System.out.println("After casting to double: " + doubleValue);
    }
}