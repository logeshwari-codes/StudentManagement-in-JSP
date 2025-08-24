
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

    String id = request.getParameter("id");

    if(id == null || id.equals("")) {
        out.println("<h3 style='color:red'> Student ID is missing!</h3>");
    } else {
        if(request.getParameter("name") != null) {
            PreparedStatement ps = con.prepareStatement(
                "UPDATE students SET name=?, age=?, email=?, phone=?, doj=? WHERE id=?");
            ps.setString(1, request.getParameter("name"));
            ps.setInt(2, Integer.parseInt(request.getParameter("age")));
            ps.setString(3, request.getParameter("email"));
            ps.setString(4, request.getParameter("phone"));
            ps.setString(5, request.getParameter("doj"));
            ps.setInt(6, Integer.parseInt(id));
            ps.executeUpdate();
            out.println("<h3 style='color:green'> Student Updated Successfully</h3>");
        }

        PreparedStatement ps2 = con.prepareStatement("SELECT * FROM students WHERE id=?");
        ps2.setInt(1, Integer.parseInt(id));
        ResultSet rs = ps2.executeQuery();
        if(rs.next()) {
%>
<form method="post" action="update.jsp?id=<%=id%>">
    Name: <input type="text" name="name" value="<%= rs.getString("name") %>"><br><br>
    Age: <input type="text" name="age" value="<%= rs.getInt("age") %>"><br><br>
    Email: <input type="text" name="email" value="<%= rs.getString("email") %>"><br><br>
    Phone: <input type="text" name="phone" value="<%= rs.getString("phone") %>"><br><br>
    DOJ: <input type="date" name="doj" value="<%= rs.getDate("doj") %>"><br><br>
    <input type="submit" value="Update Student">
</form>
<%
        } else {
            out.println("<h3 style='color:red'> Student not found!</h3>");
        }
    }
%>
<br>
<a href="view.jsp">Back to All Students</a>
