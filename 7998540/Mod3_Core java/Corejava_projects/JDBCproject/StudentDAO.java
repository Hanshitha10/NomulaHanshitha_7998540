import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

public class StudentDAO {
    String url = "jdbc:mysql://localhost:3306/studentdB";

    String username = "root";

    String password = "hanshitha";

    public void insertStudent(int id, String name, int age) {

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con =
                DriverManager.getConnection(url, username, password);

            String query =
                "INSERT INTO students (id, name, age) VALUES (?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(query);

            ps.setInt(1, id);
            ps.setString(2, name);
            ps.setInt(3, age);

            int rows = ps.executeUpdate();
            System.out.println(rows + " record inserted successfully.");
            con.close();

        } catch(Exception e) {

            System.out.println(e);
        }
    }

    public void updateStudent(int id, int newAge) {

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con =
                DriverManager.getConnection(url, username, password);

            String query =
                "UPDATE students SET age = ? WHERE id = ?";

            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, newAge);
            ps.setInt(2, id);

            int rows = ps.executeUpdate();
            System.out.println(rows + " record updated successfully.");
            con.close();

        } catch(Exception e) {

            System.out.println(e);
        }
    }
    public static void main(String[] args) {

    StudentDAO dao = new StudentDAO();

    dao.insertStudent(5, "Rahul", 20);
    dao.insertStudent(6, "Priya", 21);
    dao.updateStudent(5, 22);
}
}