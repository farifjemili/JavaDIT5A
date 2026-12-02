<%-- 
    Document   : dashboard_pelajar
    Created on : 10 Jul 2026, 12:41:31 pm
    Author     : farif.jemili
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // PENGAWAL KESELAMATAN: Pastikan yang masuk ini betul-betul PELAJAR
    if (session.getAttribute("perananAktif") == null || !session.getAttribute("perananAktif").equals("pelajar")) {
        response.sendRedirect("index.jsp"); // Tendang ke luar jika bukan pelajar
        return; 
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Portal Pelajar</title>
        <style>
            body { font-family: 'Segoe UI', Arial, sans-serif;
                   background-color: #e8f5e9; margin: 0; padding: 20px; }
            .header-pelajar 
            { background-color: #28a745; color: white; padding: 20px; border-radius: 8px; }
            .kandungan 
            { background-color: white; padding: 20px; margin-top: 20px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
            .btn-merah 
            { padding: 10px 15px; background-color: #dc3545; color: white; text-decoration: none; border-radius: 5px; font-weight: bold; }
        </style>
    </head>
    <body>

        <div class="header-pelajar">
            <h1>Portal Pelajar</h1>
            <!-- Kod ini akan memanggil nama pelajar dari memori Sesi -->
            <p>Selamat Datang, <b><%= session.getAttribute("namaAktif") %></b>!</p>
        </div>

        <div class="kandungan">
            <h3>Maklumat Peribadi</h3>
            <p>Di sini kita akan paparkan profil anda, borang maklumat keluarga, dan keputusan peperiksaan nanti.</p>
            
            <br><br>
            <a href="logout.jsp" class="btn-merah">Log Keluar</a>
        </div>

    </body>
</html>