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

    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM students");
%>
<h2>All Students</h2>
<table border="1">
    <tr style= "color:white;">
        <th>ID</th><th>Name</th><th>Age</th><th>Email</th><th>Phone</th><th>DOJ</th><th>Action</th>
    </tr>
<%
    while(rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("name") %></td>
        <td><%= rs.getInt("age") %></td>
        <td><%= rs.getString("email") %></td>
        <td><%= rs.getString("phone") %></td>
        <td><%= rs.getDate("doj") %></td>
        <td>
            <a href="update.jsp?id=<%= rs.getInt("id") %>">Update</a> |
            <a href="delete.jsp?id=<%= rs.getInt("id") %>">Delete</a>
        </td>
        
    </tr>
<%
    }
%>
</table>
<br>
<a href="index.jsp">Back to Home</a>

</body>
</html>