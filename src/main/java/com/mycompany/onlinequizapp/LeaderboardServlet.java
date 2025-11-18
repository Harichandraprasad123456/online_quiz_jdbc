package com.mycompany.onlinequizapp;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet(name = "LeaderboardServlet", urlPatterns = {"/leaderboard"})
public class LeaderboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<Score> scores = new ArrayList<>();
        String sql = "SELECT username, score FROM scores ORDER BY score DESC LIMIT 10";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                String username = rs.getString("username");
                int scoreValue = rs.getInt("score");
                scores.add(new Score(username, scoreValue));
            }
        } catch (SQLException e) {
            e.printStackTrace(); 
        }
        
        request.setAttribute("scores", scores);
        request.getRequestDispatcher("leaderboard.jsp").forward(request, response);
    }
}

