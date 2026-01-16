package com.planai.service.impl;

import com.planai.entity.TestAnswerRecord;
import com.planai.mapper.TestAnswerRecordMapper;
import com.planai.service.TestAnswerRecordService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;

@Service
public class TestAnswerRecordServiceImpl implements TestAnswerRecordService {
    @Autowired
    private TestAnswerRecordMapper testAnswerRecordMapper;

    @Override
    public TestAnswerRecord createTestAnswerRecord(TestAnswerRecord testAnswerRecord) {
        testAnswerRecord.setAnswerTime(new Date());
        testAnswerRecordMapper.insert(testAnswerRecord);
        return testAnswerRecord;
    }

    @Override
    public List<TestAnswerRecord> getTestAnswerRecordsByQuestionId(Long questionId) {
        return testAnswerRecordMapper.findByQuestionId(questionId);
    }

    @Override
    public List<TestAnswerRecord> getTestAnswerRecordsByStudyPlanId(Long studyPlanId) {
        return testAnswerRecordMapper.findByStudyPlanId(studyPlanId);
    }
}