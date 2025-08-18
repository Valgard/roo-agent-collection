# Von chaotischen AI-Tools zum strukturierten Entwicklungsteam: Wie ich mein eigenes "Agile Software Development Team" in Roo Code erschuf

*Eine persönliche Reise von traditionellen AI-Assistenten zu einem vollständigen
agilen Entwicklungsteam in RooCode*

Seit Jahren bin ich ein überzeugter Nutzer von AI-Tools in der
Softwareentwicklung. Meine Reise begann mit der ChatGPT Desktop App, führte über
Perplexity für Recherchen bis hin zu Claude.AI Desktop. Parallel dazu setzte ich
Continue.dev mit Anthropic-API-Keys in meinen geliebten JetBrains IDEs ein. Als
langjähriger JetBrains-Enthusiast war ich in meiner Komfortzone angekommen – bis
April 2025 alles veränderte.

"Die Kollegen setzen schon VSCode und RooCode ein", hieß es im neuen Projekt.
Für mich bedeutete das: Abschied von JetBrains, Hallo VSCode. Ein Wechsel, den
ich nicht freiwillig gemacht hätte, aber der sich als Wendepunkt meiner
AI-gestützten Entwicklung herausstellen sollte. RooCode war für mich Neuland.
Während ich bei Continue.dev meine eigenen Custom Prompts pflegte und bei
Claude.AI meine persönlichen Präferenzen hatte, musste ich nun ein völlig neues
System verstehen lernen.

Was als notwendiges Übel begann, entwickelte sich schnell zu einer
faszinierenden Entdeckungsreise. Ich begann, RooCode systematisch zu erweitern
und baute eine umfangreiche Modi-Sammlung auf. Meine erste Amtshandlung war es,
meine bewährten Entwicklungspräferenzen aus Claude.AI in den RooCode Code-Modus
zu übertragen. Die Gewohnheiten von Jahren sollten nicht verloren gehen. Der
ADR-Creator-Modus entstand durch die Zusammenarbeit mit meinen Kollegen im neuen
Projekt – wir brauchten eine strukturierte Art, Architekturentscheidungen zu
dokumentieren. Mein Custom Prompt für Commit Messages aus Continue.dev fand
seinen Weg in einen eigenen RooCode-Modus, ebenso wie mein bewährter
Code-Review-Prompt. Warum sollte ich auf bewährte Workflows verzichten?

Während ich meine Modi-Sammlung stetig erweiterte und die globalen Anweisungen
immer wieder verfeinerte, blieb ein Gespräch mit meinem Kollegen Thomas Blank
hängen: "Ich habe meine Modi in RooCode zu einem Entwickler-Team ausgebaut."
Diese Idee ließ mich nicht mehr los. Ende Juli entdeckte ich dann Thomas
Oppelts "Agent Consultant" Modus in unserer GitHub-Firmen-Organisation. Das war
der Initialfunke, den ich brauchte.

Diese Vision entstand nicht im luftleeren Raum. Schon während meiner Recherche
zu Multi-Agent-Systemen war ich auf interessante Vorarbeiten gestoßen: "
Boomerang Tasks" für strukturierte Task-Delegation zwischen Agenten, SPARC (
Structured Problem-solving And Reasoning Chain) für systematische Problemlösung,
und experimentelle Systeme wie "claude-flow" für Workflow-Orchestrierung
zwischen AI-Instanzen. Diese Ansätze zeigten mir sowohl Möglichkeiten als auch
Grenzen verteilter AI-Systeme. Mein Ziel war es, diese theoretischen Konzepte in
einem praktischen, produktionsreifen System zu vereinen.

## Die Vision eines kompletten agilen Software Development Teams

Zuerst unterhielt ich mich mit Claude 4 über die notwendigen Rollen eines agilen
Software Development Teams. Nach einigen Iterationen einigten wir uns auf eine
erste Rollenliste: Team Lead als Koordinator und Delegator, Full-Stack Developer
als vielseitiger Allrounder, Backend und Frontend Developer als Spezialisten,
UX/UI Designer als Benutzererfahrungs-Architekt, DevOps Engineer als
Deployment-Spezialist, QA Engineer als Qualitätswächter, Technical Architect als
System-Designer, Security Engineer als Sicherheits-Experte und Code Reviewer als
Qualitäts-Analyst.

Mit der Rollenliste bewaffnet, wies ich Thomas Oppelts Agent Consultant Modus
an, mir dieses Team zu erstellen. Die Spezialisierung auf
RooCode-Modi-Optimierung machte ihn zum perfekten Werkzeug für diese Aufgabe.
Während der Entwicklung kamen weitere Rollen hinzu: Git Specialist entstanden
aus meinem bestehenden Commit-Message-Modus, Debug Specialist und Tech Educator
als Anpassungen der RooCode-Standard-Modi "debug" und "ask", Documentation
Writer für professionelle Dokumentation und Content Writer für Marketing und
Content-Erstellung.

Diese Rollenverteilung kombinierte bewährte Multi-Agent-Forschung mit agilen
Entwicklungsprinzipien: Während die wissenschaftlichen Grundlagen für
koordinierte Zusammenarbeit und systematische Aufgabenverteilung sorgten,
gewährleisteten klare Verantwortlichkeiten ohne Überschneidungen und
spezialisierte Expertise optimale praktische Ergebnisse. Jeder Modus erhielt
präzise definierte Werkzeuge und Einschränkungen, um Fokussierung zu
gewährleisten und "Scope Creep" zu vermeiden. Unser Ansatz war es, diese
theoretischen Frameworks in ein praktisches, produktionsreifes System zu
überführen, das echte Entwicklungsarbeit leisten kann.

Was folgte, war eine intensive Entwicklungsphase, die sich in beeindruckenden
Zahlen widerspiegelt: 118 Commits in nur 3 aktiven Tagen, mit 36,4%
Refactoring-Commits für Codequalität, 28,0% Dokumentations-Commits für
systematisches Wissen und nur 0,8% Bugfix-Rate bei hoher initialer Qualität.
100% Conventional Commit Compliance zeugten von professionellen Standards. Der
erste Tag brachte 55 Commits mit massiver Systemarchitektur-Entwicklung, der
zweite weitere 42 Commits für Handover-System und erweiterte Modi, der dritte
schließlich 21 Commits für Finalisierung und Optimierung.

## Das Ergebnis: Ein funktionierendes agiles Team

Das Herzstück des Systems bildet ein 8-köpfiges Standard-Team, das 90% aller
Entwicklungsszenarien abdeckt: Team Lead für Projektkoordination, Technical
Architect für Systemdesign, Full-Stack Developer für End-to-End-Entwicklung,
Code Reviewer für Qualitätssicherung, QA Engineer für Testing und
Qualitätskontrolle, Debug Specialist für Problemlösung, Tech Educator für
Wissensvermittlung und Documentation Writer für Dokumentation. Für spezielle
Anforderungen stehen zusätzliche Experten bereit: Backend und Frontend Developer
für spezialisierte Entwicklung, DevOps Engineer für Infrastructure und
Deployment, Security Engineer für Sicherheitsanalyse, UX/UI Designer für
Benutzererfahrung, Git Specialist für Versionskontrolle und Content Writer für
Content-Erstellung.

Das System funktioniert durch ein ausgeklügeltes Handover-System mit
template-basierten Übergaben für vollständigen Kontext-Transfer, autonomer
Ausführung für eigenständige Arbeit jedes Modus, Qualitäts-Gates für konsistente
Ergebnisse und Eskalations-Mechanismen für komplexe Aufgaben. Eine klare
Regel-Hierarchie sorgt für Konfliktlösung: System Integrity für
Kernfunktionalität und Sicherheit, Task Continuity für Aufgaben-Vollendung durch
Eskalation, Mode Boundaries für respektierte Expertise-Bereiche, Quality Gates
für Standards und Validierung, und Efficiency für Performance und
Ressourcen-Optimierung.

## Die Learnings: Was ich auf dem Weg gelernt habe

Spezialisierung schlägt Generalisierung – statt eines "Alles-Könners"
funktionieren spezialisierte Modi mit klaren Verantwortlichkeiten deutlich
besser. Jeder Modus hat seine Expertise und bleibt in seinem Bereich.
Strukturierte Übergaben sind essentiell: Das Handover-System war der Schlüssel
zum Erfolg. Ohne klare Templates und vollständigen Kontext-Transfer würde das
Team nicht funktionieren.

Qualität vor Geschwindigkeit zeigt sich in der hohen Refactoring-Rate von 36,4%:
Kontinuierliche Verbesserung der Struktur ist wichtiger als schnelle
Feature-Entwicklung. Dokumentation ist Investment, nicht Overhead – 28% aller
Commits waren Dokumentation. Diese Investition zahlt sich durch bessere
Verständlichkeit und einfachere Wartung aus. Team Lead als Single Point of Entry
bedeutet: Immer mit dem Team Lead beginnen. Er analysiert, plant und delegiert
optimal an die Spezialisten.

## Die Praxis: Wie das Team im Alltag funktioniert

In der Praxis bestätigen sich diese Erkenntnisse täglich. Die theoretischen
Grundlagen aus "Boomerang Tasks" und SPARC haben sich als solide Basis erwiesen,
aber erst die konkrete Umsetzung in RooCode zeigt, wie diese Konzepte in einem
produktiven Entwicklungsumfeld wirklich funktionieren. Die Kombination aus
klaren Rollendefinitionen, strukturierten Handover-Prozessen und
kontinuierlicher Qualitätskontrolle schafft ein robustes Framework für
AI-gestützte Softwareentwicklung.

Typische Workflows zeigen die Flexibilität des Systems. Für eine neue
Web-Anwendung läuft der Prozess: Team Lead → Technical Architect → Full-Stack
Developer → Code Reviewer → QA Engineer → Documentation Writer. Komplexe
Enterprise-Anwendungen erfordern: Team Lead → Technical Architect → Backend +
Frontend Developer → Security Engineer → DevOps Engineer → Code Reviewer → QA
Engineer. Bug-Untersuchungen folgen dem Pfad: Debug Specialist → (Technical
Architect bei Architektur-Problemen) → Full-Stack Developer → Code Reviewer. Das
System ist nicht statisch. Die TODO-Liste zeigt weitere Verbesserungen:
MCP-Tool-Integration für spezialisierte Werkzeuge, erweiterte Modi für spezielle
Anwendungsfälle, Optimierung der Handover-Templates und Agent Consultant Reviews
für kontinuierliche Verbesserung.

## Fazit: Von Chaos zu Struktur

Was als erzwungener Wechsel von JetBrains zu VSCode begann, entwickelte sich zur
Erschaffung eines der strukturiertesten AI-Entwicklungssysteme, die ich je
verwendet habe. Die Zahlen sprechen für sich: 15 spezialisierte Modi für
verschiedene Entwicklungsaufgaben, >95% Task Completion Rate durch strukturierte
Eskalation, Zero Information Loss bei Handovers durch Template-System und 118
Commits in 3 aktiven Tagen für intensive, aber strukturierte Entwicklung. Der
Paradigmenwechsel ist bemerkenswert: Statt einzelner AI-Tools, die ich manuell
koordinieren muss, habe ich jetzt ein selbst-organisierendes Team, das
automatisch die richtige Expertise für jede Aufgabe identifiziert, strukturiert
zusammenarbeitet durch klare Handover-Prozesse, Qualität sicherstellt durch
integrierte Review-Mechanismen und kontinuierlich lernt durch
Feedback-Schleifen.

---

Ich bin immer noch kein Fan von VSCode geworden und würde jederzeit zu JetBrains
zurückkehren. Aber RooCode existiert (noch) nicht für JetBrains IDEs – also
bleibt VSCode vorerst mein Arbeitsplatz. Manchmal führen uns die besten
Innovationen über Umwege, die wir nie freiwillig gegangen wären.*

---

## Diskussion und Austausch

Habt ihr ähnliche Erfahrungen mit AI-gestützter Entwicklung gemacht? Welche
Ansätze verfolgt ihr für strukturierte AI-Workflows? Ich bin gespannt auf eure
Gedanken und Erfahrungen – teilt sie gerne in den Kommentaren oder kontaktiert
mich direkt für einen fachlichen Austausch.

---

**Tags**: #RooCode #AI #Softwareentwicklung #AgileTeams #VSCode
#Entwicklungstools #Mayflower #TechBlog
