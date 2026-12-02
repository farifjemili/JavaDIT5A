<%-- 
    Document   : proses_register
    Created on : 14 Jul 2026, 9:58:36 am
    Author     : farif.jemili
--%>

<%@page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // 1. PENGAWAL KESELAMATAN ADMIN
    if (session.getAttribute("perananAktif") == null || !session.getAttribute("perananAktif").equals("admin")) {
        response.sendRedirect("index.jsp");
        return; 
    }

    // 2. ambil data dari borang pendaftaran
    String nama = request.getParameter("txtNama");
    String user = request.getParameter("txtUsername");
    String pass = request.getParameter("txtPassword");

    try {
        // 3. Panggil Jambatan Database
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/db_pelajar";
        Connection sambungan = DriverManager.getConnection(url, "root", "");

        // 4. SQL untuk MENYIMPAN DATA (INSERT)
        // Kita tetapkan lajur peranan sebagai 'pelajar' secara automatik
        String sql = "INSERT INTO pengguna (username, password, nama_penuh, peranan) VALUES (?, ?, ?, 'pelajar')";
        PreparedStatement penyata = sambungan.prepareStatement(sql);
        
        // 5. Masukkan pembolehubah ke dalam tempat kosong (?)
        penyata.setString(1, user);
        penyata.setString(2, pass);
        penyata.setString(3, nama);

        // 6. Laksanakan arahan simpan
        // executeUpdate() digunakan untuk INSERT, UPDATE, dan DELETE
        int hasil = penyata.executeUpdate();

        if (hasil > 0) {
            // Jika rekod berjaya dimasukkan ke database
            out.print("<script>");
            out.print("alert('Berjaya! Rekod pelajar baharu telah didaftarkan.');");
            out.print("window.location = 'dashboard_admin.jsp';");
            out.print("</script>");
        } else {
            // Jika rekod gagal dimasukkan
            out.print("<script>");
            out.print("alert('Gagal mendaftar pelajar.');");
            out.print("window.location = 'register_pelajar.jsp';");
            out.print("</script>");
        }

    } catch (Exception e) {
        // Ralat ini biasanya keluar jika Admin mendaftar 'username' yang telah wujud (Duplicate)
        out.print("<script>");
        out.print("alert('Ralat Pangkalan Data: Mungkin Username ini telah digunakan. "
        + "Sila gunakan Username lain.\\n\\nButiran Ralat: " + e.getMessage() + "');");
        out.print("window.location = 'register_pelajar.jsp';");
        out.print("</script>");
    }
%>