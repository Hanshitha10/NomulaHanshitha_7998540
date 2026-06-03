import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;

public class ExecutorCallableExample {

    public static void main(String[] args) {

        try {

            ExecutorService executor = Executors.newFixedThreadPool(3);

            Callable<Integer> task1 = () -> {

                return 10 + 20;
            };
            Callable<Integer> task2 = () -> {

                return 30 + 40;
            };
            Callable<Integer> task3 = () -> {

                return 50 + 60;
            };
            Future<Integer> future1 = executor.submit(task1);

            Future<Integer> future2 = executor.submit(task2);

            Future<Integer> future3 = executor.submit(task3);

            System.out.println("Result 1: " + future1.get());

            System.out.println("Result 2: " + future2.get());

            System.out.println("Result 3: " + future3.get());

            executor.shutdown();

        } catch(Exception e) {

            System.out.println(e);
        }
    }
}