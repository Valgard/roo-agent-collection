# RooCode System ToDo-Liste

## P1 - System Integrity (Kritische Systemfunktionalität und Sicherheit)

- **[P1]** ✅ **IMPLEMENTIERT ABER NOCH NICHT GETESTET** - Wenn der Modus der Aufgabe nicht mehr stimmt, dann soll der Modus wieder auf den korrekten Modus gesetzt werden ohne eine Teilaufgabe erstellt wird
  - Nur wenn der Modus nicht mehr mit der ursprünglichen Anfrage übereinstimmt, soll der Modus zum ursprünglichen Modus gewechselt werden
  - Ansonsten soll die normale Aufgaben-Delegation gelten
  - Kritisch für korrekte Systemfunktion und Aufgabenverarbeitung

- **[P1]** ✅ **IMPLEMENTIERT ABER NOCH NICHT GETESTET** - RooCode bietet keine parallele Verarbeitung an, daher muss das Parallel-Pattern entfernt werden
  - Sequenzielle Verarbeitung ist systembedingt erforderlich
  - Parallel-Pattern-Referenzen in der Dokumentation und Konfiguration entfernen
  - Workflow-Designs auf sequenzielle Abarbeitung umstellen

- **[P1]** ✅ **IMPLEMENTIERT ABER NOCH NICHT GETESTET** - Handover-Template wird nicht immer genutzt
  - Systemweite Template-Erzwingung in global-instructions.md implementiert
  - Custom Templates in 4 Modi eliminiert und durch Standard-Templates ersetzt
  - Compliance-Enforcement mit Konsequenzen bei Verstößen etabliert
  - Validierungsprozess für Template-Einhaltung definiert
  - **Test erforderlich**: Praktische Validierung der Template-Durchsetzung in realen Handover-Szenarien

- **[P1]** Aufgaben, die das Token-Limit sprengen könnten, sollten in Unteraufgaben (auch im selben Modus) aufgeteilt werden
  - Verhindert Context-Window-Overflow und Systemausfälle
  - Gewährleistet kontinuierliche Systemfunktionalität

- **[P1]** ✅ **GELÖST** - Zwei Modi haben denselben Namen (Sophia); einen der Modi umbenennen
  - Frontend Developer erfolgreich von "Sophia" zu "Maya" umbenannt
  - Tech Educator behält den Namen "Sophia" (thematisch passender)
  - Namenskonflikt vollständig behoben - keine Systemintegrität mehr gefährdet

## P2 - Task Continuity (Aufgabenkontinuität durch ordnungsgemäße Eskalationspfade)

- **[P2]** Prompt für das Komprimieren des Kontextes anpassen
  - Die Original-Aufgabe darf nicht entfernt werden
  - Angaben zu Tools dürfen nicht verloren gehen
  - Kritisch für Aufgabenkontinuität und Kontexterhaltung

- **[P2]** ✅ **IMPLEMENTIERT ABER NOCH NICHT GETESTET** - Den Unteraufgaben sollte die Aufgabe, die die Unteraufgabe erstellt hat, mit übergeben werden (Name und evtl ID)
  - Hier sollte auch die komplette Kette der Aufgaben angegeben werden
  - Der Modus der entsprechenden Aufgabe muss auch mit angegeben werden
  - Damit lässt sich die Aufgabenverarbeitung besser tracken
  - Unteraufgaben können besser entscheiden, ob eine Unteraufgabe erstellt werden muss oder besser einfach die Aufgabe beendet werden sollte und die weitere Verarbeitung den übergeordneten Aufgaben überlassen werden sollte
  - Format: (Modus Name): (Aufgabenname) ((Aufgaben-ID))

## P3 - Mode Boundaries & Quality Gates (Expertenbereiche und Qualitätsstandards)

### Mode Boundaries (Respektierung von Expertenbereichen und Tool-Beschränkungen)

- **[P3]** Modi sollen prüfen, ob für sie spezielle (MCP) Tools existieren, wenn nicht sollen Fallback definiert sein
  - Git Specialist soll Git-Tools nutzen, ansonsten Git Kommando als Fallback
  - Gewährleistet optimale Tool-Nutzung innerhalb der Modusgrenzen

### Quality Gates (Aufrechterhaltung von Standards und Validierungsanforderungen)

- **[P3]** Modi sollen nochmals mit dem Agent Consultant überprüft werden, ob sie den Prompt Engineering Guide entsprechen
  - Sicherstellung der Qualitätsstandards und Konsistenz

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

- **[P3]** Commit Messages im Git Specialist sind noch nicht so wie bei Create Commit Message
  - Konsistenz zwischen Modi bei Commit-Message-Erstellung gewährleisten
  - Einheitliche Standards und Formatierung sicherstellen
  - Qualitätsstandards modusübergreifend harmonisieren

## P4 - Efficiency (Optimierung von Performance und Ressourcennutzung)

- **[P4]** Weitere Modi aus roles.md implementieren
  - Erweitert die Systemkapazitäten und Effizienz

---

## Priority Framework Referenz

1. **P1 - SYSTEM INTEGRITY**: Kritische Systemfunktionalität und Sicherheit
2. **P2 - TASK CONTINUITY**: Aufgabenkontinuität durch ordnungsgemäße Eskalationspfade
3. **P3 - MODE BOUNDARIES**: Respektierung von Expertenbereichen und Tool-Beschränkungen
4. **P3 - QUALITY GATES**: Aufrechterhaltung von Standards und Validierungsanforderungen
5. **P4 - EFFICIENCY**: Optimierung von Performance und Ressourcennutzung

# Neue Todos hier einfügen:
- Bei der Implementierung von Tests, sollte vorher die Implementierung geprüft werden, um den aktuellen Code zu verstehen
  - Tests sollten keine Methoden, Eigenschaften, etc. die es gar nicht gibt testen
  - Ausnahme ist, wenn Test Driven Development genutzt wird
    - Da werden erst die Tests mit den Erwartungen an die Implementierung geschrieben und erst dann die Implementierung an den Test angepasst
- System neigt noch zum Over-Engineering, muss dringend korrigiert werden
- Die User Communication Language sollte die in RooCode eingestellte Sprache sein
- Wenn zum Tead Lead delegiert wertden soll, dann vorher prüfen, ob nicht vorher schon der Team Lead dran war
  - Wenn ja, dann die Aufghabe beenden und die Delegation zurück an den Team Lead veranlassen
  - verhindert Regressionen des Team Lead Modus

- **Content Optimization Opportunities:** / **Content Quality Improvements (Effort: Medium, Impact: Medium)**
   - Content Writer: More specific methodology
     - **Content Writer:** Implement SEO-focused methodology
   - UX/UI Designer: Enhanced user research triggers
     - **UX/UI Designer:** Add user research thinking triggers
   - Git Specialist: More automation examples
     - **Git Specialist:** Include automation workflow examples

# Fragen die zu klären sind:
- Weitere Modi:
  - Micheles Blog Modi https://git.mayflower.de/michele.catalano/blogs/-/blob/main/.roomodes?ref_type=heads
