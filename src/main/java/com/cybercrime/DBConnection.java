package com.cybercrime;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL = "jdbc:mysql://localhost:3306/cybercrime_db";

    private static final String USER = System.getenv("MYSQL_USER");

    private static final String PASSWORD = System.getenv("MYSQL_PASSWORD");

    public static Connection getConnection() {

        Connection con = null;

        try {

            // Explicitly load MySQL JDBC Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            System.out.println("MySQL Driver Loaded Successfully!");

            System.out.println("MySQL User: " + USER);
            System.out.println("Password Loaded: " + (PASSWORD != null));

            // Establish database connection
            con = DriverManager.getConnection(URL, USER, PASSWORD);

            System.out.println("Database Connected Successfully!");

        } catch (ClassNotFoundException e) {

            System.out.println("MySQL JDBC Driver Not Found!");
            e.printStackTrace();

        } catch (SQLException e) {

            System.out.println("Database Connection Failed!");
            e.printStackTrace();
        }

        return con;
    }
}