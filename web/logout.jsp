<%-- 
    Document   : logout
    Created on : 8 Jul 2026, 4:22:40 pm
    Author     : farif.jemili
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Hancurkan semua memori (termasuk ID, Nama, dan Peranan)
    session.invalidate();
    
    // Hantar kembali ke pintu masuk
    response.sendRedirect("index.jsp");
%>