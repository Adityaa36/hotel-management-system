package hotel.management.system;

import java.io.FileInputStream;
import java.io.InputStream;
import java.sql.*;
import java.util.Properties;

public class conn {
    Connection c;
    Statement s;

    public conn() {
        try {
            Properties props = new Properties();
            try (InputStream in = conn.class.getResourceAsStream("/db.properties")) {
                if (in != null) {
                    props.load(in);
                } else {
                    try (FileInputStream fis = new FileInputStream("db.properties")) {
                        props.load(fis);
                    }
                }
            } catch (Exception ignored) {
                // Fall back to defaults below if db.properties is not present
            }

            String url = props.getProperty("db.url", "jdbc:mysql://localhost:3306/hms");
            String user = props.getProperty("db.user", "root");
            String password = props.getProperty("db.password", System.getenv().getOrDefault("HMS_DB_PASSWORD", ""));

            Class.forName("com.mysql.cj.jdbc.Driver");
            c = DriverManager.getConnection(url, user, password);
            s = c.createStatement();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}  

