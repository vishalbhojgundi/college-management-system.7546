
package com.college.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String DB_URL =
            System.getenv("DB_URL");

    private static final String DB_USER =
            System.getenv("DB_USER");

    private static final String DB_PASSWORD =
            System.getenv("DB_PASSWORD");

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException(
                    "MySQL JDBC Driver not found", e
            );
        }
    }

    private DBConnection() {
    }

    public static Connection getConnection() throws SQLException {

        if (DB_URL == null || DB_USER == null || DB_PASSWORD == null) {
            throw new SQLException(
                    "Database environment variables are missing."
            );
        }

        return DriverManager.getConnection(
                DB_URL, DB_USER, DB_PASSWORD
        );
    }
}
