package com.planai.entity;

import java.io.Serializable;
import java.util.Date;

// Entity class for MyBatis
public class TestAnswerRecord {
    // Primary key
    private Long id;

        // Foreign key reference
    private TestQuestion question;

    private String userAnswer; // 用户选择的答案
    private Boolean isCorrect; // 是否正确
    private Date answerTime; // 答题时间

    // Getters and Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public TestQuestion getQuestion() {
        return question;
    }

    public void setQuestion(TestQuestion question) {
        this.question = question;
    }

    public String getUserAnswer() {
        return userAnswer;
    }

    public void setUserAnswer(String userAnswer) {
        this.userAnswer = userAnswer;
    }

    public boolean isCorrect() {
        return isCorrect;
    }

    public void setCorrect(boolean correct) {
        isCorrect = correct;
    }

    public Date getAnswerTime() {
        return answerTime;
    }

    public void setAnswerTime(Date answerTime) {
        this.answerTime = answerTime;
    }
}
