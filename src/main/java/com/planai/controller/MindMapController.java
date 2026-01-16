package com.planai.controller;

import com.planai.entity.MindMap;
import com.planai.service.MindMapService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/mind-maps")
@CrossOrigin(origins = "*")
public class MindMapController {

    @Autowired
    private MindMapService mindMapService;

    /**
     * Get all mind maps
     * @return List of mind maps
     */
    @GetMapping
    public List<MindMap> getAllMindMaps() {
        return mindMapService.getAllMindMaps();
    }

    /**
     * Get mind maps by study plan id
     * @param studyPlanId Study plan id
     * @return List of mind maps
     */
    @GetMapping("/study-plan/{studyPlanId}")
    public List<MindMap> getMindMapsByStudyPlanId(@PathVariable Long studyPlanId) {
        return mindMapService.getMindMapsByStudyPlanId(studyPlanId);
    }

    /**
     * Get mind map by id
     * @param id Mind map id
     * @return ResponseEntity with mind map or 404
     */
    @GetMapping("/{id}")
    public ResponseEntity<MindMap> getMindMapById(@PathVariable Long id) {
        return mindMapService.getMindMapById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }


    @GetMapping("getMindMapByStudyPlanId/{studyPlanId}")
    public ResponseEntity<MindMap> getMindMapByStudyPlanId(@PathVariable Long studyPlanId) {
        return mindMapService.getMindMapByStudyPlanId(studyPlanId)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    /**
     * Create mind map
     * @param mindMap Mind map to create
     * @return Created mind map
     */
    @PostMapping
    public MindMap createMindMap(@RequestBody MindMap mindMap) {
        return mindMapService.createMindMap(mindMap);
    }

    /**
     * Create mind map for study plan
     * @param studyPlanId Study plan id
     * @param mindMap Mind map to create
     * @return Created mind map
     */
    @PostMapping("/study-plan/{studyPlanId}")
    public MindMap createMindMapForStudyPlan(@PathVariable Long studyPlanId, @RequestBody MindMap mindMap) {
        return mindMapService.createMindMapForStudyPlan(studyPlanId, mindMap);
    }

    /**
     * Update mind map
     * @param id Mind map id
     * @param mindMapDetails Updated mind map details
     * @return ResponseEntity with updated mind map or 404
     */
    @PutMapping("/{id}")
    public ResponseEntity<MindMap> updateMindMap(@PathVariable Long id, @RequestBody MindMap mindMapDetails) {
        try {
            MindMap updatedMindMap = mindMapService.updateMindMap(id, mindMapDetails);
            return ResponseEntity.ok(updatedMindMap);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }

    /**
     * Delete mind map
     * @param id Mind map id
     * @return ResponseEntity with 204 No Content
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteMindMap(@PathVariable Long id) {
        mindMapService.deleteMindMap(id);
        return ResponseEntity.noContent().build();
    }
}
