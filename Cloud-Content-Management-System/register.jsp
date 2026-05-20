<%@ page import="java.sql.*,java.io.*" %>
<%
String name = request.getParameter("name");
String email = request.getParameter("email");
String password = request.getParameter("password");

Connection conn = null;

try {
 Class.forName("com.mysql.cj.jdbc.Driver");

 String jdbcURL = "jdbc:mysql://localhost:3306/contentmanagementsystem?useSSL=false";
 String dbUser = "root";
 String dbPassword = "root";

 conn = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);

 String insertQuery = "INSERT INTO users (name, email, password) VALUES (?, ?, ?)";
 PreparedStatement pstmt = conn.prepareStatement(insertQuery);

 pstmt.setString(1, name);
 pstmt.setString(2, email);
 pstmt.setString(3, password);

 pstmt.executeUpdate();

 out.println("Registration successful");

} catch (Exception e) {
 out.println(e);
}
%>
