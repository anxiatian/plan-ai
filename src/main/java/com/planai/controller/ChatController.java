package com.planai.controller;

import com.planai.utils.QwenApiUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/chat")
@CrossOrigin(origins = "*")
public class ChatController {
    
    @Autowired
    private QwenApiUtil qwenApiUtil;
    
    /**
     * 调用千问大模型生成学习计划
     * @param request 请求体，包含prompt字段
     * @return 生成的学习计划
     */
    @PostMapping("/generate-study-plan")
    public ResponseEntity<Map<String, String>> generateStudyPlan(@RequestBody Map<String, String> request) {
        String prompt = request.get("prompt");
        if (prompt == null || prompt.trim().isEmpty()) {
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("message", "请求参数不能为空");
            return ResponseEntity.badRequest().body(errorResponse);
        }
        
        // 调用千问大模型API生成真实学习计划
        String result = qwenApiUtil.generateStudyPlan(prompt);
        
        Map<String, String> response = new HashMap<>();
        response.put("content", result);
        return ResponseEntity.ok()
                .header("Content-Type", "application/json;charset=UTF-8")
                .body(response);
    }
    
    /**
     * 调用千问大模型生成思维导图（JSON格式）
     * @param request 请求体，包含prompt字段
     * @return 生成的思维导图
     */
    @PostMapping("/generate-mind-map")
    public ResponseEntity<Map<String, String>> generateMindMap(@RequestBody Map<String, String> request) {
        String prompt = request.get("prompt");
        if (prompt == null || prompt.trim().isEmpty()) {
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("message", "请求参数不能为空");
            return ResponseEntity.badRequest().body(errorResponse);
        }
        
        // 调用千问大模型API生成思维导图
        String result = qwenApiUtil.generateMindMap(prompt);
        
        Map<String, String> response = new HashMap<>();
        response.put("content", result);
        return ResponseEntity.ok()
                .header("Content-Type", "application/json;charset=UTF-8")
                .body(response);
    }
    
    /**
     * 生成学习计划和对应的思维导图
     * @param request 请求体，包含prompt字段
     * @return 生成的学习计划和思维导图
     */
    @PostMapping("/generate-plan-and-mind-map")
    public ResponseEntity<Map<String, Object>> generatePlanAndMindMap(@RequestBody Map<String, String> request) {
        String prompt = request.get("prompt");
        if (prompt == null || prompt.trim().isEmpty()) {
            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("message", "请求参数不能为空");
            return ResponseEntity.badRequest().body(errorResponse);
        }
        
        Map<String, Object> response = new HashMap<>();
        
        try {
            // 1. 生成学习计划
            String planResult = qwenApiUtil.generateStudyPlan(prompt);
            response.put("studyPlan", planResult);
            
            // 2. 生成对应的思维导图
            String mindMapResult = qwenApiUtil.generateMindMap(prompt);
            response.put("mindMap", mindMapResult);
            
            return ResponseEntity.ok()
                .header("Content-Type", "application/json;charset=UTF-8")
                .body(response);
        } catch (Exception e) {
            e.printStackTrace();
            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("message", "生成失败: " + e.getMessage());
            return ResponseEntity.internalServerError().body(errorResponse);
        }
    }
    
    /**
     * 调用千问大模型生成测试题（JSON格式）
     * @param request 请求体，包含prompt字段
     * @return 生成的测试题
     */
    @PostMapping("/generate-test-questions")
    public ResponseEntity<Map<String, String>> generateTestQuestions(@RequestBody Map<String, String> request) {
        String prompt = request.get("prompt");
        if (prompt == null || prompt.trim().isEmpty()) {
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("message", "请求参数不能为空");
            return ResponseEntity.badRequest().body(errorResponse);
        }
        
        // 调用千问大模型API生成测试题
        String result = qwenApiUtil.generateTestQuestions(prompt);
        
        Map<String, String> response = new HashMap<>();
        response.put("content", result);
        return ResponseEntity.ok()
                .header("Content-Type", "application/json;charset=UTF-8")
                .body(response);
    }
}
