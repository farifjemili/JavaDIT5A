<%-- 
    Document   : register_pelajar
    Created on : 14 Jul 2026, 9:48:41 am
    Author     : farif.jemili
--%>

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
        <title>Daftar Pelajar Baharu</title>
        <style>
            /* Tema latar belakang ringkas (sama seperti login) */
            body { 
                font-family: Arial, sans-serif; 
                background-color: #f4f6f9; 
                display: flex; 
                justify-content: center; 
                align-items: center; 
                height: 100vh; 
                margin: 0; 
            }
            
            /* Kotak borang pendaftaran */
            .register-box { 
                background-color: white; 
                padding: 30px 40px; 
                border: 1px solid #cccccc; 
                border-radius: 5px; 
                width: 350px; 
            }
            
            .register-box h2 { 
                margin-top: 0; 
                color: #333333; 
                text-align: center;
            }
            
            .register-box p {
                color: #666666; 
                font-size: 14px; 
                margin-bottom: 25px;
                text-align: center;
            }

            /* Gaya untuk tajuk kecil (label) pada setiap input */
            label {
                font-weight: bold;
                font-size: 14px;
                color: #333;
                display: block;
                margin-bottom: 5px;
            }
            
            /* Kotak isian teks */
            input[type=text], input[type=password] { 
                width: 100%; 
                padding: 10px; 
                margin-bottom: 15px; 
                border: 1px solid #cccccc; 
                border-radius: 4px; 
                box-sizing: border-box; 
            }
            
            /* Butang daftar (Warna hijau) */
            input[type=submit] { 
                width: 100%; 
                padding: 10px; 
                background-color: #28a745; 
                color: white; 
                border: none; 
                border-radius: 4px; 
                font-weight: bold; 
                font-size: 16px; 
                cursor: pointer; 
                margin-top: 10px;
            }
            
            input[type=submit]:hover { 
                background-color: #218838; 
            }

            /* Pautan untuk batal/kembali */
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

        <div class="box-borang">
            <h2>Pendaftaran Pelajar</h2>
            <p>Sila masukkan butiran pelajar baharu.</p>
            
            <!-- Borang ini akan menghantar data ke proses_register.jsp -->
            <form action="proses_register.jsp" method="POST">
                
                <label>Nama Penuh Pelajar:</label>
                <input type="text" name="txtNama" required placeholder="Contoh: Abu Bin Bakar">
                
                <label>Nama Pengguna (Username):</label>
                <input type="text" name="txtUsername" required placeholder="Contoh: abu2024">
                
                <label>Kata Laluan Sementara:</label>
                <input type="password" name="txtPassword" required placeholder="Cipta kata laluan">
                
                <input type="submit" value="Daftar Pelajar" class="btn-simpan">
            </form>
            
            <a href="dashboard_admin.jsp" class="btn-batal">Batal & Kembali</a>
        </div>

    </body>
</html>
