package com.planai.service;

import com.planai.entity.StudyPlanCategory;
import com.planai.mapper.StudyPlanCategoryMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;
import java.util.Optional;

@Service
public class StudyPlanCategoryService {
    @Autowired
    private StudyPlanCategoryMapper categoryMapper;

    public List<StudyPlanCategory> getAllCategories() {
        return categoryMapper.findAll();
    }

    public Optional<StudyPlanCategory> getCategoryById(Long id) {
        StudyPlanCategory category = categoryMapper.findById(id);
        return Optional.ofNullable(category);
    }

    public StudyPlanCategory createCategory(StudyPlanCategory category) {
        category.setCreateTime(new Date());
        category.setUpdateTime(new Date());
        categoryMapper.insert(category);
        return category;
    }

    public StudyPlanCategory updateCategory(Long id, StudyPlanCategory categoryDetails) {
        StudyPlanCategory category = categoryMapper.findById(id);
        if (category == null) {
            throw new RuntimeException("Category not found");
        }
        category.setName(categoryDetails.getName());
        category.setDescription(categoryDetails.getDescription());
        category.setUpdateTime(new Date());
        categoryMapper.update(category);
        return category;
    }

    public void deleteCategory(Long id) {
        categoryMapper.deleteById(id);
    }
}
