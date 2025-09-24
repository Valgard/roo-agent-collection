# RooCode System ToDo-Liste

## P1 - System Integrity (Kritische Systemfunktionalität und Sicherheit)

- **[P1]** 100%ige Template-Compliance für Handover und Result Templates durchsetzen
  - **Problem**: Aktuelle Implementierung in global-instructions.md noch nicht vollständig validiert
  - **Kritische Systemauswirkung**: Inkonsistente Template-Nutzung gefährdet Handover-Qualität und Task-Chain-Integrität
  - **Betroffene Templates**:
    - Handover Template: MUSS für ALL `new_task` operations verwendet werden
    - Result Template: MUSS für ALL `attempt_completion` operations verwendet werden
  - **Konkrete Maßnahmen**:
    - Template-Validierung vor jeder Operation einbauen
    - Automatische Zurückweisung bei Template-Verstößen implementieren
    - Circuit-Breaker für Modi mit wiederholten Template-Verstößen
    - Compliance-Monitoring für alle Handover-Operationen
  - **Erfolgskriterien**:
    - 100% Template-Compliance bei allen Handovers gemessen über 1 Woche
    - Null Template-Struktur-Verletzungen in produktiven Handovers
    - Vollständige Sektion-Completeness in allen Templates
  - **Verknüpfung**: Erweitert bereits implementierte Template-Erzwingung aus P1-Punkt Zeile 13-18
  - **Implementation Priority**: P1 - SYSTEM INTEGRITY (Template-Schutz ist systemkritisch)

- **[P1]** System neigt noch zum Over-Engineering, muss dringend korrigiert werden
  - Kritisch für Systemperformance und Wartbarkeit
  - Beeinträchtigt Benutzerfreundlichkeit und Entwicklungsgeschwindigkeit

- **[P1]** Aufgaben, die das Token-Limit sprengen könnten, sollten in Unteraufgaben (auch im selben Modus) aufgeteilt werden
  - Verhindert Context-Window-Overflow und Systemausfälle
  - Gewährleistet kontinuierliche Systemfunktionalität

- **[P1]** ✅ **IMPLEMENTIERT ABER NOCH NICHT GETESTET** - Handover-Template wird nicht immer genutzt
  - Systemweite Template-Erzwingung in global-instructions.md implementiert
  - Custom Templates in 4 Modi eliminiert und durch Standard-Templates ersetzt
  - Compliance-Enforcement mit Konsequenzen bei Verstößen etabliert
  - Validierungsprozess für Template-Einhaltung definiert
  - **Test erforderlich**: Praktische Validierung der Template-Durchsetzung in realen Handover-Szenarien

- **[P1]** ✅ **IMPLEMENTIERT ABER NOCH NICHT GETESTET** - Wenn der Modus der Aufgabe nicht mehr stimmt, dann soll der Modus wieder auf den korrekten Modus gesetzt werden ohne eine Teilaufgabe erstellt wird
  - Nur wenn der Modus nicht mehr mit der ursprünglichen Anfrage übereinstimmt, soll der Modus zum ursprünglichen Modus gewechselt werden
  - Ansonsten soll die normale Aufgaben-Delegation gelten
  - Kritisch für korrekte Systemfunktion und Aufgabenverarbeitung

- **[P1]** ✅ **IMPLEMENTIERT ABER NOCH NICHT GETESTET** - RooCode bietet keine parallele Verarbeitung an, daher muss das Parallel-Pattern entfernt werden
  - Sequenzielle Verarbeitung ist systembedingt erforderlich
  - Parallel-Pattern-Referenzen in der Dokumentation und Konfiguration entfernen
  - Workflow-Designs auf sequenzielle Abarbeitung umstellen

- **[P1]** ✅ **IMPLEMENTIERT ABER NOCH NICHT GETESTET** - Die User Communication Language sollte die in RooCode eingestellte Sprache sein
  - Kritisch für konsistente Benutzererfahrung
  - Language Guidelines in [`global-instructions.md`](global-instructions.md) flexibel gestaltet - nutzt konfigurierte RooCode-Spracheinstellung
  - Minimale Token-Änderung implementiert, RooCode v3.9.1+ Sprachweiterleitung wird genutzt

- **[P1]** ✅ **GELÖST** - Zwei Modi haben denselben Namen (Sophia); einen der Modi umbenennen
  - Frontend Developer erfolgreich von "Sophia" zu "Maya" umbenannt
  - Tech Educator behält den Namen "Sophia" (thematisch passender)
  - Namenskonflikt vollständig behoben - keine Systemintegrität mehr gefährdet

## P2 - Task Continuity (Aufgabenkontinuität durch ordnungsgemäße Eskalationspfade)

- **[P2]** Prompt für das Komprimieren des Kontextes anpassen
  - Die Original-Aufgabe mit allen Angaben darf nicht entfernt werden
  - Angaben zu Tools dürfen nicht verloren gehen
  - Kritisch für Aufgabenkontinuität und Kontexterhaltung

- **[P2]** Team Lead strukturierte Aufgaben-Parameter-Erfassung
  - **Strukturiertes Interview-System**: Team Lead führt systematische Parameter-Erfassung durch oder delegiert an spezialisierten Modus
  - **Delegationslogik**:
    - Einfache Aufgaben: Direkte Parameter-Erfassung im Team Lead Modus
    - Komplexe Aufgaben: Automatische Delegation an geeigneten Spezialistenmodus basierend auf "When to use"-Kriterien
  - **Erfolgskriterien**:
    - Vollständige Aufgabenbeschreibung mit messbaren Erfolgskriterien erfasst
    - Technische Constraints und Abhängigkeiten identifiziert
    - Scope-Abgrenzung klar definiert
    - Handover-Template mit kompletten Parametern erstellt
  - **Interview-Framework**:
    - Was: Konkrete Deliverables und Funktionalitäten
    - Wie: Technische Implementierungsanforderungen
    - Warum: Geschäftsziele und Erfolgsmessung
    - Wann: Zeitrahmen und Prioritäten
    - Wo: Technische Umgebung und Integration
  - **Handover-Integration**: Strukturierte Parameter werden als vollständige Handover-Templates an Implementierungsmodi übertragen
  - Kritisch für Aufgabenkontinuität und verhindert Missverständnisse in der Task Chain

- **[P2]** ✅ **IMPLEMENTIERT ABER NOCH NICHT GETESTET** - Aufgaben in der Task Chain sollen nicht als completed markiert werden, wenn eine Unteraufgabe erstellt wird
  - Kritisch für korrekte Aufgabenverfolgung und Task-Chain-Integrität
  - Verhindert vorzeitiges Markieren von Aufgaben als abgeschlossen
  - Gewährleistet ordnungsgemäße Workflow-Fortsetzung
  - **Implementation**: Task Chain Management mit [>] Delegated Status, Parent-Child Hierarchie und Chain-of-Thought Protokoll in [`global-instructions.md`](global-instructions.md)
  - **73Token-Optimierung**: Bei vollständiger Funktionalität und Prompt Engineering Guide-Konformität

- **[P2]** ✅ **IMPLEMENTIERT ABER NOCH NICHT GETESTET** - Team Lead Modus Exklusivität und Task Chain Rückgabe
  - **Ein Team Lead Prinzip**: Es darf nur eine offene Aufgabe im Team Lead Modus gleichzeitig geben
  - **Task Chain Rückgabe**: Wenn ein weiterer Team Lead benötigt wird, wird das Problem die komplette Task Chain bis zum ursprünglichen Team Lead zurückgegeben
  - **Koordinationsverantwortung**: Der ursprüngliche Team Lead übernimmt die Koordination und Problemlösung für alle nachgelagerten Team Lead Anforderungen
  - **Regressions-Vermeidung**: Verhindert Team Lead Regressionen durch klare Verantwortungshierarchie in der Task Chain
  - **Endlosschleifen-Schutz**: Maximale Task Chain Tiefe mit automatischer Rückgabe zum ursprünglichen Team Lead bei Überschreitung
  - Kritisch für korrekten Workflow und verhindert Endlosschleifen durch strukturierte Task Chain Verwaltung

- **[P2]** ✅ **IMPLEMENTIERT ABER NOCH NICHT GETESTET** - Den Unteraufgaben sollte die Aufgabe, die die Unteraufgabe erstellt hat, mit übergeben werden (Name und evtl ID)
  - Hier sollte auch die komplette Kette der Aufgaben angegeben werden
  - Der Modus der entsprechenden Aufgabe muss auch mit angegeben werden
  - Damit lässt sich die Aufgabenverarbeitung besser tracken
  - Unteraufgaben können besser entscheiden, ob eine Unteraufgabe erstellt werden muss oder besser einfach die Aufgabe beendet werden sollte und die weitere Verarbeitung den übergeordneten Aufgaben überlassen werden sollte
  - Format: (Modus Name): (Aufgabenname) ((Aufgaben-ID))

## P3 - Mode Boundaries & Quality Gates (Expertenbereiche und Qualitätsstandards)

### Quality Gates (Aufrechterhaltung von Standards und Validierungsanforderungen)

- **[P3]** Bei der Implementierung von Tests, sollte vorher die Implementierung geprüft werden, um den aktuellen Code zu verstehen
  - Tests sollten keine Methoden, Eigenschaften, etc. die es gar nicht gibt testen
  - Ausnahme ist, wenn Test Driven Development genutzt wird
  - Da werden erst die Tests mit den Erwartungen an die Implementierung geschrieben und erst dann die Implementierung an den Test angepasst
  - Kritisch für korrekte Test-Implementierung und Code-Qualität

- **[P3]** Modi sollen nochmals mit dem Agent Consultant überprüft werden, ob sie den Prompt Engineering Guide entsprechen
  - Sicherstellung der Qualitätsstandards und Konsistenz
  - Wichtig für gleichbleibende Qualität aller Modi

- **[P3]** Modi mit Artefakt-Erstellung benötigen Schreibzugriff auf `docs/.ai-artefacts/`
  - **Problem**: Verschiedene Modi können nicht alle erforderlichen Artefakte in `docs/.ai-artefacts/` erstellen
  - **Betroffene Modi**: Documentation Writer, Technical Architect, QA Engineer, Security Engineer, Code Reviewer
  - **Konkrete Blockierung**: Tool-Gruppen-Restrictions verhindern universellen Zugriff auf Artefakt-Verzeichnis
  - **Auswirkung**: Modi müssen alternative Speicherorte verwenden oder Artefakte gar nicht erstellen
  - **Optimale Lösung**: Tool-Gruppen so konfigurieren, dass alle Modi mit Dokumentationsbedarf vollständigen Schreibzugriff auf `docs/.ai-artefacts/` haben
  - **Implementation**: fileRegex-Pattern in betroffenen Modi erweitern um `docs/\.ai-artefacts/.*`
  - **Erfolgskriterium**: Jeder Modus kann Artefakte in `docs/.ai-artefacts/` mit URL-sicheren Dateinamen erstellen
  - **Quality Gate**: Artefakt-Template-Konsistenz über alle Modi hinweg gewährleisten

- **[P3]** QA Engineer fileRegex erweitern für vollständigen Test-Verzeichnis-Zugriff
  - **Problem**: Aktueller fileRegex blockiert QA Engineer daran, beliebige Dateien in Test-Verzeichnissen zu erstellen
  - **Konkrete Blockierung**: Dateien wie `tests/_fixtures/certificates.py`, `tests/mocks/*.js`, `tests/helpers/*.py`, `tests/data/*.json` sind nicht schreibbar
  - **Auswirkung**: QA Engineer kann keine vollständigen Test-Infrastrukturen mit Support-Dateien, Fixtures und Hilfsdateien erstellen
  - **Optimale Lösung**: fileRegex so erweitern, dass QA Engineer unterhalb aller Test-Verzeichnisse (`tests/`, `__tests__/`, `spec/`) komplett schreiben kann
  - **Implementation**: Test-Verzeichnis-Patterns in fileRegex integrieren für uneingeschränkten Dateizugriff
  - **Erfolgskriterium**: QA Engineer kann beliebige Dateien in Test-Verzeichnissen erstellen (Python, JavaScript, JSON, YAML, etc.)

- **[P3]** Commit Messages im Git Specialist sind noch nicht so wie bei Create Commit Message
  - Konsistenz zwischen Modi bei Commit-Message-Erstellung gewährleisten
  - Einheitliche Standards und Formatierung sicherstellen
  - Qualitätsstandards modus-übergreifend harmonisieren

- **[P3]** ✅ **IMPLEMENTIERT ABER NOCH NICHT GETESTET** Änderungen am Code sollen so wenig wie möglich gemacht werden, außer der Benutzer möchte es anders
  - es sollten nur die nötigsten Änderungen durchgeführt werden
  - keine Änderungen, die nicht der Aufgabe dienen
  - Tests müssen immer erfolgreich durchlaufen, außer es wird explizit Test Driven Development angewendet
  - **Implementiert als**: "Minimal Code Changes Policy (PRIORITY: QUALITY GATES)" in [`global-instructions.md`](global-instructions.md) unter Implementation Requirements

- **[P3]** ✅ **IMPLEMENTIERT ABER NOCH NICHT GETESTET** - Features bzw. Funktionalitäten hinzufügen - Benutzer fragen
  - Wenn Features bzw. Funktionalitäten hinzugefügt werden sollen, die nicht explizit in der Aufgabe erwähnt wurden, dann muss der Benutzer gefragt werden, ob er damit einverstanden ist
  - Verhindert Scope-Creep und unerwünschte Änderungen
  - Gewährleistet Benutzerakzeptanz und Aufgabentreue

- **[P3]** ✅ **IMPLEMENTIERT ABER NOCH NICHT GETESTET** - Modi müssen den Benutzer fragen, wenn sie den Scope der Aufgabe erweitern möchten
  - Explizite Benutzerbestätigung bei Scope-Erweiterungen erforderlich
  - Verhindert ungewollte Zusatzfunktionalitäten und Komplexitätssteigerung
  - Gewährleistet transparente Aufgabenabgrenzung

### Mode Boundaries (Respektierung von Expertenbereichen und Tool-Beschränkungen)

- **[P3]** Modi sollen prüfen, ob für sie spezielle (MCP) Tools existieren, wenn nicht sollen Fallback definiert sein
  - Git Specialist soll Git-Tools nutzen, ansonsten Git Kommando als Fallback
  - Gewährleistet optimale Tool-Nutzung innerhalb der Modusgrenzen

## P4 - Efficiency (Optimierung von Performance und Ressourcennutzung)

- **[P4]** Artefakte sollten in ein Unterverzeichnis pro erste angefangene Aufgabe erstellt werden
  - Verbessert Organisation und Nachverfolgbarkeit von Artefakten
  - Verhindert Durcheinander bei parallelen Aufgabenbearbeitung
  - Optimiert Dateisystem-Organisation und Projektübersichtlichkeit

- **[P4]** Content Quality Improvements
  - Content Writer: Implement SEO-focused methodology (Effort: Medium, Impact: Medium)
  - UX/UI Designer: Add user research thinking triggers (Effort: Medium, Impact: Medium)
  - Git Specialist: Include automation workflow examples (Effort: Medium, Impact: Medium)
  - Optimiert Modusqualität und Benutzererfahrung

- **[P4]** Weitere Modi aus roles.md implementieren
  - Erweitert die Systemkapazitäten und Effizienz
  - Mögliche Erweiterung um spezielle Blog-Modi (Referenz: Micheles Blog Modi)

- **[P4]** Weitere Modi evaluieren
  - Micheles Blog Modi: https://git.mayflower.de/michele.catalano/blogs/-/blob/main/.roomodes?ref_type=heads
  - Potenzial für zusätzliche Spezialisierungen prüfen

---

## Priority Framework Referenz

1. **P1 - SYSTEM INTEGRITY**: Kritische Systemfunktionalität und Sicherheit
2. **P2 - TASK CONTINUITY**: Aufgabenkontinuität durch ordnungsgemäße Eskalationspfade
3. **P3 - MODE BOUNDARIES**: Respektierung von Expertenbereichen und Tool-Beschränkungen
4. **P3 - QUALITY GATES**: Aufrechterhaltung von Standards und Validierungsanforderungen
5. **P4 - EFFICIENCY**: Optimierung von Performance und Ressourcennutzung

---

**Sortierungslogik:**
- **P1**: Kritische Systemprobleme, die sofortige Aufmerksamkeit erfordern (Over-Engineering, Token-Limits, Template-Compliance)
- **P2**: Workflow-blockierende Issues, die die Aufgabenkontinuität gefährden (Kontext-Komprimierung, Team Lead Strukturierung, Task Chain Integrität)
- **P3**: Qualitäts- und Grenzprobleme, die die Systemstabilität beeinträchtigen (Test-Implementierung, Artefakt-Zugriff, Konsistenz, Tool-Fallbacks)
- **P4**: Verbesserungen und Erweiterungen, die Effizienz steigern (Artefakt-Organisation, Content-Optimierung, neue Modi)

---

## Add new ToDo here
- Neues Format für die Daten-Übergabe zwischen den Tasks
  - Format token-optimiert
  - nur für die Übergabe zwischen den Task über das Artefakt-System
  - kein Markdown
  - Artefakte für Benutzer dennoch als Markdown
  - Markdown-Artefakte müssen nur für Benutzer wichtige Informationen erstellen werden, alles andere im Datenaustauaschformat
- Code-Modus darf keine Test-Dateien ändern


- English-Lehrer über Text gehen lassen und Verbesserungen vorschlagen.
