package com.planai.controller;

import com.planai.entity.StudyPlan;
import com.planai.entity.TestResult;
import com.planai.service.StudyPlanService;
import com.planai.service.TestResultService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;
import java.util.HashMap;
import java.util.List;

@RestController
@RequestMapping("/api/test-results")
@CrossOrigin(origins = "*")
public class TestResultController {
    
    @Autowired
    private TestResultService testResultService;
    
    @Autowired
    private StudyPlanService studyPlanService;
    
    /**
     * 提交试卷，保存测试结果
     * @param request 包含studyPlanId、totalQuestions、correctAnswers、score字段
     * @return 提交结果
     */
    @PostMapping("/submit-paper")
    public ResponseEntity<Map<String, Object>> submitTestPaper(@RequestBody Map<String, Object> request) {
        try {
            // 解析请求参数
            Long studyPlanId = Long.parseLong(request.get("studyPlanId").toString());
            Integer totalQuestions = Integer.parseInt(request.get("totalQuestions").toString());
            Integer correctAnswers = Integer.parseInt(request.get("correctAnswers").toString());
            Integer score = Integer.parseInt(request.get("score").toString());
            
            // 验证参数
            if (studyPlanId == null || totalQuestions == null || correctAnswers == null || score == null) {
                Map<String, Object> errorResponse = new HashMap<>();
                errorResponse.put("message", "缺少必要参数");
                return ResponseEntity.badRequest().body(errorResponse);
            }
            
            // 获取学习计划
            java.util.Optional<StudyPlan> optionalStudyPlan = studyPlanService.getStudyPlanById(studyPlanId);
            if (!optionalStudyPlan.isPresent()) {
                Map<String, Object> errorResponse = new HashMap<>();
                errorResponse.put("message", "学习计划不存在");
                return ResponseEntity.badRequest().body(errorResponse);
            }
            
            // 创建测试结果
            TestResult testResult = new TestResult();
            testResult.setStudyPlan(optionalStudyPlan.get());
            testResult.setTotalQuestions(totalQuestions);
            testResult.setCorrectAnswers(correctAnswers);
            testResult.setWrongAnswers(totalQuestions - correctAnswers);
            testResult.setScore(score);
            
            // 保存测试结果
            TestResult savedTestResult = testResultService.createTestResult(testResult);
            
            // 构建响应
            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("message", "提交试卷成功");
            response.put("data", savedTestResult);
            
            return ResponseEntity.ok().body(response);
        } catch (Exception e) {
            e.printStackTrace();
            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("success", false);
            errorResponse.put("message", "提交试卷失败: " + e.getMessage());
            return ResponseEntity.internalServerError().body(errorResponse);
        }
    }
    
    /**
     * 根据ID查询测试结果
     * @param id 测试结果ID
     * @return 测试结果
     */
    @GetMapping("/{id}")
    public ResponseEntity<TestResult> getTestResultById(@PathVariable Long id) {
        java.util.Optional<TestResult> optionalTestResult = testResultService.getTestResultById(id);
        if (optionalTestResult.isPresent()) {
            return ResponseEntity.ok(optionalTestResult.get());
        } else {
            return ResponseEntity.notFound().build();
        }
    }
    
    /**
     * 根据学习计划ID查询测试结果
     * @param studyPlanId 学习计划ID
     * @return 测试结果列表
     */
    @GetMapping("/study-plan/{studyPlanId}")
    public ResponseEntity<List<TestResult>> getTestResultsByStudyPlanId(@PathVariable Long studyPlanId) {
        List<TestResult> testResults = testResultService.getTestResultsByStudyPlanId(studyPlanId);
        return ResponseEntity.ok(testResults);
    }
    
    /**
     * 查询所有测试结果
     * @return 测试结果列表
     */
    @GetMapping("/")
    public ResponseEntity<List<TestResult>> getAllTestResults() {
        List<TestResult> testResults = testResultService.getAllTestResults();
        return ResponseEntity.ok(testResults);
    }
}