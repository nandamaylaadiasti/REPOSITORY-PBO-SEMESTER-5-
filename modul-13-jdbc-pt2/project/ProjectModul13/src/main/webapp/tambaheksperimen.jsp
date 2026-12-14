<%-- 
    Document   : tambaheksperimen
    Created on : 14 Dec 2026, 20.51.59
    Author     : LENOVO
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Tambah Eksperimen</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 30px auto;
            max-width: 520px;
            background-color: #fafafa;
        }
        .card {
            background: #fff;
            padding: 24px;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
        }
        .form-group {
            margin-bottom: 14px;
        }
        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
        }
        input[type="text"], input[type="number"] {
            width: 100%;
            padding: 8px 10px;
            box-sizing: border-box;
            border: 1px solid #cbd5e1;
            border-radius: 4px;
        }
        .btn-submit {
            background-color: #2563eb;
            color: #fff;
            border: none;
            padding: 9px 16px;
            border-radius: 5px;
            cursor: pointer;
        }
        .btn-back {
            margin-left: 10px;
            text-decoration: none;
            color: #4b5563;
        }
        .alert-error {
            background: #fef2f2;
            color: #991b1b;
            border: 1px solid #fecaca;
            padding: 10px 14px;
            border-radius: 5px;
            margin-bottom: 16px;
        }
    </style>
</head>
<body>
    <div class="card">
        <h2>Tambah Eksperimen</h2>

        <% if (error != null && !error.isEmpty()) { %>
            <div class="alert-error"><%= error %></div>
        <% } %>

        <form action="EksperimenServlet" method="post">
            <div class="form-group">
                <label for="nama_model">Nama Model</label>
                <input type="text" id="nama_model" name="nama_model" maxlength="50" required placeholder="Contoh: Prediksi Churn">
            </div>

            <div class="form-group">
                <label for="algoritma">Algoritma</label>
                <input type="text" id="algoritma" name="algoritma" maxlength="30" required placeholder="Contoh: Random Forest">
            </div>

            <div class="form-group">
                <label for="akurasi">Akurasi (%)</label>
                <input type="number" step="any" id="akurasi" name="akurasi" required placeholder="0 - 100">
            </div>

            <button type="submit" class="btn-submit">Simpan</button>
            <a class="btn-back" href="daftareksperimen.jsp">Kembali</a>
        </form>
    </div>
</body>
</html>
