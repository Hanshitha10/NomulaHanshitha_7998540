import java.util.Scanner;
public class ArraySumAverage {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);
        System.out.print("Enter numberof elements: ");
        int n = sc.nextInt();

        int[] arr = new int[n];
        int sum = 0;
        double avg;
        System.out.println("Enter the array elements:");

        for(int i = 0; i < n; i++) {
            arr[i] = sc.nextInt();
            sum = sum + arr[i];
        }
        avg = (double) sum / n;
        System.out.println("Sum = " + sum);
        System.out.println("Average = " + avg);

        sc.close();
    }
}