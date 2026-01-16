package com.planai.service;

import com.planai.entity.TestQuestion;
import com.planai.entity.TestQuestionVo;

import java.util.List;
import java.util.Optional;

public interface TestQuestionService {
    List<TestQuestion> getAllTestQuestions();
    List<TestQuestionVo> getTestQuestionsByStudyPlanId(Long studyPlanId);
    List<TestQuestion> getTestQuestionsByType(String type);
    List<TestQuestion> getTestQuestionsByStudyPlanIdAndType(Long studyPlanId, String type);
    Optional<TestQuestion> getTestQuestionById(Long questionId);
    TestQuestion createTestQuestion(TestQuestion testQuestion);
    void batchCreateTestQuestions(List<TestQuestion> testQuestions);
}
