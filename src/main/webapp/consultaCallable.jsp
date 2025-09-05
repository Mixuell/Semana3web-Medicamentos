<%--
  Created by IntelliJ IDEA.
  User: MIGUEL
  Date: 5/09/2025
  Time: 12:09
  To change this template use File | Settings | File Templates.
--%>
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head><title>Medicamentos Callable</title></head>
<body>
<h2>Medicamentos por Especialidad (Callable)</h2>
<table border="1">
    <tr><th>Código</th><th>Descripción</th><th>Precio</th><th>Especialidad</th></tr>
    <%
        String url="jdbc:mysql://localhost:3306/farmacia_bd?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC";
        String user="root";
        String pass="";
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try(Connection con=DriverManager.getConnection(url,user,pass);
                CallableStatement cs=con.prepareCall("{call sp_medicamentos_por_especialidad(?)}")){
                cs.setString(1,"Cardiología");
                ResultSet rs=cs.executeQuery();
                while(rs.next()){
    %>
    <tr>
        <td><%=rs.getInt("CodMedicamento")%></td>
        <td><%=rs.getString("descripcionMed")%></td>
        <td><%=rs.getDouble("precioVentaUni")%></td>
        <td><%=rs.getString("descripcionEsp")%></td>
    </tr>
    <%
                }
            }
        } catch(Exception e){
            out.println("<p style='color:red;'>"+e.getMessage()+"</p>");
        }
    %>
</table>
</body>
</html>

