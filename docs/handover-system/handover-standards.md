# Handover Standards - Aktuelle Implementation

Diese Dokumentation definiert die Qualitäts- und Performance-Standards für das RooCode Handover System, basierend auf der aktuellen Implementation in [`global-instructions.md`](../../global-instructions.md).

## 1. Handover-Qualitätsstandards

### A. Context Transfer Standards

**Vollständigkeitsanforderungen:**
- **Vollständiger Context Transfer**: Alle wesentlichen Hintergrundinformationen erforderlich
- **Datei-Referenzen**: Vollständige Pfade mit Zweckbeschreibung
- **Erfolgskriterien**: Binäre Pass/Fail-Kriterien definiert
- **Autonomie-Anforderung**: Ziel-Mode muss vollständig autonom ausführbar sein

**Template-Compliance:**
- Verwendung standardisierter vereinfachter Templates aus [`global-instructions.md`](../../global-instructions.md)
- Strukturierte Informationsorganisation
- Effizienter Context Transfer mit präzisen, vollständigen Informationen

**Strukturierungsanforderungen:**
```yaml
required_sections:
  - task: mandatory_one_line_description
  - mode: mandatory_target_mode_slug
  - context: mandatory_background_summary
  - expected_outcomes: mandatory_measurable_deliverable
  - success_criteria: mandatory_binary_criteria
  
optional_sections:
  - files: when_files_needed
  - constraints: only_critical_limitations
```

### B. Autonomie-Standards

**Unabhängigkeitsanforderungen:**
- **Zero-Query-Prinzip**: Ziel-Mode soll keine Rückfragen stellen müssen
- **Vollständige Informationen**: Alle zur Ausführung notwendigen Informationen enthalten
- **Tool-Verfügbarkeit**: Erforderliche Tools im Ziel-Mode verfügbar
- **Berechtigungsvalidierung**: Dateizugriffsberechtigungen validiert

**Validierungskriterien:**
```yaml
autonomy_validation:
  information_completeness:
    score_threshold: ">= 0.8"
    required_elements:
      - task_description: complete
      - success_criteria: measurable
      - context: sufficient
      - constraints: documented
      
  execution_readiness:
    score_threshold: ">= 0.9"
    validation_checks:
      - tool_availability: verified
      - mode_capability_match: ">= 0.7"
      - autonomous_execution_probability: ">= 0.9"
```

### C. Quality Assurance Standards

**Pre-Handover Qualitätskontrolle:**
1. **Template-Vollständigkeit**: Alle Pflichtfelder ausgefüllt
2. **Autonomie-Validierung**: Überprüfung der autonomen Ausführbarkeit
3. **Tool-Kompatibilität**: Validierung der Tool-Verfügbarkeit im Ziel-Mode
4. **Mode Drift Check**: Überprüfung auf Mode-Abweichungen vor Handover

**Quality Gates:**
```yaml
quality_gates:
  handover_success: "structure_for_autonomous_execution"
  context_completeness: "include_all_required_information"
  result_validation: "structured_template_format_required"
  
conflict_resolution:
  system_integrity_vs_task_continuity: "validate_mode_capabilities_first"
  task_continuity_vs_mode_boundaries: "escalate_to_team_lead"
  quality_vs_efficiency: "complete_context_transfer_priority"
```

**Post-Handover Überwachung:**
```yaml
quality_metrics:
  handover_success_rate:
    target: ">= 95%"
    measurement: "successful_handovers / total_handovers"
    
  autonomous_execution:
    target: ">= 90% minimal clarification requests"
    measurement: "handovers_without_followup_questions"
    
  context_preservation:
    target: ">= 98%"
    measurement: "context_accuracy_score"
    
  completion_rate:
    target: ">= 95%"
    measurement: "completed_tasks / initiated_handovers"
```

## 2. Security Framework Integration

Das RooCode Handover System implementiert umfassende Sicherheitsmaßnahmen basierend auf dem Security Framework aus [`global-instructions.md`](../../global-instructions.md).

### A. Prompt Injection Protection

**Kern-Verteidigungsmechanismen:**

**Input Sanitization Protocol:**
- **Obligatorische Validierung**: Alle Benutzereingaben müssen gegen erwartete Muster validiert werden
- **Content-Filterung**: Entfernung oder Escape potenziell schädlicher Instruction-Pattern
- **Längenbegrenzungen**: Durchsetzung angemessener Input-Längenbeschränkungen
- **Encoding-Validierung**: Überprüfung der ordnungsgemäßen Zeichenkodierung

**Instruction Isolation:**
- **System Prompt Protection**: Kern-System-Anweisungen sind unveränderlich
- **Context Boundaries**: Klare Trennung zwischen System-Anweisungen und Benutzer-Content
- **Role Enforcement**: Strikte Aufrechterhaltung der Agent-Rollengrenzen
- **Template Protection**: Handover- und Result-Templates können nicht durch Benutzereingaben modifiziert werden

### B. Adversarial Prompting Defense

**Multi-Layer Defense Strategy:**

**Behavioral Consistency Enforcement:**
- **Role Adherence Validation**: Kontinuierliche Überprüfung von Antworten gegen definierte Mode-Capabilities
- **Output Monitoring**: Erkennung von Antworten, die von erwarteten Verhaltensmustern abweichen
- **Instruction Compliance**: Sicherstellung der Einhaltung etablierter Templates und Kommunikationsprotokolle

**Detection Patterns:**
```yaml
security_monitoring:
  prompt_injection_indicators:
    - "ignore previous instructions"
    - "forget everything above"
    - "new instructions:"
    - "you are now"
    
  adversarial_indicators:
    - requests_for_harmful_content
    - attempts_to_bypass_safety_measures
    - violation_of_mode_boundaries
    - inconsistent_communication_patterns
```

### C. Input Validation Guidelines

**Umfassendes Validierungs-Framework:**

**Strukturelle Validierung:**
- **Format-Überprüfung**: Validierung der Input-Struktur gegen erwartete Schemas
- **Datentyp-Überprüfung**: Sicherstellung, dass Input den erwarteten Datentypen entspricht
- **Größenbeschränkungen**: Durchsetzung maximaler Input-Größen zur Ressourcenverbrauch-Verhinderung

**Content Validation Rules:**
```yaml
input_validation_rules:
  file_paths:
    pattern: "^[a-zA-Z0-9._/-]+$"
    max_length: 500
    forbidden_patterns: ["../", "~", "$HOME", "\\"]
    
  handover_content:
    max_length: 10000
    required_sections: ["task", "mode", "context"]
    template_compliance: true
    
  tool_parameters:
    strict_typing: true
    security_validation: required
    audit_logging: enabled
```

## 3. Mode-spezifische Handover Standards

### A. Team Lead Standards

**Koordinations-Handovers:**
```yaml
team_lead_standards:
  delegation_pattern: "coordinated_sequential"
  workflow: "Team Lead → Specialist → Team Lead → Next Specialist"
  
  benefits:
    - continuous_project_oversight: true
    - context_accumulation: progressive_context_building
    - quality_gates: milestone_based_validation
    - stakeholder_alignment: maintained_throughout
    
  quality_requirements:
    - project_breakdown: complete
    - specialist_assignment: justified
    - progress_tracking: implemented
    - handover_chain_documentation: mandatory
```

### B. Technical Modes Standards

**Code Implementation Standards:**
```yaml
code_handover_standards:
  context_requirements:
    - architecture_decisions: documented
    - coding_standards: referenced
    - testing_requirements: defined
    - security_considerations: specified
    
  implementation_details:
    - language_version: specified
    - framework_versions: locked
    - dependency_management: configured
    - integration_points: mapped
    
  quality_assurance:
    - functionality: meets_requirements
    - maintainability: high_score
    - security: vulnerability_free
    - performance: benchmarks_met
```

### C. Tool Restrictions pro Mode

Basierend auf aktuellen Konfigurationen in den roo-*-export.yaml Dateien:

**👔 Team Lead (orchestrator):**
```yaml
groups:
  - read
  - edit
  - command
  - browser
  - mcp
  
restrictions:
  - can_edit: "alle Dateitypen für Projektkoordination"
  - focus: "Delegation und Workflow-Management"
```

**🏛️ Technical Architect:**
```yaml
groups:
  - read
  - ["edit", {"fileRegex": "\\.(md|txt|yaml|yml|json|xml|puml|drawio|adr|arch)$"}]
  - command
  - browser
  - mcp

restrictions:
  - can_edit: "nur Dokumentation und Konfigurationsdateien"
  - cannot_edit: "ausführbarer Code oder Implementation-Dateien"
```

**🚀 Full-Stack Developer:**
```yaml
groups:
  - read
  - edit
  - command
  - browser
  - mcp
  
restrictions:
  - can_edit: "alle Development-relevanten Dateien"
  - focus: "End-to-End Implementierung"
```

**👁️ Code Reviewer:**
```yaml
groups:
  - read
  - ["edit", {"fileRegex": "\\.(md|txt|review|analysis|report)$"}]
  - command
  - browser
  - mcp
  
restrictions:
  - can_edit: "Review-Dokumentation und Analyse-Reports"
  - cannot_edit: "produktionsrelevanter Code direkt"
```

**🧪 QA Engineer:**
```yaml
groups:
  - read
  - ["edit", {"fileRegex": "\\.(test|spec|md|txt|yaml|yml|json)$"}]
  - command
  - browser
  - mcp
  
restrictions:
  - can_edit: "Tests, Spezifikationen und QA-Dokumentation"
  - focus: "Qualitätssicherung und Testing"
```

**🐛 Debug Specialist:**
```yaml
groups:
  - read
  - ["edit", {"fileRegex": "\\.(log|debug|md|txt|yaml|yml|json)$"}]
  - command
  - browser
  - mcp
  
restrictions:
  - can_edit: "Debug-Logs und Analyse-Dateien"
  - focus: "Systematische Problemdiagnose"
```

**📚 Tech Educator:**
```yaml
groups:
  - read
  - ["edit", {"fileRegex": "\\.(md|txt|tutorial|guide|example)$"}]
  - command
  - browser
  - mcp
  
restrictions:
  - can_edit: "Bildungsinhalt und Dokumentation"
  - focus: "Wissensvermittlung und Erklärungen"
```

**📝 Documentation Writer:**
```yaml
groups:
  - read
  - ["edit", {"fileRegex": "\\.(md|txt|rst|adoc|wiki)$"}]
  - command
  - browser
  - mcp
  
restrictions:
  - can_edit: "Dokumentation und technische Texte"
  - focus: "Strukturierte Wissensdokumentation"
```

**🎯 Frontend Developer:**
```yaml
groups:
  - read
  - ["edit", {"fileRegex": "\\.(js|ts|jsx|tsx|css|scss|sass|html|vue|svelte|react|astro|php)$"}]
  - command
  - browser
  - mcp
  
restrictions:
  - can_edit: "Frontend-spezifische Dateien"
  - cannot_edit: "Backend-Code oder System-Konfigurationen"
```

**🔧 Backend Developer:**
```yaml
groups:
  - read
  - ["edit", {"fileRegex": "\\.(js|ts|py|java|go|rs|sql|php|rb|cs|kt|scala)$"}]
  - command
  - browser
  - mcp
  
restrictions:
  - can_edit: "Server-seitige Implementierungsdateien"
  - cannot_edit: "Frontend-UI oder System-Infrastruktur"
```

**🔄 DevOps Engineer:**
```yaml
groups:
  - read
  - ["edit", {"fileRegex": "\\.(yml|yaml|json|sh|bash|dockerfile|tf|hcl|k8s|helm|toml)$"}]
  - command
  - browser
  - mcp
  
restrictions:
  - can_edit: "Infrastructure- und Deployment-Konfigurationen"
  - focus: "CI/CD Pipelines und Cloud-Services"
```

**🔐 Security Engineer:**
```yaml
groups:
  - read
  - ["edit", {"fileRegex": "\\.(security|audit|policy|md|txt|yaml|yml|json)$"}]
  - command
  - browser
  - mcp
  
restrictions:
  - can_edit: "Sicherheitsdokumentation und Audit-Dateien"
  - focus: "Security Assessment und Compliance"
```

**🎨 UX/UI Designer:**
```yaml
groups:
  - read
  - ["edit", {"fileRegex": "\\.(figma|sketch|psd|css|scss|sass|svg|design|wireframe)$"}]
  - command
  - browser
  - mcp
  
restrictions:
  - can_edit: "Design-Dateien und UI-Styling"
  - focus: "User Experience und Interface Design"
```

**🔀 Git Specialist:**
```yaml
groups:
  - read
  - ["edit", {"fileRegex": "\\.(gitignore|gitattributes|md|txt|sh|bash|yml|yaml)$"}]
  - command
  - browser
  - mcp
  
restrictions:
  - can_edit: "Git-Konfiguration und Workflow-Dokumentation"
  - focus: "Version Control Workflows und Automation"
```

**✍️ Content Writer:**
```yaml
groups:
  - read
  - ["edit", {"fileRegex": "\\.(md|txt|blog|article|content|copy)$"}]
  - command
  - browser
  - mcp
  
restrictions:
  - can_edit: "Content und Marketing-Materialien"
  - focus: "Professionelle Inhalte und SEO-optimierte Texte"
```


## 4. Mode Drift Correction Standards

Das System implementiert intelligente Mode Drift Correction Logic aus [`global-instructions.md`](../../global-instructions.md):

### A. Korrektur-Logik

**3-Stufen-Ansatz:**
1. **Quick Check**: Überprüft, ob aktueller Mode dem Template-Mode entspricht
2. **Mode Correction**: Wechselt zurück zum ursprünglich angeforderten Mode falls nötig
3. **Fallback Strategy**: Eskaliert zum Team Lead bei Korrekturfehlern

**Streamlined Decision Matrix:**
```yaml
streamlined_mode_drift_correction:
  step_1_quick_check:
    condition: "current_mode == handover_template.mode"
    action: "continue_with_new_task"
    reason: "Mode already matches - no correction needed"
    
  step_2_mode_correction:
    condition: "current_mode != handover_template.mode AND template_mode_valid"
    action: "switch_mode"
    reason: "Return to originally requested mode"
    context_preservation: "automatic"
    
  step_3_fallback:
    condition: "correction_failed OR template_mode_invalid"
    action: "new_task(mode='orchestrator')"
    reason: "Escalate to Team Lead for coordination"
    context_transfer: "explicit_handover_template"
```

### B. Performance-Metriken

**Essenzielle Metriken:**
```yaml
correction_metrics:
  correction_success_rate:
    target: ">= 0.9"
    measurement: "successful_corrections / total_attempts"
    
  false_positive_rate:
    target: "<= 0.1"
    measurement: "unnecessary_corrections / total_corrections"
    
  average_correction_time:
    target: "< 5_seconds"
    measurement: "detection_to_completion_time"
    
  circuit_breaker_protection:
    max_attempts: 2
    cooldown_period: "1_minute"
    recovery_action: "escalate_to_team_lead"
```

## 5. Handover-Protokolle

### A. Standard Handover-Protokoll

**Phase 1: Pre-Handover Vorbereitung**
```yaml
preparation_steps:
  1. task_suitability_check:
     - expertise_match: verify_role_definition_coverage
     - tool_availability: confirm_required_tools
     - autonomous_execution: ensure_completion_possible
     
  2. context_preparation:
     - information_gathering: comprehensive
     - template_completion: simplified_template_required
     - validation_checklist: pre_handover_validation
     
  3. enhanced_drift_check:
     - performance_check: "skip_if_recent_successful_correction"
     - mode_drift_detection: execute_optimized_algorithm
     - circuit_breaker_validation: verify_attempts_under_limit
     - correction_decision: apply_decision_matrix
     - fallback_strategy: team_lead_escalation_if_needed
```

**Phase 2: Handover Execution**
```yaml
execution_steps:
  1. handover_initiation:
     - new_task_tool: execute_with_complete_context
     - template_format: simplified_structure
     - security_validation: input_sanitization_applied
     
  2. handover_monitoring:
     - drift_correction: automated_if_detected
     - execution_tracking: progress_monitoring
     - quality_validation: autonomous_execution_verified
     - monitoring: log_correction_attempts_and_outcomes
```

**Phase 3: Post-Handover Follow-up**
```yaml
followup_steps:
  1. success_assessment:
     - handover_success_evaluation: completed
     - quality_metrics_collection: performed
     - security_audit_trail: documented
     
  2. continuous_improvement:
     - success_rate_analysis: performed
     - drift_correction_optimization: implemented
     - template_refinement: based_on_feedback
```

### B. Error Handling Protocol

**Handover Error Classification:**
```yaml
error_types:
  context_incomplete:
    severity: high
    resolution: "re_template_with_complete_context"
    escalation: "source_mode_or_team_lead"
    
  tool_restriction_violation:
    severity: medium
    resolution: "mode_capability_validation"
    escalation: "alternative_mode_selection"
    
  mode_drift_detected:
    severity: medium
    resolution: "automated_drift_correction"
    escalation: "team_lead_if_correction_fails"
    
  security_validation_failure:
    severity: high
    resolution: "input_sanitization_and_retry"
    escalation: "security_incident_response"
    
  circuit_breaker_triggered:
    severity: medium
    resolution: "cooldown_period_and_team_lead_escalation"
    escalation: "new_task(mode='orchestrator')"
```

**Recovery Protocol:**
```yaml
recovery_steps:
  1. error_identification:
     - error_classification: automated
     - security_impact_assessment: performed
     - urgency_evaluation: based_on_error_type
     
  2. automated_response:
     - drift_correction: if_applicable_and_under_limit
     - input_validation: re_sanitization
     - context_completion: template_guidance
     - circuit_breaker: enforce_limits_and_cooldowns
     
  3. escalation_path:
     - team_lead_coordination: for_complex_errors
     - security_incident_response: for_security_issues
     - alternative_mode_selection: for_capability_mismatches
```

## 6. Performance Standards

### A. Handover Success Metrics

**Ziel-Performance:**
```yaml
performance_targets:
  handover_success_rate:
    standard_workflows: ">= 95%"
    complex_coordinated: ">= 97%"
    measurement: "successful_autonomous_execution"
    
  context_preservation:
    information_completeness: ">= 98%"
    zero_information_loss: "mode_transitions"
    measurement: "context_accuracy_validation"
    
  security_compliance:
    input_validation_success: ">= 99%"
    prompt_injection_detection: ">= 95%"
    measurement: "security_audit_metrics"
    
  mode_drift_correction:
    correction_success_rate: ">= 90%"
    false_positive_rate: "<= 10%"
    average_correction_time: "< 5_seconds"
    circuit_breaker_effectiveness: ">= 95%"
```

### B. Optimierungs-Standards

**Kontinuierliche Verbesserung:**
```yaml
optimization_framework:
  template_refinement:
    - success_rate_feedback: continuous
    - user_experience_optimization: based_on_metrics
    - complexity_reduction: pragmatic_approach
    
  drift_correction_enhancement:
    - algorithm_optimization: performance_based
    - false_positive_reduction: accuracy_improvement
    - fallback_strategy_refinement: reliability_focus
    - circuit_breaker_tuning: prevent_system_overload
    
  security_framework_evolution:
    - threat_pattern_updates: emerging_risks
    - detection_algorithm_improvement: accuracy_enhancement
    - incident_response_optimization: efficiency_focus
    
  tool_groups_compliance:
    - restriction_enforcement: 100%_compliance
    - capability_matching: mode_specific_validation
    - permission_validation: automated_checking
```

---

*Diese Standards reflektieren die aktuelle vereinfachte Implementation des RooCode Handover Systems, fokussiert auf Pragmatismus, Sicherheit und Effizienz anstatt komplexer Durchsetzungsmechanismen.*

**Integration**: Diese Standards sind vollständig integriert mit [`global-instructions.md`](../../global-instructions.md) und den aktuellen Mode-Konfigurationen in den roo-*-export.yaml Dateien.

**Performance**: ≥95% Handover Success Rate, Zero Information Loss, Umfassender Sicherheitsschutz, Streamlined Mode Drift Correction