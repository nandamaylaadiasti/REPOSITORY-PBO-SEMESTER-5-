<%-- 
    Document   : daftareksperimen
    Created on : 14 Dec 2026, 20.51.36
    Author     : LENOVO
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="classes.JDBC" %>
<%
    JDBC db = new JDBC();
    int totalEksperimen = 0;
    double rataAkurasi = 0.0;
    double maxAkurasi = 0.0;

    ResultSet rsStat = db.getData(
        "SELECT COUNT(*) AS total_data, COALESCE(AVG(akurasi), 0) AS rata_akurasi, COALESCE(MAX(akurasi), 0) AS max_akurasi FROM eksperimen"
    );
    if (rsStat != null && rsStat.next()) {
        totalEksperimen = rsStat.getInt("total_data");
        rataAkurasi = rsStat.getDouble("rata_akurasi");
        maxAkurasi = rsStat.getDouble("max_akurasi");
    }

    ResultSet rsList = db.getData("SELECT id, nama_model, algoritma, akurasi FROM eksperimen ORDER BY id ASC");
    DecimalFormat df = new DecimalFormat("0.00");
    String msg = request.getParameter("msg");
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Daftar Eksperimen Model</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 30px auto;
            max-width: 920px;
            background-color: #fafafa;
            color: #222;
        }
        .header-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        .btn {
            display: inline-block;
            padding: 8px 14px;
            text-decoration: none;
            background-color: #2563eb;
            color: #fff;
            border-radius: 5px;
            font-size: 14px;
        }
        .btn-update {
            padding: 5px 10px;
            background-color: #059669;
            color: #fff;
            text-decoration: none;
            border-radius: 4px;
            font-size: 13px;
        }
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 15px;
            margin-bottom: 24px;
        }
        .stat-card {
            background: #fff;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 16px;
        }
        .stat-label {
            font-size: 13px;
            color: #6b7280;
            margin-bottom: 6px;
        }
        .stat-value {
            font-size: 22px;
            font-weight: bold;
            color: #111827;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            background: #fff;
        }
        th, td {
            border: 1px solid #d1d5db;
            padding: 10px 12px;
            text-align: left;
        }
        th {
            background-color: #f3f4f6;
        }
        .status-baik {
            color: #065f46;
            font-weight: bold;
        }
        .status-perlu {
            color: #b45309;
            font-weight: bold;
        }
        .alert-success {
            background: #ecfdf5;
            color: #065f46;
            border: 1px solid #a7f3d0;
            padding: 10px 14px;
            border-radius: 5px;
            margin-bottom: 16px;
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
    <div class="header-bar">
        <h2>Catatan Eksperimen Model Data Science</h2>
        <a class="btn" href="tambaheksperimen.jsp">Tambah Eksperimen</a>
    </div>

    <% if (msg != null && !msg.isEmpty()) { %>
        <div class="alert-success"><%= msg %></div>
    <% } %>
    <% if (error != null && !error.isEmpty()) { %>
        <div class="alert-error"><%= error %></div>
    <% } %>

    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-label">Jumlah Total Eksperimen</div>
            <div class="stat-value"><%= totalEksperimen %></div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Rata-rata Akurasi (%)</div>
            <div class="stat-value"><%= totalEksperimen > 0 ? df.format(rataAkurasi) + "%" : "0.00%" %></div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Akurasi Tertinggi (%)</div>
            <div class="stat-value"><%= totalEksperimen > 0 ? df.format(maxAkurasi) + "%" : "0.00%" %></div>
        </div>
    </div>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nama Model</th>
                <th>Algoritma</th>
                <th>Akurasi (%)</th>
                <th>Status</th>
                <th>Aksi</th>
            </tr>
        </thead>
        <tbody>
        <%
            boolean adaData = false;
            while (rsList != null && rsList.next()) {
                adaData = true;
                int id = rsList.getInt("id");
                String namaModel = rsList.getString("nama_model");
                String algoritma = rsList.getString("algoritma");
                double akurasi = rsList.getDouble("akurasi");
                String status = (akurasi >= 80.0) ? "Baik" : "Perlu Ditingkatkan";
                String statusClass = (akurasi >= 80.0) ? "status-baik" : "status-perlu";
        %>
            <tr>
                <td><%= id %></td>
                <td><%= namaModel %></td>
                <td><%= algoritma %></td>
                <td><%= akurasi %></td>
                <td class="<%= statusClass %>"><%= status %></td>
                <td><a class="btn-update" href="editeksperimen.jsp?id=<%= id %>">Update</a></td>
            </tr>
        <%
            }
            if (!adaData) {
        %>
            <tr>
                <td colspan="6" style="text-align: center;">Belum ada data eksperimen.</td>
            </tr>
        <%
            }
            db.disconnect();
        %>
        </tbody>
    </table>
</body>
</html>
