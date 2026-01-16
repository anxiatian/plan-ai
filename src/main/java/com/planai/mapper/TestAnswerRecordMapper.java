package com.planai.mapper;

import com.planai.entity.TestAnswerRecord;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface TestAnswerRecordMapper {
    List<TestAnswerRecord> findAll();
    
    TestAnswerRecord findById(@Param("id") Long id);
    
    void insert(TestAnswerRecord testAnswerRecord);
    
    void update(TestAnswerRecord testAnswerRecord);
    
    void deleteById(@Param("id") Long id);
    
    List<TestAnswerRecord> findByQuestionId(@Param("questionId") Long questionId);
    
    List<TestAnswerRecord> findByStudyPlanId(@Param("studyPlanId") Long studyPlanId);
}