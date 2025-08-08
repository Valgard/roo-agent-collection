# RooCode System ToDo-Liste

## P1 - System Integrity (Kritische Systemfunktionalität und Sicherheit)

- **[P1]** Aufgaben, die das Token-Limit sprengen könnten, sollten in Unteraufgaben (auch im selben Modus) aufgeteilt werden
  - Verhindert Context-Window-Overflow und Systemausfälle
  - Gewährleistet kontinuierliche Systemfunktionalität

- **[P1]** Wenn der Modus der Aufgabe nicht mehr stimmt, dann soll der Modus wieder auf den korrekten Modus gesetzt werden ohne eine Teilaufgabe erstell wird
  - Nur wenn der Modus nicht mehr mit der ursprünglichen Anfrage übereinstimmt, soll der Modus zum ursprünglichen Modus gewechselt werden
  - Ansonsten soll die normale Aufgaben-Delegation gelten
  - Kritisch für korrekte Systemfunktion und Aufgabenverarbeitung

- **[P1]** Handover-Template wird nicht immer genutzt
  - Gefährdet Systemintegrität durch inkonsistente Kontextübertragung

## P2 - Task Continuity (Aufgabenkontinuität durch ordnungsgemäße Eskalationspfade)

- **[P2]** Den Unteraufgaben sollte die Aufgabe, die die Unteraufgabe erstellt hat, mit übergeben werden (Name und evtl ID)
  - Hier sollte auch die komplette Kette der Aufgaben angegeben werden
  - Der Modus der entsprechenden Aufgabe muss auch mit angegeben werden
  - Damit lässt sich die Aufgabenverarbeitung besser tracken
  - Unteraufgaben können besser entscheiden, ob eine Unteraufgabe erstellt werden muss oder besser einfach die Aufgabe beendet werden sollte und die weitere Verarbeitung den übergeordneten Aufgaben überlassen werden sollte
  - Format: (Modus Name): (Aufgabenname) ((Aufgaben-ID))

- **[P2]** Prompt für das Komprimieren des Kontextes anpassen
  - Die Original-Aufgabe darf nicht entfernt werden
  - Angaben zu Tools dürfen nicht verloren gehen
  - Kritisch für Aufgabenkontinuität und Kontexterhaltung

## P3 - Mode Boundaries & Quality Gates (Expertenbereiche und Qualitätsstandards)

### Mode Boundaries (Respektierung von Expertenbereichen und Tool-Beschränkungen)

- **[P3]** Modi sollen prüfen, ob für sie spezielle (MCP) Tools existieren, wenn nicht sollen Fallback definiert sein
  - Git Specialist soll Git-Tools nutzen, ansonsten Git Kommando als Fallback
  - Gewährleistet optimale Tool-Nutzung innerhalb der Modusgrenzen

### Quality Gates (Aufrechterhaltung von Standards und Validierungsanforderungen)

- **[P3]** Modi sollen nochmals mit dem Agent Consultant überprüft werden, ob sie den Prompt Engineering Guide entsprechen
  - Sicherstellung der Qualitätsstandards und Konsistenz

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

## Neue ToDos hier hinzufügen

- RooCode bietet keine parallel Verabeitung an, daher muss das Parallel-Pattern erntfernt werden,
