package com.planai.mapper;

import com.planai.entity.MindMap;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface MindMapMapper {
    List<MindMap> findAll();

    MindMap findById(@Param("id") Long id);

    void insert(MindMap mindMap);

    void update(MindMap mindMap);

    void deleteById(@Param("id") Long id);

    List<MindMap> findByStudyPlanId(@Param("studyPlanId") Long studyPlanId);

    MindMap getMindMapByStudyPlanId(@Param("id")Long id);
}
