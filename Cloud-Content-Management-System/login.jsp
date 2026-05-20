<%@ page import="java.sql.*" %>
<%
String jdbcUrl = "jdbc:mysql://localhost:3306/contentmanagementsystem";
String dbUser = "root";
String dbPassword = "root";

String email = request.getParameter("email");
String password = request.getParameter("password");

Connection conn = null;
PreparedStatement pstmt = null;
ResultSet rs = null;

try {
 Class.forName("com.mysql.cj.jdbc.Driver");
 conn = DriverManager.getConnection(jdbcUrl, dbUser, dbPassword);

 String sql = "SELECT * FROM users WHERE email = ? AND password = ?";
 pstmt = conn.prepareStatement(sql);

 pstmt.setString(1, email);
 pstmt.setString(2, password);

 rs = pstmt.executeQuery();

 if (rs.next()) {
   session.setAttribute("loggedInUserEmail", email);
   response.sendRedirect("allposts.jsp");
 } else {
   out.println("Invalid email or password");
 }

} catch (Exception e) {
 out.println(e);
}
%>
