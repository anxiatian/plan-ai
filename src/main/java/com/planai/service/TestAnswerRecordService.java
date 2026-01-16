package com.planai.service;

import com.planai.entity.TestAnswerRecord;
import java.util.List;

public interface TestAnswerRecordService {
    TestAnswerRecord createTestAnswerRecord(TestAnswerRecord testAnswerRecord);
    List<TestAnswerRecord> getTestAnswerRecordsByQuestionId(Long questionId);
    List<TestAnswerRecord> getTestAnswerRecordsByStudyPlanId(Long studyPlanId);
}
