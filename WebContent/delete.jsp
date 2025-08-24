<%@ page import="java.sql.*" %>
<%
    String id = request.getParameter("id");

    if(id == null || id.equals("")) {
        out.println("<h3 style='color:red'>Student ID is missing! Cannot delete.</h3>");
    } else {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/studentDB","root","root@123");

            PreparedStatement ps = con.prepareStatement("DELETE FROM students WHERE id=?");
            ps.setInt(1, Integer.parseInt(id));
            ps.executeUpdate();

            response.sendRedirect("view.jsp");  
        
    }
%>
