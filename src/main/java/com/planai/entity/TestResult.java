package com.planai.entity;

import java.io.Serializable;
import java.util.Date;

// Entity class for MyBatis
public class TestResult {
    // Primary key
    private Long id;
    
    // 关联到学习计划
        // Foreign key reference
    private StudyPlan studyPlan;
    
    // 测试完成时间
    private Date finishTime;
    
    // 总题数
    private Integer totalQuestions;
    
    // 正确题数
    private Integer correctAnswers;
    
    // 错误题数
    private Integer wrongAnswers;
    
    // 得分
    private Integer score;
    
    // Getters and Setters
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public StudyPlan getStudyPlan() {
        return studyPlan;
    }
    
    public void setStudyPlan(StudyPlan studyPlan) {
        this.studyPlan = studyPlan;
    }
    
    public Date getFinishTime() {
        return finishTime;
    }
    
    public void setFinishTime(Date finishTime) {
        this.finishTime = finishTime;
    }
    
    public Integer getTotalQuestions() {
        return totalQuestions;
    }
    
    public void setTotalQuestions(Integer totalQuestions) {
        this.totalQuestions = totalQuestions;
    }
    
    public Integer getCorrectAnswers() {
        return correctAnswers;
    }
    
    public void setCorrectAnswers(Integer correctAnswers) {
        this.correctAnswers = correctAnswers;
    }
    
    public Integer getWrongAnswers() {
        return wrongAnswers;
    }
    
    public void setWrongAnswers(Integer wrongAnswers) {
        this.wrongAnswers = wrongAnswers;
    }
    
    public Integer getScore() {
        return score;
    }
    
    public void setScore(Integer score) {
        this.score = score;
    }
}