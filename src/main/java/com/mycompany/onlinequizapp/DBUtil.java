package com.mycompany.onlinequizapp;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBUtil {
   
    private static final String USER = "root"; 
  
    private static final String PASS = "root"; 
    
    
    private static final String URL = "jdbc:mysql://localhost:3306/quizdb?useSSL=false&serverTimezone=UTC";

    public static Connection getConnection() throws SQLException {
        try {
         
            Class.forName("com.mysql.cj.jdbc.Driver");
           
            return DriverManager.getConnection(URL, USER, PASS);
        } catch (ClassNotFoundException e) {
         
            throw new SQLException("MySQL JDBC Driver not found.", e);
        }
    }
}

