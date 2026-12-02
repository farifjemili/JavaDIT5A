<%-- 
    Document   : proses_login
    Created on : 8 Jul 2026, 4:16:58 pm
    Author     : farif.jemili
--%>

<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // 1. Tangkap data dari borang log masuk
    String user = request.getParameter("txtUsername");
    String pass = request.getParameter("txtPassword");

    try {
        // 2. Panggil Jambatan Database (Pastikan nama DB adalah db_pelajar)
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/db_pelajar";
        Connection sambungan = DriverManager.getConnection(url, "root", "");

        // 3. Tulis arahan SQL untuk mencari pengguna
        String sql = "SELECT * FROM pengguna WHERE username = ? AND password = ?";
        PreparedStatement penyata = sambungan.prepareStatement(sql);
        penyata.setString(1, user);
        penyata.setString(2, pass);

        // 4. Laksanakan carian
        ResultSet rekod = penyata.executeQuery();

        // 5. Semak jika pengguna wujud
        if (rekod.next()) {
            
            // Ambil maklumat dari pangkalan data
            String id = rekod.getString("id_pengguna");
            String nama = rekod.getString("nama_penuh");
            String peranan = rekod.getString("peranan"); // Inilah penentu arah laluan!

            // Cipta Pas Pelawat (Sesi) yang menyimpan ID, Nama, dan Peranan
            session.setAttribute("idAktif", id);
            session.setAttribute("namaAktif", nama);
            session.setAttribute("perananAktif", peranan);

            // 6. Asingkan laluan mengikut Peranan (Admin atau Pelajar)
            if (peranan.equals("admin")) {
                response.sendRedirect("dashboard_admin.jsp");
            } 
            else if (peranan.equals("pelajar")) {
                response.sendRedirect("dashboard_pelajar.jsp");
            }

        } else {
            // Jika kata laluan atau username salah
            out.print("<script>");
            out.print("alert('Log Masuk Gagal! Sila semak Username dan Kata Laluan anda.');");
            out.print("window.location = 'index.jsp';");
            out.print("</script>");
        }

    } catch (Exception e) {
        out.print("<script>");
        out.print("alert('Ralat Sistem: " + e.getMessage() + "');");
        out.print("window.location = 'index.jsp';");
        out.print("</script>");
    }
%>
