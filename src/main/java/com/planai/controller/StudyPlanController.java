package com.planai.controller;

import com.planai.entity.StudyPlan;
import com.planai.service.StudyPlanService;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.util.List;

@RestController
@RequestMapping("/api/study-plans")
@CrossOrigin(origins = "*")
public class StudyPlanController {
    @Autowired
    private StudyPlanService studyPlanService;

    @GetMapping
    public List<StudyPlan> getAllStudyPlans(@RequestParam(required = false) Long categoryId) {
        if (categoryId != null) {
            return studyPlanService.getStudyPlansByCategoryId(categoryId);
        } else {
            return studyPlanService.getAllStudyPlans();
        }
    }

    @GetMapping("/{id}")
    public ResponseEntity<StudyPlan> getStudyPlanById(@PathVariable Long id) {
        return studyPlanService.getStudyPlanById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public StudyPlan createStudyPlan(@RequestBody StudyPlan studyPlan) {
        return studyPlanService.createStudyPlan(studyPlan);
    }

    @PutMapping("/{id}")
    public ResponseEntity<StudyPlan> updateStudyPlan(@PathVariable Long id, @RequestBody StudyPlan studyPlanDetails) {
        try {
            StudyPlan updatedStudyPlan = studyPlanService.updateStudyPlan(id, studyPlanDetails);
            return ResponseEntity.ok(updatedStudyPlan);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }

    @PutMapping("/{id}/complete")
    public ResponseEntity<StudyPlan> updateStudyPlanCompletion(@PathVariable Long id, @RequestBody java.util.Map<String, Boolean> request) {
        try {
            Boolean completed = request.get("completed");
            StudyPlan updatedStudyPlan = studyPlanService.updateStudyPlanCompletion(id, completed);
            return ResponseEntity.ok(updatedStudyPlan);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteStudyPlan(@PathVariable Long id) {
        studyPlanService.deleteStudyPlan(id);
        return ResponseEntity.noContent().build();
    }

    @GetMapping("/export/excel")
    public ResponseEntity<byte[]> exportStudyPlansToExcel() {
        List<StudyPlan> studyPlans = studyPlanService.getAllStudyPlans();
        try (Workbook workbook = new XSSFWorkbook();
             ByteArrayOutputStream outputStream = new ByteArrayOutputStream()) {

            Sheet sheet = workbook.createSheet("Study Plans");
            Row headerRow = sheet.createRow(0);

            String[] excelHeaders = {"ID", "Title", "Content", "Day", "Duration (minutes)", "Completed", "Create Time", "Update Time", "Complete Time"};
            for (int i = 0; i < excelHeaders.length; i++) {
                Cell cell = headerRow.createCell(i);
                cell.setCellValue(excelHeaders[i]);
                CellStyle style = workbook.createCellStyle();
                Font font = workbook.createFont();
                font.setBold(true);
                style.setFont(font);
                cell.setCellStyle(style);
            }

            int rowIndex = 1;
            for (StudyPlan plan : studyPlans) {
                Row row = sheet.createRow(rowIndex++);
                row.createCell(0).setCellValue(plan.getId());
                row.createCell(1).setCellValue(plan.getTitle());
                row.createCell(2).setCellValue(plan.getContent());
                row.createCell(3).setCellValue(plan.getDay());
                row.createCell(4).setCellValue(plan.getDuration());
                row.createCell(5).setCellValue(plan.isCompleted() ? "Yes" : "No");
                row.createCell(6).setCellValue(plan.getCreateTime() != null ? plan.getCreateTime().toString() : "");
                row.createCell(7).setCellValue(plan.getUpdateTime() != null ? plan.getUpdateTime().toString() : "");
                row.createCell(8).setCellValue(plan.getCompleteTime() != null ? plan.getCompleteTime().toString() : "");
            }

            for (int i = 0; i < excelHeaders.length; i++) {
                sheet.autoSizeColumn(i);
            }

            workbook.write(outputStream);

            HttpHeaders responseHeaders = new HttpHeaders();
            responseHeaders.setContentType(MediaType.APPLICATION_OCTET_STREAM);
            responseHeaders.setContentDispositionFormData("attachment", "study_plans.xlsx");

            return ResponseEntity.ok()
                    .headers(responseHeaders)
                    .body(outputStream.toByteArray());
        } catch (IOException e) {
            return ResponseEntity.internalServerError().body(null);
        }
    }
}
