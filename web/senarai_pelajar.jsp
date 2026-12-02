<%-- 
    Document   : senarai_pelajar
    Created on : 16 Jul 2026, 9:34:54 am
    Author     : farif.jemili
--%>

<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // PENGAWAL KESELAMATAN ADMIN
    if (session.getAttribute("perananAktif") == null || !session.getAttribute("perananAktif").equals("admin")) {
        response.sendRedirect("index.jsp");
        return; 
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Pengurusan Pelajar</title>
        <style>
            body { font-family: 'Segoe UI', Arial, sans-serif;
                   background-color: #f4f6f9; margin: 0; padding: 20px; }
            .kandungan { background-color: white; padding: 30px; border-radius: 8px;
                        box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
            table { width: 100%; border-collapse: collapse;
                    margin-top: 20px; }
            th, td { border: 1px solid #ddd; padding: 12px; 
                     text-align: left; }
            th { background-color: #007bff; color: white; }
            tr:nth-child(even) { background-color: #f2f2f2; }
            
            .btn-tambah { padding: 10px 15px; background-color: #28a745;
                         color: white; text-decoration: none; border-radius: 5px;
                         font-weight: bold; }
            .btn-edit { padding: 6px 12px; background-color: #ffc107; color: black;
                       text-decoration: none; border-radius: 4px; font-size: 14px; }
            .btn-padam { padding: 6px 12px; background-color: #dc3545; color: white;
                        text-decoration: none; border-radius: 4px; font-size: 14px; }
            .btn-kembali { padding: 10px 15px; background-color: #6c757d; color: white;
                          text-decoration: none; border-radius: 5px; display: inline-block;
                          margin-bottom: 20px; }
            .btn-markah { padding: 6px 12px; background-color: #17a2b8; color: white;
                         text-decoration: none; border-radius: 4px; font-size: 14px; }
        </style>
    </head>
    <body>
        <div class="kandungan">
            <!-- Butang Kembali ke Dashboard -->
            <a href="dashboard_admin.jsp" class="btn-kembali">« Kembali ke Menu Utama</a>
            
            <h2>Pengurusan Pelajar</h2>
            
            <a href="register_pelajar.jsp" class="btn-tambah">+ Daftar Pelajar Baharu</a>
            <br><br>

            <table>
                <tr>
                    <th>ID</th>
                    <th>Nama Penuh</th>
                    <th>Username</th>
                    <th>Tindakan</th>
                </tr>
                
                <%
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection sambungan = DriverManager.getConnection("jdbc:mysql://localhost:3306/db_pelajar", "root", "");
                        
                        String sql = "SELECT * FROM pengguna WHERE peranan = 'pelajar'";
                        PreparedStatement penyata = sambungan.prepareStatement(sql);
                        ResultSet rekod = penyata.executeQuery();

                        while (rekod.next()) {
                %>
                            <tr>
                                <td><%= rekod.getString("id_pengguna") %></td>
                                <td><%= rekod.getString("nama_penuh") %></td>
                                <td><%= rekod.getString("username") %></td>
                                <td>
                                    <a href="edit_pelajar.jsp?id=<%= rekod.getString("id_pengguna") %>" class="btn-edit">Kemaskini</a>
                                    <a href="proses_padam.jsp?id=<%= rekod.getString("id_pengguna") %>" class="btn-padam" onclick="return confirm('Pasti mahu padam?');">Padam</a>
                                    <a href="urus_markah.jsp?id=<%= rekod.getString("id_pengguna") %>" class="btn-markah">Urus Markah</a>
                                </td>
                            </tr>
                <%
                        }
                    } catch (Exception e) {
                        out.print("<tr><td colspan='4'>Ralat: " + e.getMessage() + "</td></tr>");
                    }
                %>
            </table>
        </div>
    </body>
</html>
