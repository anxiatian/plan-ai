package com.planai.controller;

import com.planai.entity.StudyPlanCategory;
import com.planai.service.StudyPlanCategoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/study-plan-categories")
@CrossOrigin(origins = "*")
public class StudyPlanCategoryController {
    @Autowired
    private StudyPlanCategoryService categoryService;

    @GetMapping
    public List<StudyPlanCategory> getAllCategories() {
        return categoryService.getAllCategories();
    }

    @GetMapping("/{id}")
    public ResponseEntity<StudyPlanCategory> getCategoryById(@PathVariable Long id) {
        return categoryService.getCategoryById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public StudyPlanCategory createCategory(@RequestBody StudyPlanCategory category) {
        return categoryService.createCategory(category);
    }

    @PutMapping("/{id}")
    public ResponseEntity<StudyPlanCategory> updateCategory(@PathVariable Long id, @RequestBody StudyPlanCategory categoryDetails) {
        try {
            StudyPlanCategory updatedCategory = categoryService.updateCategory(id, categoryDetails);
            return ResponseEntity.ok(updatedCategory);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteCategory(@PathVariable Long id) {
        categoryService.deleteCategory(id);
        return ResponseEntity.noContent().build();
    }
}
