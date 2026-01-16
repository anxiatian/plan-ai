package com.planai.service.impl;

import com.planai.entity.TestQuestion;
import com.planai.entity.StudyPlan;
import com.planai.entity.TestQuestionVo;
import com.planai.mapper.TestQuestionMapper;
import com.planai.service.TestQuestionService;
import com.planai.service.StudyPlanService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;
import java.util.Optional;

@Service
public class TestQuestionServiceImpl implements TestQuestionService {
    @Autowired
    private TestQuestionMapper testQuestionMapper;

    @Autowired
    private StudyPlanService studyPlanService;

    @Override
    public List<TestQuestion> getAllTestQuestions() {
        return testQuestionMapper.findAll();
    }

    @Override
    public List<TestQuestionVo> getTestQuestionsByStudyPlanId(Long studyPlanId) {
        return testQuestionMapper.findByStudyPlanId(studyPlanId);
    }

    @Override
    public List<TestQuestion> getTestQuestionsByType(String type) {
        return testQuestionMapper.findByType(type);
    }

    @Override
    public List<TestQuestion> getTestQuestionsByStudyPlanIdAndType(Long studyPlanId, String type) {
        return testQuestionMapper.findByStudyPlanIdAndType(studyPlanId, type);
    }

    @Override
    public Optional<TestQuestion> getTestQuestionById(Long questionId) {
        TestQuestion question = testQuestionMapper.findById(questionId);
        return Optional.ofNullable(question);
    }

    @Override
    public TestQuestion createTestQuestion(TestQuestion testQuestion) {
        testQuestion.setCreateTime(new Date());

        // If studyPlanId is provided, find the corresponding study plan
        if (testQuestion.getStudyPlanId() != null) {
            StudyPlan studyPlan = studyPlanService.getStudyPlanById(testQuestion.getStudyPlanId())
                    .orElseThrow(() -> new RuntimeException("Study plan not found with id: " + testQuestion.getStudyPlanId()));
            testQuestion.setStudyPlan(studyPlan);
        }

        testQuestionMapper.insert(testQuestion);
        return testQuestion;
    }

    @Override
    public void batchCreateTestQuestions(List<TestQuestion> testQuestions) {
        for (TestQuestion testQuestion : testQuestions) {
            testQuestion.setCreateTime(new Date());

            // If studyPlanId is provided, find the corresponding study plan
            if (testQuestion.getStudyPlanId() != null) {
                StudyPlan studyPlan = studyPlanService.getStudyPlanById(testQuestion.getStudyPlanId())
                        .orElseThrow(() -> new RuntimeException("Study plan not found with id: " + testQuestion.getStudyPlanId()));
                testQuestion.setStudyPlan(studyPlan);
            }
            testQuestionMapper.insert(testQuestion);
        }
    }
}
