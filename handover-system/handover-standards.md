# Handover Standards for Roo Code Modes

## 1. Handover Quality Standards

### A. Context Transfer Standards

**Completeness Requirements:**
- **Original Request**: 100% of the original user request must be transferred
- **Work Summary**: All completed work must be documented
- **File References**: Complete paths with purpose description required
- **Dependencies**: All technical and business dependencies documented

**Token Management:**
- **Maximum Context Size**: 4000 Tokens per handover
- **Priority Allocation**:
  - Task Specification: 40% (1600 Tokens)
  - Context & Background: 30% (1200 Tokens)
  - File References & Dependencies: 20% (800 Tokens)
  - Success Criteria & Deliverables: 10% (400 Tokens)

**Structuring Requirements:**
```yaml
required_sections:
  - handover_context: mandatory
  - task_specification: mandatory
  - file_references: mandatory
  - dependencies_constraints: mandatory
  - expected_deliverables: mandatory
  - completion_signal: mandatory

optional_sections:
  - architecture_context: for technical tasks
  - business_context: for stakeholder-facing tasks
  - security_considerations: for sensitive operations
```

### B. Autonomy Standards

**Independence Requirements:**
- **Zero Query Principle**: Target mode should not need to ask follow-up questions
- **Complete Information**: All information necessary for execution included
- **Tool Availability**: Required tools available in target mode
- **Permission Validation**: File access permissions validated

**Validation Criteria:**
```yaml
autonomy_validation:
  information_completeness:
    score_threshold: 0.95
    required_elements:
      - task_description: complete
      - success_criteria: measurable
      - file_references: accessible
      - dependencies: resolved
  
  execution_readiness:
    score_threshold: 0.90
    validation_checks:
      - tool_availability: verified
      - permission_access: confirmed
      - dependency_resolution: completed
      - context_understanding: validated
```

### C. Quality Assurance Standards

**Pre-Handover Quality Control:**
1. **Template Compliance**: Use of standardized templates
2. **Completeness Check**: Completeness verification of all mandatory fields
3. **Autonomy Validation**: Verification of autonomous executability
4. **Tool Compatibility**: Validation of tool availability in target mode

**Post-Handover Monitoring:**
```yaml
quality_metrics:
  success_rate:
    target: ">= 95%"
    measurement: "successful_handovers / total_handovers"
  
  execution_efficiency:
    target: "<= 2 clarification requests per handover"
    measurement: "avg_clarification_requests"
  
  context_preservation:
    target: ">= 98%"
    measurement: "context_accuracy_score"
  
  completion_rate:
    target: ">= 90%"
    measurement: "completed_tasks / initiated_handovers"
```

## 2. Mode-Specific Handover Standards

### A. Team Lead Standards

**Coordination Handovers:**
```yaml
team_lead_standards:
  delegation_requirements:
    - project_breakdown: complete
    - specialist_assignment: justified
    - timeline_coordination: defined
    - progress_tracking: implemented
  
  handover_pattern: "parallel_coordination"
  max_concurrent_handovers: 5
  progress_reporting_frequency: "after_each_subtask_completion"
  
  quality_gates:
    - all_specialists_identified: true
    - task_dependencies_mapped: true
    - resource_allocation_confirmed: true
    - communication_plan_established: true
```

**Escalation Protocol:**
```yaml
escalation_standards:
  technical_issues:
    - first_level: "delegate_to_technical_architect"
    - second_level: "consult_senior_developer"
    - third_level: "external_consultation"
  
  resource_conflicts:
    - assessment: "analyze_resource_requirements"
    - negotiation: "stakeholder_communication"
    - resolution: "alternative_approach_development"
```

### B. Technical Modes Standards

**Code Implementation Standards:**
```yaml
code_handover_standards:
  architecture_context:
    - design_patterns: specified
    - coding_standards: referenced
    - testing_requirements: defined
    - performance_targets: quantified
  
  implementation_requirements:
    - language_version: specified
    - framework_versions: locked
    - dependency_management: configured
    - build_process: documented
  
  quality_assurance:
    - code_coverage: ">= 80%"
    - linting_compliance: "100%"
    - security_scan: "passed"
    - performance_benchmarks: "met"
```

**Review & QA Standards:**
```yaml
review_handover_standards:
  review_scope:
    - code_quality: comprehensive
    - security_analysis: thorough
    - performance_evaluation: quantified
    - documentation_completeness: verified
  
  review_criteria:
    - functionality: "meets_requirements"
    - maintainability: "high_score"
    - scalability: "future_proof"
    - security: "vulnerability_free"
  
  deliverables:
    - review_report: detailed
    - improvement_recommendations: actionable
    - quality_score: quantified
    - approval_status: clear
```

### C. Architecture & Design Standards

**System Design Standards:**
```yaml
architecture_handover_standards:
  design_context:
    - business_requirements: complete
    - technical_constraints: documented
    - scalability_requirements: quantified
    - integration_points: mapped
  
  design_deliverables:
    - system_architecture: diagrammed
    - component_design: detailed
    - data_architecture: normalized
    - security_architecture: comprehensive
    - deployment_architecture: production_ready
  
  stakeholder_alignment:
    - requirements_validation: confirmed
    - technical_feasibility: assessed
    - resource_estimation: provided
    - timeline_projection: realistic
```

### D. Coordinated Conditional Handover Standards

**Decision Analysis Standards:**
```yaml
coordinated_conditional_standards:
  decision_criteria_definition:
    - criteria_specificity: "quantifiable_thresholds"
    - decision_matrix_completeness: ">= 95%"
    - specialist_capability_mapping: "comprehensive"
    - fallback_scenarios: "documented"
  
  coordination_requirements:
    - team_lead_oversight: "continuous"
    - decision_rationale_documentation: "mandatory"
    - context_preservation_through_branches: ">= 98%"
    - quality_consistency_across_paths: ">= 95%"
  
  performance_metrics:
    - decision_accuracy: ">= 92%"
    - specialist_utilization_efficiency: ">= 88%"
    - coordination_overhead: "<= 15%"
    - stakeholder_satisfaction: ">= 90%"
  
  quality_gates:
    - pre_decision_validation: "all_criteria_evaluated"
    - specialist_selection_justification: "documented"
    - progress_monitoring_checkpoints: "defined"
    - result_integration_validation: "comprehensive"
```

**Conditional Logic Validation:**
```yaml
conditional_logic_standards:
  decision_matrix_requirements:
    - condition_coverage: "exhaustive"
    - specialist_availability: "verified"
    - quality_standards_alignment: "consistent"
    - escalation_paths: "defined"
  
  branch_execution_standards:
    - context_transfer_accuracy: ">= 98%"
    - specialist_briefing_completeness: ">= 95%"
    - progress_tracking_granularity: "milestone_based"
    - quality_validation_consistency: ">= 95%"
```

### E. Hybrid Coordinated Sequential-Conditional Standards

**Adaptive Workflow Standards:**
```yaml
hybrid_workflow_standards:
  workflow_evolution_requirements:
    - base_sequence_definition: "complete"
    - decision_point_identification: "precise"
    - conditional_branch_mapping: "comprehensive"
    - quality_adaptation_rules: "documented"
  
  context_accumulation_standards:
    - information_preservation_rate: ">= 99%"
    - context_growth_efficiency: "linear_and_controlled"
    - relevance_filtering_accuracy: ">= 95%"
    - token_utilization_optimization: ">= 90%"
  
  dynamic_coordination_metrics:
    - adaptation_decision_accuracy: ">= 94%"
    - resource_optimization_score: ">= 92%"
    - quality_consistency_maintenance: ">= 96%"
    - workflow_completion_efficiency: ">= 88%"
  
  complexity_assessment_standards:
    - assessment_criteria_objectivity: "quantifiable"
    - specialist_matching_accuracy: ">= 95%"
    - quality_gate_appropriateness: "risk_aligned"
    - coordination_frequency_optimization: "workload_balanced"
```

**Multi-Pattern Integration Standards:**
```yaml
pattern_integration_standards:
  pattern_selection_criteria:
    - task_complexity_assessment: "objective_metrics"
    - resource_availability_validation: "real_time"
    - quality_requirement_alignment: "stakeholder_approved"
    - timeline_constraint_consideration: "realistic"
  
  cross_pattern_compatibility:
    - context_format_consistency: "standardized"
    - quality_metric_alignment: "comparable"
    - coordination_protocol_harmony: "seamless"
    - performance_benchmark_equivalence: "normalized"
  
  pattern_evolution_governance:
    - pattern_effectiveness_tracking: "continuous"
    - optimization_opportunity_identification: "automated"
    - best_practice_integration: "systematic"
    - pattern_retirement_criteria: "performance_based"
```

## 3. Handover Protocols

### A. Standard Handover Protocol

**Phase 1: Pre-Handover Preparation**
```yaml
preparation_steps:
  1. task_analysis:
     - complexity_assessment: simple|moderate|complex
     - mode_suitability_check: performed
     - resource_requirement_estimation: completed
  
  2. context_preparation:
     - information_gathering: comprehensive
     - template_selection: appropriate
     - validation_checklist: prepared
  
  3. target_mode_validation:
     - tool_availability: confirmed
     - permission_access: verified
     - capacity_check: performed
```

**Phase 2: Handover Execution**
```yaml
execution_steps:
  1. handover_initiation:
     - new_task_tool: executed
     - context_transfer: complete
     - validation_performed: passed
  
  2. handover_monitoring:
     - execution_tracking: active
     - progress_monitoring: continuous
     - issue_detection: automated
  
  3. completion_verification:
     - deliverables_received: confirmed
     - quality_validation: performed
     - success_criteria_met: verified
```

**Phase 3: Post-Handover Follow-up**
```yaml
followup_steps:
  1. quality_assessment:
     - handover_success_evaluation: completed
     - quality_metrics_collection: performed
     - improvement_opportunities: identified
  
  2. documentation_update:
     - handover_chain_recorded: updated
     - lessons_learned: documented
     - template_refinement: considered
  
  3. continuous_improvement:
     - success_rate_analysis: performed
     - process_optimization: implemented
     - standard_updates: applied
```

### B. Error Handling Protocol

**Handover Error Classification:**
```yaml
error_types:
  context_incomplete:
    severity: high
    resolution_time: immediate
    escalation: source_mode
  
  tool_restriction:
    severity: medium
    resolution_time: "< 5 minutes"
    escalation: alternative_mode
  
  dependency_missing:
    severity: high
    resolution_time: "< 15 minutes"
    escalation: technical_architect
  
  permission_denied:
    severity: medium
    resolution_time: "< 10 minutes"
    escalation: system_admin
```

**Recovery Protocol:**
```yaml
recovery_steps:
  1. error_identification:
     - error_type_classification: performed
     - impact_assessment: completed
     - urgency_evaluation: determined
  
  2. immediate_response:
     - error_containment: implemented
     - stakeholder_notification: sent
     - alternative_approach: identified
  
  3. resolution_execution:
     - corrective_actions: implemented
     - validation_testing: performed
     - success_confirmation: obtained
  
  4. prevention_measures:
     - root_cause_analysis: completed
     - process_improvement: implemented
     - documentation_update: performed
```

## 4. Compliance and Governance

### A. Compliance Requirements

**Roo Architecture Compliance:**
```yaml
roo_compliance:
  tool_group_adherence:
    - mode_restrictions: respected
    - file_patterns: validated
    - permission_boundaries: enforced
  
  configuration_precedence:
    - project_level: prioritized
    - global_level: fallback
    - default_level: baseline
  
  custom_instructions:
    - directory_based: preferred
    - file_based: fallback
    - global_rules: inherited
```

**Quality Governance:**
```yaml
governance_framework:
  quality_gates:
    - pre_handover: mandatory
    - during_execution: continuous
    - post_completion: comprehensive
  
  audit_requirements:
    - handover_chain_tracking: complete
    - quality_metrics_collection: automated
    - compliance_verification: regular
  
  improvement_cycle:
    - monthly_review: scheduled
    - quarterly_optimization: planned
    - annual_standard_update: performed
```

### B. Monitoring and Metrics

**Key Performance Indicators (KPIs):**
```yaml
handover_kpis:
  efficiency_metrics:
    - handover_success_rate: ">= 95%"
    - average_handover_time: "<= 2 minutes"
    - context_transfer_accuracy: ">= 98%"
    - autonomous_execution_rate: ">= 90%"
  
  quality_metrics:
    - deliverable_quality_score: ">= 4.5/5.0"
    - stakeholder_satisfaction: ">= 90%"
    - rework_rate: "<= 5%"
    - compliance_score: "100%"
  
  operational_metrics:
    - handover_volume: tracked
    - mode_utilization: balanced
    - resource_efficiency: optimized
    - error_rate: minimized
```

**Reporting and Analytics:**
```yaml
reporting_framework:
  real_time_dashboards:
    - handover_status: live
    - quality_metrics: updated
    - error_tracking: immediate
    - performance_trends: visualized
  
  periodic_reports:
    - daily_summary: automated
    - weekly_analysis: detailed
    - monthly_review: comprehensive
    - quarterly_optimization: strategic
  
  analytics_capabilities:
    - trend_analysis: predictive
    - pattern_recognition: automated
    - anomaly_detection: intelligent
    - optimization_recommendations: actionable
```

These standards are based on Roo documentation for [`tool groups`](docs/architecture/tool-groups.md), [`mode configuration`](docs/architecture/mode-config.md) and Chain-of-Thought principles from the Prompt Engineering Guide for structured quality assurance.