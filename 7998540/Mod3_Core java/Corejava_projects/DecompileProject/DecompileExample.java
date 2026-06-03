public class DecompileExample {

    public int multiply(int a, int b) {

        return a * b;
    }

    public static void main(String[] args) {

        DecompileExample obj =
                new DecompileExample();

        int result = obj.multiply(5, 4);

        System.out.println(
                "Multiplication = " + result);
    }
}