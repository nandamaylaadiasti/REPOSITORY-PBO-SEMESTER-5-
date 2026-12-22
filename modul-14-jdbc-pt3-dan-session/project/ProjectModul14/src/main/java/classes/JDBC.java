package classes;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

public class JDBC {
    private Connection con;
    private Statement stmt;
    public boolean isConnected = false;
    public String message = "";

    private final String url = "jdbc:mysql://localhost:3306/test?useSSL=false&serverTimezone=UTC";
    private final String user = "root";
    private final String password = "Mayla180507";

    public JDBC() {
        connect();
    }

    public void connect() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(url, user, password);
            stmt = con.createStatement();
            isConnected = true;
            message = "Koneksi database berhasil.";
        } catch (Exception e) {
            isConnected = false;
            message = "Gagal koneksi database: " + e.getMessage();
        }
    }

    public boolean isConnected() {
        return isConnected;
    }

    public String getMessage() {
        return message;
    }

    public ResultSet getData(String sql) {
        ResultSet rs = null;
        try {
            if (!isConnected || con == null || con.isClosed()) {
                connect();
            }
            if (isConnected && stmt != null) {
                rs = stmt.executeQuery(sql);
            }
        } catch (Exception e) {
            message = "Error getData: " + e.getMessage();
        }
        return rs;
    }

    public int runQuery(String sql) {
        int rowsAffected = 0;
        try {
            if (!isConnected || con == null || con.isClosed()) {
                connect();
            }
            if (isConnected && stmt != null) {
                rowsAffected = stmt.executeUpdate(sql);
            }
        } catch (Exception e) {
            message = "Error runQuery: " + e.getMessage();
        }
        return rowsAffected;
    }

    public void disconnect() {
        try {
            if (stmt != null) {
                stmt.close();
            }
            if (con != null) {
                con.close();
            }
        } catch (Exception e) {
            message = "Error disconnect: " + e.getMessage();
        } finally {
            isConnected = false;
        }
    }
}