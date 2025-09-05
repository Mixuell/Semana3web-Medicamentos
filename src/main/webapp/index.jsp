<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String url="jdbc:mysql://localhost:3306/farmacia_bd?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC";
    String user="root";
    String pass="";
    Connection con=null;
    ResultSet rsEsp=null, rsTipo=null;
    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        con=DriverManager.getConnection(url,user,pass);
        rsEsp=con.createStatement().executeQuery("SELECT descripcionEsp FROM Especialidad");
        rsTipo=con.createStatement().executeQuery("SELECT descripcion FROM TipoMedic");
    }catch(Exception e){
        out.println("<p style='color:red;'>"+e.getMessage()+"</p>");
    }
%>
<!DOCTYPE html>
<html>
<head><title>Filtro Medicamentos</title></head>
<body>
<h2>Filtro de Medicamentos</h2>
<form method="get">
    <label>Especialidad:</label>
    <select name="especialidad">
        <option value="">--Seleccione--</option>
        <%
            while(rsEsp!=null && rsEsp.next()){
                String esp=rsEsp.getString("descripcionEsp");
                String sel=esp.equals(request.getParameter("especialidad"))?"selected":"";
        %>
        <option value="<%=esp%>" <%=sel%>><%=esp%></option>
        <% } %>
    </select>

    <label>Tipo:</label>
    <select name="tipo">
        <option value="">--Seleccione--</option>
        <%
            while(rsTipo!=null && rsTipo.next()){
                String tipo=rsTipo.getString("descripcion");
                String sel=tipo.equals(request.getParameter("tipo"))?"selected":"";
        %>
        <option value="<%=tipo%>" <%=sel%>><%=tipo%></option>
        <% } %>
    </select>

    <button type="submit">Buscar</button>
</form>

<%
    String espSel=request.getParameter("especialidad");
    String tipoSel=request.getParameter("tipo");
    if((espSel!=null && !espSel.isEmpty()) || (tipoSel!=null && !tipoSel.isEmpty())){
        StringBuilder q=new StringBuilder("SELECT m.CodMedicamento,m.descripcionMed,m.precioVentaUni,e.descripcionEsp,t.descripcion FROM Medicamento m JOIN Especialidad e ON m.CodEspec=e.CodEspec JOIN TipoMedic t ON m.CodTipMed=t.CodTipMed WHERE 1=1");
        if(espSel!=null && !espSel.isEmpty()) q.append(" AND e.descripcionEsp=?");
        if(tipoSel!=null && !tipoSel.isEmpty()) q.append(" AND t.descripcion=?");
        try(PreparedStatement ps=con.prepareStatement(q.toString())){
            int i=1;
            if(espSel!=null && !espSel.isEmpty()) ps.setString(i++,espSel);
            if(tipoSel!=null && !tipoSel.isEmpty()) ps.setString(i++,tipoSel);
            ResultSet rs=ps.executeQuery();
%>
<h3>Resultados</h3>
<table border="1">
    <tr><th>Código</th><th>Descripción</th><th>Precio</th><th>Especialidad</th><th>Tipo</th></tr>
    <%
        while(rs.next()){
    %>
    <tr>
        <td><%=rs.getInt("CodMedicamento")%></td>
        <td><%=rs.getString("descripcionMed")%></td>
        <td><%=rs.getDouble("precioVentaUni")%></td>
        <td><%=rs.getString("descripcionEsp")%></td>
        <td><%=rs.getString("descripcion")%></td>
    </tr>
    <%
                }
            }
        }
        if(rsEsp!=null) rsEsp.close();
        if(rsTipo!=null) rsTipo.close();
        if(con!=null) con.close();
    %>
</table>
</body>
</html>
