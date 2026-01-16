package com.planai.controller;

import com.planai.entity.TestQuestion;
import com.planai.entity.TestQuestionVo;
import com.planai.service.TestQuestionService;
import com.planai.utils.QwenApiUtil;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/test-questions")
@CrossOrigin(origins = "*")
public class TestQuestionController {
    @Autowired
    private TestQuestionService testQuestionService;

    @Autowired
    private QwenApiUtil qwenApiUtil;

    @GetMapping
    public List<TestQuestion> getAllTestQuestions() {
        return testQuestionService.getAllTestQuestions();
    }

    @GetMapping("/study-plan/{studyPlanId}")
    public List<TestQuestionVo> getTestQuestionsByStudyPlanId(@PathVariable Long studyPlanId) {
        return testQuestionService.getTestQuestionsByStudyPlanId(studyPlanId);
    }

    @GetMapping("/type/{type}")
    public List<TestQuestion> getTestQuestionsByType(@PathVariable String type) {
        return testQuestionService.getTestQuestionsByType(type);
    }

    @GetMapping("/study-plan/{studyPlanId}/type/{type}")
    public List<TestQuestion> getTestQuestionsByStudyPlanIdAndType(
            @PathVariable Long studyPlanId, @PathVariable String type) {
        return testQuestionService.getTestQuestionsByStudyPlanIdAndType(studyPlanId, type);
    }

    @PostMapping
    public TestQuestion createTestQuestion(@RequestBody TestQuestion testQuestion) {
        return testQuestionService.createTestQuestion(testQuestion);
    }

    /**
     * Generate test questions based on study plan JSON
     * @param request Contains studyPlanJson field
     * @return Generated test questions in JSON format
     */
    @PostMapping("/generate")
    public ResponseEntity<Map<String, Object>> generateTestQuestions(@RequestBody Map<String, String> request) {
        String studyPlanJson = request.get("studyPlanJson");
        if (studyPlanJson == null || studyPlanJson.trim().isEmpty()) {
            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("message", "学习计划JSON不能为空");
            return ResponseEntity.badRequest().body(errorResponse);
        }

        // Generate test questions using Qwen AI
        String result = qwenApiUtil.generateTestQuestions(studyPlanJson);

        Map<String, Object> response = new HashMap<>();
        response.put("content", result);
        return ResponseEntity.ok()
                .header("Content-Type", "application/json;charset=UTF-8")
                .body(response);
    }

    /**
     * Generate and save test questions to database
     * @param request Contains studyPlanId and studyPlanJson fields
     * @return Saved test questions
     */
    @PostMapping("/generate-and-save")
    public ResponseEntity<Map<String, Object>> generateAndSaveTestQuestions(@RequestBody Map<String, Object> request) {
        Long studyPlanId = Long.parseLong(request.get("studyPlanId").toString());
        String studyPlanJson = request.get("studyPlanJson").toString();

        if (studyPlanId == null || studyPlanJson == null || studyPlanJson.trim().isEmpty()) {
            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("message", "学习计划ID和学习计划JSON不能为空");
            return ResponseEntity.badRequest().body(errorResponse);
        }

        // Generate test questions using Qwen AI
        String result = qwenApiUtil.generateTestQuestions(studyPlanJson);

        // Parse generated test questions
        JSONArray testQuestionsArray = JSONArray.parseArray(result);

        // Convert to TestQuestion entities and save to database
        for (int i = 0; i < testQuestionsArray.size(); i++) {
            JSONObject questionJson = testQuestionsArray.getJSONObject(i);
            TestQuestion testQuestion = new TestQuestion();
            testQuestion.setContent(questionJson.getString("content"));
            testQuestion.setOptions(questionJson.getJSONArray("options").toJSONString());
            testQuestion.setAnswer(questionJson.getString("answer"));
            testQuestion.setExplanation(questionJson.getString("explanation"));
            testQuestion.setType(questionJson.getString("type"));

            // Set study plan ID, service layer will handle finding the actual StudyPlan object
            testQuestion.setStudyPlanId(studyPlanId);

            testQuestionService.createTestQuestion(testQuestion);
        }

        Map<String, Object> response = new HashMap<>();
        response.put("message", "测试题生成并保存成功");
        response.put("testQuestions", testQuestionsArray);
        return ResponseEntity.ok()
                .header("Content-Type", "application/json;charset=UTF-8")
                .body(response);
    }
}
