package com.planai.controller;

import com.planai.entity.TestAnswerRecord;
import com.planai.service.TestAnswerRecordService;
import com.planai.service.TestQuestionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/test-answers")
@CrossOrigin(origins = "*")
public class TestAnswerController {
    @Autowired
    private TestAnswerRecordService testAnswerRecordService;

    @Autowired
    private TestQuestionService testQuestionService;

    /**
     * Submit answer for a test question
     * @param request Contains questionId, userAnswer fields
     * @return Result of the answer submission
     */
    @PostMapping("/submit")
    public ResponseEntity<Map<String, Object>> submitAnswer(@RequestBody Map<String, Object> request) {
        Long questionId = Long.parseLong(request.get("questionId").toString());
        String userAnswer = request.get("userAnswer").toString();

        if (questionId == null || userAnswer == null || userAnswer.trim().isEmpty()) {
            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("message", "题目ID和答案不能为空");
            return ResponseEntity.badRequest().body(errorResponse);
        }

        try {
            // Get the test question
            java.util.Optional<com.planai.entity.TestQuestion> optionalQuestion = testQuestionService.getTestQuestionById(questionId);

            if (!optionalQuestion.isPresent()) {
                Map<String, Object> errorResponse = new HashMap<>();
                errorResponse.put("message", "题目不存在");
                return ResponseEntity.badRequest().body(errorResponse);
            }

            com.planai.entity.TestQuestion question = optionalQuestion.get();

            // Create answer record
            TestAnswerRecord answerRecord = new TestAnswerRecord();
            answerRecord.setQuestion(question);
            answerRecord.setUserAnswer(userAnswer);

            // Check if the answer is correct
            boolean isCorrect;
            // For judgment questions, convert user answer from A/B to true/false
            if ("judgment".equals(question.getType())) {
                // Map A/B to true/false based on frontend options
                String convertedUserAnswer = "A".equals(userAnswer) ? "true" : "false";
                isCorrect = question.getAnswer().equals(convertedUserAnswer);
            } else {
                // For single and multiple choice questions, direct comparison
                String s = sortAndRemoveComma(userAnswer);
                isCorrect = question.getAnswer().equals(s);
            }
            answerRecord.setCorrect(isCorrect);

            // Save the answer record
            testAnswerRecordService.createTestAnswerRecord(answerRecord);

            // Prepare response with explanation
            Map<String, Object> response = new HashMap<>();
            response.put("isCorrect", isCorrect);
            response.put("correctAnswer", question.getAnswer());
            response.put("explanation", question.getExplanation());
            response.put("message", isCorrect ? "回答正确！" : "回答错误！");

            return ResponseEntity.ok()
                    .header("Content-Type", "application/json;charset=UTF-8")
                    .body(response);
        } catch (Exception e) {
            e.printStackTrace();
            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("message", "提交答案失败: " + e.getMessage());
            return ResponseEntity.internalServerError().body(errorResponse);
        }
    }


    public static String sortAndRemoveComma(String input) {
        if (input == null || input.trim().isEmpty()) {
            return input;
        }

        String[] parts = input.split(",");
        java.util.Arrays.sort(parts);
        return java.lang.String.join("", parts);
    }

    /**
     * Get answer records by study plan ID
     * @param studyPlanId Study plan ID
     * @return List of answer records
     */
    @GetMapping("/study-plan/{studyPlanId}")
    public List<TestAnswerRecord> getAnswerRecordsByStudyPlanId(@PathVariable Long studyPlanId) {
        return testAnswerRecordService.getTestAnswerRecordsByStudyPlanId(studyPlanId);
    }

    /**
     * Get answer records by question ID
     * @param questionId Question ID
     * @return List of answer records
     */
    @GetMapping("/question/{questionId}")
    public List<TestAnswerRecord> getAnswerRecordsByQuestionId(@PathVariable Long questionId) {
        return testAnswerRecordService.getTestAnswerRecordsByQuestionId(questionId);
    }
}
