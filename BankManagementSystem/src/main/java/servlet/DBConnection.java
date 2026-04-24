package servlet;

import java.sql.*;

public class DBConnection {
	public static Connection getConnection() throws Exception {
		Class.forName("com.mysql.cj.jdbc.Driver");
		return DriverManager.getConnection("jdbc:mysql://localhost:3306/bank_management", "root", "Jayesh@1008");
	}
}