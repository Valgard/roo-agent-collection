# Handover Templates - RooCode System

Diese Dokumentation beschreibt die aktuelle Template-Struktur für die Aufgabendelegation zwischen RooCode Modi, basierend auf der aktuellen Implementation in [`global-instructions.md`](../../global-instructions.md) und den YAML-Mode-Definitionen.

## 1. Aktuelle Handover Templates

Das RooCode Handover System verwendet strukturierte Templates für alle `new_task` Delegationen mit integrierter Mode Drift Correction Logic.

### Handover Template

**Template-Struktur für Aufgabendelegation:**

*Hinweis: Dieses Template ist auf Englisch definiert, muss aber in die Benutzerkommunikationssprache (Deutsch) übersetzt werden, wenn es verwendet wird.*

```markdown
# Aufgabe
[Spezifische, umsetzbare einzeilige Beschreibung]

**Modus**: [Ziel-Modus-Name (slug) - erforderlich für new_task]

## Kontext
[Wesentlicher Hintergrund - prägnante Zusammenfassung]

## Dateien (falls vorhanden)
[Nur Dateien, die für DIESE spezifische Aufgabe benötigt werden]
- [`pfad/zur/datei.ext`](pfad/zur/datei.ext) - Zweck und Relevanz

## Erwartete Ergebnisse
[Messbare Lieferung - direkte Dateimodifikation oder Artefakt je nach Bedarf]

## Erfolgskriterien
[Binäre Pass/Fail-Kriterien]

## Beschränkungen (falls vorhanden)
[Nur kritische Einschränkungen]
- Tool-Beschränkungen: [Falls vorhanden]
- Abhängigkeiten: [Falls blockierend]
```

### Result Template

**Alle Modi MÜSSEN dieses Template für `attempt_completion` verwenden:**

*Hinweis: Dieses Template ist auf Englisch definiert, muss aber in die Benutzerkommunikationssprache (Deutsch) übersetzt werden, wenn es verwendet wird.*

```markdown
# Aufgaben Ergebnisse
[Aufgaben-Zusammenfassung]

**Status**: [Status der Aufgabe]
**Qualität**: [Selbstbewertung: Excellent/Good/Satisfactory/Needs Improvement/Poor]

## Ergebnisse (falls vorhanden)
[Was erstellt/modifiziert wurde]
- [`pfad/zur/datei.ext`](pfad/zur/datei.ext) - [Zweck und Änderungen]

## Artefakte (falls vorhanden)
[Nur ergänzende Dokumentations-/Analyse-Artefakte erstellt]
- [System Analyse Bericht](docs/.ai-artefacts/system-analysis-report.md)

**Speicherort**: `docs/.ai-artefacts/` (falls zutreffend)
**Gesamt**: [X] Artefakte erstellt (falls vorhanden)

## Nächste Schritte (falls zutreffend)
[Empfehlungen, wenn es spezifische nächste Schritte gibt]
```

## 2. Template Richtlinien

### Kernprinzipien

- **Mode Drift Correction Integration**: Automatische Erkennung und Korrektur von Mode-Abweichungen vor jeder Handover
- **Autonome Ausführung**: Template muss vollständig autonome Ausführung mit minimalen Rückfragen ermöglichen
- **Context Completeness**: Vollständige Kontextübertragung mit Quality Score Validation (≥0.8)
- **Tool Groups Compliance**: Berücksichtigung mode-spezifischer Tool-Beschränkungen aus YAML-Konfigurationen
- **Performance Optimization**: Circuit Breaker Integration und Performance-Metriken

### Template Validierung mit Mode Drift Correction

**Enhanced Pre-Handover Checklist:**
- [ ] **Performance Check**: Überspringe bei erfolgreicher Korrektur innerhalb 2 Minuten
- [ ] **Mode Drift Check**: Führe optimierten Drift Detection Algorithmus aus
- [ ] **Circuit Breaker Validation**: Verifikation dass Korrekturversuche < 3 pro Session
- [ ] **Correction Decision**: Anwendung der Decision Matrix falls Drift erkannt
- [ ] **Fallback Strategy**: Auswahl geeigneter Strategie bei Korrekturfehlern
- [ ] Ziel-Modus spezifiziert (original, korrigiert oder Fallback)
- [ ] Vollständiger Kontext mit Quality Score Validation bereitgestellt
- [ ] Erfolgskriterien mit messbaren Ergebnissen definiert
- [ ] Dateiliste vollständig und validiert
- [ ] Autonome Ausführung mit minimalem Klarstellungsrisiko möglich
- [ ] **Monitoring**: Protokollierung des Korrekturversuchs und Ergebnisses

### Qualitätsbewertungsskala (1-5)

- **5 - Excellent**: Aufgabe perfekt abgeschlossen, übertrifft Anforderungen, produktionsbereit
- **4 - Good**: Aufgabe erfolgreich abgeschlossen, erfüllt alle Anforderungen, kleinere Optimierungen möglich
- **3 - Satisfactory**: Aufgabe angemessen abgeschlossen, erfüllt Kernanforderungen, einige Verbesserungen empfohlen
- **2 - Needs Improvement**: Aufgabe mit erheblichen Problemen abgeschlossen, Überarbeitung vor Akzeptierung erforderlich
- **1 - Poor**: Aufgabe unvollständig oder mit schwerwiegenden Fehlern, erhebliche Nacharbeit erforderlich

## 3. Mode-spezifische Tool Groups und Template-Anpassungen

### Standard Team (Core Modes)

**👔 Team Lead (orchestrator):**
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

template_extensions:
  delegation_context: "Vollständige Projektübersicht mit Zeitplänen"
  resource_allocation: "Team-Ressourcen und Abhängigkeiten"
  quality_gates: "Milestone-basierte Validierungen"
```

**🏛️ Technical Architect:**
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

template_extensions:
  technical_context: "Systemarchitektur und Designprinzipien"
  scalability_requirements: "Performance und Lastanforderungen"
  integration_points: "API-Design und Service-Boundaries"
```

**🚀 Full-Stack Developer:**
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

template_extensions:
  tech_stack: "Programmiersprachen und Framework-Versionen"
  testing_requirements: "Unit/Integration/E2E Test-Spezifikationen"
  deployment_context: "Build und Deployment-Konfigurationen"
```

**👁️ Code Reviewer:**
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

template_extensions:
  review_scope: "Code-Qualitätsbewertung und Sicherheitsüberprüfung"
  quality_criteria: "Zu validierende Quality Gates und Standards"
  review_deliverables: "Review-Reports und Verbesserungsempfehlungen"
```

**🧪 QA Engineer:**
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

template_extensions:
  testing_strategy: "Unit/Integration/E2E Test-Planung"
  quality_metrics: "Coverage, Performance und Compliance-Ziele"
  automation_requirements: "CI/CD Integration und Test-Pipeline"
```

**🐛 Debug Specialist:**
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

template_extensions:
  problem_description: "Detaillierte Fehlerbeschreibung und Reproduktionssteps"
  diagnostic_context: "Log-Dateien und System-State Informationen"
  resolution_scope: "Expected fix scope und Impact-Analyse"
```

**📚 Tech Educator:**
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

template_extensions:
  educational_objectives: "Learning goals und Target audience"
  complexity_level: "Beginner/Intermediate/Advanced Content-Level"
  interactive_elements: "Code-Beispiele und praktische Übungen"
```

**📝 Documentation Writer:**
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

template_extensions:
  documentation_scope: "API docs, User guides, Technical specifications"
  audience_target: "Developers, End-users, System administrators"
  maintenance_requirements: "Update cycles und Version-Management"
```

### Specialization Roles (Extended Modes)

**🎯 Frontend Developer:**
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

template_extensions:
  ui_requirements: "Design specifications und User Experience goals"
  framework_context: "React/Vue/Svelte/Astro specific requirements"
  responsive_design: "Mobile-first und Cross-browser compatibility"
```

**🔧 Backend Developer:**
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

template_extensions:
  api_specifications: "REST/GraphQL API design und Endpoints"
  database_requirements: "Schema design und Performance-Optimierung"
  scalability_context: "Load handling und Caching strategies"
```

**🔄 DevOps Engineer:**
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

template_extensions:
  infrastructure_scope: "Cloud provider, Container orchestration, Networking"
  deployment_strategy: "Blue-green, Rolling updates, Canary deployments"
  monitoring_requirements: "Logging, Metrics, Alerting setup"
```

**🔐 Security Engineer:**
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

template_extensions:
  security_scope: "OWASP compliance, Penetration testing, Vulnerability assessment"
  compliance_requirements: "GDPR, SOX, PCI-DSS, Industry-specific regulations"
  threat_modeling: "Risk assessment und Mitigation strategies"
```

**🎨 UX/UI Designer:**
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

template_extensions:
  design_requirements: "User personas, Design system, Accessibility guidelines"
  prototype_scope: "Wireframes, Mockups, Interactive prototypes"
  usability_testing: "User testing plans und Feedback integration"
```

**🔀 Git Specialist:**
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

template_extensions:
  workflow_strategy: "Gitflow, Feature branching, Trunk-based development"
  automation_scope: "Hooks, Actions, Semantic versioning"
  collaboration_requirements: "Code review processes, Merge policies"
```

**✍️ Content Writer:**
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

template_extensions:
  content_strategy: "Target audience, SEO keywords, Content pillars"
  publication_scope: "Blog posts, Technical articles, Marketing copy"
  seo_requirements: "Keyword research, Meta descriptions, Content optimization"
```


## 4. Handover Patterns mit Mode Drift Correction

### Sequential (Linear): Modus A → Modus B → Modus C
- **Verwendung**: Entwicklungs-Workflows (Architect → Code → Review)
- **Mode Drift Integration**: Automatische Überprüfung vor jeder Übergabe
- **Performance**: Optimiert durch Circuit Breaker Protection

### Coordinated Sequential: Team Lead → Spezialist → Team Lead → Nächster Spezialist
- **Verwendung**: Komplexe Projekte mit kontinuierlicher Qualitätskontrolle
- **Mode Drift Integration**: Enhanced Pre-Handover Checklist bei jedem Schritt
- **Benefits**:
  - Progressive Context Building
  - Milestone-based Validation
  - Maintained Stakeholder Alignment

### Conditional: Basierend auf Ergebnissen oder Analysen
- **Verwendung**: Entscheidungsbasierte Workflows mit Branching Logic
- **Mode Drift Integration**: Decision Matrix für intelligente Mode-Auswahl
- **Fallback**: Automatische Eskalation zu Team Lead bei Unklarheiten

### Team-Specific Patterns mit Performance-Optimierung

**Team Lead Coordination:**
```yaml
team_lead_coordination:
  pattern: "coordinated_sequential"
  workflow: "Team Lead → Specialist → Team Lead → Next Specialist"
  benefits:
    - continuous_project_oversight: true
    - context_accumulation: "progressive_context_building"
    - quality_gates: "milestone_based_validation"
    - stakeholder_alignment: "maintained_throughout"
  performance_metrics:
    - handover_success_rate: ">= 0.95"
    - context_quality_score: ">= 0.8"
```

**Specialist Collaboration Patterns:**
- **Architecture to Implementation**: Technical Architect → Full-Stack/Backend/Frontend Developer
- **Development to Quality**: Developer → Code Reviewer → QA Engineer
- **Deployment Pipeline**: DevOps Engineer → QA Engineer → Security Engineer

## 5. Mode Drift Correction Logic Integration

### Streamlined 3-Schritt-Prozess

**1. Quick Check**: Verifikation ob aktueller Modus dem Template-Modus entspricht
```yaml
step_1_quick_check:
  condition: "current_mode == handover_template.mode"
  action: "continue_with_new_task"
  reason: "Mode already matches - no correction needed"
```

**2. Mode Correction**: Rückwechsel zum ursprünglich angeforderten Modus falls erforderlich
```yaml
step_2_mode_correction:
  condition: "current_mode != handover_template.mode AND template_mode_valid"
  action: "switch_mode"
  reason: "Return to originally requested mode"
  context_preservation: "automatic"
```

**3. Fallback Strategy**: Eskalation zu Team Lead bei Korrekturfehlern
```yaml
step_3_fallback:
  condition: "correction_failed OR template_mode_invalid"
  action: "new_task(mode='orchestrator')"
  reason: "Escalate to Team Lead for coordination"
  context_transfer: "explicit_handover_template"
```

### Performance-Metriken
- **Correction Success Rate**: ≥ 0.9
- **False Positive Rate**: ≤ 0.1
- **Average Correction Time**: < 5 Sekunden
- **User Satisfaction**: Binary Feedback Collection

### Circuit Breaker Integration
- **Max Attempts**: 2 Korrekturversuche pro Session
- **Cooldown Period**: 1 Minute zwischen Versuchen
- **Recovery Actions**: Automatische Eskalation zu Team Lead

## 6. Error Handling mit automatischer Recovery

### Handover Error Template

**Strukturierte Fehlerberichterstattung:**

```markdown
## Handover Failure Report
**Failure Type**: [Context Incomplete/Tool Restriction/Dependency Missing/Mode Drift Correction Failed]
**Missing Information**: [Spezifische Lücken identifiziert]
**Mode Drift Status**: [Detected/Correction Attempted/Circuit Breaker Triggered]
**Recommended Actions**: [Schritte zur Lösung]
**Alternative Mode**: [Falls anderer Modus geeigneter]
**Escalation Path**: [Automatische Eskalation zu Team Lead wenn erforderlich]
```

### Recovery Process mit Performance-Optimierung

1. **Assess Error**: Root Cause Analysis mit Mode Drift Detection
2. **Circuit Breaker Check**: Validierung dass max. 2 Korrekturversuche nicht überschritten
3. **Gather Missing Information**: Context Completeness Score ≥ 0.8 sicherstellen
4. **Mode Drift Correction**: Streamlined 3-Schritt-Prozess anwenden
5. **Validate Completeness**: Enhanced Pre-Handover Checklist verwenden
6. **Repeat Handover**: Mit vollständigem Kontext und Quality Score Validation
7. **Monitor Success**: Performance-Metriken protokollieren

**Automatic Escalation Triggers:**
- Context Quality Score < 0.8 nach 2 Versuchen
- Tool Restriction Violations bei mehreren Operationen
- Circuit Breaker aktiviert (≥3 Korrekturversuche)
- Mode Drift Correction fehlgeschlagen

## 7. Performance Metrics mit Quality Gates Integration

### Success Indicators mit aktuellen Zielen

- **Handover Success Rate**: ≥ 95% für Standard-Workflows (aktueller Standard)
- **Context Completeness Score**: ≥ 0.8 für autonome Ausführung (Quality Gate)
- **Autonomous Execution Probability**: ≥ 0.9 ohne zusätzliche Rückfragen
- **Mode Drift Correction Success**: ≥ 0.9 erfolgreiche Korrekturen
- **Quality Consistency**: ≥ 95% konsistente Qualitätsstandards
- **Circuit Breaker Efficiency**: < 0.1 False Positive Rate
- **Average Correction Time**: < 5 Sekunden pro Korrektur

### Quality Assurance Dashboard

**Handover Performance Report:**
```markdown
## Handover Performance Report
**Handover Success**: [Yes/No]
**Context Quality Score**: [0.0-1.0] (Target: ≥ 0.8)
**Mode Drift Detected**: [Yes/No/Correction Applied]
**Circuit Breaker Status**: [Active/Inactive/Cooldown]
**Execution Efficiency**: [Excellent/Good/Needs Improvement]
**Artifact Management**: [Complete/Partial/Missing]
**Performance Metrics**:
- Correction Success Rate: [0.0-1.0]
- False Positive Rate: [0.0-1.0]
- Average Correction Time: [seconds]
**Lessons Learned**: [Spezifische Verbesserungen für zukünftige Handovers]
```

**Error Recovery Report:**
```markdown
## Handover Failure Recovery Report
**Original Failure Type**: [Context Incomplete/Tool Restriction/Dependency Missing]
**Mode Drift Analysis**: [Detected/Corrected/Failed]
**Recovery Actions Taken**: [Detaillierte Schritte]
**Recovery Success**: [Yes/No/Partial]
**Final Resolution**: [Successful Handover/Escalated to Team Lead/Alternative Mode Used]
**Context Quality Improvement**: [Before: X.X → After: X.X]
**Monitoring Outcome**: [Performance-Metriken nach Recovery]
```

### Zero-Code + Prompt-Engineering Monitoring Integration

**Automated Monitoring Capabilities:**
- **Real-time Performance Tracking**: Mode Drift Correction Metriken
- **Quality Score Analytics**: Context Completeness Trends
- **Circuit Breaker Monitoring**: Eskalationsmuster und Recovery-Zeiten
- **Tool Restriction Analytics**: Compliance und Violation-Patterns
- **Handover Chain Analysis**: End-to-End Workflow Performance

---

*Diese Template-Dokumentation spiegelt die aktuelle Implementation im RooCode Handover System wider, mit Fokus auf Mode Drift Correction, Performance-Optimierung und automatischer Quality Gate Integration basierend auf der Zero-Code + Prompt-Engineering Architecture.*