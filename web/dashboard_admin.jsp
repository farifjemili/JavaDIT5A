<%-- 
    Document   : dashboard_admin
    Created on : 8 Jul 2026, 4:19:01 pm
    Author     : farif.jemili
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // PENGAWAL KESELAMATAN ADMIN: Pastikan dia dah log masuk DAN peranannya adalah 'admin'
    if (session.getAttribute("perananAktif") == null || !session.getAttribute("perananAktif").equals("admin")) {
        response.sendRedirect("index.jsp");
        return; 
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Panel Pentadbir</title>
        <style>
            body { font-family: 'Segoe UI', Arial, sans-serif;
                   background-color: #e8f5e9; margin: 0; padding: 20px; }
            .header-pelajar 
            { background-color: #28a745; color: white; padding: 20px; border-radius: 8px; }
            .kandungan 
            { background-color: white; padding: 20px; margin-top: 20px; border-radius: 8px;
              box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
            .btn-merah 
            { padding: 10px 15px; background-color: #dc3545; color: white; text-decoration: none;
              border-radius: 5px; font-weight: bold; }
            .btn-tambah
            { padding: 10px 15px; background-color: #dc3545; color: white; text-decoration: none;
              border-radius: 5px; font-weight: bold; }
            .btn-menu
            { padding: 10px 15px; background-color: #dc3545; color: white; text-decoration: none;
              border-radius: 5px; font-weight: bold; }
        </style>
    </head>
    <body>

        <div class="header-admin">
            <h1>Panel Pentadbir (Admin)</h1>
            <p>Selamat Datang, <b><%= session.getAttribute("namaAktif") %></b>!</p>
        </div>

        <div class="kandungan">
            <h3>Pusat Kawalan Sistem</h3>
            <p>Di sini kita akan letakkan jadual senarai semua pelajar, serta fungsi untuk mendaftar pelajar baharu nanti.</p>
            
            <br><br>
            <a href="register_pelajar.jsp" class="btn-tambah">+ Daftar Pelajar Baharu</a>
            <a href="senarai_pelajar.jsp" class="btn-menu">Senarai & Pengurusan Pelajar</a>
            <a href="logout.jsp" class="btn-merah">Log Keluar</a>
        </div>

    </body>
</html>
