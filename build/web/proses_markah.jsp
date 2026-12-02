<%-- 
    Document   : proses_markah
    Created on : 23 Jul 2026, 12:03:19 pm
    Author     : farif.jemili
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%
    // 1. PENGAWAL KESELAMATAN ADMIN
    if (session.getAttribute("perananAktif") == null || !session.getAttribute("perananAktif").equals("admin")) {
        response.sendRedirect("index.jsp");
        return; 
    }

    // 2. TANGKAP DATA DARI BORANG URUS_MARKAH.JSP
    String idPelajar = request.getParameter("txtIdPelajar");
    String subjek = request.getParameter("txtSubjek");
    String markahStr = request.getParameter("txtMarkah");

    // Pastikan data tidak kosong
    if (idPelajar != null && subjek != null && markahStr != null) {
        
        try {
            // Tukar markah dari teks (String) kepada nombor (Integer)
            int markah = Integer.parseInt(markahStr);
            String gred = "";

            // 3. PENGIRAAN GRED AUTOMATIK (Sistem Standard)
            if (markah >= 80) {
                gred = "A";
            } else if (markah >= 70) {
                gred = "B";
            } else if (markah >= 60) {
                gred = "C";
            } else if (markah >= 50) {
                gred = "D";
            } else if (markah >= 40) {
                gred = "E";
            } else {
                gred = "G"; // Gagal
            }

            // 4. SAMBUNGAN KE PANGKALAN DATA
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/db_pelajar", "root", "");

            // 5. ARAHAN SQL UNTUK MENYIMPAN DATA (INSERT)
            String sql = "INSERT INTO keputusan (id_pengguna, subjek, markah, gred) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, idPelajar);
            ps.setString(2, subjek);
            ps.setInt(3, markah);
            ps.setString(4, gred); // Gred yang dikira secara automatik tadi

            // Laksanakan arahan
            int berjaya = ps.executeUpdate();
            
            // Tutup sambungan
            conn.close();

            // 6. PAPARKAN NOTIFIKASI DAN KEMBALI
            if (berjaya > 0) {
                // Jika berjaya, tunjuk mesej dan kembali ke senarai pelajar
                out.print("<script>");
                out.print("alert('Berjaya! Rekod markah dan Gred (" + gred + ") telah disimpan ke dalam pangkalan data.');");
                out.print("window.location.href='senarai_pelajar.jsp';");
                out.print("</script>");
            } else {
                // Jika gagal simpan
                out.print("<script>");
                out.print("alert('Gagal menyimpan markah.');");
                out.print("window.location.href='urus_markah.jsp?id=" + idPelajar + "';");
                out.print("</script>");
            }

        } catch (Exception e) {
            // Tangkap ralat teknikal (contoh: database tak jalan)
            out.print("<script>");
            out.print("alert('Ralat Sistem: " + e.getMessage() + "');");
            out.print("window.location.href='senarai_pelajar.jsp';");
            out.print("</script>");
        }
        
    } else {
        // Jika fail ini diakses secara terus tanpa borang, tendang ke senarai
        response.sendRedirect("senarai_pelajar.jsp");
    }
%>
