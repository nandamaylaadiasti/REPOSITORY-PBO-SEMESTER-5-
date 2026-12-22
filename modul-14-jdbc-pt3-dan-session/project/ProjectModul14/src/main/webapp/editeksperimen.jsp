<%-- 
    Document   : editeksperimen
    Created on : 14 Dec 2026, 20.52.19
    Author     : LENOVO
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="classes.JDBC" %>
<%
    String idParam = request.getParameter("id");
    String error = request.getParameter("error");

    int id = 0;
    String namaModel = "";
    String algoritma = "";
    double akurasi = 0.0;
    boolean ditemukan = false;

    JDBC db = new JDBC();
    if (idParam != null && !idParam.trim().isEmpty()) {
        try {
            id = Integer.parseInt(idParam.trim());
            ResultSet rs = db.getData("SELECT id, nama_model, algoritma, akurasi FROM eksperimen WHERE id = " + id);
            if (rs != null && rs.next()) {
                ditemukan = true;
                namaModel = rs.getString("nama_model");
                algoritma = rs.getString("algoritma");
                akurasi = rs.getDouble("akurasi");
            }
        } catch (NumberFormatException e) {
            ditemukan = false;
        }
    }
    db.disconnect();
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Edit Eksperimen</title>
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
            background-color: #059669;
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
        <h2>Edit Eksperimen</h2>

        <% if (error != null && !error.isEmpty()) { %>
            <div class="alert-error"><%= error %></div>
        <% } %>

        <% if (!ditemukan) { %>
            <div class="alert-error">Data eksperimen dengan ID tersebut tidak ditemukan.</div>
            <a href="daftareksperimen.jsp">Kembali ke Daftar Eksperimen</a>
        <% } else { %>
            <form action="EksperimenServlet?m=upd&id=<%= id %>" method="post">
                <div class="form-group">
                    <label for="nama_model">Nama Model</label>
                    <input type="text" id="nama_model" name="nama_model" maxlength="50" value="<%= namaModel %>" required>
                </div>

                <div class="form-group">
                    <label for="algoritma">Algoritma</label>
                    <input type="text" id="algoritma" name="algoritma" maxlength="30" value="<%= algoritma %>" required>
                </div>

                <div class="form-group">
                    <label for="akurasi">Akurasi (%)</label>
                    <input type="number" step="any" id="akurasi" name="akurasi" value="<%= akurasi %>" required>
                </div>

                <button type="submit" class="btn-submit">Simpan Perubahan</button>
                <a class="btn-back" href="daftareksperimen.jsp">Kembali</a>
            </form>
        <% } %>
    </div>
</body>
</html>