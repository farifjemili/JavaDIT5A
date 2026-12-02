<%-- 
    Document   : index
    Created on : 8 Jul 2026, 4:11:26 pm
    Author     : farif.jemili
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Sistem Pengurusan Pelajar</title>
        <style>
            /* Tetapan asas yang sangat ringkas */
            body { 
                font-family: Arial, sans-serif; 
                background-color: #f4f6f9; /* Latar belakang kelabu cair */
                display: flex; 
                justify-content: center; 
                align-items: center; 
                height: 100vh; 
                margin: 0; 
            }
            
            /* Kotak putih biasa dengan garisan kelabu */
            .login-box { 
                background-color: white; 
                padding: 30px; 
                border: 1px solid #cccccc; 
                border-radius: 5px; 
                width: 320px; 
                text-align: center; 
            }
            
            .login-box h2 { 
                margin-top: 0; 
                color: #333333; 
            }
            
            .login-box p {
                color: #666666; 
                font-size: 14px; 
                margin-bottom: 20px;
            }
            
            /* Kotak isian teks biasa */
            input[type=text], input[type=password] { 
                width: 100%; 
                padding: 10px; 
                margin-bottom: 15px; 
                border: 1px solid #cccccc; 
                border-radius: 4px; 
                box-sizing: border-box; 
            }
            
            /* Butang biru asas */
            input[type=submit] { 
                width: 100%; 
                padding: 10px; 
                background-color: #007bff; 
                color: white; 
                border: none; 
                border-radius: 4px; 
                font-weight: bold; 
                font-size: 16px; 
                cursor: pointer; 
            }
            
            input[type=submit]:hover { 
                background-color: #0056b3; /* Biru gelap bila ditekan */
            }
        </style>
    </head>
    <body>

        <div class="login-box">
            <h2>Log Masuk Sistem</h2>
            <p style="color: #666; font-size: 14px; margin-bottom: 20px;">Sila masukkan ID Pengguna dan Kata Laluan anda.</p>
            
            <form action="proses_login.jsp" method="POST">
                <input type="text" name="txtUsername" required placeholder="Nama Pengguna (Username)">
                <input type="password" name="txtPassword" required placeholder="Kata Laluan">
                <input type="submit" value="Log Masuk">
            </form>
        </div>

    </body>
</html>