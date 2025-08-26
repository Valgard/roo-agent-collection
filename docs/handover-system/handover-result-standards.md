# Handover Result Standards für RooCode Modi

## 1. Standard Result Template

Alle Modi MÜSSEN diese standardisierte Result-Template für [`attempt_completion`](attempt_completion) verwenden:

```markdown
# Aufgaben-Ergebnis
[Aufgaben-Zusammenfassung - konkrete Beschreibung dessen, was erreicht wurde]

**Status**: [Abgeschlossen/Teilweise Abgeschlossen/Fehlgeschlagen]
**Qualität**: [Selbsteinschätzung: Excellent/Good/Satisfactory/Needs Improvement/Poor]

## Ergebnisse (falls vorhanden)
[Was erstellt/modifiziert wurde]
- [`pfad/zur/datei.ext`](pfad/zur/datei.ext) - [Zweck und Änderungen]

## Artefakte (falls vorhanden)
[Nur zusätzliche Dokumentations-/Analyse-Artefakte erstellt]
- [System-Analyse-Bericht](docs/.ai-artefacts/system-analyse-bericht.md)

**Speicherort**: `docs/.ai-artefacts/` (falls zutreffend)
**Gesamt**: [X] Artefakte erstellt (falls vorhanden)

## Nächste Schritte (falls zutreffend)
[Empfehlungen, wenn es spezifische nächste Schritte gibt]
```

### Template-Nutzungsrichtlinien

**Erforderliche Abschnitte:**
- **Aufgaben-Ergebnis**: Einzeilige Zusammenfassung dessen, was erreicht wurde
- **Status**: Klarer Abschlussstatus (Abgeschlossen/Teilweise Abgeschlossen/Fehlgeschlagen)
- **Qualität**: Selbsteinschätzung unter Verwendung der Standard-Qualitätsskala

**Bedingte Abschnitte:**
- **Ergebnisse**: Einschließen, wenn Dateien erstellt oder modifiziert wurden
- **Artefakte**: Einschließen, wenn zusätzliche Dokumentation erstellt wurde
- **Nächste Schritte**: Einschließen, wenn es spezifische Empfehlungen für die Fortsetzung gibt

**Datei-Referenzen:**
- Verwende anklickbare Markdown-Links: [`dateiname.ext`](pfad/zur/dateiname.ext)
- Zweck und Änderungen für jede Datei einschließen
- Artefakte in `docs/.ai-artefacts/`-Verzeichnis speichern mit URL-sicheren Dateinamen

## 2. Qualitätsbewertungsskala

### Quality Score Definition (1-5 Skala)

**5-Punkte-Skala:**
- **Excellent (5)**: Aufgabe perfekt abgeschlossen, übertrifft Anforderungen, produktionsreif
- **Good (4)**: Aufgabe erfolgreich abgeschlossen, erfüllt alle Anforderungen, kleinere Optimierungen möglich
- **Satisfactory (3)**: Aufgabe angemessen abgeschlossen, erfüllt Kernanforderungen, einige Verbesserungen empfohlen
- **Needs Improvement (2)**: Aufgabe mit erheblichen Problemen abgeschlossen, benötigt Überarbeitung vor Akzeptanz
- **Poor (1)**: Aufgabe unvollständig oder mit größeren Fehlern, erhebliche Überarbeitung erforderlich

### Selbstbewertungskriterien

**Qualitätsfaktoren:**
- **Vollständigkeit**: Alle angeforderten Lieferungen bereitgestellt
- **Genauigkeit**: Implementation erfüllt spezifizierte Anforderungen
- **Funktionalität**: Alle Features funktionieren wie beabsichtigt
- **Dokumentation**: Angemessene Erklärung und Kontext bereitgestellt
- **Wartbarkeit**: Code/Lösung ist lesbar und nachhaltig
- **Sicherheit**: OWASP-Compliance und Security Framework Integration

**Bewertungsrichtlinien:**
- Ehrlich und objektiv in der Selbstevaluation sein
- Sowohl unmittelbare Funktionalität als auch Langzeit-Wartbarkeit berücksichtigen
- Bekannte Probleme oder Einschränkungen berücksichtigen
- Begründung für Qualitätsbewertung einschließen, wenn relevant
- Performance-Metriken berücksichtigen (≥95% Success Rate Standard)

## 3. Mode-spezifische Result Standards

### Standard Team (Core Modes)

#### Code Implementation Modi
**Für Modi: [`code`](code), [`backend-developer`](backend-developer), [`frontend-developer`](frontend-developer)**

**Tool Groups**: `read`, `edit`, `command`, `browser`, `mcp`
**File Restrictions**:
- **Full-Stack Developer** (`code`): Vollzugriff auf alle Projektdateien
- **Backend Developer**: Server-seitige Dateien (`.py$`, `.js$`, `.ts$`, `.go$`, `.java$`, `.sql$`, etc.)
- **Frontend Developer**: Client-seitige Dateien (`.jsx?$`, `.tsx?$`, `.vue$`, `.svelte$`, `.astro$`, `.php$`, `.css$`, `.scss$`, `.html$`)

**Erforderliche Ergebnisse:**
- Alle Quellcode-Dateien erstellt/modifiziert
- Test-Dateien wenn zutreffend
- Konfigurationsdateien wenn geändert
- Dokumentations-Updates wenn benötigt
- Security-Validierung implementiert

**Qualitätskriterien:**
- Code kompiliert/läuft ohne Fehler
- Grundfunktionalität verifiziert
- Folgt Coding-Standards und Security Framework
- Enthält notwendige Fehlerbehandlung
- Performance-Optimierung wo anwendbar

#### Architecture und Design Modi
**Für Modi: [`architect`](architect), [`ux-ui-designer`](ux-ui-designer)**

**Tool Groups**: `read`, `command`, `mcp` (editieren auf `.md$` beschränkt)
**File Restrictions**: Architecture-Modi begrenzt auf Markdown-Dateien

**Erforderliche Ergebnisse:**
- Design-Dokumente oder Diagramme
- Entscheidungsrationale-Dokumentation
- Implementierungsanweisungen
- Architektonische Einschränkungen identifiziert
- Security Architecture berücksichtigt

**Qualitätskriterien:**
- Klare, umsetzbare Design-Spezifikationen
- Rationale für wichtige Entscheidungen bereitgestellt
- Berücksichtigt Skalierbarkeit und Wartbarkeit
- Adressiert identifizierte Anforderungen
- Security-Compliance validiert

#### Review und Quality Modi
**Für Modi: [`code-reviewer`](code-reviewer), [`qa-engineer`](qa-engineer)**

**Tool Groups**:
- **Code Reviewer**: `read`, `command`, `mcp` (kann alle Dateien lesen, aber nicht editieren)
- **QA Engineer**: `read`, `edit`, `command`, `mcp` (kann Test-Dateien und Konfigurationsdateien editieren)
**File Restrictions**:
- **Code Reviewer**: Nur Lese-Zugriff, keine Edit-Berechtigung für Review-Zwecke
- **QA Engineer**: Edit-Zugriff auf Test-Dateien (`.test.`, `.spec.`, `test/`, `spec/`, etc.)

**Erforderliche Ergebnisse:**
- Bewertungsbericht oder Feedback
- Identifizierte Probleme mit Schweregrad-Levels
- Empfehlungen für Verbesserungen
- Genehmigung/Ablehnung-Entscheidung mit Rationale
- Security-Audit-Ergebnisse

**Qualitätskriterien:**
- Gründliche Analyse des überprüften Materials
- Klares, umsetzbares Feedback bereitgestellt
- Risikobewertung enthalten
- Standards-Compliance verifiziert
- Security Framework Integration

### Specialization Roles (Extended Modes)

#### DevOps und Infrastructure Modi
**Für Modi: [`devops-engineer`](devops-engineer), [`security-engineer`](security-engineer)**

**Tool Groups**: `read`, `edit`, `command`, `mcp` mit erweiterten System-Berechtigungen
**File Restrictions**: Infrastructure-spezifische Dateimuster

**Erforderliche Ergebnisse:**
- Infrastructure-Konfiguration
- Deployment-Pipelines
- Monitoring und Logging Setup
- Security-Konfiguration
- Automatisierte Test-Integration

**Qualitätskriterien:**
- Infrastructure as Code implementiert
- CI/CD-Pipeline funktional
- Security-Standards erfüllt
- Performance-Monitoring eingerichtet
- Disaster Recovery berücksichtigt

#### Content und Documentation Modi
**Für Modi: [`content-writer`](content-writer), [`documentation-writer`](documentation-writer), [`git-specialist`](git-specialist)**

**Tool Groups**: `read`, `edit`, `command` mit content-spezifischen Tools
**File Restrictions**: Content-spezifische Dateimuster

**Erforderliche Ergebnisse:**
- Technische Dokumentation
- User Guides
- API-Dokumentation
- Git-Workflow-Dokumentation
- SEO-optimierter Content

**Qualitätskriterien:**
- Klare, verständliche Dokumentation
- Vollständige API-Abdeckung
- Benutzerfreundliche Anleitungen
- Git-Standards dokumentiert
- Content-Qualität validiert

#### Team Lead und Coordination
**Für Modi: [`orchestrator`](orchestrator), [`debug`](debug), [`ask`](ask)**

**Tool Groups**:
- **Team Lead (orchestrator)**: `read`, `edit`, `command`, `browser`, `mcp` - Vollzugriff auf alle Tools
- **Debug Specialist**: `read`, `command`, `mcp` (fokussiert auf Diagnose-Tools)
- **Tech Educator**: `read`, `command`, `mcp` (für Erklärungen und Analysen)
**File Restrictions**:
- **Team Lead**: Keine Beschränkungen - vollständige Projektübersicht
- **Debug Specialist**: Vollzugriff auf Projektdateien für Debugging
- **Tech Educator**: Vollzugriff für Lern- und Erklärungszwecke

**Erforderliche Ergebnisse:**
- Koordinations-Zusammenfassung
- Task-Delegations-Entscheidungen
- Fortschritts-Bewertung
- Nächste Phase-Planung
- Quality Gates Integration

**Qualitätskriterien:**
- Vollständiger Projektkontext erhalten
- Klare Delegation mit ordnungsgemäßer Übergabe
- Stakeholder-Alignment verifiziert
- Risiko-Mitigation adressiert
- Performance-Metriken überwacht (≥95% Handover Success Rate)

## 4. Result Validation Standards

### Mandatory Validation Checks

**Pre-Completion Validation:**
- [ ] Alle angeforderten Lieferungen bereitgestellt
- [ ] Qualitäts-Selbstbewertung ehrlich abgeschlossen
- [ ] Datei-Referenzen enthalten anklickbare Links
- [ ] Artefakte am angemessenen Ort gespeichert (`docs/.ai-artefacts/`)
- [ ] Nächste Schritte identifiziert wenn zutreffend
- [ ] Security Framework Integration validiert
- [ ] Tool Groups Compliance überprüft

**Content Quality Validation:**
- [ ] Aufgaben-Zusammenfassung ist spezifisch und klar
- [ ] Status reflektiert genau das Abschluss-Level
- [ ] Ergebnisse-Abschnitt listet tatsächliche Lieferungen auf
- [ ] Datei-Zwecke und Änderungen erklärt
- [ ] Empfehlungen sind umsetzbar
- [ ] Performance-Standards erfüllt (≥95% Success Rate)

**Template Compliance:**
- [ ] Verwendet standardisierte Result Template Format
- [ ] Alle erforderlichen Abschnitte enthalten
- [ ] Bedingte Abschnitte angemessen verwendet
- [ ] Markdown-Formatierung korrekt
- [ ] Professioneller Ton beibehalten
- [ ] Deutsche Lokalisierung für Benutzerkommunikation

### Quality Threshold Requirements

**Minimum Acceptance Criteria:**
- Status muss genau den tatsächlichen Abschluss reflektieren
- Qualitätsbewertung muss "Satisfactory" oder höher sein für Task-Akzeptanz
- Alle primären Lieferungen müssen funktional sein
- Kritische Probleme müssen gelöst oder dokumentiert sein
- Übergabe-Kontext muss vollständig sein für Fortsetzung
- Security Framework Compliance erforderlich

**Escalation Triggers:**
- Qualitätsbewertung von "Poor" erfordert sofortige Eskalation zu Team Lead
- Status "Teilweise Abgeschlossen" erfordert klaren Fortsetzungsplan
- Status "Fehlgeschlagen" erfordert Root-Cause-Analyse und Recovery-Strategie
- Kritische Funktionalitätsprobleme erfordern sofortige Auflösung
- Security-Compliance-Verletzungen erfordern sofortige Eskalation

## 5. Error Handling und Recovery

### Incomplete Results Management

**Partial Completion Handling:**
```markdown
**Status**: Teilweise Abgeschlossen
**Qualität**: [Ehrliche Bewertung der gelieferten Arbeit]

## Abgeschlossene Arbeit
- [Spezifische Errungenschaften mit Datei-Referenzen]
- [Funktionierende Komponenten geliefert]

## Verbleibende Arbeit
- [Klare Spezifikation ausstehender Aufgaben]
- [Abhängigkeiten oder Blocker identifiziert]

## Übergabe-Kontext
[Alle Informationen benötigt für Fortsetzung]

## Mode Drift Correction
[Falls Mode-Korrektur erforderlich war, Dokumentation des Prozesses]
```

**Failure Recovery Protocol:**
```markdown
**Status**: Fehlgeschlagen
**Qualität**: Poor

## Versuchte Arbeit
[Was versucht wurde und warum es fehlgeschlagen ist]

## Aufgetretene Probleme
- [Spezifische technische/Ressourcen-/Anforderungsprobleme]
- [Root-Cause-Analyse wenn möglich]
- [Security-Probleme falls relevant]

## Empfohlene Recovery
- [Alternative Ansätze vorgeschlagen]
- [Ressourcen-/Expertise-Anforderungen identifiziert]
- [Eskalationspfad spezifiziert - typischerweise Team Lead]
- [Circuit Breaker Status falls zutreffend]
```

### Quality Deficiency Resolution

**Quality Improvement Process:**
1. **Problem-Identifikation**: Spezifische Bereiche, die Verbesserung erfordern
2. **Verbesserungsplan**: Detaillierter Ansatz für Qualitätsverbesserung
3. **Timeline-Impact**: Bewertung der Verzögerungsauswirkungen
4. **Stakeholder-Kommunikation**: Transparente Berichterstattung über Qualitätsprobleme
5. **Security Review**: Zusätzliche Sicherheitsvalidierung bei Bedarf

**Recovery Strategies:**
- **Technische Probleme**: Alternative Implementierungsansätze mit Security-Fokus
- **Ressourcen-Einschränkungen**: Eskalation zu angemessener Expertise über Team Lead
- **Anforderungs-Klarheit**: Stakeholder-Engagement für Klarstellung
- **Qualitäts-Standards**: Zusätzliche Review- und Verfeinerungs-Zyklen
- **Security-Issues**: Sofortige Eskalation zu Security Engineer

## 6. Integration mit Handover System

### Result-to-Handover Alignment

**Information Preservation:**
- Result-Ergebnisse werden zu Übergabe-Datei-Referenzen
- Qualitätsbewertung informiert nächste Phase-Planung
- Identifizierte Probleme werden zu Einschränkungen für nachfolgende Aufgaben
- Empfehlungen leiten nächste Phase-Aufgabenformulierung
- Tool Groups Integration sichert Continuation-Capability

**Context Transfer Optimization:**
- Artefakte bieten detaillierte Analyse für komplexe Übergaben
- Nächste Schritte informieren direkt nachfolgende Aufgabenplanung
- Datei-Ergebnisse spezifizieren genau, was für nächste Phase verfügbar ist
- Qualitätsbewertung hilft bei Ziel-Mode-Auswahl
- Mode Drift Correction History für bessere Routing-Entscheidungen

### Mode Drift Correction Integration

**Streamlined Mode Drift Correction Logic:**
```yaml
result_template_integration:
  step_1_quick_check:
    condition: "result_quality >= Satisfactory"
    action: "continue_with_standard_handover"
    reason: "Quality threshold met - standard process"
    
  step_2_quality_escalation:
    condition: "result_quality < Satisfactory"
    action: "escalate_to_team_lead"
    reason: "Quality threshold not met - requires review"
    context_preservation: "full_result_context_transfer"
    
  step_3_security_validation:
    condition: "security_issues_identified"
    action: "escalate_to_security_engineer"
    reason: "Security compliance required"
    context_transfer: "security_focused_handover"
```

**Performance-Metriken Integration:**
- **Result Quality Score**: Durchschnittliche Qualitätsbewertung ≥3.5/5.0
- **Task Completion Rate**: ≥95% erfolgreich abgeschlossene Aufgaben
- **Handover Success Rate**: ≥95% erfolgreiche Context-Transfer
- **Security Compliance Rate**: 100% bei sicherheitskritischen Aufgaben
- **Mode Drift Correction Success**: ≥90% erfolgreiche Korrekturen

### Continuous Improvement

**Result Quality Monitoring:**
- Verfolge Abschlussraten nach Modus und Aufgabentyp
- Überwache Qualitätsbewertungs-Genauigkeit und Trends
- Analysiere häufige Fehler-Muster und Root-Ursachen
- Identifiziere Prozessverbesserungen basierend auf Ergebnissen
- Performance-Dashboard für Stakeholder-Visibility

**Template Evolution:**
- Adaptiere Result-Template basierend auf praktischem Nutzungs-Feedback
- Verfeinere Qualitätskriterien basierend auf tatsächlichen Projekt-Ergebnissen
- Optimiere Artefakt-Organisation für Übergabe-Effizienz
- Verbessere Validierungskriterien basierend auf Fehler-Analyse
- Tool Groups Integration kontinuierlich optimieren

**Security Framework Evolution:**
- Kontinuierliche Verbesserung der Security-Standards
- Integration neuer Security-Tools und Frameworks
- Anpassung an sich ändernde Compliance-Anforderungen
- Proaktive Threat-Detection und Response-Verbesserung

## 7. Performance und Quality Gates

### Circuit Breaker Integration

**Result Quality Circuit Breaker:**
```yaml
result_quality_circuit_breaker:
  max_poor_results: 2
  cooldown_period: "5_minutes"
  
  failure_conditions:
    - consecutive_poor_quality >= 2
    - security_compliance_failure
    - critical_functionality_failure
    
  recovery_actions:
    - escalate_to_team_lead: "automatic"
    - quality_review_required: true
    - additional_testing_mandatory: true
    - security_audit_if_applicable: true
```

**Performance Standards:**
- **Response Time**: Result-Generation innerhalb 30 Sekunden
- **Context Completeness**: ≥95% vollständiger Kontext-Transfer
- **Artifact Quality**: 100% URL-sichere Dateinamen und Pfade
- **Security Compliance**: 100% bei sicherheitskritischen Aufgaben
- **Template Adherence**: 100% Template-Compliance-Rate

### Quality Assurance Integration

**Pre-Result Validation Checklist:**
- [ ] **Performance Check**: Result-Generierung within Standards
- [ ] **Security Check**: Security Framework Compliance validiert
- [ ] **Context Check**: Vollständiger Kontext für autonome Fortsetzung
- [ ] **Quality Score**: Ehrliche und genaue Selbstbewertung
- [ ] **Template Check**: Vollständige Template-Adherence
- [ ] **Tool Groups Check**: Mode-spezifische Restrictions eingehalten
- [ ] **Artifact Management**: Ordnungsgemäße Speicherung und Referenzierung

---

**Integration Notes:**
- Result Template definiert in English aber MUSS zur User Communication Sprache übersetzt werden bei Verwendung
- Quality Scale aligned mit globalen Qualitäts-Standards über alle Modi hinweg
- Template-Struktur unterstützt sowohl standalone Task-Completion als auch Handover-Chain-Continuation
- Validierungs-Standards sichern konsistente Qualität bei Beibehaltung praktischer Usability
- Security Framework vollständig integriert in alle Result-Standards
- Performance-Metriken aligned mit ≥95% Success Rate Standard
- Mode Drift Correction Logic vollständig integriert

**RooCode Compatibility**: v3.18+ erforderlich für vollständige Template- und Validierungs-Unterstützung, v3.25.4+ empfohlen für erweiterte Security Framework Integration

**Zero-Code + Prompt-Engineering Integration**: Alle Standards implementiert durch reine YAML-Konfiguration und advanced Prompt Engineering ohne traditionelle Programmierung