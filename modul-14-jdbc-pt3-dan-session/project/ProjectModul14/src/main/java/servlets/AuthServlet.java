package servlets;

import classes.JDBC;
import java.io.IOException;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/AuthServlet")
public class AuthServlet extends HttpServlet {

    // doPost digunakan untuk memproses pengiriman data sensitif (form login)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Membuka koneksi menggunakan helper class JDBC yang sudah tersedia
        JDBC db = new JDBC();

        try {
            if (db.isConnected) {
                // Sanitasi sederhana tanda kutip tunggal (pada aplikasi produksi, gunakan PreparedStatement)
                String safeUser = username.replace("'", "''");
                String safePass = password.replace("'", "''");
                String sql = "SELECT nama_lengkap FROM users WHERE username = '" + safeUser + "' AND password = '" + safePass + "'";

                ResultSet rs = db.getData(sql);

                if (rs != null && rs.next()) {
                    // 1. Mengambil objek HttpSession aktif milik pengguna
                    HttpSession session = request.getSession();

                    // 2. Mengisi identitas pengguna ke dalam sesi server sebagai "tiket" akses lintas halaman
                    session.setAttribute("username", username);
                    session.setAttribute("namaLengkap", rs.getString("nama_lengkap"));

                    // 3. Mengarahkan pengguna ke halaman dashboard terproteksi setelah sesi diisi
                    response.sendRedirect("dashboard.jsp");
                } else {
                    // Mengirim parameter query '?error=1' untuk memberi sinyal gagal login ke login.jsp
                    response.sendRedirect("login.jsp?error=1");
                }
            } else {
                throw new ServletException("Koneksi database gagal: " + db.message);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        } finally {
            // Memastikan koneksi database selalu ditutup setelah proses selesai
            db.disconnect();
        }
    }

    // doGet digunakan untuk menangani aksi berbasis tautan navigasi (Logout)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if ("logout".equals(request.getParameter("action"))) {
            // Parameter 'false' mencegah server membuat session baru jika sesi pengguna sebelumnya sudah hangus
            HttpSession session = request.getSession(false);

            if (session != null) {
                // Menghancurkan seluruh data sesi dan menghanguskan JSESSIONID di server
                session.invalidate();
            }

            response.sendRedirect("login.jsp");
        }
    }
}

