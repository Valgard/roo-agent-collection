# Handover Implementation für RooCode Modi

Dieses Dokument stellt die vollständigen Implementierungsdetails für das RooCode Handover-System bereit, einschließlich der streamlined Mode Drift Correction Logic und praktischen Integrations-Pattern.

## 1. Core Handover Process

### Aktuelle vereinfachte Implementation

**Ausführung vor jeder Verwendung von `new_task` oder `switch_mode`:**

```yaml
handover_validation_steps:
  step_1: "Task suitability check - performed"
  step_2: "Context completeness check - passed"
  step_3: "Autonomy validation - confirmed"
  step_4: "Tool availability check - verified"
```

### Handover Template (Vereinfacht)

Die aktuelle Implementation verwendet dieses streamlined Template aus [`global-instructions.md`](../global-instructions.md):

*Hinweis: Dieses Template ist in Englisch definiert, muss aber in die Benutzer-Kommunikationssprache (Deutsch) übersetzt werden, wenn es verwendet wird.*

```markdown
# Aufgabe
[Spezifische, umsetzbare einzeilige Beschreibung]

**Mode**: [Ziel-Mode-Name (slug) - erforderlich für new_task]

## Kontext
[Wesentlicher Hintergrund - prägnante Zusammenfassung]

## Dateien (falls vorhanden)
[Nur Dateien, die für DIESE spezifische Aufgabe benötigt werden]
- [`pfad/zur/datei.ext`](pfad/zur/datei.ext) - Zweck und Relevanz

## Erwartete Ergebnisse
[Messbare Liefergegenständ - direkte Datei-Modifikation oder Artefakt entsprechend]

## Erfolgskriterien
[Binäre Bestehen/Nicht-Bestehen-Kriterien]

## Einschränkungen (falls vorhanden)
[Nur kritische Limitierungen]
- Tool-Beschränkungen: [Falls vorhanden]
- Abhängigkeiten: [Falls blockierend]
```

### Result Template (Vereinfacht)

**Alle Modi MÜSSEN dieses Template für attempt_completion verwenden:**

*Hinweis: Dieses Template ist in Englisch definiert, muss aber in die Benutzer-Kommunikationssprache (Deutsch) übersetzt werden, wenn es verwendet wird.*

```markdown
# Aufgabenergebnisse
[Aufgaben-Zusammenfassung]

**Status**: [Status der Aufgabe]
**Qualität**: [Selbsteinschätzung: Excellent/Good/Satisfactory/Needs Improvement/Poor]

## Ergebnisse (falls vorhanden)
[Was wurde erstellt/modifiziert]
- [`pfad/zur/datei.ext`](pfad/zur/datei.ext) - [Zweck und Änderungen]

## Artefakte (falls vorhanden)
[Nur ergänzende Dokumentations-/Analyse-Artefakte erstellt]
- [System Analysis Report](docs/.ai-artefacts/system-analysis-report.md)

**Location**: `docs/.ai-artefacts/` (falls anwendbar)
**Total**: [X] Artefakte erstellt (falls vorhanden)

## Nächste Schritte (falls anwendbar)
[Empfehlungen, wenn es spezifische nächste Schritte gibt]
```

## 2. Mode Drift Correction Logic

### 3-Step Streamlined Correction Process

**Execute before any use of `new_task` or `switch_mode`:**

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

### Similarity Score Calculation

```yaml
similarity_metrics:
  mode_match_score:
    formula: "current_mode == template_mode ? 1.0 : 0.0"
    weight: 0.6
    
  task_context_similarity:
    formula: "jaccard_similarity(current_keywords, template_keywords)"
    calculation: "intersection_size / union_size"
    weight: 0.4
    
  combined_similarity_score:
    formula: "(mode_match_score * 0.6) + (task_context_similarity * 0.4)"
    correction_threshold: 0.8
    
  keyword_extraction:
    method: "extract_nouns_and_verbs_from_task_description"
    preprocessing: "lowercase, remove_stopwords, stem"
    min_keywords: 3
```

### Decision Matrix

```yaml
mode_drift_correction_decisions:
  case_1_mode_drift:
    trigger: "current_mode != template_mode"
    condition: "template_mode_exists AND similarity_score >= 0.8"
    action: "switch_mode"
    priority: "P1_SYSTEM_INTEGRITY"
    
  case_2_legitimate_delegation:
    trigger: "new_expertise_required"
    condition: "current_mode == template_mode OR similarity_score < 0.8"
    action: "new_task"
    priority: "P2_TASK_CONTINUITY"
    
  case_3_complex_fallback:
    trigger: "correction_failed OR ambiguous_case"
    condition: "default_fallback"
    action: "new_task(mode='orchestrator')"
    priority: "P2_TASK_CONTINUITY"
```

### Circuit Breaker Protection

```yaml
drift_correction_circuit_breaker:
  max_attempts: 2
  cooldown_period: "1_minute"
  
  failure_conditions:
    - correction_attempts >= 2
    - repeated_mode_switching
    
  recovery_actions:
    - escalate_to_team_lead: "new_task(mode='orchestrator')"
    - reset_counter_on_success: true
    - log_correction_metrics: true
```

## 3. Performance Metrics

### Essential Metrics

```yaml
essential_metrics:
  correction_success_rate:
    formula: "successful_corrections / total_correction_attempts"
    target: ">= 0.9"
    
  false_positive_rate:
    formula: "unnecessary_corrections / total_corrections"
    target: "<= 0.1"
    
  average_correction_time:
    measurement: "time_from_detection_to_completion"
    target: "< 5_seconds"
    
  user_satisfaction:
    measurement: "binary_feedback_after_correction"
    collection: "optional_user_rating"
```

### Handover Quality Validation

```yaml
handover_quality_validation:
  context_completeness_score: ">= 0.8"
  autonomous_execution_probability: ">= 0.9"
  mode_capability_match: ">= 0.7"
  correction_success_prediction: ">= 0.6"
```

## 4. Enhanced Pre-Handover Checklist

**Integration with Existing Handover Process:**

- [ ] **Performance Check**: Skip if recent successful correction (< 2 minutes)
- [ ] **Mode Drift Check**: Execute optimized drift detection algorithm
- [ ] **Circuit Breaker Validation**: Verify correction attempts < 3 per session
- [ ] **Correction Decision**: Apply decision matrix if drift detected
- [ ] **Fallback Strategy**: Select appropriate strategy if correction fails
- [ ] Target mode specified (original, corrected, or fallback)
- [ ] Complete context provided with quality score validation
- [ ] Success criteria defined with measurable outcomes
- [ ] Files list complete and validated
- [ ] Autonomous execution possible with minimal clarification risk
- [ ] **Monitoring**: Log correction attempt and outcome for metrics

## 5. Performance Optimization

### Lightweight Checks

```yaml
performance_optimization:
  lightweight_checks:
    - quick_mode_comparison: "current_mode == template_mode"
    - recent_correction_check: "last_correction_timestamp"
    - user_explicit_request: "bypass_correction_if_user_initiated"
  
  full_validation_triggers:
    - mode_mismatch_detected: true
    - no_recent_corrections: "> 2 minutes"
    - context_complexity_high: "> threshold"
    - previous_correction_failed: true
```

## 6. Handover Patterns

### Sequential (Linear)
**Pattern**: Mode A → Mode B → Mode C
**Usage**: Development workflows (Architect → Code → Review)
**Implementation**: Direct mode transitions with context preservation

### Coordinated Sequential
**Pattern**: Team Lead → Specialist → Team Lead → Next Specialist
**Usage**: Complex projects with continuous quality control
**Implementation**: Central coordination with progressive context building

### Conditional
**Pattern**: Based on results or analysis
**Usage**: Decision-based workflows with branching logic
**Implementation**: Dynamic mode selection based on intermediate results

## 7. Mode-Specific Implementation

### Team Lead Mode Integration

```yaml
team_lead_coordination:
  pattern: "coordinated_sequential"
  workflow: "Team Lead → Specialist → Team Lead → Next Specialist"
  benefits:
    - continuous_project_oversight: true
    - context_accumulation: "progressive_context_building"
    - quality_gates: "milestone_based_validation"
    - stakeholder_alignment: "maintained_throughout"
```

### Specialist Collaboration Patterns

```yaml
specialist_patterns:
  architecture_to_implementation:
    - Technical Architect → Full-Stack Developer
    - Technical Architect → Backend Developer + Frontend Developer

  development_to_quality:
    - Full-Stack Developer → Code Reviewer → QA Engineer
    - Backend Developer → Security Engineer → Code Reviewer

  deployment_pipeline:
    - DevOps Engineer → QA Engineer → Security Engineer
```

## 8. Tool-Beschränkungen und Berechtigungen

**Vollständige Modi-Übersicht mit Tool Groups aus aktueller YAML-Analyse:**

### Standard Team (Core Modes)

**👔 Team Lead (orchestrator)**
```yaml
groups:
- read
- edit
- command
- browser
- mcp

capabilities:
- Unrestricted file access für Projektkoordination
- Complete development und management toolkit
- Browser für E2E Projekt-Validierung
```

**🏛️ Technical Architect (architect)**
```yaml
groups:
- read
- ["edit", {"fileRegex": "\\.(md|txt|yaml|yml|json|xml|puml|drawio|adr|arch)$"}]
- command
- browser
- mcp

capabilities:
- Nur Dokumentation und Architektur-Dateien editierbar
- Vollständiger Lesezugriff für Analyse
- Command und Browser für Systemanalyse
```

**🚀 Full-Stack Developer (code)**
```yaml
groups:
- read
- edit
- command
- browser
- mcp

capabilities:
- Unrestricted file access ohne Beschränkungen
- Complete development toolkit
- Browser testing für E2E Development
```

**👁️ Code Reviewer (code-reviewer)**
```yaml
groups:
- read
- ["edit", {"fileRegex": "\\.(md|txt|review|analysis|report)$"}]
- command
- browser
- mcp

capabilities:
- Read-only access für Review-Zwecke auf Source Code
- Edit access für Review-Dokumentation und Berichte
- Command und Browser für Testing und Analyse
```

**🧪 QA Engineer (qa-engineer)**
```yaml
groups:
- read
- ["edit", {"fileRegex": "\\.(test|spec|md|txt|yaml|yml|json)$"}]
- command
- browser
- mcp

capabilities:
- Tests und Spezifikationen editierbar
- QA-Dokumentation und Konfigurationsdateien
- Command und Browser für umfassende Testing-Workflows
```

**🐛 Debug Specialist (debug)**
```yaml
groups:
- read
- ["edit", {"fileRegex": "\\.(log|debug|md|txt|yaml|yml|json)$"}]
- command
- browser
- mcp

capabilities:
- Debug-Logs und Analyse-Dateien editierbar
- Konfigurationsdateien für Debugging-Tools
- Command für Diagnose-Tools und Browser für Testing
```

**📚 Tech Educator (ask)**
```yaml
groups:
- read
- ["edit", {"fileRegex": "\\.(md|txt|tutorial|guide|example)$"}]
- command
- browser
- mcp

capabilities:
- Bildungsinhalt und Dokumentation editierbar
- Tutorial und Guide-Entwicklung
- Command und Browser für interaktive Beispiele
```

**📝 Documentation Writer (documentation-writer)**
```yaml
groups:
- read
- ["edit", {"fileRegex": "\\.(md|txt|rst|adoc|wiki)$"}]
- command
- browser
- mcp

capabilities:
- Dokumentation und technische Texte editierbar
- Strukturierte Wissensdokumentation
- Command und Browser für Content-Validierung
```

### Specialization Roles (Extended Modes)

**🔧 Backend Developer (backend-developer)**
```yaml
groups:
- read
- ["edit", {"fileRegex": "\\.(js|ts|py|java|go|rs|sql|php|rb|cs|kt|scala)$"}]
- command
- browser
- mcp

capabilities:
- Server-side Programmiersprachen (JS/TS/Python/Java/Go/Rust/etc.)
- Datenbank-Dateien (SQL) und API-Development
- Microservices und Backend-Infrastruktur
```

**🎯 Frontend Developer (frontend-developer)**
```yaml
groups:
- read
- ["edit", {"fileRegex": "\\.(js|ts|jsx|tsx|css|scss|sass|html|vue|svelte|react|astro|php)$"}]
- command
- browser
- mcp

capabilities:
- Frontend-spezifische Dateien (JS/TS/CSS/HTML/Frameworks)
- Browser testing für UI/UX Entwicklung
- Framework-spezifische Entwicklung (React, Vue, Svelte, Astro)
```

**🔄 DevOps Engineer (devops-engineer)**
```yaml
groups:
- read
- ["edit", {"fileRegex": "\\.(yml|yaml|json|sh|bash|dockerfile|tf|hcl|k8s|helm|toml)$"}]
- command
- browser
- mcp

capabilities:
- Infrastructure- und Deployment-Konfigurationen
- CI/CD Pipeline-Entwicklung (YAML/JSON)
- Container und Orchestration (Docker/Kubernetes/Helm)
```

**🔐 Security Engineer (security-engineer)**
```yaml
groups:
- read
- ["edit", {"fileRegex": "\\.(security|audit|policy|md|txt|yaml|yml|json)$"}]
- command
- browser
- mcp

capabilities:
- Sicherheitsdokumentation und Audit-Dateien
- Security policies und Compliance-Dokumentation
- Configuration für Security-Tools
```

**🎨 UX/UI Designer (ux-ui-designer)**
```yaml
groups:
- read
- ["edit", {"fileRegex": "\\.(figma|sketch|psd|css|scss|sass|svg|design|wireframe)$"}]
- command
- browser
- mcp

capabilities:
- Design-Dateien und UI-Styling (CSS/SCSS/SASS)
- Wireframes und Design-Prototyping
- Browser für Design-Validierung und Testing
```

**🔀 Git Specialist (git-specialist)**
```yaml
groups:
- read
- ["edit", {"fileRegex": "\\.(gitignore|gitattributes|md|txt|sh|bash|yml|yaml)$"}]
- command
- browser
- mcp

capabilities:
- Git-Konfiguration und Workflow-Dokumentation
- Branching strategies und Merge-Workflows
- Automation scripts für Git-Operations
```

**✍️ Content Writer (content-writer)**
```yaml
groups:
- read
- ["edit", {"fileRegex": "\\.(md|txt|blog|article|content|copy)$"}]
- command
- browser
- mcp

capabilities:
- Content und Marketing-Materialien
- Blog posts und Technical writing
- SEO-optimierte Texte und Copy-Writing
```

**🏗️ ADR Creator (adr-creator)**
```yaml
groups:
- read
- ["edit", {"fileRegex": "\\.(md|txt|adr)$"}]
- command
- browser
- mcp

capabilities:
- ADR-Dokumentation und Entscheidungsprotokollierung
- Architectural decision records
- Technical decision documentation
```

**💼 Agent Consultant (agent-consultant)**
```yaml
groups:
- read
- ["edit", {"fileRegex": "\\.(md|yaml|yml|json)$"}]
- command
- browser
- mcp

capabilities:
- RooCode Mode-Konfiguration und Dokumentation
- Agent behavior optimization
- Prompt engineering und Workflow-Design
```

## 9. Quality Assurance

### Core Quality Gates
- **≥95% Handover Success Rate**: Standard Workflows müssen Kontext vollständig übertragen
- **≥97% Advanced Success Rate**: Koordinierte sequenzielle Muster mit Team Lead Oversight
- **Zero Information Loss**: Vollständige Kontexterhaltung während Mode-Übergängen
- **Autonomous Execution**: Minimale Nachfragen nach Handover
- **Security Compliance**: 100% Tool Group Compliance-Durchsetzung

### Error Recovery

```markdown
## Handover Failure Report
**Failure Type**: [Context Incomplete/Tool Restriction/Dependency Missing]
**Missing Information**: [Spezifische identifizierte Lücken]
**Recommended Actions**: [Schritte zur Lösung]
**Alternative Mode**: [Falls anderer Mode geeigneter ist]
```

### Security Integration
- **Input Validation Success**: ≥99% aller Handover-Parameter erfolgreich validiert
- **Prompt Injection Detection**: ≥95% Erkennungsrate bei Adversarial Patterns
- **Circuit Breaker Effectiveness**: ≥95% erfolgreiche System-Überlastungsverhinderung

## 10. Implementierungsbeispiele

### Basis Handover-Beispiel

```xml
<new_task>
<mode>code</mode>
<message>
# Aufgabe
Implementierung Benutzer-Authentifizierungssystem

**Mode**: code

## Kontext
Entwicklung einer Webanwendung, die sichere Benutzeranmeldung und Registrierungsfunktionalität erfordert.

## Dateien
- [`src/auth/`](src/auth/) - Authentifizierungs-Modul-Verzeichnis zu erstellen
- [`src/models/user.js`](src/models/user.js) - Benutzer-Model zu implementieren

## Erwartete Ergebnisse
Vollständiges Authentifizierungssystem mit Anmeldung, Registrierung und Session-Management

## Erfolgskriterien
- Benutzer können sich mit E-Mail/Passwort registrieren
- Benutzer können sich sicher anmelden
- Sessions werden ordnungsgemäß verwaltet
- Passwort-Hashing implementiert

## Einschränkungen
- Verwendung bcrypt für Passwort-Hashing
- JWT für Session-Management implementieren
- Security Best Practices befolgen
</message>
</new_task>
```

### Mode Drift Correction Beispiel

```yaml
# Szenario: Benutzer fragte nach Frontend Developer, aktuell aber in Code Mode
drift_detection:
  current_mode: "code"
  requested_mode: "frontend-developer"
  similarity_score: 0.95
  
correction_action:
  step: "step_2_mode_correction"
  action: "switch_mode"
  target: "frontend-developer"
  reason: "Spezifische Frontend-Expertise erforderlich"
```

## 11. Monitoring und kontinuierliche Verbesserung

### Wöchentlicher Review-Zyklus

```yaml
weekly_optimization:
  metrics_analysis:
    - handover_success_rates: trend_analysis
    - context_quality_scores: improvement_tracking
    - efficiency_metrics: bottleneck_identification
    - drift_correction_accuracy: false_positive_reduction
    - security_compliance: tool_group_enforcement_rate
  
  improvement_actions:
    - template_refinements: based_on_failure_patterns
    - drift_detection_tuning: based_on_accuracy_metrics
    - performance_optimization: based_on_timing_analysis
    - security_enhancement: based_on_threat_analysis
```

### Monatlicher strategischer Review

```yaml
monthly_review:
  pattern_effectiveness:
    - most_successful_patterns: identification_and_promotion
    - problematic_patterns: root_cause_analysis
    - emerging_patterns: evaluation_and_standardization
    - security_patterns: threat_model_updates
  
  system_optimization:
    - mode_specialization_effectiveness: assessment
    - cross_mode_collaboration: improvement_opportunities
    - drift_correction_performance: algorithm_refinement
    - security_framework_evolution: continuous_enhancement
```

### Artifact Management
**Artefakt-Speicherung**: Alle ergänzenden Dokumentations-/Analyse-Artefakte werden in `docs/.ai-artefacts/` mit URL-sicheren Dateinamen gespeichert, wenn erstellt.

**Performance-Optimierung**:
- **Lightweight Checks**: Schnelle Mode-Vergleiche für Performance
- **Full Validation Triggers**: Vollständige Validierung nur bei Bedarf
- **Circuit Breaker Integration**: Automatische Eskalation bei System-Überlastung

---

**Diese Implementation basiert auf dem aktuellen vereinfachten Ansatz aus [`global-instructions.md`](../global-instructions.md) und fokussiert auf praktische, effiziente Handover-Ausführung mit intelligenter Mode Drift Correction.**

**Wichtige Verbesserungen gegenüber der vorherigen Implementation:**
- Streamlined 3-Schritt Mode Drift Correction
- Vereinfachte Handover Templates mit deutscher Lokalisierung
- Performance-optimierte Validierung
- Praktische Quality-Metriken (≥95% Success Rate)
- Circuit Breaker Protection mit 2-Versuch-Limit
- Umfassende Monitoring Integration
- Vollständige Tool Groups für alle Modi
- Security Framework Integration
- Artifact Management in docs/.ai-artefacts/