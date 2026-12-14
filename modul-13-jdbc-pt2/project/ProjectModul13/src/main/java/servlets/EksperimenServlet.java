package servlets;

import classes.JDBC;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "EksperimenServlet", urlPatterns = {"/EksperimenServlet"})
public class EksperimenServlet extends HttpServlet {

    private String encodeMsg(String msg) {
        return URLEncoder.encode(msg, StandardCharsets.UTF_8);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String mode = request.getParameter("m");
        String idParam = request.getParameter("id");
        String namaModel = request.getParameter("nama_model");
        String algoritma = request.getParameter("algoritma");
        String akurasiStr = request.getParameter("akurasi");

        boolean isUpdate = "upd".equalsIgnoreCase(mode);
        String targetForm = isUpdate
                ? "editeksperimen.jsp?id=" + (idParam != null ? encodeMsg(idParam) : "")
                : "tambaheksperimen.jsp";
        String sep = targetForm.contains("?") ? "&" : "?";

        if (namaModel == null || namaModel.trim().isEmpty()
                || algoritma == null || algoritma.trim().isEmpty()
                || akurasiStr == null || akurasiStr.trim().isEmpty()) {
            response.sendRedirect(targetForm + sep + "error=" + encodeMsg("Semua field wajib diisi."));
            return;
        }

        double akurasi;
        try {
            akurasi = Double.parseDouble(akurasiStr.trim());
            if (Double.isNaN(akurasi) || Double.isInfinite(akurasi) || akurasi < 0.0 || akurasi > 100.0) {
                response.sendRedirect(targetForm + sep + "error=" + encodeMsg("Akurasi harus berupa angka antara 0 sampai 100."));
                return;
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(targetForm + sep + "error=" + encodeMsg("Format akurasi tidak valid. Masukkan angka 0 - 100."));
            return;
        }

        String safeNama = namaModel.trim().replace("'", "''");
        String safeAlgo = algoritma.trim().replace("'", "''");

        JDBC db = new JDBC();
        try {
            if (!db.isConnected()) {
                response.sendRedirect(targetForm + sep + "error=" + encodeMsg("Koneksi database gagal."));
                return;
            }

            if (isUpdate) {
                if (idParam == null || idParam.trim().isEmpty()) {
                    response.sendRedirect("daftareksperimen.jsp?error=" + encodeMsg("ID eksperimen tidak ditemukan."));
                    return;
                }
                int id = Integer.parseInt(idParam.trim());
                String sql = "UPDATE eksperimen SET nama_model = '" + safeNama + "', "
                        + "algoritma = '" + safeAlgo + "', "
                        + "akurasi = " + akurasi + " "
                        + "WHERE id = " + id;
                int updated = db.runQuery(sql);
                if (updated > 0) {
                    response.sendRedirect("daftareksperimen.jsp?msg=" + encodeMsg("Data eksperimen berhasil diperbarui."));
                } else {
                    response.sendRedirect(targetForm + sep + "error=" + encodeMsg("Gagal memperbarui data eksperimen."));
                }
            } else {
                String sql = "INSERT INTO eksperimen (nama_model, algoritma, akurasi) VALUES ("
                        + "'" + safeNama + "', '" + safeAlgo + "', " + akurasi + ")";
                int inserted = db.runQuery(sql);
                if (inserted > 0) {
                    response.sendRedirect("daftareksperimen.jsp?msg=" + encodeMsg("Eksperimen berhasil ditambahkan."));
                } else {
                    response.sendRedirect(targetForm + sep + "error=" + encodeMsg("Gagal menyimpan eksperimen."));
                }
            }
        } catch (Exception e) {
            response.sendRedirect(targetForm + sep + "error=" + encodeMsg("Terjadi kesalahan: " + e.getMessage()));
        } finally {
            db.disconnect();
        }
    }
}