import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

public class TransactionExample {
    static String url =
        "jdbc:mysql://localhost:3306/studentdB";

    static String username = "root";
    static String password = "hanshitha";
    public static void transferMoney(
            int fromAccount,
            int toAccount,
            double amount) {

        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                    url,
                    username,
                    password);

            con.setAutoCommit(false);
            String debitQuery =
                "UPDATE accounts SET balance = balance - ? WHERE id = ?";

            PreparedStatement debitStmt =
                con.prepareStatement(debitQuery);

            debitStmt.setDouble(1, amount);
            debitStmt.setInt(2, fromAccount);

            debitStmt.executeUpdate();
            String creditQuery =
                "UPDATE accounts SET balance = balance + ? WHERE id = ?";

            PreparedStatement creditStmt =
                con.prepareStatement(creditQuery);

            creditStmt.setDouble(1, amount);
            creditStmt.setInt(2, toAccount);

            creditStmt.executeUpdate();
            con.commit();
            System.out.println("Transaction completed successfully.");

        } catch(Exception e) {

            try {
                if(con != null) {
                    con.rollback();
                    System.out.println("Transaction failed. Rollback executed.");
                }

            } catch(Exception rollbackEx) {

                System.out.println(rollbackEx);
            }

            System.out.println(e);

        } finally {

            try {
                if(con != null) {

                    con.close();
                }

            } catch(Exception closeEx) {

                System.out.println(closeEx);
            }
        }
    }
    public static void main(String[] args) {
        transferMoney(1, 2, 1000);
    }
}