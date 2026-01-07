package DB;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

	private static Connection conn;
	public static Connection getConn()
	{
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/bookstore","root","1234");
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		return conn;
	}
	
//    private static final String URL = "jdbc:mysql://localhost:3306/bookstore";
//    private static final String USER = "root"; // Change to your DB username
//    private static final String PASSWORD = "1234"; // Change to your DB password
//
//    public static Connection getConn() throws SQLException {
//        try {
//            Class.forName("com.mysql.cj.jdbc.Driver"); // Load MySQL JDBC driver
//        } catch (ClassNotFoundException e) {
//            e.printStackTrace();
//        }
//        return DriverManager.getConnection(URL, USER, PASSWORD);
//    }
}