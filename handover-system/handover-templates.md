# Handover Templates for Roo Code Modes

## 1. Standard Handover Template

### Template for `new_task` Delegations

```markdown
## Handover Context
**Original Request:** [Complete original user request]

**Current Phase:** [Current project phase - Planning/Implementation/Review/Testing]

**Completed Work Summary:**
- [Summary of already completed work]
- [Relevant results from previous modes]
- [Important decisions and their justifications]

## Task Specification
**Target Mode:** [Target mode slug]

**Specific Task:** [Precise task description - what exactly should be done]

**Scope Boundaries:**
- ✅ **Include:** [What is explicitly included in the task]
- ❌ **Exclude:** [What explicitly should NOT be done]

**Success Criteria:**
- [ ] [Measurable success criterion 1]
- [ ] [Measurable success criterion 2]
- [ ] [Measurable success criterion 3]

## File References
**Primary Files:**
- `path/to/file1.ext` - [Purpose and relevance]
- `path/to/file2.ext` - [Purpose and relevance]

**Related Files:**
- `path/to/related1.ext` - [Context and relationship]
- `path/to/related2.ext` - [Context and relationship]

## Dependencies & Constraints
**Technical Dependencies:**
- [External libraries/services]
- [System requirements]
- [Compatibility requirements]

**Business Constraints:**
- [Time limitations]
- [Budget restrictions]
- [Compliance requirements]

**Mode-Specific Constraints:**
- [Tool restrictions of target mode]
- [File pattern limitations]

## Expected Deliverables
**Primary Output:**
- [Main result of the task]

**Secondary Outputs:**
- [Additional expected results]
- [Documentation/Logs]

**Completion Signal:**
Use `attempt_completion` with comprehensive summary following the **Structured Result Template** (see [Result Standards](handover-result-standards.md)):

## Task Completion Summary
**Task Status:** [Completed|Partially Completed|Failed]
**Quality Score:** [Self-assessed quality score 1-5]

## Deliverables Provided
**Primary Deliverables:**
- [Deliverable with description and validation evidence]

## Work Accomplished
**Completed Actions:**
- [Specific actions with outcomes and quality assessment]

**Technical Decisions Made:**
- [Decision with rationale and impact analysis]

## Quality Validation
**Self-Assessment:**
- [Quality metrics and validation performed]

## Issues and Resolutions
**Issues Encountered:**
- [Issue with description and resolution approach]

## Context for Next Phase
**Key Information for Handover:**
- [Critical information for continuation]
**Recommendations:**
- [Specific recommendations for next steps]

## Files Modified/Created
**New Files:**
- `path/to/file.ext` - [Purpose and key features]
**Modified Files:**
- `path/to/file.ext` - [Changes and rationale]

## Handover Chain
**From Mode:** [Current mode]
**To Mode:** [Target mode]
**Reason:** [Reason for handover]
**Context Size:** [Estimated token count]
```

## 2. Specialized Templates

### A. Code Implementation Handover

```markdown
## Code Implementation Handover

**Architecture Context:**
- System architecture decisions from previous phases
- Design patterns to be followed
- Code style and conventions

**Implementation Requirements:**
- Programming language: [Language]
- Framework/Libraries: [Specific versions]
- Testing requirements: [Unit/Integration/E2E]
- Performance targets: [Specific metrics]

**Code Quality Standards:**
- Code coverage minimum: 80%
- Linting rules: [ESLint/Pylint/etc.]
- Documentation: [JSDoc/Sphinx/etc.]
- Security considerations: [OWASP compliance]

**File Structure:**
```
project/
├── src/
│   ├── components/
│   ├── services/
│   └── utils/
├── tests/
└── docs/
```

**Integration Points:**
- APIs to implement: [Endpoint specifications]
- Database schemas: [Table/Collection structures]
- External services: [Third-party integrations]
```

### B. Review & Quality Assurance Handover

```markdown
## Review & QA Handover

**Review Scope:**
- Code quality assessment
- Security vulnerability scan
- Performance analysis
- Documentation completeness

**Review Criteria:**
- [ ] Code follows established patterns
- [ ] All functions have appropriate tests
- [ ] Security best practices implemented
- [ ] Performance requirements met
- [ ] Documentation is complete and accurate

**Files to Review:**
- Implementation files: [List with priorities]
- Test files: [Coverage expectations]
- Configuration files: [Security focus]
- Documentation: [Completeness check]

**Quality Gates:**
- Minimum code coverage: 80%
- No critical security vulnerabilities
- Performance benchmarks met
- All documentation updated

**Expected Result Format:**
Follow the **Code Implementation Result Standards** from [Result Standards](handover-result-standards.md):
- Implementation summary with architecture compliance
- Technical deliverables (code, tests, documentation)
- Quality validation with metrics and evidence
- Performance characteristics and benchmarks
- Context for next phase with recommendations
```

### C. Architecture & Design Handover

```markdown
## Architecture & Design Handover

**System Context:**
- Business requirements summary
- Technical constraints
- Scalability requirements
- Integration requirements

**Design Decisions Needed:**
- System architecture patterns
- Database design
- API design
- Security architecture
- Deployment strategy

**Stakeholder Requirements:**
- Performance requirements
- Security requirements
- Compliance requirements
- Maintenance requirements

**Deliverables Expected:**
- System architecture diagram
- Database schema design
- API specification
- Security architecture document
- Deployment architecture

**Expected Result Format:**
Follow the **Architecture Design Result Standards** from [Result Standards](handover-result-standards.md):
- Design deliverables with comprehensive documentation
- Implementation guidance and technology recommendations
- Stakeholder alignment validation
- Risk assessment and mitigation strategies
- Context for implementation phase handover
```

### D. Coordinated Conditional Handover

```markdown
## Coordinated Conditional Handover

**Decision Analysis Context:**
- Decision criteria and thresholds clearly defined
- Available specialists and their capabilities mapped
- Quality gates and approval requirements specified
- Project coordination requirements documented

**Conditional Logic Matrix:**
```yaml
decision_matrix:
  condition_1:
    criteria: "security_risk_level > high"
    target_specialist: "security-architect"
    coordination_frequency: "after_each_milestone"
    quality_standards: "enhanced_security_review"
  
  condition_2:
    criteria: "performance_requirements > standard"
    target_specialist: "performance-engineer"
    coordination_frequency: "continuous_monitoring"
    quality_standards: "performance_benchmarking"
  
  condition_3:
    criteria: "compliance_required == true"
    target_specialist: "compliance-officer"
    coordination_frequency: "regulatory_checkpoints"
    quality_standards: "audit_trail_documentation"
  
  default:
    target_specialist: "senior-developer"
    coordination_frequency: "phase_completion"
    quality_standards: "standard_review"
```

**Team Lead Coordination Points:**
1. **Pre-Decision Analysis**: Evaluate conditions and select appropriate specialist
2. **Specialist Briefing**: Provide context-rich handover with decision rationale
3. **Progress Monitoring**: Track specialist work against decision criteria
4. **Result Integration**: Consolidate specialist output with project context
5. **Quality Validation**: Ensure decision outcome meets project requirements

**Expected Deliverables:**
- Decision analysis report with rationale
- Specialist assignment justification
- Coordinated execution plan
- Quality validation results
- Integration recommendations for next phase
```

### E. Hybrid Coordinated Sequential-Conditional Handover

```markdown
## Hybrid Coordinated Sequential-Conditional Handover

**Adaptive Workflow Context:**
- Base sequential workflow established
- Conditional decision points identified
- Specialist capability matrix defined
- Quality escalation paths documented

**Workflow Evolution Pattern:**
```yaml
hybrid_workflow:
  base_sequence:
    - phase_1: {coordinator: "team-lead", specialist: "architect"}
    - phase_2: {coordinator: "team-lead", decision_point: "complexity_assessment"}
    - phase_3: {coordinator: "team-lead", specialist: "conditional_assignment"}
    - phase_4: {coordinator: "team-lead", review: "adaptive_quality_gate"}
  
  conditional_branches:
    complexity_assessment:
      high_complexity:
        specialist: "senior-developer"
        review_type: "expert_review"
        coordination_frequency: "daily_checkins"
      
      medium_complexity:
        specialist: "mid-level-developer"
        review_type: "peer_review"
        coordination_frequency: "milestone_checkins"
      
      low_complexity:
        specialist: "junior-developer"
        review_type: "standard_review"
        coordination_frequency: "completion_checkin"
  
  quality_adaptation:
    - review_depth: "scales_with_complexity"
    - coordination_overhead: "optimized_for_risk_level"
    - resource_allocation: "matched_to_requirements"
```

**Dynamic Context Accumulation:**
- **Phase 1 Context**: Initial requirements + project setup + architectural decisions
- **Phase 2 Context**: Phase 1 + complexity analysis + specialist selection rationale
- **Phase 3 Context**: Phase 2 + implementation approach + quality standards applied
- **Phase 4 Context**: Phase 3 + deliverable assessment + next phase recommendations

**Coordination Excellence Criteria:**
- Context preservation accuracy ≥ 98%
- Decision point efficiency ≥ 95%
- Resource optimization score ≥ 90%
- Quality consistency across all branches ≥ 95%
- Stakeholder satisfaction ≥ 92%
```

## 3. Handover Validation Checklist

### Pre-Handover Validation

```yaml
handover_validation:
  context_completeness:
    - original_request_included: true/false
    - completed_work_summarized: true/false
    - current_phase_identified: true/false
  
  task_specification:
    - specific_task_defined: true/false
    - scope_boundaries_clear: true/false
    - success_criteria_measurable: true/false
  
  file_references:
    - primary_files_listed: true/false
    - file_purposes_explained: true/false
    - paths_are_complete: true/false
  
  dependencies_constraints:
    - technical_deps_documented: true/false
    - business_constraints_noted: true/false
    - mode_restrictions_considered: true/false
  
  deliverables:
    - expected_outputs_defined: true/false
    - completion_signal_specified: true/false
    - next_steps_indicated: true/false
  
  autonomy_check:
    - no_external_queries_needed: true/false
    - all_info_for_execution_present: true/false
    - target_mode_has_required_tools: true/false
```

### Post-Handover Quality Metrics

```yaml
quality_metrics:
  execution_success:
    - task_completed_successfully: true/false
    - all_deliverables_provided: true/false
    - quality_standards_met: true/false
  
  context_preservation:
    - no_information_lost: true/false
    - context_correctly_interpreted: true/false
    - dependencies_properly_handled: true/false
  
  efficiency_metrics:
    - minimal_clarification_requests: true/false
    - execution_time_within_bounds: true/false
    - resource_usage_optimal: true/false
```

## 4. Error Handling Templates

### Handover Failure Template

```markdown
## Handover Failure Report

**Failure Type:** [Context Incomplete/Tool Restriction/Dependency Missing]

**Failure Description:**
[Detailed description of what went wrong]

**Missing Information:**
- [Specific information that was missing]
- [Required context not provided]
- [Dependencies not documented]

**Recommended Actions:**
1. [Specific steps to resolve the issue]
2. [Additional information needed]
3. [Alternative approaches to consider]

**Escalation Path:**
- If technical issue: Delegate to [Appropriate Technical Mode]
- If coordination issue: Escalate to Team Lead
- If architectural issue: Consult Technical Architect
```

### Recovery Template

```markdown
## Handover Recovery Process

**Recovery Steps:**
1. **Assess Failure:** Identify root cause of handover failure
2. **Gather Missing Info:** Collect all required context and dependencies
3. **Validate Completeness:** Use handover validation checklist
4. **Re-attempt Handover:** Execute handover with complete information
5. **Monitor Success:** Verify successful execution in target mode

**Prevention Measures:**
- Use handover validation checklist before every delegation
- Implement automated context completeness checks
- Regular review of handover success rates
- Continuous improvement of templates based on failure patterns
```

## 5. Integration with Roo Architecture

### Custom Instructions Integration

```yaml
# .roo/rules-handover/handover-rules.md
handover_rules:
  - Always use handover templates for task delegation
  - Validate handover completeness before execution
  - Document handover chain for traceability
  - Monitor handover success rates for continuous improvement
  
mode_specific_rules:
  team-lead:
    - Must use parallel handover template for complex projects
    - Always include project timeline in handover context
  
  code:
    - Must include architecture context in implementation handovers
    - Validate tool availability before accepting handovers
  
  architect:
    - Must provide complete system context in design handovers
    - Include stakeholder requirements in all handovers
```

### Tool Group Compliance

```yaml
handover_tool_mapping:
  read_only_modes: ["ask", "architect"]
  full_access_modes: ["code", "debug"]
  restricted_modes:
    - mode: "architect"
      restrictions: ["\.md$"]
    - mode: "team-lead"
      restrictions: ["mcp"]
  
  handover_validation:
    - Check target mode tool groups before handover
    - Validate file access permissions
    - Ensure required tools are available
```

These templates are based on Roo documentation and Prompt Engineering best practices for structured task delegation and Chain-of-Thought reasoning.