import org.testng.annotations.Test;

import java.sql.*;

public class MySqlConnectionTest {

    @Test
    public void connectivityCheck() throws SQLException {
        Driver  driver = new com.mysql.cj.jdbc.Driver();
        DriverManager.registerDriver(driver);
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/salesdb", "root", "Shree@500");
        conn.close();

    }

    @Test
    public void getAllDatabase() throws SQLException {
        Driver  driver = new com.mysql.cj.jdbc.Driver();
        DriverManager.registerDriver(driver);
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/salesdb", "root", "Shree@500");


        // Get Database Metadata
        DatabaseMetaData dbMeta = conn.getMetaData();

        //  Show all databases
        System.out.println("Databases:");
        ResultSet rsDB = dbMeta.getCatalogs();
        while (rsDB.next()) {
            System.out.println(" - " + rsDB.getString(1));
        }
        conn.close();

    }

    @Test
    public void getAllTablesFromSalesDB() throws SQLException {
        Driver  driver = new com.mysql.cj.jdbc.Driver();
        DriverManager.registerDriver(driver);
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/salesdb", "root", "Shree@500");


        // Get Database Metadata
        DatabaseMetaData dbMeta = conn.getMetaData();

        //  Show all databases
        System.out.println("Tables in SalesDB:");
        ResultSet rsTables = dbMeta.getTables("SalesDB", null, "%", new String[] {"TABLE"});
        while (rsTables.next()) {
            System.out.println(" - " + rsTables.getString("TABLE_NAME"));
        }
        rsTables.close();

        conn.close();

    }


}
