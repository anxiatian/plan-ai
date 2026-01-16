package com.planai.service;

import com.planai.entity.StudyPlan;
import com.planai.entity.StudyPlanCategory;
import com.planai.mapper.StudyPlanMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;
import java.util.Optional;

@Service
public class StudyPlanService {
    @Autowired
    private StudyPlanMapper studyPlanMapper;
    
    @Autowired
    private StudyPlanCategoryService categoryService;

    public List<StudyPlan> getAllStudyPlans() {
        return studyPlanMapper.findAll();
    }

    public List<StudyPlan> getStudyPlansByCategoryId(Long categoryId) {
        return studyPlanMapper.findByCategoryId(categoryId);
    }

    public Optional<StudyPlan> getStudyPlanById(Long id) {
        StudyPlan studyPlan = studyPlanMapper.findById(id);
        return Optional.ofNullable(studyPlan);
    }

    public StudyPlan createStudyPlan(StudyPlan studyPlan) {
        studyPlan.setCreateTime(new Date());
        studyPlan.setUpdateTime(new Date());
        
        // If categoryId is provided, find the corresponding category
        if (studyPlan.getCategoryId() != null) {
            StudyPlanCategory category = categoryService.getCategoryById(studyPlan.getCategoryId())
                    .orElseThrow(() -> new RuntimeException("Category not found"));
            studyPlan.setCategory(category);
        }
        
        // Set default values for new fields if not provided
        if (studyPlan.getFocus() == null) {
            studyPlan.setFocus("");
        }
        if (studyPlan.getPriority() == null) {
            studyPlan.setPriority("medium");
        }
        if (studyPlan.getTotalDays() == 0) {
            studyPlan.setTotalDays(studyPlan.getDay()); // Default to current day
        }
        
        studyPlanMapper.insert(studyPlan);
        return studyPlan;
    }

    public StudyPlan updateStudyPlan(Long id, StudyPlan studyPlanDetails) {
        StudyPlan studyPlan = studyPlanMapper.findById(id);
        if (studyPlan == null) {
            throw new RuntimeException("Study plan not found");
        }
        
        studyPlan.setTitle(studyPlanDetails.getTitle());
        studyPlan.setContent(studyPlanDetails.getContent());
        studyPlan.setDay(studyPlanDetails.getDay());
        studyPlan.setOrderInDay(studyPlanDetails.getOrderInDay());
        studyPlan.setDuration(studyPlanDetails.getDuration());
        studyPlan.setCompleted(studyPlanDetails.isCompleted());
        studyPlan.setUpdateTime(new Date());
        
        // Update new fields
        studyPlan.setFocus(studyPlanDetails.getFocus());
        studyPlan.setPriority(studyPlanDetails.getPriority());
        studyPlan.setTotalDays(studyPlanDetails.getTotalDays());
        
        // If categoryId is provided, find the corresponding category
        if (studyPlanDetails.getCategoryId() != null) {
            StudyPlanCategory category = categoryService.getCategoryById(studyPlanDetails.getCategoryId())
                    .orElseThrow(() -> new RuntimeException("Category not found"));
            studyPlan.setCategory(category);
        }
        
        if (studyPlanDetails.isCompleted()) {
            studyPlan.setCompleteTime(new Date());
        }
        
        studyPlanMapper.update(studyPlan);
        return studyPlan;
    }

    public StudyPlan updateStudyPlanCompletion(Long id, boolean completed) {
        StudyPlan studyPlan = studyPlanMapper.findById(id);
        if (studyPlan == null) {
            throw new RuntimeException("Study plan not found");
        }
        studyPlan.setCompleted(completed);
        studyPlan.setUpdateTime(new Date());
        if (completed) {
            studyPlan.setCompleteTime(new Date());
        } else {
            studyPlan.setCompleteTime(null);
        }
        studyPlanMapper.update(studyPlan);
        return studyPlan;
    }

    public void deleteStudyPlan(Long id) {
        studyPlanMapper.deleteById(id);
    }

    public List<StudyPlan> getCompletedStudyPlans() {
        return studyPlanMapper.findByCompleted(true);
    }

    public List<StudyPlan> getIncompleteStudyPlans() {
        return studyPlanMapper.findByCompleted(false);
    }

    public List<StudyPlan> getStudyPlansByCategoryAndCompletion(Long categoryId, boolean completed) {
        return studyPlanMapper.findByCategoryAndCompleted(categoryId, completed);
    }
}
