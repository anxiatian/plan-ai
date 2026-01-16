package com.planai.mapper;

import com.planai.entity.StudyPlan;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface StudyPlanMapper {
    List<StudyPlan> findAll();
    
    StudyPlan findById(@Param("id") Long id);
    
    void insert(StudyPlan studyPlan);
    
    void update(StudyPlan studyPlan);
    
    void deleteById(@Param("id") Long id);
    
    List<StudyPlan> findByCategoryId(@Param("categoryId") Long categoryId);
    
    List<StudyPlan> findByCompleted(@Param("completed") boolean completed);
    
    List<StudyPlan> findByCategoryAndCompleted(@Param("categoryId") Long categoryId, 
                                               @Param("completed") boolean completed);
}