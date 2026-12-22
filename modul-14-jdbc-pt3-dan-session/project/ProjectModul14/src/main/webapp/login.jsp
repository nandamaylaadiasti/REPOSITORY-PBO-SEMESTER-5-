<%-- 
    Document   : login
    Created on : 15 Dec 2026, 13.48.14
    Author     : LENOVO
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Guard Redirect: Jika atribut 'username' masih ada di session, pengguna langsung diarahkan ke dashboard
    if (session.getAttribute("username") != null) {
        response.sendRedirect("dashboard.jsp");
        return; // Menghentikan eksekusi kode JSP di bawahnya setelah redirect
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <style>
        /* Flexbox centering: menengahkan kotak form tepat di tengah layar secara vertikal & horizontal */
        body { font-family: sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; background: #f4f6f8; }
        .box { background: white; padding: 24px; border-radius: 8px; border: 1px solid #ddd; width: 280px; }
        input, button { width: 100%; padding: 8px; margin-top: 8px; box-sizing: border-box; }
        button { background: #0284c7; color: white; border: none; border-radius: 4px; cursor: pointer; }
    </style>
</head>
<body>
    <div class="box">
        <h3 style="margin-top: 0;">Login Sistem</h3>

        <%-- Membaca parameter URL '?error=1' yang dikirim oleh AuthServlet saat kredensial tidak cocok --%>
        <% if (request.getParameter("error") != null) { %>
            <p style="color: red; font-size: 13px;">Username / password salah!</p>
        <% } %>

        <%-- Form mengirim kredensial via metode POST menuju URL mapping @WebServlet("/AuthServlet") --%>
        <form method="post" action="AuthServlet">
            <input type="text" name="username" placeholder="Username" required />
            <input type="password" name="password" placeholder="Password" required />
            <button type="submit">Masuk</button>
        </form>
    </div>
</body>
</html>


