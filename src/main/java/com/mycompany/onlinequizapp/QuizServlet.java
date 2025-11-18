package com.mycompany.onlinequizapp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "QuizServlet", urlPatterns = {"/QuizServlet"}, loadOnStartup = 1)
public class QuizServlet extends HttpServlet {

   
    @Override
    public void init() throws ServletException {
        List<Question> questions = new ArrayList<>();
        String sql = "SELECT * FROM questions";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                questions.add(new Question(
                    rs.getInt("id"),
                    rs.getString("question_text"),
                    rs.getString("option_a"),
                    rs.getString("option_b"),
                    rs.getString("option_c"),
                    rs.getString("option_d"),
                    rs.getString("correct_answer")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        getServletContext().setAttribute("questions", questions);
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        session.setAttribute("questionNumber", 0);
        session.setAttribute("score", 0);
        
        List<Question> questions = (List<Question>) getServletContext().getAttribute("questions");
        session.setAttribute("userAnswers", new String[questions.size()]);
        
        response.sendRedirect("quiz.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        
        List<Question> questions = (List<Question>) getServletContext().getAttribute("questions");
        Integer questionNumber = (Integer) session.getAttribute("questionNumber");
        Integer score = (Integer) session.getAttribute("score");
        String[] userAnswers = (String[]) session.getAttribute("userAnswers");
        if (questionNumber >= questions.size()) { response.sendRedirect("result.jsp"); return; }
        String action = request.getParameter("action");
        String userAnswer = request.getParameter("answer");
        if ("Submit Answer".equals(action)) {
            userAnswers[questionNumber] = userAnswer;
            String correctAnswer = questions.get(questionNumber).getCorrectAnswer();
            if (userAnswer != null && userAnswer.equals(correctAnswer)) {
                score++;
            }
        } else {
            userAnswers[questionNumber] = "Skipped";
        }
        session.setAttribute("userAnswers", userAnswers);
        questionNumber++;
        session.setAttribute("questionNumber", questionNumber);
        session.setAttribute("score", score);
        if (questionNumber < questions.size()) {
            response.sendRedirect("quiz.jsp");
        } else {
            String username = (String) session.getAttribute("username");
            saveScoreToDatabase(username, score);
            response.sendRedirect("result.jsp");
        }
    }
    private void saveScoreToDatabase(String username, int score) {
        String sql = "INSERT INTO scores (username, score) VALUES (?, ?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setInt(2, score);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}

