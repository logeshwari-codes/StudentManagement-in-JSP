<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
    
<%@ page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentdb","root","root@123" );

    String name = request.getParameter("name");
    String age = request.getParameter("age");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String doj = request.getParameter("doj");

    if(name != null) {
        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO students(name, age, email, phone, doj) VALUES(?,?,?,?,?)");
        ps.setString(1, name);
        ps.setInt(2, Integer.parseInt(age));
        ps.setString(3, email);
        ps.setString(4, phone);
        ps.setString(5, doj);
        ps.executeUpdate();
        out.println("<h3 style='color:green'>New Student Added Successfully</h3>");
    }
%>
<h2>Insert New Student</h2>
<form method="post" action="insert.jsp">
    Name: <input type="text" name="name"><br><br>
    Age: <input type="text" name="age"><br><br>
    Email: <input type="text" name="email"><br><br>
    Phone: <input type="text" name="phone"><br><br>
    DOJ: <input type="date" name="doj"><br><br>
    <input type="submit" value="Add Student">
</form>
<br>
<a href="index.jsp">Back to Home</a>

</body>
</html>