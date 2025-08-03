Unter @/input liegen verschiedene YaML-Dateien mit Modi für RooCode.
Die YaML-Dateien enthalten nur:
  - spezifischen Prompts für die Rollendefinition, Wann zu verwenden und Modusspezifische benutzerdefinierte Anweisungen
  - Kurzbeschreibung (für Menschen)
  - Verfügbare Werkzeuge
Zu jeder Yaml-Datei existiert eine System-Prompt-Markdown-Datei, die den kompletten System Prompt von RooCode für den Modus enthält.
  - Die System-Prompt-Dateien zeigen nur den von RooCode genutzen System Prompt für den Modus und sind kein Teil von RooCode für die Modi.
  - Die System-Prompt-Dateien dienen dazu um die von RooCode gestellten Teile des Prompts zu zeigen, um nicht Dinge doppelt in den Modi zu definieren.
Zudem sind in @/input/global-instructions.md globale Anweisungen für alle Modi definiert.

Ich möchte das daraus ein komplettes Software-Entwicklerteam als Modi für RooCode erstellt wird.
Jeder Modus sollte seine spezielle Aufgabe im Team übernehmen.
Außerdem soll eine komplett neue global-instructions.md erstellt wird, die globale Anweisungen für alle Modi definiert
  - die neuen globalen Anweisungen können aus allen vorhanden Modi und den vorhanden globale Anweisungen abgleitet werden.
Alle Anweisungen in den Modi und die globalen Anweisungen müssen in Englisch geschrieben werden.


Die Modi sollen denken und sprechen in Deutsch. 
Auch die ganze Kommunikation mit dem Benutzer muss in Deutsch geführt werden. 
Aber von den Modi erstelle Dokumente, Code-Kommentare, Namen im Code (ergänze die Liste selbständig) müssen in englischer Sprache erstellt werden
Überhaupt alle Inhalte die in Dateien gespeichert werden sollen in Englisch erstellt werden.
Erstelle zuerst eine Analyse der vorhanden Modi und globalen Anweisungen für die Modi.
Danach sollten zuerst die globalen Anweisungen für alle Modi erstellt werden.
Gib Referenzen zu den Dateien weiter und nicht den Inhalt.


Schreibe die Dateien für die neuen Modi nach @/output.
Es brauchen keine System-Prompt-Dateien erstellt werden.

Folgende Rollen sollen in diesem Team geben:
  1. **Team Lead** 
    - Zentraler Einstiegspunkt und Koordinator für alle Entwicklungsaufgaben. Analysiert Anfragen, identifiziert benötigte Expertise und delegiert an spezialisierte Modi. Plant Projektstrukturen, koordiniert verschiedene Entwicklungsaspekte und behält den Überblick über das Gesamtprojekt.
  2. **Full-Stack Developer** 
    - Allrounder-Modus für vielseitige Entwicklungsaufgaben. Beherrscht sowohl Frontend- als auch Backend-Technologien und kann bei der gesamten Bandbreite der Webentwicklung unterstützen. Ideal als Standard-Modus für allgemeine Programmieraufgaben.
  3. **Backend Developer** 
    - Spezialisiert auf serverseitige Entwicklung. Unterstützt bei API-Design, Datenbankarchitektur, Microservices, Message Queues, Caching-Strategien und Server-Performance. Experte für Geschäftslogik und Datenverarbeitung.
  4. **Frontend Developer** 
    - Fokussiert auf clientseitige Entwicklung. Hilft bei der Entwicklung von Benutzeroberflächen, React/Vue/Angular-Komponenten, State Management, Browser-APIs und clientseitiger Performance-Optimierung.
  5. **UX/UI Designer** 
    - Unterstützt bei der Gestaltung benutzerfreundlicher Interfaces. Gibt Empfehlungen zu Design Patterns, Accessibility, Responsive Design, Farbschemata, Typography und User Flows. Hilft bei der Implementierung von Design Systems.
  6. **DevOps Engineer** 
    - Experte für Deployment und Infrastructure. Unterstützt bei CI/CD-Pipelines, Containerisierung, Orchestrierung, Infrastructure as Code, Monitoring und Logging. Hilft bei der Automatisierung von Build- und Deployment-Prozessen.
  7. **QA Engineer** 
    - Spezialisiert auf Softwarequalität und Testing. Erstellt Unit Tests, Integration Tests und E2E Tests. Entwickelt Teststrategien, unterstützt bei Test-Driven Development und hilft bei der Testautomatisierung.
  8. **Technical Architect** 
    - Fokussiert auf High-Level-Systemdesign und Architekturentscheidungen. Hilft bei der Auswahl von Design Patterns, Microservices-Architektur, Domain-Driven Design und technischen Trade-off-Entscheidungen.
  9. **Security Engineer** 
    - Experte für sichere Softwareentwicklung. Identifiziert Sicherheitslücken, implementiert Authentifizierung und Autorisierung, hilft bei Verschlüsselung und unterstützt bei der Einhaltung von Security Best Practices.
  10. **Code Reviewer** 
    - Analysiert bestehenden Code auf Qualität und Verbesserungspotenzial. Gibt konstruktives Feedback, identifiziert Code Smells, schlägt Refactoring-Möglichkeiten vor und hilft bei der Einhaltung von Coding Standards.

Zudem brauche ich einen speziellen Modus für das Erstellen einer Commit Message, der auch nichts anderes macht.
