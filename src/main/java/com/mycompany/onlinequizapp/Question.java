package com.mycompany.onlinequizapp;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class Question {
    private int id; 
    private String questionText;
    private List<String> options;
    private String correctAnswer;

  
    public Question(int id, String questionText, String optA, String optB, String optC, String optD, String correctAnswer) {
        this.id = id;
        this.questionText = questionText;
        this.options = new ArrayList<>();
        this.options.add(optA);
        this.options.add(optB);
        this.options.add(optC);
        this.options.add(optD);
        Collections.shuffle(this.options);
        this.correctAnswer = correctAnswer;
    }

    
    public int getId() {
        return id;
    }

    public String getQuestionText() {
        return questionText;
    }

    public List<String> getOptions() {
        return options;
    }

    public String getCorrectAnswer() {
        return correctAnswer;
    }
}

