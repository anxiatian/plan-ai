package com.planai.service;

import com.planai.entity.TestResult;
import com.planai.mapper.TestResultMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;

@Service
public class TestResultService {
    
    @Autowired
    private TestResultMapper testResultMapper;
    
    /**
     * 创建测试结果
     * @param testResult 测试结果对象
     * @return 创建的测试结果
     */
    public TestResult createTestResult(TestResult testResult) {
        // 设置测试完成时间
        testResult.setFinishTime(new Date());
        testResultMapper.insert(testResult);
        return testResult;
    }
    
    /**
     * 根据ID查询测试结果
     * @param id 测试结果ID
     * @return 测试结果对象
     */
    public java.util.Optional<TestResult> getTestResultById(Long id) {
        TestResult testResult = testResultMapper.findById(id);
        return java.util.Optional.ofNullable(testResult);
    }
    
    /**
     * 根据学习计划ID查询测试结果
     * @param studyPlanId 学习计划ID
     * @return 测试结果列表
     */
    public List<TestResult> getTestResultsByStudyPlanId(Long studyPlanId) {
        return testResultMapper.findByStudyPlanId(studyPlanId);
    }
    
    /**
     * 查询所有测试结果
     * @return 测试结果列表
     */
    public List<TestResult> getAllTestResults() {
        return testResultMapper.findAll();
    }
    
    /**
     * 更新测试结果
     * @param testResult 测试结果对象
     * @return 更新后的测试结果
     */
    public TestResult updateTestResult(TestResult testResult) {
        testResultMapper.update(testResult);
        return testResult;
    }
    
    /**
     * 删除测试结果
     * @param id 测试结果ID
     */
    public void deleteTestResult(Long id) {
        testResultMapper.deleteById(id);
    }
}