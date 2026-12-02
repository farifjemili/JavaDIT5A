<%-- 
    Document   : urus_markah
    Created on : 23 Jul 2026, 11:40:33 am
    Author     : farif.jemili
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%
    // PENGAWAL KESELAMATAN ADMIN
    if (session.getAttribute("perananAktif") == null || !session.getAttribute("perananAktif").
        equals("admin")) {
        response.sendRedirect("index.jsp");
        return; 
    }

    // 1. ambil ID pelajar dari URL
    String idPelajar = request.getParameter("id");
    String namaPelajar = "Pelajar Tidak Ditemui";

    // 2. Cari nama pelajar dari pangkalan data berdasarkan ID
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/db_pelajar",
        "root", "");
        
        PreparedStatement ps = conn.prepareStatement("SELECT nama_penuh FROM pengguna "
        + "WHERE id_pengguna = ?");
        ps.setString(1, idPelajar);
        ResultSet rs = ps.executeQuery();
        
        if (rs.next()) {
            namaPelajar = rs.getString("nama_penuh");
        }
        conn.close();
    } catch (Exception e) {
        out.print("<script>alert('Ralat sistem: " + e.getMessage() + "');</script>");
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Urus Markah Pelajar</title>
        <style>
            /* Menggunakan tema kotak bersih yang sama */
            body { 
                font-family: Arial, sans-serif; 
                background-color: #f4f6f9; 
                display: flex; 
                justify-content: center; 
                align-items: center; 
                height: 100vh; 
                margin: 0; 
            }
            
            .markah-box { 
                background-color: white; 
                padding: 30px 40px; 
                border: 1px solid #cccccc; 
                border-radius: 5px; 
                width: 400px; 
            }
            
            .markah-box h2 { 
                margin-top: 0; 
                color: #333333; 
                text-align: center;
            }
            
            /* Gaya khas untuk memaparkan nama pelajar */
            .nama-pelajar {
                color: #0c5460;
                background-color: #d1ecf1;
                border: 1px solid #bee5eb;
                padding: 10px;
                border-radius: 4px;
                text-align: center;
                font-weight: bold;
                font-size: 16px;
                margin-bottom: 20px;
            }

            label {
                font-weight: bold;
                font-size: 14px;
                color: #333;
                display: block;
                margin-bottom: 5px;
            }
            
            /* Input jenis nombor dan dropdown */
            input[type=number], select { 
                width: 100%; 
                padding: 10px; 
                margin-bottom: 15px; 
                border: 1px solid #cccccc; 
                border-radius: 4px; 
                box-sizing: border-box; 
                font-family: Arial, sans-serif;
            }
            
            /* Butang simpan (Warna Biru Cyan seperti di senarai) */
            input[type=submit] { 
                width: 100%; 
                padding: 10px; 
                background-color: #17a2b8; 
                color: white; 
                border: none; 
                border-radius: 4px; 
                font-weight: bold; 
                font-size: 16px; 
                cursor: pointer; 
                margin-top: 10px;
            }
            
            input[type=submit]:hover { 
                background-color: #138496; 
            }

            .btn-batal {
                display: block;
                text-align: center;
                margin-top: 20px;
                color: #dc3545; 
                text-decoration: none;
                font-size: 14px;
                font-weight: bold;
            }
            
            .btn-batal:hover {
                text-decoration: underline;
            }
        </style>
    </head>
    <body>

        <div class="markah-box">
            <h2>Kemasukan Markah</h2>
            
            <!-- Memaparkan nama pelajar yang diambil dari pangkalan data -->
            <div class="nama-pelajar">
                Pelajar: <%= namaPelajar %>
            </div>
            
            <!-- Borang dihantar ke proses_markah.jsp -->
            <form action="proses_markah.jsp" method="POST">
                
                <!-- ID Pelajar disembunyikan tetapi dihantar bersama borang -->
                <input type="hidden" name="txtIdPelajar" value="<%= idPelajar %>">
                
                <label>Mata Pelajaran:</label>
                <select name="txtSubjek" required>
                    <option value="">-- Sila Pilih Subjek --</option>
                    <option value="Bahasa Melayu">Bahasa Melayu</option>
                    <option value="Bahasa Inggeris">Bahasa Inggeris</option>
                    <option value="Matematik">Matematik</option>
                    <option value="Sains">Sains</option>
                    <option value="Sejarah">Sejarah</option>
                </select>
                
                <label>Markah (0 - 100):</label>
                <input type="number" name="txtMarkah" min="0" max="100" required placeholder="Contoh: 85">
                
                <input type="submit" value="Simpan Markah">
            </form>
            
            <a href="senarai_pelajar.jsp" class="btn-batal">« Batal & Kembali</a>
        </div>

    </body>
</html>
