package com.emp.utility;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConnectionFactory {

    private String url =
        "jdbc:mysql://localhost:3306/EmployeeMangment?useSSL=false&serverTimezone=UTC";
    private String username = "root";
    private String password = "root";

    public Connection getconnection() {
        try {
            Connection con =
                DriverManager.getConnection(url, username, password);

            System.out.println("DB Connected Successfully");
            return con;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}
