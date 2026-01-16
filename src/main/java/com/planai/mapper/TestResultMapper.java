package com.planai.mapper;

import com.planai.entity.TestResult;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface TestResultMapper {
    List<TestResult> findAll();
    
    TestResult findById(@Param("id") Long id);
    
    void insert(TestResult testResult);
    
    void update(TestResult testResult);
    
    void deleteById(@Param("id") Long id);
    
    List<TestResult> findByStudyPlanId(@Param("studyPlanId") Long studyPlanId);
}