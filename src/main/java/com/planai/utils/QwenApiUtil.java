package com.planai.utils;

import org.springframework.stereotype.Component;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;

import java.util.*;

@Component
public class QwenApiUtil {

    //修改为自己的千问API密钥
    private static final String API_KEY = "修改为自己的千问API密钥";
    private static final String API_URL = "https://dashscope.aliyuncs.com/api/v1/services/aigc/text-generation/generation";

    /**
     * Generate study plan using Qwen AI model
     *
     * @param prompt User's learning requirement
     * @return Generated study plan in JSON format
     */
    public String generateStudyPlan(String prompt) {
        try {
            // Create HTTP connection
            URL url = new URL(API_URL);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setRequestProperty("Authorization", "Bearer " + API_KEY);
            conn.setDoOutput(true);

            // Build request body
            JSONObject requestBody = new JSONObject();
            requestBody.put("model", "qwen-plus");

            JSONObject input = new JSONObject();
            input.put("prompt", "Generate a detailed study plan in JSON format based on the user's request. " +
                    "The study plan should include multiple tasks per day with orderInDay field. " +
                    "Each task MUST have the following fields: title, content, day, duration (in minutes), orderInDay, " +
                    "focus (a concise summary of the task's focus, within 20 characters, must not be empty), " +
                    "priority (must vary between high, medium, and low based on task importance, with a balanced distribution), " +
                    "and totalDays (the total number of days for the entire plan). " +
                    "Ensure that every task in the returned JSON array has all these fields. " +
                    "Return only the JSON array without any other text. " +
                    "User request: " + prompt);

            JSONObject parameters = new JSONObject();
            parameters.put("temperature", 0.7);
            parameters.put("top_p", 0.9);
            parameters.put("max_tokens", 2048);

            requestBody.put("input", input);
            requestBody.put("parameters", parameters);

            // Send request
            OutputStream os = conn.getOutputStream();
            os.write(requestBody.toJSONString().getBytes("UTF-8"));
            os.flush();
            os.close();

            // Read response
            int responseCode = conn.getResponseCode();
            BufferedReader br = new BufferedReader(new InputStreamReader(
                    responseCode == 200 ? conn.getInputStream() : conn.getErrorStream(), "UTF-8"));

            StringBuilder response = new StringBuilder();
            String line;
            while ((line = br.readLine()) != null) {
                response.append(line);
            }
            br.close();

            if (responseCode == 200) {
                // Parse response
                JSONObject responseObj = JSON.parseObject(response.toString());
                String text = responseObj.getJSONObject("output").getString("text");

                // Validate and clean JSON format
                String cleanedJson = cleanJsonResponse(text);
                try {
                    // Validate JSON format and ensure all fields are present
                    JSONArray studyPlansArray = JSON.parseArray(cleanedJson);

                    // Process each study plan to ensure focus and priority fields are present
                    for (int i = 0; i < studyPlansArray.size(); i++) {
                        JSONObject plan = studyPlansArray.getJSONObject(i);

                        // Ensure focus field is present and not empty
                        if (!plan.containsKey("focus") || plan.getString("focus").trim().isEmpty()) {
                            String title = plan.getString("title");
                            String focus = title.length() > 20 ? title.substring(0, 20) : title;
                            plan.put("focus", focus);
                        }

                        // Ensure priority field is present and has valid value
                        if (!plan.containsKey("priority") || !plan.getString("priority").matches("^(high|medium|low)$")) {
                            // Set priority based on orderInDay
                            int orderInDay = plan.getIntValue("orderInDay");
                            String priority;
                            if (orderInDay == 1) {
                                priority = "high";
                            } else if (orderInDay == 2) {
                                priority = "medium";
                            } else {
                                priority = "low";
                            }
                            plan.put("priority", priority);
                        }

                        // Ensure totalDays field is present
                        if (!plan.containsKey("totalDays")) {
                            plan.put("totalDays", 30); // Default to 30 days
                        }
                    }

                    // Return the processed JSON
                    return studyPlansArray.toJSONString();
                } catch (Exception jsonE) {
                    System.err.println("Invalid JSON format from Qwen API: " + text);
                    System.err.println("JSON Validation Error: " + jsonE.getMessage());
                    // Fallback to mock data if JSON is invalid
                    return generateMockStudyPlan(prompt);
                }
            } else {
                System.err.println("API Error Response: " + response.toString());
                // Fallback to mock data if API fails
                return generateMockStudyPlan(prompt);
            }
        } catch (Exception e) {
            e.printStackTrace();
            // Fallback to mock data if any exception occurs
            return generateMockStudyPlan(prompt);
        }
    }

    /**
     * Generate mind map based on study plan JSON array
     *
     * @param prompt Study plan JSON array
     * @return Generated mind map in JSON format
     */
    public String generateMindMap(String prompt) {
        try {
            // Parse the input study plan JSON array
            JSONArray studyPlans = JSON.parseArray(prompt);

            if (studyPlans.isEmpty()) {
                return generateMockMindMap(prompt);
            }

            // Extract main topic from the first study plan title
            JSONObject firstPlan = studyPlans.getJSONObject(0);
            String firstTitle = firstPlan.getString("title");
            // Support both Chinese colon and English colon
            String mainTopic = firstTitle.split("[:：]")[0]; // Extract prefix before colon, e.g., "Java基础语法"

            // Create root node
            JSONObject root = new JSONObject();
            root.put("name", mainTopic + "计划");

            // Create children array for root
            JSONArray rootChildren = new JSONArray();
            root.put("children", rootChildren);

            // Group study plans by topic
            Map<String, JSONArray> plansByTopic = new HashMap<>();

            // First pass: extract all unique topics
            for (int i = 0; i < studyPlans.size(); i++) {
                JSONObject plan = studyPlans.getJSONObject(i);
                String title = plan.getString("day");

                // Extract topic from title, support both Chinese colon and English colon
//                String[] parts = title.split("[:：]");
//                String topic = parts.length > 1 ? parts[0] : "学习计划";
                String topic = "第"+title+"天";

                if (!plansByTopic.containsKey(topic)) {
                    plansByTopic.put(topic, new JSONArray());
                }
                plansByTopic.get(topic).add(plan);
            }

            // Sort topics alphabetically
            List<String> sortedTopics = new ArrayList<>(plansByTopic.keySet());
            Collections.sort(sortedTopics);

            // Create nodes for each topic
            for (String topic : sortedTopics) {
                JSONObject topicNode = new JSONObject();
                topicNode.put("name", topic);

                JSONArray topicChildren = new JSONArray();
                topicNode.put("children", topicChildren);

                JSONArray topicPlans = plansByTopic.get(topic);

                // Sort plans by day and orderInDay
                topicPlans.sort((plan1, plan2) -> {
                    JSONObject json1 = (JSONObject) plan1;
                    JSONObject json2 = (JSONObject) plan2;

                    int dayCompare = json1.getInteger("day") - json2.getInteger("day");
                    if (dayCompare != 0) {
                        return dayCompare;
                    }
                    return json1.getInteger("orderInDay") - json2.getInteger("orderInDay");
                });

                // Create nodes for each study plan in the topic
                for (int i = 0; i < topicPlans.size(); i++) {
                    JSONObject plan = topicPlans.getJSONObject(i);
                    String title = plan.getString("title");
                    String content = plan.getString("content");

//                    // Extract subtopic from title (remove main topic prefix), support both Chinese colon and English colon
//                    String[] parts = title.split("[:：]");
//                    String subTopic = parts.length > 1 ? parts[1] : title;

                    JSONObject subTopicNode = new JSONObject();
                    subTopicNode.put("name", title);

                    JSONArray subTopicChildren = new JSONArray();
                    subTopicNode.put("children", subTopicChildren);

                    // Create content node
                    JSONObject contentNode = new JSONObject();
                    contentNode.put("name", content);
                    subTopicChildren.add(contentNode);

                    topicChildren.add(subTopicNode);
                }

                rootChildren.add(topicNode);
            }

            // Create final mind map array
            JSONArray mindMap = new JSONArray();
            mindMap.add(root);

            return mindMap.toJSONString();
        } catch (Exception e) {
            e.printStackTrace();
            // Fallback to mock data if any exception occurs
            return generateMockMindMap(prompt);
        }
    }

    /**
     * Clean and validate JSON response from Qwen API
     *
     * @param text Raw response text from Qwen API
     * @return Cleaned and validated JSON string
     */
    private String cleanJsonResponse(String text) {
        if (text == null || text.isEmpty()) {
            return "[]";
        }

        try {
            // Remove any text before the opening bracket [
            int startIndex = text.indexOf('[');
            if (startIndex == -1) {
                return "[]";
            }

            // Remove any text after the closing bracket ]
            int endIndex = text.lastIndexOf(']');
            if (endIndex == -1) {
                return "[]";
            }

            // Extract the JSON array part
            String jsonPart = text.substring(startIndex, endIndex + 1);

            // Simple cleanup - remove any newlines and tabs
            jsonPart = jsonPart.replace('\n', ' ');
            jsonPart = jsonPart.replace('\r', ' ');
            jsonPart = jsonPart.replace('\t', ' ');

            return jsonPart;
        } catch (Exception e) {
            System.err.println("Error cleaning JSON response: " + e.getMessage());
            return "[]";
        }
    }

    /**
     * Mock method to generate study plan for testing
     *
     * @param prompt User's learning requirement
     * @return Mock study plan in JSON format
     */
    public String generateMockStudyPlan(String prompt) {
        // Mock response from Qwen model with focus, priority, and totalDays fields
        return "[{\"title\":\"Java Basic Syntax\",\"content\":\"Learn Java basic syntax, variables, data types, operators\",\"day\":1,\"duration\":60,\"orderInDay\":1,\"focus\":\"Java基础语法学习\",\"priority\":\"high\",\"totalDays\":3},{\"title\":\"Java Flow Control\",\"content\":\"Learn Java conditionals and loops\",\"day\":1,\"duration\":60,\"orderInDay\":2,\"focus\":\"流程控制语句\",\"priority\":\"medium\",\"totalDays\":3},{\"title\":\"Java OOP Basics\",\"content\":\"Learn classes, objects, constructors\",\"day\":2,\"duration\":90,\"orderInDay\":1,\"focus\":\"面向对象编程基础\",\"priority\":\"high\",\"totalDays\":3},{\"title\":\"Java Encapsulation and Inheritance\",\"content\":\"Learn encapsulation, inheritance, polymorphism\",\"day\":2,\"duration\":90,\"orderInDay\":2,\"focus\":\"封装继承多态\",\"priority\":\"medium\",\"totalDays\":3},{\"title\":\"Java Collection List\",\"content\":\"Master Java Collection List in 2 hours\",\"day\":3,\"duration\":120,\"orderInDay\":1,\"focus\":\"Java集合框架List\",\"priority\":\"high\",\"totalDays\":3}]";
    }

    /**
     * Mock method to generate mind map for testing
     *
     * @param prompt User's learning requirement
     * @return Mock mind map in JSON format
     */
    public String generateMockMindMap(String prompt) {
        // Use JSONObject to build JSON to avoid quote escaping issues
        JSONObject day1JavaBasics = new JSONObject();
        day1JavaBasics.put("name", "Java Basics");

        JSONObject day1JavaFlowControl = new JSONObject();
        day1JavaFlowControl.put("name", "Java Flow Control");

        JSONArray day1Children = new JSONArray();
        day1Children.add(day1JavaBasics);
        day1Children.add(day1JavaFlowControl);

        JSONObject day1 = new JSONObject();
        day1.put("name", "Day 1");
        day1.put("children", day1Children);

        JSONObject day2JavaOOP = new JSONObject();
        day2JavaOOP.put("name", "Java OOP");

        JSONObject day2JavaInheritance = new JSONObject();
        day2JavaInheritance.put("name", "Java Inheritance");

        JSONArray day2Children = new JSONArray();
        day2Children.add(day2JavaOOP);
        day2Children.add(day2JavaInheritance);

        JSONObject day2 = new JSONObject();
        day2.put("name", "Day 2");
        day2.put("children", day2Children);

        JSONArray children = new JSONArray();
        children.add(day1);
        children.add(day2);

        JSONObject root = new JSONObject();
        root.put("name", "Study Plan");
        root.put("children", children);

        JSONArray mindMap = new JSONArray();
        mindMap.add(root);

        return mindMap.toJSONString();
    }

    /**
     * Generate test questions based on study plan content
     *
     * @param studyPlanJson Study plan JSON array
     * @return Generated test questions in JSON format
     */
    public String generateTestQuestions(String studyPlanJson) {
        try {
            // Create HTTP connection
            URL url = new URL(API_URL);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setRequestProperty("Authorization", "Bearer " + API_KEY);
            conn.setDoOutput(true);

            // Build request body
            JSONObject requestBody = new JSONObject();
            requestBody.put("model", "qwen-plus");

            JSONObject input = new JSONObject();
            input.put("prompt", "Generate test questions in JSON format based on the provided study plan. " +
                    "Include 3 types of questions: single choice (单选), multiple choice (多选), and judgment (判断). " +
                    "Each question must have: content (题目内容), options (选项，JSON数组), answer (答案), explanation (解析), type (题型：single/multiple/judgment). " +
                    "For single choice, answer is a single letter (A/B/C/D). " +
                    "For multiple choice, answer is multiple letters (e.g., AB/ACD). " +
                    "For judgment, answer is true or false. " +
                    "Return only the JSON array without any other text. " +
                    "Study plan: " + studyPlanJson);

            JSONObject parameters = new JSONObject();
            parameters.put("temperature", 0.7);
            parameters.put("top_p", 0.9);
            parameters.put("max_tokens", 2048);

            requestBody.put("input", input);
            requestBody.put("parameters", parameters);

            // Send request
            OutputStream os = conn.getOutputStream();
            os.write(requestBody.toJSONString().getBytes("UTF-8"));
            os.flush();
            os.close();

            // Read response
            int responseCode = conn.getResponseCode();
            BufferedReader br = new BufferedReader(new InputStreamReader(
                    responseCode == 200 ? conn.getInputStream() : conn.getErrorStream(), "UTF-8"));

            StringBuilder response = new StringBuilder();
            String line;
            while ((line = br.readLine()) != null) {
                response.append(line);
            }
            br.close();

            if (responseCode == 200) {
                // Parse response
                JSONObject responseObj = JSON.parseObject(response.toString());
                String text = responseObj.getJSONObject("output").getString("text");

                // Validate and clean JSON format
                String cleanedJson = cleanJsonResponse(text);
                try {
                    // Validate JSON format
                    JSON.parse(cleanedJson);
                    return cleanedJson;
                } catch (Exception jsonE) {
                    System.err.println("Invalid JSON format from Qwen API for test questions: " + text);
                    System.err.println("JSON Validation Error: " + jsonE.getMessage());
                    // Fallback to mock data if JSON is invalid
                    return generateMockTestQuestions(studyPlanJson);
                }
            } else {
                System.err.println("API Error Response for test questions: " + response.toString());
                // Fallback to mock data if API fails
                return generateMockTestQuestions(studyPlanJson);
            }
        } catch (Exception e) {
            e.printStackTrace();
            // Fallback to mock data if any exception occurs
            return generateMockTestQuestions(studyPlanJson);
        }
    }

    /**
     * Mock method to generate test questions for testing
     *
     * @param studyPlanJson Study plan JSON array
     * @return Mock test questions in JSON format
     */
    public String generateMockTestQuestions(String studyPlanJson) {
        // Mock response with sample test questions
        return "[{\"content\":\"Java中，以下哪个是基本数据类型？\",\"options\":[\"A. String\",\"B. Integer\",\"C. char\",\"D. ArrayList\"],\"answer\":\"C\",\"explanation\":\"Java的基本数据类型包括byte、short、int、long、float、double、char和boolean。String、Integer和ArrayList都是引用类型。\",\"type\":\"single\"},{\"content\":\"以下哪些是Java中的循环结构？\",\"options\":[\"A. for\",\"B. while\",\"C. if-else\",\"D. do-while\"],\"answer\":\"ABD\",\"explanation\":\"Java中的循环结构包括for、while和do-while。if-else是条件判断结构，不是循环结构。\",\"type\":\"multiple\"},{\"content\":\"Java中，String是不可变的。\",\"options\":[\"A. 正确\",\"B. 错误\"],\"answer\":\"A\",\"explanation\":\"Java中的String对象是不可变的，一旦创建，其值就不能被修改。任何修改String的操作都会创建新的String对象。\",\"type\":\"judgment\"}]";
    }
}
