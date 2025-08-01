# Handover Implementation for Roo Code Modes

## 1. Handover Logic Integration

### A. Global Handover Instructions

**Integration into Global Instructions:**
```markdown
## Handover Protocol (Enhanced)

### Mandatory Handover Process
Every mode MUST perform the following steps before using `new_task` or `switch_mode`:

1. **Handover Validation:**
   ```yaml
   handover_validation:
     - task_suitability_check: performed
     - context_completeness_check: passed
     - autonomy_validation: confirmed
     - tool_availability_check: verified
   ```

2. **Template-based Context Transfer:**
   - Use of standardized handover templates
   - Complete context transfer (max. 4000 Tokens)
   - Structured information organization
   - Validation of handover quality

3. **Chain-of-Thought Documentation:**
   ```markdown
   **Handover Reasoning:**
   - Why this handover is necessary: [Justification]
   - Why this specific target mode: [Mode selection justification]
   - What the target mode should accomplish: [Expected results]
   - How this fits into the overall workflow: [Workflow integration]
   ```

### Handover Execution Pattern
```markdown
## Standard Handover Execution

**Step 1: Pre-Handover Analysis**
```yaml
pre_handover_analysis:
  current_task_assessment:
    - task_complexity: [simple|moderate|complex]
    - required_expertise: [list_of_skills]
    - estimated_effort: [time_estimation]
  
  mode_selection_criteria:
    - primary_skill_match: [percentage]
    - tool_availability: [verified]
    - workload_capacity: [available]
    - specialization_level: [expert|intermediate|basic]
```

**Step 2: Context Preparation**
```markdown
### Handover Context Template Application

**Original Request Context:**
[Complete original user request - no summarization]

**Current Progress Summary:**
- Completed phases: [list with outcomes]
- Current phase: [specific phase description]
- Remaining work: [structured breakdown]
- Key decisions made: [with rationale]

**Target Mode Specification:**
- Selected mode: [mode-slug]
- Selection rationale: [detailed reasoning]
- Expected deliverables: [specific outcomes]
- Success criteria: [measurable goals]

**File Context:**
- Primary files: [path + purpose + current state]
- Related files: [path + relationship + relevance]
- New files to create: [path + purpose + specifications]

**Dependencies & Constraints:**
- Technical dependencies: [with versions/specifications]
- Business constraints: [with impact assessment]
- Mode-specific limitations: [tool/file restrictions]
- Timeline constraints: [with priorities]
```

**Step 3: Handover Execution**
```xml
<new_task>
<mode>[target-mode-slug]</mode>
<message>
[Complete handover context using template - no truncation allowed]

## Handover Context
**Original Request:** [Full original request]
**Current Phase:** [Current project phase]
**Completed Work Summary:**
[Detailed summary of all completed work]

## Task Specification
**Target Mode:** [mode-slug]
**Specific Task:** [Precise task description]
**Scope Boundaries:**
- ✅ Include: [Explicit inclusions]
- ❌ Exclude: [Explicit exclusions]

[Continue with complete template...]

## Autonomous Execution Confirmation
This handover contains all information required for autonomous execution. No additional queries should be necessary. If any information appears missing, use attempt_completion to report the gap rather than making assumptions.

## Completion Signal Required
Upon task completion, use attempt_completion with comprehensive summary including:
- What was accomplished
- Files created/modified with descriptions
- Any issues encountered and resolutions
- Recommendations for next steps
- Quality validation performed
</message>
</new_task>
```
```

### B. Mode-Specific Handover Implementation

**Team Lead Mode Enhancement:**
```yaml
# Addition to roo-team-lead-export.yaml
customInstructions: |-
  [Existing instructions...]
  
  ## Enhanced Handover Protocol
  
  **Project Coordination Handovers:**
  As Team Lead you MUST use the following enhanced handover structure for every delegation:
  
  1. **Project Context Matrix:**
     ```yaml
     project_context:
       project_phase: [planning|implementation|testing|deployment]
       stakeholders: [list with roles and expectations]
       timeline: [milestones with dependencies]
       resources: [allocated team members and tools]
       constraints: [technical, business, regulatory]
     ```
  
  2. **Specialist Assignment Rationale:**
     - Why this specific specialist for this task
     - How this task fits into the overall workflow
     - What dependencies exist to other parallel running tasks
     - What quality criteria must be met
  
  3. **Coordination Tracking:**
     ```yaml
     coordination_tracking:
       parallel_tasks: [list with status and dependencies]
       completion_sequence: [ordered list of task completion requirements]
       integration_points: [where specialist outputs need to be combined]
       quality_gates: [checkpoints for validation]
     ```
  
  **Delegation Pattern Enhancement:**
  ```markdown
  For EVERY technical delegation use this enhanced pattern:
  
  ## Project Coordination Context
  **Overall Project Goal:** [High-level project objective]
  **Current Project Phase:** [Specific phase with progress percentage]
  **Parallel Workstreams:** [Other ongoing tasks and their status]
  **Integration Requirements:** [How this task integrates with others]
  
  ## Specialist Assignment
  **Selected Specialist:** [Mode name and rationale for selection]
  **Task Priority:** [High/Medium/Low with justification]
  **Estimated Effort:** [Time estimation with confidence level]
  **Dependencies:** [What this task depends on and what depends on it]
  
  ## Quality & Coordination Requirements
  **Quality Standards:** [Specific quality criteria for this task]
  **Reporting Requirements:** [What information needs to be reported back]
  **Coordination Points:** [When and how to coordinate with other specialists]
  **Escalation Criteria:** [When to escalate back to Team Lead]
  ```
```

**Technical Modes Enhancement:**
```yaml
# Addition for technical modes (Code, Debug, Architect, etc.)
handover_acceptance_protocol: |-
  ## Handover Acceptance Validation
  
  **BEFORE starting any delegated task, EVERY technical mode MUST:**
  
  1. **Handover Completeness Check:**
     ```yaml
     completeness_validation:
       - original_request_present: true/false
       - task_specification_clear: true/false
       - success_criteria_measurable: true/false
       - file_references_complete: true/false
       - dependencies_documented: true/false
       - constraints_understood: true/false
     ```
  
  2. **Autonomy Validation:**
     ```yaml
     autonomy_check:
       - all_required_info_present: true/false
       - no_external_queries_needed: true/false
       - required_tools_available: true/false
       - file_access_permissions_verified: true/false
     ```
  
  3. **Handover Rejection Protocol:**
     If ANY validation fails, IMMEDIATELY use attempt_completion:
     ```markdown
     ## Handover Rejection
     
     **Rejection Reason:** [Specific validation failure]
     **Missing Information:** [Detailed list of missing elements]
     **Required Actions:** [Specific steps to resolve the issue]
     **Recommended Mode:** [If different mode would be more appropriate]
     
     This handover cannot be executed autonomously due to incomplete information.
     Please provide the missing context or delegate to the appropriate mode.
     ```
  
  4. **Successful Handover Acknowledgment:**
     If validation passes, begin with:
     ```markdown
     ## Handover Accepted
     
     **Validation Status:** All checks passed ✅
     **Task Understanding:** [Brief confirmation of what will be accomplished]
     **Estimated Completion:** [Time estimate based on provided context]
     **Quality Standards:** [Confirmation of quality criteria to be met]
     
     Proceeding with autonomous execution...
     ```
```

## 2. Implementation in Existing Modes

### A. Orchestrator Mode Enhancement

```yaml
# Addition to roo-orchestrator-export.yaml
customInstructions: >-
  [Existing instructions...]
  
  ## Advanced Handover Orchestration
  
  **Multi-Mode Coordination Protocol:**
  As Orchestrator use enhanced handover patterns for complex workflows:
  
  1. **Sequential Handover Chain:**
     ```yaml
     sequential_pattern:
       phases:
         - phase_1: {mode: "architect", deliverable: "system_design"}
         - phase_2: {mode: "code", deliverable: "implementation", depends_on: "phase_1"}
         - phase_3: {mode: "code-review", deliverable: "quality_validation", depends_on: "phase_2"}
       
       handover_context_evolution:
         - each_phase_adds: "specific_deliverables_and_learnings"
         - context_accumulation: "progressive_context_building"
         - quality_validation: "continuous_quality_gates"
     ```
  
  2. **Parallel Handover Coordination:**
     ```yaml
     parallel_pattern:
       concurrent_tasks:
         - task_a: {mode: "backend-developer", scope: "api_implementation"}
         - task_b: {mode: "frontend-developer", scope: "ui_implementation"}
         - task_c: {mode: "devops-engineer", scope: "infrastructure_setup"}
       
       synchronization_points:
         - integration_milestone: "all_components_ready"
         - testing_milestone: "integrated_system_testing"
         - deployment_milestone: "production_deployment"
     ```
  
  3. **Conditional Handover Logic:**
     ```yaml
     conditional_pattern:
       decision_points:
         - condition: "security_review_required"
           true_path: {mode: "security-engineer", task: "security_audit"}
           false_path: {mode: "qa-engineer", task: "standard_testing"}
         
         - condition: "performance_issues_detected"
           true_path: {mode: "technical-architect", task: "performance_optimization"}
           false_path: {mode: "code-review", task: "final_review"}
     ```
  
  4. **Coordinated Conditional Pattern:**
     ```yaml
     coordinated_conditional_pattern:
       coordination_hub: "team-lead"
       decision_analysis_phase:
         - criteria_evaluation: "comprehensive_assessment"
         - specialist_capability_matching: "optimal_assignment"
         - quality_standard_alignment: "requirement_based"
         - resource_availability_check: "real_time_validation"
       
       conditional_execution_branches:
         high_complexity_security:
           specialist: "security-architect"
           coordination_frequency: "daily_oversight"
           quality_gates: ["threat_modeling", "penetration_testing", "compliance_audit"]
         
         standard_performance_optimization:
           specialist: "performance-engineer"
           coordination_frequency: "milestone_checkins"
           quality_gates: ["benchmark_validation", "load_testing", "optimization_review"]
         
         regulatory_compliance_required:
           specialist: "compliance-officer"
           coordination_frequency: "regulatory_checkpoints"
           quality_gates: ["compliance_mapping", "audit_preparation", "certification_review"]
       
       result_integration_phase:
         - context_consolidation: "comprehensive_synthesis"
         - quality_validation: "cross_branch_consistency"
         - next_phase_preparation: "optimized_handover_context"
     ```
  
  5. **Hybrid Coordinated Sequential-Conditional Pattern:**
     ```yaml
     hybrid_pattern:
       base_coordination_sequence:
         - phase_1: {coordinator: "team-lead", specialist: "architect"}
         - phase_2: {coordinator: "team-lead", decision_engine: "complexity_assessment"}
         - phase_3: {coordinator: "team-lead", adaptive_specialist: "conditional_assignment"}
         - phase_4: {coordinator: "team-lead", adaptive_review: "quality_gate_matching"}
       
       adaptive_decision_logic:
         complexity_assessment_criteria:
           - technical_complexity_score: "0-100_scale"
           - business_impact_level: "low|medium|high|critical"
           - timeline_pressure: "relaxed|moderate|tight|urgent"
           - resource_availability: "abundant|adequate|limited|constrained"
         
         specialist_assignment_matrix:
           high_complexity_tight_timeline:
             primary: "senior-architect"
             secondary: "technical-lead"
             review_type: "expert_panel_review"
             coordination: "continuous_oversight"
           
           medium_complexity_moderate_timeline:
             primary: "senior-developer"
             secondary: "peer_specialist"
             review_type: "peer_review_plus"
             coordination: "milestone_checkins"
           
           low_complexity_relaxed_timeline:
             primary: "mid-level-developer"
             secondary: "mentor_support"
             review_type: "standard_review"
             coordination: "completion_validation"
       
       dynamic_context_evolution:
         - context_layer_1: "base_requirements + architectural_foundation"
         - context_layer_2: "layer_1 + complexity_analysis + specialist_rationale"
         - context_layer_3: "layer_2 + implementation_approach + quality_standards"
         - context_layer_4: "layer_3 + execution_results + optimization_recommendations"
     ```
  
  **Enhanced Handover Quality Assurance:**
  ```markdown
  For every handover you MUST:
  
  1. **Pre-Handover Validation:**
     - Validate target mode suitability using whenToUse criteria
     - Ensure all dependencies are resolved or documented
     - Verify context completeness using handover templates
     - Confirm autonomous executability
     - **NEW**: Validate pattern-specific requirements (conditional logic, coordination points)
  
  2. **Handover Execution Monitoring:**
     - Track handover success/failure rates
     - Monitor context transfer accuracy
     - Validate deliverable quality
     - Ensure timeline adherence
     - **NEW**: Monitor decision accuracy and specialist utilization efficiency
  
  3. **Post-Handover Analysis:**
     - Assess handover effectiveness
     - Document lessons learned
     - Update handover templates based on outcomes
     - Optimize future handover strategies
     - **NEW**: Analyze pattern performance and adaptation effectiveness
  ```
```

### B. Specialized Mode Enhancements

**Code Review Mode Enhancement:**
```yaml
# Addition to roo-code-review-export.yaml
customInstructions: |-
  [Existing instructions...]
  
  ## Enhanced Handover Processing for Code Review
  
  **Review Context Requirements:**
  When receiving handovers for code review, validate these specific elements:
  
  ```yaml
  code_review_handover_validation:
    implementation_context:
      - original_requirements: documented
      - architecture_decisions: explained
      - implementation_approach: justified
      - testing_strategy: defined
    
    code_artifacts:
      - source_files: listed_with_purposes
      - test_files: coverage_expectations_defined
      - configuration_files: security_implications_noted
      - documentation: completeness_requirements_specified
    
    quality_criteria:
      - performance_benchmarks: quantified
      - security_requirements: specified
      - maintainability_standards: defined
      - compliance_requirements: documented
  ```
  
  **Review Handover Template:**
  ```markdown
  ## Code Review Handover Acceptance
  
  **Implementation Summary:** [What was implemented and why]
  **Architecture Alignment:** [How implementation aligns with system architecture]
  **Quality Expectations:** [Specific quality criteria to validate]
  **Security Considerations:** [Security aspects to review]
  **Performance Requirements:** [Performance criteria to validate]
  
  **Files for Review:**
  - Implementation files: [list with review focus areas]
  - Test files: [coverage and quality expectations]
  - Configuration: [security and correctness validation]
  - Documentation: [completeness and accuracy check]
  
  **Review Deliverables Expected:**
  - Code quality assessment with scoring
  - Security vulnerability analysis
  - Performance impact evaluation
  - Maintainability recommendations
  - Approval/rejection decision with rationale
  ```
```

**Architecture Mode Enhancement:**
```yaml
# Addition to roo-architect-export.yaml (if available)
customInstructions: |-
  ## Enhanced Handover Processing for Architecture
  
  **Architecture Handover Validation:**
  ```yaml
  architecture_handover_requirements:
    business_context:
      - stakeholder_requirements: comprehensive
      - business_constraints: documented
      - success_metrics: quantified
      - timeline_expectations: realistic
    
    technical_context:
      - existing_system_architecture: documented
      - integration_requirements: specified
      - scalability_requirements: quantified
      - technology_constraints: identified
    
    design_scope:
      - system_boundaries: defined
      - component_responsibilities: clear
      - interface_specifications: detailed
      - data_flow_requirements: mapped
  ```
  
  **Architecture Handover Output Template:**
  ```markdown
  ## Architecture Design Handover
  
  **System Architecture:**
  - High-level system design with component interactions
  - Technology stack recommendations with rationale
  - Scalability and performance architecture
  - Security architecture and threat model
  
  **Implementation Guidance:**
  - Component implementation priorities
  - Interface specifications and contracts
  - Data architecture and storage strategy
  - Deployment and infrastructure requirements
  
  **Next Phase Handover Context:**
  This architecture design provides the foundation for implementation.
  The following context should be passed to implementation teams:
  - [Specific architectural decisions and rationale]
  - [Implementation constraints and guidelines]
  - [Quality attributes and non-functional requirements]
  - [Integration points and dependencies]
  ```
```

## 3. Handover Monitoring and Optimization

### A. Handover Metrics Integration

```yaml
# Integration in all modes
handover_metrics_collection: |-
  ## Handover Performance Tracking
  
  **Automatic Metrics Collection:**
  Every mode MUST collect the following metrics during handover operations:
  
  ```yaml
  handover_metrics:
    timing_metrics:
      - handover_preparation_time: seconds
      - context_transfer_time: seconds
      - validation_time: seconds
      - total_handover_duration: seconds
    
    quality_metrics:
      - context_completeness_score: 0.0-1.0
      - autonomy_validation_score: 0.0-1.0
      - handover_success_rate: percentage
      - rework_required: boolean
    
    efficiency_metrics:
      - clarification_requests_count: integer
      - handover_rejection_count: integer
      - context_size_tokens: integer
      - target_mode_utilization: percentage
  ```
  
  **Metrics Reporting:**
  ```markdown
  With every attempt_completion handover metrics MUST be reported:
  
  ## Handover Performance Report
  **Handover Success:** [Yes/No]
  **Context Quality Score:** [0.0-1.0]
  **Execution Efficiency:** [Excellent/Good/Needs Improvement]
  **Lessons Learned:** [Specific improvements for future handovers]
  ```
```

### B. Continuous Improvement

```yaml
handover_optimization_cycle: |-
  ## Handover Continuous Improvement
  
  **Weekly Optimization Review:**
  ```yaml
  weekly_review_process:
    metrics_analysis:
      - handover_success_rates: trend_analysis
      - context_quality_scores: improvement_tracking
      - efficiency_metrics: bottleneck_identification
      - user_satisfaction: feedback_analysis
    
    improvement_actions:
      - template_refinements: based_on_failure_patterns
      - process_optimizations: based_on_efficiency_metrics
      - training_updates: based_on_quality_issues
      - tool_enhancements: based_on_user_feedback
  ```
  
  **Monthly Strategic Review:**
  ```yaml
  monthly_strategic_review:
    handover_pattern_analysis:
      - most_effective_patterns: identification_and_promotion
      - problematic_patterns: root_cause_analysis
      - emerging_patterns: evaluation_and_standardization
    
    mode_optimization:
      - mode_specialization_effectiveness: assessment
      - cross_mode_collaboration: improvement_opportunities
      - resource_allocation: optimization_recommendations
  ```
```

This implementation is based on Roo documentation for [`new_task`](docs/tools/new-task.md), [`attempt_completion`](docs/tools/attempt-completion.md) and Chain-of-Thought principles for structured task delegation and continuous quality improvement.