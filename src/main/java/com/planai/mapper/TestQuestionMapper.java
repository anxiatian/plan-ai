package com.planai.mapper;

import com.planai.entity.TestQuestion;
import com.planai.entity.TestQuestionVo;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface TestQuestionMapper {
    List<TestQuestion> findAll();

    TestQuestion findById(@Param("id") Long id);

    void insert(TestQuestion testQuestion);

    void update(TestQuestion testQuestion);

    void deleteById(@Param("id") Long id);

    List<TestQuestionVo> findByStudyPlanId(@Param("studyPlanId") Long studyPlanId);

    List<TestQuestionVo> findVoByStudyPlanId(@Param("studyPlanId") Long studyPlanId);

    List<TestQuestion> findByType(@Param("type") String type);

    List<TestQuestion> findByStudyPlanIdAndType(@Param("studyPlanId") Long studyPlanId,
                                               @Param("type") String type);
}
