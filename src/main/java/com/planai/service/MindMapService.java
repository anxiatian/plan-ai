package com.planai.service;

import com.planai.entity.MindMap;
import com.planai.entity.StudyPlan;
import com.planai.mapper.MindMapMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;
import java.util.Optional;

@Service
public class MindMapService {

    @Autowired
    private MindMapMapper mindMapMapper;

    @Autowired
    private StudyPlanService studyPlanService;

    /**
     * Get all mind maps
     * @return List of mind maps
     */
    public List<MindMap> getAllMindMaps() {
        return mindMapMapper.findAll();
    }

    /**
     * Get mind maps by study plan id
     * @param studyPlanId Study plan id
     * @return List of mind maps
     */
    public List<MindMap> getMindMapsByStudyPlanId(Long studyPlanId) {
        return mindMapMapper.findByStudyPlanId(studyPlanId);
    }

    /**
     * Get mind map by id
     * @param id Mind map id
     * @return Optional of mind map
     */
    public Optional<MindMap> getMindMapById(Long id) {
        MindMap mindMap = mindMapMapper.findById(id);
        return Optional.ofNullable(mindMap);
    }

    /**
     * Create mind map
     * @param mindMap Mind map to create
     * @return Created mind map
     */
    public MindMap createMindMap(MindMap mindMap) {
        mindMap.setCreateTime(new Date());
        mindMap.setUpdateTime(new Date());
        mindMapMapper.insert(mindMap);
        return mindMap;
    }

    /**
     * Create mind map for study plan
     * @param studyPlanId Study plan id
     * @param mindMap Mind map to create
     * @return Created mind map
     */
    public MindMap createMindMapForStudyPlan(Long studyPlanId, MindMap mindMap) {
//        StudyPlan studyPlan = studyPlanService.getStudyPlanById(studyPlanId)
//                .orElseThrow(() -> new RuntimeException("Study plan not found"));
        mindMap.setStudyPlanId(studyPlanId);
        return createMindMap(mindMap);
    }

    /**
     * Update mind map
     * @param id Mind map id
     * @param mindMapDetails Updated mind map details
     * @return Updated mind map
     */
    public MindMap updateMindMap(Long id, MindMap mindMapDetails) {
        MindMap mindMap = mindMapMapper.findById(id);
        if (mindMap == null) {
            throw new RuntimeException("Mind map not found");
        }

        mindMap.setTitle(mindMapDetails.getTitle());
        mindMap.setContent(mindMapDetails.getContent());
        mindMap.setUpdateTime(new Date());

        mindMapMapper.update(mindMap);
        return mindMap;
    }

    /**
     * Delete mind map
     * @param id Mind map id
     */
    public void deleteMindMap(Long id) {
        mindMapMapper.deleteById(id);
    }

    public Optional<MindMap> getMindMapByStudyPlanId(Long id) {
        MindMap mindMap = mindMapMapper.getMindMapByStudyPlanId(id);
        return Optional.ofNullable(mindMap);
    }
}
