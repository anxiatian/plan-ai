package com.planai.mapper;

import com.planai.entity.StudyPlanCategory;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface StudyPlanCategoryMapper {
    List<StudyPlanCategory> findAll();
    
    StudyPlanCategory findById(@Param("id") Long id);
    
    void insert(StudyPlanCategory category);
    
    void update(StudyPlanCategory category);
    
    void deleteById(@Param("id") Long id);
}